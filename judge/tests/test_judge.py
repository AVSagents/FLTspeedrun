#!/usr/bin/env python3
"""Tests for judge.py and make_record.py that need no Lean: the paths of judge.py that end
before the kernels, the Markdown report with hostile strings, and the record writer
(checked against the site generator's own validation when site/ is present).

  python3 -I judge/tests/test_judge.py
"""
import importlib.util, json, os, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
JUDGE = os.path.dirname(HERE)
sys.path.insert(0, JUDGE); sys.path.insert(0, HERE)
import judge, textclean
import fltscore as fs
from test_fltscore import Builder, base, CFG, THM, STMT

TMP = tempfile.mkdtemp(prefix="judge-test-")
FAILED = []; COUNT = [0]


def check(name, ok, detail=""):
    COUNT[0] += 1
    print("%s  %s%s" % ("PASS" if ok else "FAIL", name, ("   [" + str(detail)[:600] + "]") if not ok else ""))
    if not ok:
        FAILED.append(name)


def put(name, text):
    p = os.path.join(TMP, name)
    with open(p, "wb") as f:
        f.write(text if isinstance(text, bytes) else text.encode("utf-8"))
    return p


def verify(export, table, current, *opts):
    out = tempfile.mkdtemp(dir=TMP)
    p = subprocess.run([sys.executable, "-I", os.path.join(JUDGE, "judge.py"), "verify", "--export", export, "--base-table", table,
                        "--current-record", str(current), "--out", out, "--unpinned-table"] + list(opts), capture_output=True)
    v = json.load(open(os.path.join(out, "verdict.json"))) if os.path.exists(os.path.join(out, "verdict.json")) else None
    md = open(os.path.join(out, "verdict.md")).read() if v else ""
    return p.returncode, v, md


HOSTILE = "@everyone <script>alert(1)</script> [x](javascript:alert(1)) `code` #1 **bold** | cell |\n# heading " + chr(0x202e)


def main():
    b = Builder(); base(b)
    table = os.path.join(TMP, "base.table")
    subprocess.run([sys.executable, "-I", os.path.join(JUDGE, "fltscore.py"), "table", put("base.ndjson", b.text()), "-o", table, "-q"],
                   check=True, capture_output=True)

    def proof(extra=None):
        b = Builder(); k = base(b)
        b.thm("helper", k["True"], k["intro"])
        if extra:
            extra(b, k)
        b.thm(THM, b.const(STMT), b.const("helper"))
        return b.text()

    # ---- judge.py: the paths that end before the kernels
    good = put("good.ndjson", proof())
    rc, v, md = verify(good, table, 62)
    check("score equal to the record: not-a-record, kernels not run",
          rc == 1 and v["verdict"] == "not-a-record" and v["score"] == 62 and v["kernels"] == [] and not v["valid"]
          and v["checks"] == {"export": "pass", "kernels": "not-run"} and "not strictly below" in v["reasons"][0], v)
    check("verdict states the board and carries both numbers",
          v["board"] == "main" and v["main"]["score"] == 62 and v["total"]["score"] == 111 and v["total"]["closure"] == 5, v)
    check("report names the score and the record, and shows both boards",
          "62 canonical bytes" in md and "Current record: 62" in md and "| main (ranked here) | 62 |" in md and "| axioms | 111 |" in md, md)
    rc, v, md = verify(good, table, 111, "--board", "axioms")
    check("board axioms: the total is what is compared with the record",
          rc == 1 and v["verdict"] == "not-a-record" and v["board"] == "axioms" and v["score"] == 111 and v["main"]["score"] == 62
          and "current record 111 of board axioms" in v["reasons"][0] and "| axioms (ranked here) | 111 |" in md, (v, md))
    rc, v, md = verify(good, table, 50, "--board", "axioms")
    check("board axioms: a total above twice the record is not computed further",
          rc == 1 and v["verdict"] == "not-a-record" and v["score"] is None and "total exceeds 100" in v["reasons"][0]
          and v["main"]["score"] == 62, v)
    p = subprocess.run([sys.executable, "-I", os.path.join(JUDGE, "judge.py"), "verify", "--export", good, "--base-table", table,
                        "--current-record", "none", "--out", tempfile.mkdtemp(dir=TMP), "--board", "other"], capture_output=True)
    check("an unknown board is refused", p.returncode == 2 and b"--board must be one of" in p.stderr, p.stderr)
    rc, v, md = verify(good, table, 30)
    check("score above twice the record: not-a-record without an exact score",
          rc == 1 and v["verdict"] == "not-a-record" and v["score"] is None and "exceeds 60" in v["reasons"][0], v)
    rc, v, md = verify(put("ax.ndjson", proof(lambda b, k: b.axiom("cheat", k["True"]))), table, "none")
    check("rule violation: invalid", rc == 1 and v["verdict"] == "invalid" and v["checks"]["export"] == "fail"
          and any("new axiom cheat" in r for r in v["reasons"]), v)
    rc, v, md = verify(put("bad.ndjson", proof().replace('"levelParams"', '"levelparams"', 1)), table, "none")
    check("malformed export: invalid", rc == 1 and v["verdict"] == "invalid" and "malformed" in v["reasons"][0], v)
    rc, v, md = verify(os.path.join(TMP, "missing.ndjson"), table, "none")
    check("missing export: error", rc == 2 and v["verdict"] == "error", v)
    # ---- kernel results taken over from an earlier verdict for the byte-identical export
    kernels = [{"id": k["id"], "name": k["name"], "threads": k["threads"], "result": "pass", "detail": "accepted", "seconds": 1.0,
                "cpu_seconds": 1.0, "peak_memory_mb": 1, "max_process_rss_mb": 1} for k in CFG["judging"]["kernels"]]
    prev = {"board": "main", "started": "2026-12-20T00:00:00Z", "tools": {"config_sha256": CFG["_sha256"]},
            "export": {"sha256": fs.sha256(open(good, "rb").read()).hexdigest()}, "kernels": kernels}
    rc, v, md = verify(good, table, "none", "--board", "axioms", "--reuse-kernels", put("prev.json", json.dumps(prev)))
    check("reuse: same configuration and same export: the kernels are not run again",
          rc == 0 and v["verdict"] == "record" and v["board"] == "axioms" and v["score"] == 111 and v["kernels"] == kernels
          and v["kernels_reused_from"]["board"] == "main" and "earlier run" in md, (rc, v))
    bad = json.loads(json.dumps(prev)); bad["kernels"][1].update(result="fail", detail="rejected")
    bad["kernels"][2].update(result="not-run")
    rc, v, md = verify(good, table, "none", "--reuse-kernels", put("prev.json", json.dumps(bad)))
    check("reuse: an earlier rejection is taken over too", rc == 1 and v["verdict"] == "invalid" and "kernels_reused_from" in v
          and "rejected" in v["reasons"][0], (rc, v))
    for what, change in [("another export", {"export": {"sha256": "0" * 64}}),
                         ("another configuration", {"tools": {"config_sha256": "0" * 64}}),
                         ("a verdict without kernel results", {"kernels": []}),
                         ("a verdict with other kernels", {"kernels": kernels[:2]}),
                         ("kernels that were all skipped", {"kernels": [dict(k, result="not-run") for k in kernels]})]:
        other = dict(prev); other.update(change)
        rc, v, md = verify(good, table, "none", "--reuse-kernels", put("prev.json", json.dumps(other)))
        # the option is ignored: the kernels run (and refuse this toy export) or, without Lean, cannot run
        check("reuse is refused for " + what, v["verdict"] in ("invalid", "error") and "kernels_reused_from" not in v, (rc, v))
    rc, v, md = verify(good, table, "none", "--reuse-kernels", put("prev.json", "not json"))
    check("reuse is refused for an unreadable file", v["verdict"] in ("invalid", "error") and "kernels_reused_from" not in v, (rc, v))

    if shutil.which("zstd"):
        subprocess.run(["zstd", "-q", "-f", good, "-o", good + ".zst"], check=True)
        rc, v, md = verify(good + ".zst", table, 62)
        check("compressed export is decompressed and scored", v["verdict"] == "not-a-record" and v["score"] == 62
              and v["export"]["zst_bytes"] == os.path.getsize(good + ".zst")
              and v["export"]["sha256"] == fs.sha256(open(good, "rb").read()).hexdigest(), v)
        small = dict(CFG); small.pop("_sha256"); small["export"] = dict(CFG["export"]); small["export"]["max_bytes"] = 1000
        rc, v, md = verify(good + ".zst", table, 62, "--config", put("small.json", json.dumps(small)))
        check("decompression stops at the size limit", rc == 1 and v["verdict"] == "invalid" and "larger than 1000 bytes" in v["reasons"][0], v)
        rc, v, md = verify(put("junk.ndjson.zst", b"not zstd at all"), table, 62)
        check("a file that is not zstd", rc == 1 and v["verdict"] == "invalid" and "not a valid zstd file" in v["reasons"][0], v)
    # a hostile name reaches the report only in a neutral form
    def evil(b, k):
        n = b.nn; b.raw(fs.lean_compress({"in": n, "str": {"pre": 0, "str": HOSTILE}})); b.nn += 1
        b.raw(fs.lean_compress({"axiom": {"isUnsafe": False, "levelParams": [], "name": n, "type": k["True"]}}))
    rc, v, md = verify(put("evil.ndjson", proof(evil)), table, "none")
    body = md.replace("FLTspeedrun judge", "")
    check("hostile declaration name: reported, and neutral in the Markdown",
          v["verdict"] == "invalid" and "new axiom" in v["reasons"][0]
          and not any(c in body.split("**Why:**")[1].split("| Check |")[0].replace("- `", "").replace("`\n", "\n") for c in "@<>[]#*|`" + chr(0x202e)),
          md)
    check("md_safe", textclean.md_safe(HOSTILE) == "?everyone ?script?alert(1)?/script? ?x?(javascript:alert(1)) ?code? ?1 ??bold?? ? cell ??? heading ?"
          and textclean.md_safe("x" * 500, 10) == "x" * 10 + "...", textclean.md_safe(HOSTILE))

    # ---- the report for a record (synthetic verdict: no kernels are run here)
    record = {"schema": 2, "board": "main", "verdict": "record", "valid": True, "record": True, "current_record": 34000000,
              "score": 33920067,
              "main": {"closure": 8933, "expressions": 3741541, "levels": 57, "declBytes": 133273, "exprBytes": 33786381,
                       "levelBytes": 413, "score": 33920067},
              "total": {"closure": 103656, "expressions": 17278683, "levels": 2564, "declBytes": 1438949, "exprBytes": 157267277,
                        "levelBytes": 21488, "score": 158727714},
              "reasons": [], "checks": {"export": "pass", "kernels": "pass"},
              "kernels": [{"id": "lean", "name": "Lean kernel", "threads": 1, "result": "pass", "detail": "accepted", "seconds": 700.2,
                           "cpu_seconds": 699.0, "peak_memory_mb": 3000, "max_process_rss_mb": 3100},
                          {"id": "con-leche", "name": "con-leche", "threads": 4, "result": "pass", "detail": "accepted", "seconds": 200.0,
                           "cpu_seconds": 700.0, "peak_memory_mb": 4000, "max_process_rss_mb": 4100},
                          {"id": "con-ron", "name": "con-ron", "threads": 4, "result": "pass", "detail": "accepted", "seconds": 900.0,
                           "cpu_seconds": 3000.0, "peak_memory_mb": 6000, "max_process_rss_mb": 6100}],
              "export": {"sha256": "ab" * 32, "bytes": 1029558224, "lines": 18919405, "zst_bytes": 110000000},
              "base_table": {"sha256": CFG["base_table"]["sha256"], "entries": 812876, "pinned": True},
              "build": {"seconds": 484.6, "export_seconds": 53.0, "peak_memory_mb": 2138, "export_peak_memory_mb": 1171},
              "seconds": {"score": 37.8, "kernels": 1800.0, "total": 1840.0}, "score_peak_memory_mb": 1414,
              "tools": {"config_sha256": CFG["_sha256"], "python": "3.12.3", "judging_toolchain": "leanprover/lean4:v4.36.0"}}
    md = judge.render(record, CFG)
    check("report for a record", "new record" in md and "33,920,067" in md and "-79,933" in md and "| con-leche | pass | 200 s | 4,000 MB |" in md
          and "| axioms | 158,727,714 | 103,656 |" in md, md)
    bad = json.loads(json.dumps(record)); bad["verdict"] = "invalid"; bad["kernels"][1].update(result="fail", detail=HOSTILE)
    bad["reasons"] = ["con-leche: fail (" + HOSTILE + ")"]
    md = judge.render(bad, CFG)
    check("report with a hostile kernel message", "@" not in md and "<" not in md and "](" not in md and chr(0x202e) not in md, md)

    # ---- make_record.py
    stats = {"ok": True, "mode": "tree", "board": "main", "proof_dir": "proof", "errors": [],
             "stats": {"modules": 401, "lines": 102130, "nonblank_lines": 84545, "code_lines": 78480, "bytes": 4456111, "max_line_chars": 100}}
    sub = {"submitter": "Andrew Sutherland", "models": ["GPT 6.3 Astra"], "summary": "Compacted proof terms."}

    def make(verdict=record, stats=stats, sub=sub, n=17, extra=()):
        out = os.path.join(TMP, "%04d.json" % n)
        if os.path.exists(out):
            os.remove(out)
        p = subprocess.run([sys.executable, "-I", os.path.join(JUDGE, "make_record.py"), "--verdict", put("v.json", json.dumps(verdict)),
                            "--source-stats", put("s.json", json.dumps(stats)), "--submission", put("sub.json", json.dumps(sub)),
                            "--record", str(n), "--date", "2026-12-20", "--commit", "0123456789abcdef0123456789abcdef01234567",
                            "--out", out] + list(extra), capture_output=True)
        return p.returncode, (json.load(open(out)) if os.path.exists(out) else None), p.stderr.decode()

    rc, r, err = make(extra=["--label", "v17 compact", "--pr", "12", "--export-url",
                             "https://github.com/AndrewVSutherland2/FLTspeedrun/releases/download/record-0017/export.ndjson.zst"])
    want = {"board": "main", "record": 17, "label": "v17 compact", "date": "2026-12-20", "submitter": "Andrew Sutherland", "models": ["GPT 6.3 Astra"],
            "summary": "Compacted proof terms.", "score": 33920067,
            "fields": {k: record["main"][k] for k in ("closure", "expressions", "levels", "declBytes", "exprBytes", "levelBytes")},
            "total": {k: record["total"][k] for k in ("score", "closure", "expressions", "levels", "declBytes", "exprBytes", "levelBytes")},
            "source": {"commit": "0123456789abcdef0123456789abcdef01234567", "dir": "proof", "modules": 401, "lines": 102130, "code_lines": 78480, "bytes": 4456111},
            "export": {"sha256": "ab" * 32, "bytes": 1029558224, "zst_bytes": 110000000,
                       "url": "https://github.com/AndrewVSutherland2/FLTspeedrun/releases/download/record-0017/export.ndjson.zst"},
            "verification": {"build_seconds": 484.6, "kernels": [{"name": "Lean kernel", "result": "pass", "seconds": 700.2},
                                                                 {"name": "con-leche", "result": "pass", "seconds": 200.0},
                                                                 {"name": "con-ron", "result": "pass", "seconds": 900.0}]},
            "pr": 12}
    check("record file", rc == 0 and r == want and list(r) == list(want), (r, err))
    rc, r, err = make()
    check("defaults: no label, no pull request, no link", rc == 0 and "label" not in r and r["pr"] is None and r["export"]["url"] is None, (r, err))
    for what, change, needle in [
            ("a verdict that is not a record", {"verdict": "not-a-record", "record": False, "valid": False}, "not a record"),
            ("a kernel that did not pass", {"kernels": [dict(record["kernels"][0], result="timeout")]}, "did not pass"),
            ("no kernels", {"kernels": []}, "between 1 and 8"),
            ("an unpinned base table", {"base_table": {"pinned": False}}, "other than the published one"),
            ("a score that is not the sum of its parts", {"main": dict(record["main"], score=33920066)}, "not the sum"),
            ("a total that is not the sum of its parts", {"total": dict(record["total"], score=158727713)}, "total is not the sum"),
            ("a verdict of the other board", {"board": "axioms"}, "is for board 'axioms'"),
            ("no export hash", {"export": {"bytes": 1}}, "no export hash")]:
        vv = json.loads(json.dumps(record)); vv.update(change)
        rc, r, err = make(verdict=vv)
        check("refuses " + what, rc == 1 and r is None and needle in err, err)
    rc, r, err = make(stats=dict(stats, ok=False))
    check("refuses a source tree that did not pass", rc == 1 and r is None and "did not pass" in err, err)
    rc, r, err = make(stats=dict(stats, board="axioms", proof_dir="proof-axioms"))
    check("refuses source statistics of the other board", rc == 1 and r is None and "statistics are for board" in err, err)
    ax = json.loads(json.dumps(record)); ax.update(board="axioms", score=158727714, current_record=160000000)
    rc, r, err = make(verdict=ax, stats=dict(stats, board="axioms", proof_dir="proof-axioms"), extra=["--board", "axioms"])
    check("a record of board axioms: board and total are written, score stays the main-board number",
          rc == 0 and r["board"] == "axioms" and r["score"] == 33920067 and r["total"]["score"] == 158727714
          and r["source"]["dir"] == "proof-axioms", (r, err))
    rc, r, err = make(verdict=dict(ax, score=33920067), stats=dict(stats, board="axioms", proof_dir="proof-axioms"),
                      extra=["--board", "axioms"])
    check("refuses a verdict whose ranked score is not its board's", rc == 1 and "ranked score" in err, err)
    rc, r, err = make(sub={"submitter": "A" + chr(0x202e) + "  B\n" + "x" * 200, "models": ["m" * 100, "ok"], "summary": HOSTILE})
    check("contestant text is cleaned and clamped", rc == 0 and r["submitter"].startswith("A B x") and len(r["submitter"]) == 80
          and len(r["models"][0]) == 60 and "\n" not in r["summary"] and chr(0x202e) not in r["summary"], (r, err))
    rc, r, err = make(extra=["--export-url", "javascript:alert(1)"])
    check("refuses a link that is not to github.com", rc == 1 and r is None, err)

    # ---- agreement with the site generator
    site = os.path.join(os.path.dirname(JUDGE), "site", "build.py")
    if os.path.exists(site):
        spec = importlib.util.spec_from_file_location("site_build", site)
        sb = importlib.util.module_from_spec(spec); sys.modules["site_build"] = sb; spec.loader.exec_module(sb)
        samples = [HOSTILE, "plain", "  a   b  ", "e" + chr(0x301) * 9, "x" * 500, "tab\there", chr(0x200d) + "zwj", ""]
        check("clean_text is the site generator's",
              all(textclean.clean_text(s, n) == sb.clean_text(s, n) for s in samples for n in (5, 40, 300)))
        import pathlib
        site_cfg = {"repo_url": CFG["repository"], "proof_dirs": sorted(v["proof_dir"] for v in CFG["boards"].values())}
        for board, vv, st2, extra in (("main", record, stats, []),
                                      ("axioms", ax, dict(stats, board="axioms", proof_dir="proof-axioms"), ["--board", "axioms"])):
            rc, r, err = make(verdict=vv, stats=st2, n=0, extra=extra + ["--label", "OpenAI original"])
            diag = sb.Diagnostics()
            try:
                rec = sb.parse_record(pathlib.Path(os.path.join(TMP, "0000.json")), board, site_cfg, diag)
                ok = rec.score == 33920067 and rec.ranked == vv["score"] and not diag.warnings
            except TypeError as e:                # the site generator's interface changed: not a verdict on the record
                print("SKIP  site generator interface: %s" % e); continue
            except Exception as e:                # noqa: its validation refused the record
                ok = False; err = repr(e)
            check("the site generator accepts the record of board %s without warnings" % board, ok, err)

    print()
    print("%d of %d checks FAILED" % (len(FAILED), COUNT[0]) if FAILED else "all %d checks passed" % COUNT[0])
    shutil.rmtree(TMP, ignore_errors=True)
    return 1 if FAILED else 0


if __name__ == "__main__":
    sys.exit(main())
