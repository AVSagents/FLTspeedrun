"""Plain-text hygiene for contestant-supplied strings (submitter, models, summary).

clean_text must stay identical to clean_text in site/build.py: check_source.py accepts a
string only if cleaning leaves it unchanged, so that what the leaderboard shows is exactly
what was submitted.  judge/tests/test_make_record.py compares the two implementations.
"""
import unicodedata

MAX_COMBINING_RUN = 3
ELLIPSIS = chr(0x2026)
JOINERS = chr(0x200C) + chr(0x200D)


def clean_text(raw, limit):
    """Remove control, format, surrogate and private-use characters, collapse whitespace,
    bound runs of combining marks, and clamp to limit code points."""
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


def md_safe(value, limit=200):
    """Render an untrusted string for a Markdown comment: only characters from a small
    allowlist survive, everything else (markup, @mentions, #references, HTML, control and
    non-ASCII characters) becomes '?'.  The result is safe inside or outside a code span."""
    text = str(value)
    out = []
    for ch in text[:limit]:
        out.append(ch if (ch.isascii() and (ch.isalnum() or ch in " _.,:;()'/=+-")) else "?")
    if len(text) > limit:
        out.append("...")
    return "".join(out)
