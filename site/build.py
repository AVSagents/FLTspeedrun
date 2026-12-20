#!/usr/bin/env python3
"""Static site generator for FLTspeedrun.

Reads the records in records/main/NNNN.json and records/axioms/NNNN.json (one
directory per leaderboard), validates them, and writes a single self-contained
index.html (plus records.json) to the output directory.

    python3 site/build.py                    # records/ -> _site/
    python3 site/build.py --records DIR --out DIR
    python3 site/build.py --check --strict   # validate only, warnings are errors

Standard library only; needs Python 3.11 or later (for tomllib). The output is
a pure function of the records, site/content.toml, site/style.css and
site/site.js: no clock, no environment, no network. See site/README.md.
"""

from __future__ import annotations

import argparse
import base64
import dataclasses
import datetime as dt
import hashlib
import html
import json
import math
import re
import sys
import tomllib
import unicodedata
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit

SITE_DIR = Path(__file__).resolve().parent
REPO_DIR = SITE_DIR.parent

SCHEMA_VERSION = 2
BOARDS = ("main", "axioms")      # the leaderboards, in the order they appear on the page

# ---------------------------------------------------------------------------
# Limits. Everything a record can make the page grow by is bounded here.
# ---------------------------------------------------------------------------

MAX_RECORD_FILE_BYTES = 64 * 1024
MAX_RECORDS = 10_000
MAX_INT = 2**53 - 1          # every integer survives a round trip through JSON
MAX_SECONDS = 10**7
TEXT_LIMITS = {"label": 40, "submitter": 80, "model": 60, "summary": 300}
MAX_MODELS = 8
MAX_KERNELS = 8
MAX_COMBINING_RUN = 3        # consecutive combining marks kept after a base
MAX_URL_LENGTH = 300

MINUS = chr(0x2212)
ELLIPSIS = chr(0x2026)
MIDDOT = chr(0x00B7)
JOINERS = chr(0x200C) + chr(0x200D)    # zero-width (non-)joiner: kept, some scripts need them

RE_FILE = re.compile(r"\d{4}\.json")
RE_DATE = re.compile(r"\d{4}-\d{2}-\d{2}")
RE_COMMIT = re.compile(r"[0-9a-f]{40}")
RE_SHA256 = re.compile(r"[0-9a-f]{64}")
RE_KERNEL = re.compile(r"[A-Za-z0-9][A-Za-z0-9 ._+-]{0,39}")
RE_REPO_URL = re.compile(
    r"https://github\.com/[A-Za-z0-9](?:[A-Za-z0-9-]{0,38})/[A-Za-z0-9._-]{1,100}")
RE_GITHUB_URL = re.compile(r"https://github\.com/[A-Za-z0-9._~/#-]{1,250}")
RE_URL_TAIL = re.compile(r"(?:/[A-Za-z0-9._~+-]+)+")
RE_PLACEHOLDER = re.compile(r"\{\{\s*([a-z0-9_]+)\s*\}\}")
RE_PLAIN_NAME = re.compile(r"[A-Za-z0-9._-]{1,60}")


class BuildError(Exception):
    """A fatal problem with the records, the content file or the output."""


class Diagnostics:
    """Collects warnings; with strict=True every warning is fatal."""

    def __init__(self, strict: bool = False):
        self.strict = strict
        self.warnings: list[str] = []

    def warn(self, message: str) -> None:
        if self.strict:
            raise BuildError(message + " (a warning, fatal under --strict)")
        self.warnings.append(message)


# ---------------------------------------------------------------------------
# Escaping. A plain str is always escaped on its way into the page; only
# Markup, which this module alone constructs, is emitted as it is.
# ---------------------------------------------------------------------------

class Markup(str):
    """Text that is already safe to emit as HTML."""

    __slots__ = ()


def esc(value) -> Markup:
    if isinstance(value, Markup):
        return value
    return Markup(html.escape(str(value), quote=True))


def cat(*parts) -> Markup:
    return Markup("".join(esc(p) for p in parts))


VOID_TAGS = frozenset(
    "area base br col embed hr img input link meta source track wbr".split())
SVG_EMPTY_TAGS = frozenset(["circle", "line", "path", "rect"])
RE_NAME = re.compile(r"[a-z][A-Za-z0-9:-]*")


def el(tag: str, attrs: dict | None = None, *children) -> Markup:
    """An element. Attribute values and str children are escaped."""
    assert RE_NAME.fullmatch(tag), tag
    out = ["<", tag]
    for name, value in (attrs or {}).items():
        assert RE_NAME.fullmatch(name), name
        if value is None or value is False:
            continue
        if value is True:
            out.append(" " + name)
        else:
            out.append(' %s="%s"' % (name, html.escape(str(value), quote=True)))
    if tag in VOID_TAGS:
        assert not children, tag
        out.append(">")
    elif tag in SVG_EMPTY_TAGS and not children:
        out.append("/>")
    else:
        out.append(">")
        out.extend(esc(c) for c in children)
        out.append("</%s>" % tag)
    return Markup("".join(out))


def safe_json(obj) -> Markup:
    """JSON that can sit inside a <script type="application/json"> block.

    ensure_ascii escapes every non-ASCII character (including U+2028 and
    U+2029); the three replacements remove every character that could end the
    script element or start a comment in it.
    """
    text = json.dumps(obj, ensure_ascii=True, sort_keys=True, separators=(",", ":"))
    for ch in "<>&":
        text = text.replace(ch, "\\" + "u%04x" % ord(ch))
    return Markup(text)


def fill(template: str, values: dict, where: str) -> Markup:
    """Substitute {{name}} placeholders; the values are escaped unless Markup."""
    def sub(match):
        name = match.group(1)
        if name not in values:
            raise BuildError("%s: unknown placeholder {{%s}}" % (where, name))
        return esc(values[name])
    return Markup(RE_PLACEHOLDER.sub(sub, template))


# ---------------------------------------------------------------------------
# Untrusted text and URLs
# ---------------------------------------------------------------------------

def clean_text(raw: str, limit: int) -> str:
    """Make contestant-supplied text safe to lay out (escaping happens later).

    Removes control, format (bidi overrides, zero-width characters), surrogate
    and private-use characters, collapses whitespace, bounds runs of combining
    marks, and clamps the result to limit code points.
    """
    out = []
    marks = 0
    for ch in raw:
        category = unicodedata.category(ch)
        if ch in JOINERS:
            out.append(ch)
        elif ch in "\t\n\r\x0b\x0c" or category in ("Zs", "Zl", "Zp"):
            out.append(" ")
            marks = 0
        elif category in ("Cc", "Cf", "Cs", "Co"):
            continue
        elif category in ("Mn", "Me"):
            marks += 1
            if marks <= MAX_COMBINING_RUN:
                out.append(ch)
        else:
            marks = 0
            out.append(ch)
    text = " ".join("".join(out).split())
    if len(text) > limit:
        text = text[: limit - 1].rstrip() + ELLIPSIS
    return text


def repo_link(url, repo_url: str) -> str | None:
    """Return url if it is an https link into this GitHub repository, else None."""
    if not isinstance(url, str) or len(url) > MAX_URL_LENGTH:
        return None
    if not url.startswith(repo_url + "/"):
        return None
    tail = url[len(repo_url):]
    if not RE_URL_TAIL.fullmatch(tail):
        return None
    if any(part in (".", "..") for part in tail.split("/")):
        return None
    try:
        parts = urlsplit(url)
        wanted = urlsplit(repo_url).path + tail
    except ValueError:
        return None
    if (parts.scheme != "https" or parts.netloc != "github.com"
            or parts.query or parts.fragment or parts.path != wanted):
        return None
    return url


def fixed_link(url, where: str) -> str:
    """Validate a link from the content file (https, github.com)."""
    if not isinstance(url, str) or not RE_GITHUB_URL.fullmatch(url):
        raise BuildError("%s: must be an https://github.com/ link, got %s" % (where, short(url)))
    return url


def short(value) -> str:
    text = ascii(value)
    return text if len(text) <= 80 else text[:77] + "..."


# ---------------------------------------------------------------------------
# Records
# ---------------------------------------------------------------------------

TOP_KEYS = ("board", "record", "date", "submitter", "models", "summary", "score", "fields",
            "total", "source", "export", "verification", "pr")
OPTIONAL_TOP_KEYS = ("label",)
FIELD_KEYS = ("closure", "expressions", "levels", "declBytes", "exprBytes", "levelBytes")
TOTAL_KEYS = FIELD_KEYS + ("score",)
SOURCE_KEYS = ("commit", "dir", "modules", "lines", "code_lines", "bytes")
EXPORT_KEYS = ("sha256", "bytes", "zst_bytes", "url")
VERIFICATION_KEYS = ("build_seconds", "kernels")
KERNEL_KEYS = ("name", "result", "seconds")


@dataclasses.dataclass(frozen=True)
class Record:
    board: str
    n: int
    label: str | None
    date: dt.date
    submitter: str
    models: tuple
    summary: str
    score: int          # canonical bytes above the frozen base
    fields: dict        # the parts of that measurement
    total: dict         # the same measurement from the axioms, with its own "score"
    source: dict
    export: dict
    verification: dict
    pr: int | None

    @property
    def ranked(self) -> int:
        """The number this record's leaderboard ranks by."""
        return self.score if self.board == "main" else self.total["score"]

    @property
    def other(self) -> int:
        """The other measurement of the same proof, shown for information."""
        return self.total["score"] if self.board == "main" else self.score

    @property
    def tag(self) -> str:
        """The release tag of the record, e.g. main-0017."""
        return "%s-%04d" % (self.board, self.n)

    def as_json(self) -> dict:
        out = {
            "board": self.board, "record": self.n, "date": self.date.isoformat(),
            "submitter": self.submitter, "models": list(self.models),
            "summary": self.summary, "score": self.score, "fields": dict(self.fields),
            "total": dict(self.total), "source": dict(self.source),
            "export": dict(self.export),
            "verification": {
                "build_seconds": self.verification["build_seconds"],
                "kernels": [dict(k) for k in self.verification["kernels"]],
            },
            "pr": self.pr,
        }
        if self.label is not None:
            out["label"] = self.label
        return out


def _no_duplicate_keys(pairs):
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError("duplicate key %s" % short(key))
        obj[key] = value
    return obj


def _no_constants(name):
    raise ValueError("%s is not a JSON number" % name)


class _Checker:
    """Typed access to one record file, with errors that say where."""

    def __init__(self, name: str, diag: Diagnostics):
        self.name = name
        self.diag = diag

    def fail(self, where: str, message: str):
        raise BuildError("%s: %s: %s" % (self.name, where, message))

    def warn(self, where: str, message: str):
        self.diag.warn("%s: %s: %s" % (self.name, where, message))

    def obj(self, value, keys, where: str, optional=()) -> dict:
        if not isinstance(value, dict):
            self.fail(where, "expected an object, got %s" % short(value))
        missing = [k for k in keys if k not in value]
        extra = sorted(k for k in value if k not in keys and k not in optional)
        if missing:
            self.fail(where, "missing key(s) %s" % ", ".join(missing))
        if extra:
            self.fail(where, "unknown key(s) %s" % ", ".join(short(k) for k in extra))
        return value

    def integer(self, value, where: str, lo: int = 0, hi: int = MAX_INT) -> int:
        if type(value) is not int:
            self.fail(where, "expected an integer, got %s" % short(value))
        if not lo <= value <= hi:
            self.fail(where, "%s is outside the range %d..%d" % (short(value), lo, hi))
        return value

    def seconds(self, value, where: str):
        if type(value) not in (int, float) or not math.isfinite(value):
            self.fail(where, "expected a number of seconds, got %s" % short(value))
        if not 0 <= value <= MAX_SECONDS:
            self.fail(where, "%s is outside the range 0..%d" % (short(value), MAX_SECONDS))
        return value

    def pattern(self, value, regex, where: str, what: str) -> str:
        if not isinstance(value, str) or not regex.fullmatch(value):
            self.fail(where, "expected %s, got %s" % (what, short(value)))
        return value

    def choice(self, value, allowed, where: str) -> str:
        if not isinstance(value, str) or value not in allowed:
            self.fail(where, "expected one of %s, got %s" % (", ".join(allowed), short(value)))
        return value

    def text(self, value, where: str, kind: str) -> str:
        if not isinstance(value, str):
            self.fail(where, "expected a string, got %s" % short(value))
        cleaned = clean_text(value, TEXT_LIMITS[kind])
        if not cleaned:
            self.fail(where, "is empty")
        if cleaned != value:
            self.warn(where, "text was sanitized or shortened (limit %d characters) for display"
                      % TEXT_LIMITS[kind])
        return cleaned

    def measurement(self, value, where: str, score) -> dict:
        """The six parts of a measurement; they must add up to its score."""
        value = self.obj(value, FIELD_KEYS, where)
        parts = {k: self.integer(value[k], "%s.%s" % (where, k)) for k in FIELD_KEYS}
        total = parts["declBytes"] + parts["exprBytes"] + parts["levelBytes"]
        if total != score:
            self.fail(where, "declBytes + exprBytes + levelBytes is %d but the score is %s"
                      % (total, short(score)))
        return parts


def parse_record(path: Path, board: str, site: dict, diag: Diagnostics) -> Record:
    name = "%s/%s" % (board, path.name)
    raw = path.read_bytes()
    if len(raw) > MAX_RECORD_FILE_BYTES:
        raise BuildError("%s: file is %d bytes, the limit is %d"
                         % (name, len(raw), MAX_RECORD_FILE_BYTES))
    try:
        data = json.loads(raw.decode("utf-8"), object_pairs_hook=_no_duplicate_keys,
                          parse_constant=_no_constants)
    except (UnicodeDecodeError, ValueError, RecursionError) as err:
        raise BuildError("%s: not valid JSON: %s" % (name, err)) from None

    c = _Checker(name, diag)
    top = c.obj(data, TOP_KEYS, "record file", OPTIONAL_TOP_KEYS)

    if top["board"] != board:
        c.fail("board", "is %s but the file is in %s/" % (short(top["board"]), board))
    n = c.integer(top["record"], "record", 0, MAX_RECORDS - 1)
    if "%04d.json" % n != path.name:
        c.fail("record", "is %d but the file is named %s" % (n, path.name))

    date_text = c.pattern(top["date"], RE_DATE, "date", "a date YYYY-MM-DD")
    try:
        date = dt.date.fromisoformat(date_text)
    except ValueError:
        c.fail("date", "%s is not a calendar date" % short(date_text))

    label = top.get("label")
    if label is not None:
        label = c.text(label, "label", "label")
    submitter = c.text(top["submitter"], "submitter", "submitter")
    summary = c.text(top["summary"], "summary", "summary")

    if not isinstance(top["models"], list):
        c.fail("models", "expected a list of strings (empty if no AI model was used)")
    if len(top["models"]) > MAX_MODELS:
        c.warn("models", "%d models listed, showing the first %d"
               % (len(top["models"]), MAX_MODELS - 1))
        listed = top["models"][:MAX_MODELS - 1]
    else:
        listed = top["models"]
    models = [c.text(m, "models[%d]" % i, "model") for i, m in enumerate(listed)]
    if len(listed) < len(top["models"]):
        models.append(ELLIPSIS)

    # Two measurements of the same proof: above the frozen base, and from the axioms.
    score = c.integer(top["score"], "score", 1)
    fields = c.measurement(top["fields"], "fields", score)
    t = c.obj(top["total"], TOTAL_KEYS, "total")
    total_score = c.integer(t["score"], "total.score", 1)
    total = c.measurement({k: t[k] for k in FIELD_KEYS}, "total", total_score)
    total["score"] = total_score
    if total_score < score:
        c.fail("total.score", "is %d, smaller than score (%d): the whole proof cannot be "
               "smaller than the part of it above the base" % (total_score, score))

    s = c.obj(top["source"], SOURCE_KEYS, "source")
    source = {
        "commit": c.pattern(s["commit"], RE_COMMIT, "source.commit",
                            "a full commit id (40 lowercase hexadecimal digits)"),
        "dir": c.choice(s["dir"], site["proof_dirs"], "source.dir"),
        "modules": c.integer(s["modules"], "source.modules", 1),
        "lines": c.integer(s["lines"], "source.lines", 1),
        "code_lines": c.integer(s["code_lines"], "source.code_lines", 1),
        "bytes": c.integer(s["bytes"], "source.bytes", 1),
    }
    if source["code_lines"] > source["lines"]:
        c.fail("source.code_lines", "exceeds source.lines")

    e = c.obj(top["export"], EXPORT_KEYS, "export")
    export = {
        "sha256": c.pattern(e["sha256"], RE_SHA256, "export.sha256",
                            "64 lowercase hexadecimal digits"),
        "bytes": c.integer(e["bytes"], "export.bytes", 1),
        "zst_bytes": c.integer(e["zst_bytes"], "export.zst_bytes", 1),
        "url": None,
    }
    if e["url"] is not None:
        export["url"] = repo_link(e["url"], site["repo_url"])
        if export["url"] is None:
            c.warn("export.url", "not an https link into %s, so no link is shown (got %s)"
                   % (site["repo_url"], short(e["url"])))

    v = c.obj(top["verification"], VERIFICATION_KEYS, "verification")
    if not isinstance(v["kernels"], list) or not 1 <= len(v["kernels"]) <= MAX_KERNELS:
        c.fail("verification.kernels", "expected a list of 1 to %d kernels" % MAX_KERNELS)
    kernels = []
    for i, k in enumerate(v["kernels"]):
        where = "verification.kernels[%d]" % i
        k = c.obj(k, KERNEL_KEYS, where)
        if k["result"] != "pass":
            c.fail(where + ".result",
                   "a record must pass every kernel, got %s" % short(k["result"]))
        kernels.append({
            "name": c.pattern(k["name"], RE_KERNEL, where + ".name",
                              "a short name made of letters, digits, spaces and . _ + -"),
            "result": "pass",
            "seconds": c.seconds(k["seconds"], where + ".seconds"),
        })
    if len({k["name"] for k in kernels}) != len(kernels):
        c.fail("verification.kernels", "kernel names must be distinct")
    verification = {
        "build_seconds": c.seconds(v["build_seconds"], "verification.build_seconds"),
        "kernels": kernels,
    }

    pr = top["pr"]
    if pr is not None:
        pr = c.integer(pr, "pr", 1, 10**9)

    return Record(board=board, n=n, label=label, date=date, submitter=submitter,
                  models=tuple(models), summary=summary, score=score, fields=fields,
                  total=total, source=source, export=export, verification=verification, pr=pr)


def load_board(directory: Path, board: str, site: dict, diag: Diagnostics) -> list[Record]:
    """The records of one leaderboard, in order, each improving on the one before."""
    if not directory.is_dir():
        raise BuildError("%s: no such directory (the records of the %s leaderboard)"
                         % (directory, board))
    names = sorted(p.name for p in directory.iterdir() if p.name.endswith(".json"))
    bad = [name for name in names if not RE_FILE.fullmatch(name)]
    if bad:
        raise BuildError("%s: record files must be named NNNN.json, found %s"
                         % (directory, ", ".join(short(b) for b in bad[:5])))
    if not names:
        raise BuildError("%s: no records found (expected 0000.json, ...)" % directory)
    if len(names) > MAX_RECORDS:
        raise BuildError("%s: more than %d records" % (directory, MAX_RECORDS))
    expected = ["%04d.json" % i for i in range(len(names))]
    if names != expected:
        missing = sorted(set(expected) - set(names))
        raise BuildError("%s: records must be numbered 0000 to %04d without gaps; missing %s"
                         % (directory, len(names) - 1, ", ".join(missing[:5])))
    records = []
    for name in names:
        path = directory / name
        if path.is_symlink() or not path.is_file():
            raise BuildError("%s/%s: not a regular file" % (board, name))
        records.append(parse_record(path, board, site, diag))
    for prev, cur in zip(records, records[1:]):
        name = "%s/%04d.json" % (board, cur.n)
        if cur.ranked >= prev.ranked:
            raise BuildError("%s: %d does not improve on record %d (%d)"
                             % (name, cur.ranked, prev.n, prev.ranked))
        if cur.date < prev.date:
            raise BuildError("%s: date %s is earlier than that of record %d (%s)"
                             % (name, cur.date, prev.n, prev.date))
    return records


def load_records(root: Path, site: dict, diag: Diagnostics) -> dict:
    """All records: {"main": [...], "axioms": [...]}."""
    if not root.is_dir():
        raise BuildError("%s: no such directory" % root)
    stray = sorted(p.name for p in root.iterdir() if p.name.endswith(".json"))
    if stray:
        raise BuildError("%s: records belong in the subdirectories %s, but %s is here"
                         % (root, " and ".join(b + "/" for b in BOARDS), short(stray[0])))
    return {board: load_board(root / board, board, site, diag) for board in BOARDS}


# ---------------------------------------------------------------------------
# Formatting (integer arithmetic, so the output is the same everywhere)
# ---------------------------------------------------------------------------

def fmt_int(n: int) -> str:
    return (MINUS if n < 0 else "") + format(abs(n), ",")


def fmt_pct(num: int, den: int, places: int = 2) -> str:
    """100 * |num| / den, rounded half up to the given number of places."""
    scale = 10 ** places
    q = (abs(num) * 100 * scale * 2 + den) // (2 * den)
    if places == 0:
        return "%d" % q
    return "%d.%0*d" % (q // scale, places, q % scale)


def fmt_change_pct(delta: int, base: int) -> str:
    sign = MINUS if delta < 0 else ""
    text = fmt_pct(delta, base)
    if delta and not text.strip("0."):
        return sign + "<0.01%"
    return sign + text + "%"


def fmt_duration(seconds) -> str:
    tenths = int(round(seconds * 10))
    if tenths < 1000:
        return "%d s" % ((tenths + 5) // 10)
    if tenths < 6000:
        m10 = (tenths + 30) // 60
        return "%d.%d min" % (m10 // 10, m10 % 10)
    if tenths < 60000:
        return "%d min" % ((tenths + 300) // 600)
    h10 = (tenths + 1800) // 3600
    return "%d.%d h" % (h10 // 10, h10 % 10)


def fmt_date_long(date: dt.date, months: list) -> str:
    return "%d %s %d" % (date.day, months[date.month - 1], date.year)


def fmt_axis(value: int, step: int) -> str:
    if value == 0:
        return "0"
    for unit, suffix in ((10**6, "M"), (10**3, "K")):
        if step >= unit:
            whole, frac = divmod(value * 10 // unit, 10)
            return ("%d.%d%s" % (whole, frac, suffix)) if frac else ("%d%s" % (whole, suffix))
    return format(value, ",")


# ---------------------------------------------------------------------------
# Chart
# ---------------------------------------------------------------------------

@dataclasses.dataclass(frozen=True)
class ChartSize:
    name: str
    width: int
    height: int
    left: int
    right: int
    top: int
    bottom: int
    pad: int          # inset of the first and last point from the plot edges
    max_ticks: int
    max_groups: int
    font: float       # px, for estimating label widths


WIDE = ChartSize("wide", 760, 400, 58, 14, 30, 56, 12, 10, 8, 12.0)
COMPACT = ChartSize("compact", 380, 340, 48, 8, 28, 54, 8, 6, 5, 11.5)
CHAR_WIDTH = 0.6    # of the font size; a deliberately generous estimate


def nice_axis(vmax: int, intervals: int = 5) -> tuple[int, int]:
    """Top of the axis and tick step: the smallest 1-2-5 step with <= intervals."""
    power = 1
    while True:
        for mult in (1, 2, 5):
            step = mult * power
            count = -(-vmax // step)
            if count <= intervals:
                return step * count, step
        power *= 10


def nice_stride(count: int, max_labels: int) -> int:
    power = 1
    while True:
        for mult in (1, 2, 5):
            stride = mult * power
            if -(-count // stride) <= max_labels:
                return stride
        power *= 10


def num(value: float) -> str:
    text = "%.1f" % value
    return text[:-2] if text.endswith(".0") else text


def text_width(text: str, size: ChartSize) -> float:
    return len(text) * size.font * CHAR_WIDTH


def place_labels(candidates, lo: float, hi: float, size: ChartSize, gap: float = 8.0):
    """Greedy left-to-right placement; a label that would collide is dropped.

    candidates is a list of (centre, text); returns a list of (centre, text)
    with centres moved inside [lo, hi] where needed.
    """
    placed = []
    edge = -1e9
    for centre, text in candidates:
        half = text_width(text, size) / 2
        centre = min(max(centre, lo + half), hi - half)
        if centre - half < edge + gap:
            continue
        placed.append((centre, text))
        edge = centre + half
    return placed


def day_label(date: dt.date, months: list, with_year: bool) -> str:
    text = "%d %s" % (date.day, months[date.month - 1])
    return "%s %d" % (text, date.year) if with_year else text


def date_groups(recs: list[Record], months: list, one_year: bool) -> dict:
    """Runs of consecutive records by day, month and year: (first, last, text).

    Day labels carry the year only where it is needed: never when all records
    fall in one year (the axis then says so once), otherwise on the first run
    and wherever the year changes.
    """
    def runs(key):
        out = []
        for i, r in enumerate(recs):
            k = key(r.date)
            if out and out[-1][2] == k:
                out[-1][1] = i
            else:
                out.append([i, i, k])
        return out
    days = []
    year = None
    for a, b, k in runs(lambda d: d):
        days.append((a, b, day_label(k, months, not one_year and k.year != year)))
        year = k.year
    return {
        "day": days,
        "month": [(a, b, "%s %d" % (months[k[1] - 1], k[0]))
                  for a, b, k in runs(lambda d: (d.year, d.month))],
        "year": [(a, b, "%d" % k[0]) for a, b, k in runs(lambda d: (d.year,))],
    }


def date_tick_options(first: dt.date, days: int, months: list, one_year: bool):
    """Candidate ticks for a time axis over [first, first + days), finest first.

    Yields (ticks, day_step): ticks is a list of (offset_days, text); day_step
    is the number of days between ticks, or 0 for month and year ticks.
    """
    for step in (1, 2, 7, 14):
        ticks = []
        year = None
        for offset in range(0, days, step):
            d = first + dt.timedelta(days=offset)
            ticks.append((offset, day_label(d, months, not one_year and d.year != year)))
            year = d.year
        yield ticks, step
    end = first + dt.timedelta(days=days)
    starts = []
    year, month = first.year, first.month
    while True:
        month += 1
        if month > 12:
            year, month = year + 1, 1
        d = dt.date(year, month, 1)
        if d >= end:
            break
        starts.append(d)
    for step in (1, 2, 3, 6):
        yield [((d - first).days, "%s %d" % (months[d.month - 1], d.year))
               for d in starts if (d.month - 1) % step == 0], 0
    for stride in (1, 2, 5, 10, 20, 50, 100):
        yield [((d - first).days, "%d" % d.year)
               for d in starts if d.month == 1 and d.year % stride == 0], 0


def render_chart_svg(recs: list[Record], mode: str, size: ChartSize, content: dict) -> Markup:
    L = content["labels"]
    board = recs[0].board
    months = L["months_short"]
    n = len(recs)
    last = recs[-1]
    baseline = recs[0].ranked
    x0, x1 = size.left, size.width - size.right
    y0, y1 = size.top, size.height - size.bottom
    xa, xb = x0 + size.pad, x1 - size.pad
    top, step = nice_axis(baseline)
    one_year = recs[0].date.year == last.date.year

    def Y(value: int) -> float:
        return y1 - (y1 - y0) * value / top

    # --- x positions
    first = recs[0].date
    days = (last.date - first).days + 1
    if mode == "date":
        per_day: dict = {}
        for r in recs:
            per_day[r.date] = per_day.get(r.date, 0) + 1
        seen: dict = {}
        xs = []
        for r in recs:
            k = seen.get(r.date, 0)
            seen[r.date] = k + 1
            offset = (r.date - first).days + (k + 0.5) / per_day[r.date]
            xs.append(xa + (xb - xa) * offset / days)
    elif n == 1:
        xs = [(xa + xb) / 2]
    else:
        xs = [xa + (xb - xa) * i / (n - 1) for i in range(n)]
    ys = [Y(r.ranked) for r in recs]

    spacing = (xb - xa) / max(n - 1, 1)
    radius, ring = (4.0, 2.0) if spacing >= 10 else (3.0, 1.0) if spacing >= 6 else (2.0, 0.0)

    svg_id = "chart-%s-%s" % (board, size.name)
    out = [
        el("title", {"id": svg_id + "-title"}, content["boards"][board]["chart_title"]),
        el("desc", {"id": svg_id + "-desc"}, fill(esc(L["chart_desc"]), {
            "last": last.n, "baseline": fmt_int(baseline), "current": fmt_int(last.ranked),
            "reduction": fmt_pct(baseline - last.ranked, baseline),
        }, "labels.chart_desc")),
    ]

    # --- y axis: hairline grid, tick labels, title
    for value in range(0, top + 1, step):
        if value:
            y = num(Y(value))
            out.append(el("line", {"class": "grid", "x1": x0, "x2": x1, "y1": y, "y2": y}))
        out.append(el("text", {"class": "tick", "x": x0 - 8, "y": num(Y(value) + 4),
                               "text-anchor": "end"}, fmt_axis(value, step)))
    out.append(el("text", {"class": "axis-title", "x": 0, "y": 13}, L["chart_y_title"]))
    out.append(el("line", {"class": "axis", "x1": x0, "x2": x1, "y1": y1, "y2": y1}))

    # --- x axis
    row1, row2 = y1 + 18, y1 + 42
    if mode == "date":
        # The finest ticks that are few enough and whose labels all fit.
        slot = (xb - xa) / days
        chosen = None
        for ticks, day_step in date_tick_options(first, days, months, one_year):
            if not ticks:
                continue
            centres = [(xa + slot * (offset + (0.5 if day_step == 1 else 0)), text)
                       for offset, text in ticks]
            placed = place_labels(centres, x0, x1, size)
            chosen = (ticks, day_step, placed)
            if len(ticks) <= size.max_ticks and len(placed) == len(ticks):
                break
        ticks, day_step, placed = chosen
        for offset, _ in ticks:
            if offset or day_step != 1:
                x = num(xa + slot * offset)
                out.append(el("line", {"class": "axis", "x1": x, "x2": x, "y1": y1, "y2": y1 + 5}))
        for x, text in placed:
            out.append(el("text", {"class": "tick", "x": num(x), "y": row1,
                                   "text-anchor": "middle"}, text))
        row_label = ("%d" % first.year) if day_step and one_year else L["chart_row_date"]
        out.append(el("text", {"class": "row-label", "x": x0 - 8, "y": row1,
                               "text-anchor": "end"}, row_label))
    else:
        stride = nice_stride(n, size.max_ticks)
        for i in range(0, n, stride):
            out.append(el("text", {"class": "tick", "x": num(xs[i]), "y": row1,
                                   "text-anchor": "middle"}, recs[i].n))
        out.append(el("text", {"class": "row-label", "x": x0 - 8, "y": row1,
                               "text-anchor": "end"}, L["chart_row_record"]))
        grouped = date_groups(recs, months, one_year)
        kind = next((k for k in ("day", "month", "year")
                     if len(grouped[k]) <= size.max_groups), "year")
        groups = grouped[kind]
        reach = max(0.0, min(5.0, spacing / 2 - 1.5)) if len(groups) > 1 else 5.0
        for a, b, _ in groups:      # a bracket over each run of records
            out.append(el("line", {"class": "axis", "y1": row2 - 13, "y2": row2 - 13,
                                   "x1": num(xs[a] - reach), "x2": num(xs[b] + reach)}))
        candidates = [((xs[a] + xs[b]) / 2, text) for a, b, text in groups]
        for x, text in place_labels(candidates, x0, x1, size):
            out.append(el("text", {"class": "tick", "x": num(x), "y": row2,
                                   "text-anchor": "middle"}, text))
        row_label = ("%d" % first.year) if kind == "day" and one_year else L["chart_row_date"]
        out.append(el("text", {"class": "row-label", "x": x0 - 8, "y": row2,
                               "text-anchor": "end"}, row_label))

    # --- baseline reference line
    yb = Y(baseline)
    out.append(el("line", {"class": "ref", "x1": x0, "x2": x1, "y1": num(yb), "y2": num(yb)}))
    out.append(el("text", {"class": "ref-label", "x": x1, "y": num(yb - 7), "text-anchor": "end"},
                  "%s %s" % (L["chart_baseline"], fmt_int(baseline))))

    # --- the series: a light wash, a 2px line, one marker per record
    out.append(el("line", {"class": "crosshair", "x1": 0, "x2": 0, "y1": y0, "y2": y1,
                           "visibility": "hidden"}))
    if n > 1:
        path = ["M%s,%s" % (num(xs[0]), num(ys[0]))]
        for i in range(1, n):
            if mode == "date":
                path.append("H%sV%s" % (num(xs[i]), num(ys[i])))
            else:
                path.append("L%s,%s" % (num(xs[i]), num(ys[i])))
        d = "".join(path)
        out.append(el("path", {"class": "area", "d": "%sV%sH%sZ" % (d, num(y1), num(xs[0]))}))
        out.append(el("path", {"class": "line", "d": d}))
    for i, r in enumerate(recs):
        is_last = i == n - 1
        out.append(el("circle", {
            "class": "pt pt-last" if is_last else "pt", "data-i": i,
            "cx": num(xs[i]), "cy": num(ys[i]), "r": num(radius + 1 if is_last else radius),
            "stroke-width": num(ring),
        }, el("title", None, "%s %d: %s %s, %s" % (
            L["record_word"], r.n, fmt_int(r.ranked), L["bytes_word"], r.date.isoformat()))))
    out.append(el("circle", {"class": "halo", "cx": 0, "cy": 0, "r": num(radius + 4),
                             "visibility": "hidden"}))

    # --- one direct label: the current record
    if n > 1:
        below = ys[-1] + radius + 17
        y_label = below if below <= y1 - 5 else ys[-1] - radius - 9
        out.append(el("text", {"class": "end-label", "x": num(min(xs[-1] + radius + 1, x1)),
                               "y": num(y_label), "text-anchor": "end"}, fmt_int(last.ranked)))

    return el("svg", {
        "class": "c-" + size.name, "viewBox": "0 0 %d %d" % (size.width, size.height),
        "width": size.width, "height": size.height, "role": "img",
        "aria-labelledby": "%s-title %s-desc" % (svg_id, svg_id),
    }, *out)


def render_chart(recs: list[Record], mode: str, content: dict) -> Markup:
    return el("div", {"class": "chart", "data-board": recs[0].board,
                      "data-help": content["labels"]["chart_help"]},
              render_chart_svg(recs, mode, WIDE, content),
              render_chart_svg(recs, mode, COMPACT, content),
              el("div", {"class": "tip", "role": "status", "aria-live": "polite",
                         "hidden": True}))


# ---------------------------------------------------------------------------
# Leaderboard
# ---------------------------------------------------------------------------

def change_text(recs: list[Record], i: int) -> tuple[str, str]:
    """(absolute, relative) change from the previous record of the board, formatted."""
    delta = recs[i].ranked - recs[i - 1].ranked
    return fmt_int(delta), fmt_change_pct(delta, recs[i - 1].ranked)


def models_text(r: Record, content: dict) -> str:
    L = content["labels"]
    return L["models_separator"].join(r.models) if r.models else L["no_models"]


def who_text(r: Record, content: dict) -> str:
    """Submitter and models on one line."""
    parts = [r.submitter] + ([models_text(r, content)] if r.models else [])
    return (" %s " % MIDDOT).join(parts)


def render_links(recs: list[Record], i: int, content: dict) -> Markup:
    """Links of one record. All but the export link are built here, from the
    release tag (main-0017) and the proof directory, never taken from the record."""
    L = content["labels"]
    repo = content["site"]["repo_url"]
    r = recs[i]
    links = [(L["link_source"], "%s/tree/%s/%s" % (repo, r.tag, r.source["dir"]))]
    if i > 0:
        links.append((L["link_diff"], "%s/compare/%s...%s" % (repo, recs[i - 1].tag, r.tag)))
    if r.export["url"] is not None:
        links.append((L["link_export"], r.export["url"]))
    if r.pr is not None:
        links.append(("%s #%d" % (L["link_pr"], r.pr), "%s/pull/%d" % (repo, r.pr)))
    items = []
    for text, url in links:
        assert url.startswith(repo + "/"), url
        items.append(el("li", None, el("a", {
            "href": url, "aria-label": "%s, %s %d" % (text, L["record_word"].lower(), r.n),
        }, text)))
    return el("ul", {"class": "links"}, *items)


def render_checks(r: Record, content: dict) -> Markup:
    L = content["labels"]
    kernels = ", ".join("%s (%s)" % (k["name"], fmt_duration(k["seconds"]))
                        for k in r.verification["kernels"])
    return el("span", {"class": "checks"}, "%s %s; %s %s." % (
        L["checked_by"], kernels, L["build_time"],
        fmt_duration(r.verification["build_seconds"])))


def render_table(recs: list[Record], content: dict) -> Markup:
    """The table of one leaderboard, newest record first.

    The ranked number is "score"; the same proof's size on the other
    leaderboard's measure is the informational column "other".
    """
    L = content["labels"]
    board = recs[0].board
    B = content["boards"][board]
    baseline = recs[0].ranked
    columns = [
        ("rec", L["col_record"], False), ("date", L["col_date"], False),
        ("who", L["col_submitter"], False), ("models", L["col_models"], False),
        ("score", B["col_score"], True), ("change", L["col_change"], True),
        ("pct", L["col_pct"], True), ("other", B["col_other"], True),
        ("lines", L["col_lines"], True), ("code", L["col_code"], True),
        ("modules", L["col_modules"], True), ("links", L["col_links"], False),
    ]
    numeric = {key: is_num for key, _, is_num in columns}
    header = {key: text for key, text, _ in columns}

    def cell(key: str, *children, tag: str = "td") -> Markup:
        attrs = {"class": "c-" + key + (" num" if numeric[key] else ""),
                 "data-label": header[key]}
        if tag == "th":
            attrs.update({"scope": "row", "role": "rowheader"})
        else:
            attrs["role"] = "cell"
        return el(tag, attrs, *children)

    head = el("thead", {"role": "rowgroup"}, el("tr", {"role": "row"}, *[
        el("th", {"scope": "col", "role": "columnheader",
                  "class": "c-" + key + (" num" if is_num else "")}, text)
        for key, text, is_num in columns]))

    bodies = []
    for i in range(len(recs) - 1, -1, -1):
        r = recs[i]
        iso = r.date.isoformat()
        if i:
            absolute, relative = change_text(recs, i)
            change = cat(el("span", {"class": "d-abs"}, absolute), " ",
                         el("span", {"class": "d-rel"}, relative))
        else:
            change = el("span", {"class": "muted"}, L["baseline_word"])
        main = el("tr", {"class": "main", "role": "row"},
                  cell("rec", el("span", {"class": "recno"}, r.n), tag="th"),
                  cell("date", el("time", {"datetime": iso}, iso)),
                  cell("who", el("span", {"class": "u"}, r.submitter)),
                  cell("models", el("span", {"class": "u"}, models_text(r, content))),
                  cell("score", el("strong", None, fmt_int(r.ranked))),
                  cell("change", change),
                  cell("pct", fmt_pct(r.ranked, baseline) + "%"),
                  cell("other", fmt_int(r.other)),
                  cell("lines", fmt_int(r.source["lines"])),
                  cell("code", fmt_int(r.source["code_lines"])),
                  cell("modules", fmt_int(r.source["modules"])),
                  cell("links", render_links(recs, i, content)))
        note_parts = []
        if r.label is not None:
            note_parts += [el("span", {"class": "reclabel u"}, r.label), " "]
        note_parts.append(el("span", {"class": "summary u"}, r.summary))
        if content["leaderboard"]["show_verification"]:
            note_parts += [" ", render_checks(r, content)]
        note = el("tr", {"class": "note", "role": "row"},
                  el("td", {"colspan": len(columns), "role": "cell"},
                     el("div", {"class": "note-inner"}, *note_parts)))
        bodies.append(el("tbody", {"class": "rec", "id": "%s-%d" % (board, r.n),
                                   "role": "rowgroup"}, main, note))

    heading = "%s-h" % board
    table = el("table", {"class": "board", "role": "table", "aria-labelledby": heading},
               head, *bodies)
    return el("div", {"class": "table-wrap", "role": "region", "tabindex": 0,
                      "aria-labelledby": heading}, table)


# ---------------------------------------------------------------------------
# Content file and page
# ---------------------------------------------------------------------------

CONTENT_SHAPE = {
    "site": ("title", "subtitle", "description", "lang", "repo_url", "default_branch",
             "proof_dirs"),
    "base": ("lean_version", "lean_url", "mathlib_rev", "mathlib_url"),
    "page": ("sections",),
    "chart": ("x",),
    "leaderboard": ("show_verification",),
    "boards": BOARDS,
    "labels": (
        "skip_link", "record_word", "bytes_word", "baseline_word", "of_baseline",
        "versus_record", "models_separator", "no_models", "record_name",
        "record_name_labelled", "col_record", "col_date", "col_submitter", "col_models",
        "col_change", "col_pct", "col_lines", "col_code", "col_modules", "col_links",
        "link_source", "link_diff", "link_export", "link_pr", "checked_by", "build_time",
        "chart_desc", "chart_help", "chart_y_title", "chart_baseline", "chart_row_record",
        "chart_row_date", "months_short", "months_long"),
    "html": (),
}
BOARD_KEYS = ("chart_title", "col_score", "col_other", "other_unit")
CHART_MODES = ("record", "date")
MONTH_KEYS = ("months_short", "months_long")


def load_content(path: Path) -> dict:
    name = path.name
    try:
        with open(path, "rb") as handle:
            content = tomllib.load(handle)
    except (OSError, tomllib.TOMLDecodeError) as err:
        raise BuildError("%s: %s" % (path, err)) from None
    for table, keys in CONTENT_SHAPE.items():
        if not isinstance(content.get(table), dict):
            raise BuildError("%s: missing table [%s]" % (name, table))
        for key in keys:
            if key not in content[table]:
                raise BuildError("%s: missing %s.%s" % (name, table, key))
    site, labels = content["site"], content["labels"]
    for key, value in list(site.items()) + list(content["base"].items()):
        if key != "proof_dirs" and (not isinstance(value, str) or not value):
            raise BuildError("%s: %s must be a non-empty string" % (name, key))
    if not RE_REPO_URL.fullmatch(site["repo_url"]):
        raise BuildError("%s: site.repo_url must be https://github.com/OWNER/REPO" % name)
    dirs = site["proof_dirs"]
    if not isinstance(dirs, list) or not dirs or not all(
            isinstance(d, str) and RE_PLAIN_NAME.fullmatch(d) for d in dirs):
        raise BuildError("%s: site.proof_dirs must be a list of plain directory names" % name)
    if not RE_PLAIN_NAME.fullmatch(site["default_branch"]):
        raise BuildError("%s: site.default_branch must be a plain name" % name)
    for key in ("lean_url", "mathlib_url"):
        fixed_link(content["base"][key], "%s: base.%s" % (name, key))
    if content["chart"]["x"] not in CHART_MODES:
        raise BuildError("%s: chart.x must be one of %s" % (name, ", ".join(CHART_MODES)))
    if type(content["leaderboard"]["show_verification"]) is not bool:
        raise BuildError("%s: leaderboard.show_verification must be true or false" % name)
    for board in BOARDS:
        table = content["boards"][board]
        for key in BOARD_KEYS:
            if not isinstance(table, dict) or not isinstance(table.get(key), str) or not table[key]:
                raise BuildError("%s: boards.%s.%s must be a non-empty string"
                                 % (name, board, key))
    for key, value in labels.items():
        if key in MONTH_KEYS:
            if not isinstance(value, list) or len(value) != 12 or not all(
                    isinstance(m, str) and m for m in value):
                raise BuildError("%s: labels.%s must list twelve names" % (name, key))
        elif not isinstance(value, str) or not value:
            raise BuildError("%s: labels.%s must be a non-empty string" % (name, key))
    sections = content["page"]["sections"]
    if not isinstance(sections, list) or not sections:
        raise BuildError("%s: page.sections must be a non-empty list" % name)
    for section in sections:
        if not isinstance(section, str) or not isinstance(content["html"].get(section), str):
            raise BuildError("%s: page.sections names %s but [html] has no such fragment"
                             % (name, short(section)))
    return content


def sha256_source(text: str) -> str:
    return "sha256-" + base64.b64encode(hashlib.sha256(text.encode("utf-8")).digest()).decode()


FAVICON = ("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E"
           "%3Cpath d='M2 3h4v5h4v5h4' fill='none' stroke='%23257de0' stroke-width='2'/%3E"
           "%3C/svg%3E")


def tooltip_data(boards: dict, content: dict) -> dict:
    """Display strings for the chart tooltips: one list per board, one entry per record."""
    L = content["labels"]
    sep = " %s " % MIDDOT
    data = {}
    for board, recs in boards.items():
        baseline = recs[0].ranked
        rows = []
        for i, r in enumerate(recs):
            if i:
                absolute, relative = change_text(recs, i)
                change = "%s (%s) %s %d" % (absolute, relative, L["versus_record"],
                                           recs[i - 1].n)
                share = "%s%% %s" % (fmt_pct(r.ranked, baseline), L["of_baseline"])
            else:
                change = L["baseline_word"][:1].upper() + L["baseline_word"][1:]
                share = ""
            title = ["%s %d" % (L["record_word"], r.n)]
            if r.label is not None:
                title.append(r.label)
            title.append(r.date.isoformat())
            rows.append({
                "value": "%s %s" % (fmt_int(r.ranked), L["bytes_word"]),
                "title": sep.join(title),
                "change": change,
                "share": share,
                "other": "%s %s" % (fmt_int(r.other), content["boards"][board]["other_unit"]),
                "who": who_text(r, content),
            })
        data[board] = rows
    return data


def board_values(recs: list[Record], content: dict, chart_mode: str) -> dict:
    """The placeholders of one leaderboard, to be prefixed with its name."""
    L = content["labels"]
    first, last = recs[0], recs[-1]

    def untrusted(text: str) -> Markup:
        return el("span", {"class": "u"}, text)

    if last.label is None:
        name = fill(esc(L["record_name"]), {"n": last.n}, "labels.record_name")
    else:
        name = fill(esc(L["record_name_labelled"]), {"n": last.n, "label": untrusted(last.label)},
                    "labels.record_name_labelled")
    return {
        "score": fmt_int(last.ranked),
        "other_score": fmt_int(last.other),
        "baseline_score": fmt_int(first.ranked),
        "reduction_pct": fmt_pct(first.ranked - last.ranked, first.ranked),
        "record_no": last.n,
        "record_name": name,
        "record_count": len(recs),
        "submitter": untrusted(last.submitter),
        "models": untrusted(models_text(last, content)),
        "who": untrusted(who_text(last, content)),
        "date_iso": last.date.isoformat(),
        "date_long": fmt_date_long(last.date, L["months_long"]),
        "baseline_submitter": untrusted(first.submitter),
        "baseline_date_iso": first.date.isoformat(),
        "baseline_date_long": fmt_date_long(first.date, L["months_long"]),
        "chart": render_chart(recs, chart_mode, content),
        "table": render_table(recs, content),
    }


def build_page(boards: dict, content: dict, chart_mode: str, notice: str | None,
               css: str, js: str) -> str:
    site, base, L = content["site"], content["base"], content["labels"]
    repo = site["repo_url"]
    for name, text in (("style.css", css), ("site.js", js)):
        lowered = text.lower()
        if "</style" in lowered or "</script" in lowered or "<!--" in lowered:
            raise BuildError("%s: must not contain </style, </script or <!--" % name)

    values = {
        "repo_url": repo,
        "rules_url": "%s/blob/%s/RULES.md" % (repo, site["default_branch"]),
        "readme_url": "%s/blob/%s/README.md" % (repo, site["default_branch"]),
        "records_json": "records.json",
        "lean_version": base["lean_version"], "lean_url": base["lean_url"],
        "mathlib_rev": base["mathlib_rev"], "mathlib_url": base["mathlib_url"],
    }
    for board in BOARDS:
        for key, value in board_values(boards[board], content, chart_mode).items():
            values["%s_%s" % (board, key)] = value

    names = content["page"]["sections"]
    inner = [name for name in names if name not in ("masthead", "footer")]
    body = []
    if notice:
        body.append(el("div", {"class": "notice", "role": "note"},
                       el("div", {"class": "wrap"}, clean_text(notice, 300))))
    body.append(el("a", {"class": "skip", "href": "#content"}, L["skip_link"]))
    for name in names:
        if inner and name == inner[0]:
            body.append(Markup('<main id="content">'))
        body.append(Markup(fill(content["html"][name], values, "html." + name).strip("\n")))
        if inner and name == inner[-1]:
            body.append(Markup("</main>"))

    csp = "; ".join([
        "default-src 'none'", "style-src '%s'" % sha256_source(css),
        "script-src '%s'" % sha256_source(js), "img-src data:",
        "base-uri 'none'", "form-action 'none'",
    ])
    head = [
        el("meta", {"charset": "utf-8"}),
        el("meta", {"http-equiv": "Content-Security-Policy", "content": csp}),
        el("meta", {"name": "viewport", "content": "width=device-width, initial-scale=1"}),
        el("meta", {"name": "color-scheme", "content": "light dark"}),
        el("meta", {"name": "referrer", "content": "no-referrer"}),
        el("meta", {"name": "description", "content": site["description"]}),
        el("title", None, "%s: %s" % (site["title"], site["subtitle"])),
        el("link", {"rel": "icon", "href": FAVICON}),
        cat(Markup("<style>"), Markup(css), Markup("</style>")),
    ]
    tail = [
        cat(Markup('<script type="application/json" id="chart-data">'),
            safe_json(tooltip_data(boards, content)), Markup("</script>")),
        cat(Markup("<script>"), Markup(js), Markup("</script>")),
    ]
    page = "\n".join([
        "<!doctype html>",
        el("html", {"lang": site["lang"]}, "")[:-len("</html>")],
        "<head>", *head, "</head>",
        "<body>", *body, *tail, "</body>",
        "</html>", "",
    ])
    check_page(page)
    return page


# ---------------------------------------------------------------------------
# Output checks
# ---------------------------------------------------------------------------

class _PageChecker(HTMLParser):
    """Checks that tags are balanced and that ids are unique."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.stack: list[str] = []
        self.ids: set[str] = set()
        self.problems: list[str] = []

    def _attrs(self, attrs):
        for name, value in attrs:
            if name == "id":
                if value in self.ids:
                    self.problems.append("duplicate id %s" % short(value))
                self.ids.add(value)

    def handle_starttag(self, tag, attrs):
        self._attrs(attrs)
        if tag not in VOID_TAGS:
            self.stack.append(tag)

    def handle_startendtag(self, tag, attrs):
        self._attrs(attrs)

    def handle_endtag(self, tag):
        line = self.getpos()[0]
        if tag in VOID_TAGS:
            self.problems.append("line %d: </%s> closes a void element" % (line, tag))
        elif not self.stack or self.stack[-1] != tag:
            self.problems.append("line %d: </%s> does not match <%s>"
                                 % (line, tag, self.stack[-1] if self.stack else "nothing"))
            if tag in self.stack:
                while self.stack.pop() != tag:
                    pass
        else:
            self.stack.pop()


def check_page(page: str) -> None:
    """Fail loudly if the generated page is not well formed."""
    checker = _PageChecker()
    checker.feed(page)
    checker.close()
    problems = checker.problems + ["<%s> is never closed" % t for t in checker.stack]
    if problems:
        raise BuildError("the generated page is not well formed (check the [html] fragments "
                         "in content.toml): " + "; ".join(problems[:8]))


# ---------------------------------------------------------------------------
# Command line
# ---------------------------------------------------------------------------

def build(records_dir: Path, out_dir: Path | None, content_path: Path,
          chart_mode: str | None = None, notice: str | None = None,
          strict: bool = False) -> Diagnostics:
    """Validate the records and render the site; write it unless out_dir is None."""
    diag = Diagnostics(strict)
    content = load_content(content_path)
    boards = load_records(records_dir, content["site"], diag)
    try:
        css = (content_path.parent / "style.css").read_text(encoding="utf-8")
        js = (content_path.parent / "site.js").read_text(encoding="utf-8")
    except (OSError, UnicodeDecodeError) as err:
        raise BuildError(str(err)) from None
    # a notice given on the command line wins; otherwise the optional [site] notice of content.toml
    if notice is None:
        notice = content["site"].get("notice") or None
    page = build_page(boards, content, chart_mode or content["chart"]["x"], notice, css, js)
    payload = {"schema": SCHEMA_VERSION, "repository": content["site"]["repo_url"],
               "boards": {board: [r.as_json() for r in recs] for board, recs in boards.items()}}
    records_json = json.dumps(payload, ensure_ascii=True, sort_keys=True, indent=1) + "\n"
    if out_dir is not None:
        out_dir.mkdir(parents=True, exist_ok=True)
        (out_dir / "index.html").write_bytes(page.encode("utf-8"))
        (out_dir / "records.json").write_bytes(records_json.encode("utf-8"))
    return diag


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="Build the FLTspeedrun site.")
    parser.add_argument("--records", type=Path, default=REPO_DIR / "records",
                        help="directory holding main/ and axioms/, each with NNNN.json "
                             "records (default: records/)")
    parser.add_argument("--out", type=Path, default=REPO_DIR / "_site",
                        help="output directory (default: _site/)")
    parser.add_argument("--content", type=Path, default=SITE_DIR / "content.toml",
                        help="content file; style.css and site.js are read from beside it")
    parser.add_argument("--chart-x", choices=CHART_MODES, default=None,
                        help="override chart.x from the content file")
    parser.add_argument("--notice", default=None,
                        help="plain text shown in a banner at the top of the page")
    parser.add_argument("--strict", action="store_true",
                        help="treat warnings (sanitized text, rejected links) as errors")
    parser.add_argument("--check", action="store_true",
                        help="validate and render, but write nothing")
    args = parser.parse_args(argv)
    try:
        diag = build(args.records, None if args.check else args.out, args.content,
                     args.chart_x, args.notice, args.strict)
    except BuildError as err:
        print("error: %s" % err, file=sys.stderr)
        return 1
    for warning in diag.warnings:
        print("warning: %s" % warning, file=sys.stderr)
    if not args.check:
        print("wrote %s" % (args.out / "index.html"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
