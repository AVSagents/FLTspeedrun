#!/usr/bin/env python3
"""Run one command under a time limit and a memory limit, with resource accounting,
by default inside a bubblewrap sandbox.

  sandbox.py [options] -- COMMAND [ARG...]
  sandbox.py --self-test

The sandbox (bwrap) gives the command:
  * new user, PID, network, IPC, UTS and cgroup namespaces: no network at all;
  * an empty read-only root with only /usr/bin, /usr/lib, /usr/lib64 of the host
    (read-only), a fresh /proc and a minimal /dev;
  * the directories named by --ro (read-only) and --rw (writable), and nothing else:
    no home directory, no /etc, no /run, no /var, no other part of the host;
  * an empty environment except for the variables given with --setenv.

Limits (also available with --no-sandbox, used for commands that are trusted or that
build their own sandbox):
  --seconds N      wall-clock limit; the whole process tree is killed when it is reached
  --memory-mb N    limit on the anonymous memory (RssAnon + RssShmem) summed over the
                   process tree, sampled once a second; the tree is killed above it
  --file-mb N      largest file the command may write (RLIMIT_FSIZE)

--report FILE receives a JSON object: status (ok, exit, signal, timeout, memory,
launch-error), exit_code, signal, wall_seconds, cpu_seconds, peak_memory_mb (the
quantity limited by --memory-mb), peak_rss_mb (sum of resident sets, counts shared
pages once per process), max_process_rss_mb.

Exit status: 0 if the command exited 0; 124 on timeout; 125 on the memory limit;
126 if the command could not be started; 128+N if it died from signal N; otherwise
the command's own exit status.  The report file is authoritative.

Standard library only.  Nothing here is security-critical for the VERDICT: the judge
decides from the export alone.  The sandbox protects the machine that builds.
"""
import argparse, json, os, resource, shutil, signal, subprocess, sys, time

SAMPLE_SECONDS = 1.0
CLK_TCK = os.sysconf("SC_CLK_TCK")


def bwrap_argv(args):
    """The bwrap command line.  Every mount is listed here; there are no others."""
    a = [args.bwrap, "--unshare-all", "--die-with-parent", "--new-session",
         "--hostname", "sandbox", "--clearenv"]
    for name, value in args.setenv:
        a += ["--setenv", name, value]
    for d in ("/usr/bin", "/usr/lib", "/usr/lib64"):
        if os.path.isdir(d):
            a += ["--ro-bind", d, d]
    for d in ("/bin", "/lib", "/lib64"):          # merged-/usr systems: symbolic links
        if os.path.islink(d):
            a += ["--symlink", os.readlink(d), d]
        elif os.path.isdir(d):
            a += ["--ro-bind", d, d]
    a += ["--proc", "/proc", "--dev", "/dev"]
    for mode, src, dest in args.binds:            # in the order given: a later mount may sit inside an earlier one
        a += ["--ro-bind" if mode == "ro" else "--bind", os.path.realpath(src), dest]
    # The root and /dev are tmpfs: make them read-only so they cannot be filled (RAM).
    a += ["--remount-ro", "/dev", "--remount-ro", "/"]
    if args.chdir:
        a += ["--chdir", args.chdir]
    return a + ["--"] + args.command


def read(path):
    try:
        with open(path, "rb") as f:
            return f.read().decode("utf-8", "replace")
    except OSError:
        return None


def scan_tree(root_pid):
    """Every live descendant of root_pid (and root_pid itself), from one pass over /proc.
    Returns {pid: (starttime, cpu_ticks)}."""
    info = {}; children = {}
    for name in os.listdir("/proc"):
        if not name.isdigit():
            continue
        st = read("/proc/%s/stat" % name)
        if not st:
            continue
        try:
            rest = st[st.rindex(")") + 2:].split()      # the command name may contain anything
            ppid = int(rest[1]); ticks = int(rest[11]) + int(rest[12]); start = int(rest[19])
        except (ValueError, IndexError):
            continue
        pid = int(name)
        info[pid] = (start, ticks)
        children.setdefault(ppid, []).append(pid)
    tree = {}; todo = [root_pid]
    while todo:
        p = todo.pop()
        if p in info and p not in tree:
            tree[p] = info[p]
            todo.extend(children.get(p, ()))
    return tree


def memory_kb(pid):
    """(resident, anonymous + shared-memory, high-water mark) of one process, in kB."""
    rss = anon = hwm = 0
    text = read("/proc/%d/status" % pid) or ""
    for line in text.splitlines():
        k, _, v = line.partition(":")
        if k == "VmRSS":
            rss = int(v.split()[0])
        elif k in ("RssAnon", "RssShmem"):
            anon += int(v.split()[0])
        elif k == "VmHWM":
            hwm = int(v.split()[0])
    return rss, anon, hwm


def kill_tree(proc):
    """Kill the command's process group, then every descendant still alive, by PID."""
    for _ in range(3):
        tree = scan_tree(proc.pid)
        try:
            os.killpg(proc.pid, signal.SIGKILL)
        except OSError:
            pass
        for pid in tree:
            try:
                os.kill(pid, signal.SIGKILL)
            except OSError:
                pass
        try:
            proc.wait(timeout=2)
            return
        except subprocess.TimeoutExpired:
            continue


def run(args):
    report = {"command": args.command, "sandbox": not args.no_sandbox,
              "limits": {"seconds": args.seconds, "memory_mb": args.memory_mb, "file_mb": args.file_mb},
              "status": "launch-error", "exit_code": None, "signal": None, "wall_seconds": 0.0,
              "cpu_seconds": 0.0, "peak_memory_mb": 0, "peak_rss_mb": 0, "max_process_rss_mb": 0}
    env = dict(args.setenv)
    argv = args.command if args.no_sandbox else bwrap_argv(args)

    def limits():
        resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
        if args.stack_unlimited:
            hard = resource.getrlimit(resource.RLIMIT_STACK)[1]
            resource.setrlimit(resource.RLIMIT_STACK, (hard, hard))
        if args.file_mb:
            n = args.file_mb << 20
            resource.setrlimit(resource.RLIMIT_FSIZE, (n, n))

    out = open(args.stdout, "wb") if args.stdout else None
    if args.stderr and args.stderr == args.stdout:
        err = subprocess.STDOUT
    else:
        err = open(args.stderr, "wb") if args.stderr else None
    t0 = time.monotonic()
    try:
        proc = subprocess.Popen(argv, stdin=subprocess.DEVNULL, stdout=out, stderr=err, env=env,
                                cwd=(args.chdir if args.no_sandbox and args.chdir else None),
                                start_new_session=True, preexec_fn=limits)
    except OSError as e:
        report["error"] = "cannot start %s: %s" % (argv[0], e)
        return report, 126
    cpu = {}; peak_anon = peak_rss = max_hwm = 0; verdict = None
    while True:
        try:
            proc.wait(timeout=SAMPLE_SECONDS)
            break
        except subprocess.TimeoutExpired:
            pass
        tree = scan_tree(proc.pid)
        rss_sum = anon_sum = 0
        for pid, (start, ticks) in tree.items():
            cpu[(pid, start)] = ticks
            rss, anon, hwm = memory_kb(pid)
            rss_sum += rss; anon_sum += anon; max_hwm = max(max_hwm, hwm, rss)
        peak_anon = max(peak_anon, anon_sum); peak_rss = max(peak_rss, rss_sum)
        if args.memory_mb and anon_sum > args.memory_mb * 1024:
            verdict = "memory"
        elif args.seconds and time.monotonic() - t0 > args.seconds:
            verdict = "timeout"
        if verdict:
            kill_tree(proc)
            break
    wall = time.monotonic() - t0
    rc = proc.returncode
    ru = resource.getrusage(resource.RUSAGE_CHILDREN)
    report.update(wall_seconds=round(wall, 2),
                  cpu_seconds=round(max(sum(cpu.values()) / CLK_TCK, ru.ru_utime + ru.ru_stime), 2),
                  peak_memory_mb=peak_anon // 1024, peak_rss_mb=peak_rss // 1024,
                  max_process_rss_mb=max(max_hwm, ru.ru_maxrss) // 1024)
    if verdict == "timeout":
        report["status"] = "timeout"; return report, 124
    if verdict == "memory":
        report["status"] = "memory"; return report, 125
    if rc is not None and rc < 0:
        report.update(status="signal", signal=-rc); return report, 128 - rc
    report.update(status="ok" if rc == 0 else "exit", exit_code=rc)
    return report, rc


def self_test(bwrap):
    """Can this machine build the sandbox, and is the network really gone inside it?"""
    if not shutil.which(bwrap):
        print("sandbox self-test: %s not found (install bubblewrap)" % bwrap); return 1
    ns = argparse.Namespace(bwrap=bwrap, setenv=[("PATH", "/usr/bin")], binds=[], chdir="/",
                            command=["/usr/bin/sh", "-c",
                                     "test ! -e /etc/passwd && test ! -e /home && ! touch /x 2>/dev/null"
                                     " && ! touch /dev/x 2>/dev/null && test \"$(ls /sys/class/net 2>/dev/null | wc -l)\" -le 1"])
    try:
        p = subprocess.run(bwrap_argv(ns), env={}, stdin=subprocess.DEVNULL, capture_output=True, timeout=60)
    except (OSError, subprocess.TimeoutExpired) as e:
        print("sandbox self-test: cannot run bwrap: %s" % e); return 1
    if p.returncode != 0:
        print("sandbox self-test FAILED (exit %d): %s" % (p.returncode, p.stderr.decode("utf-8", "replace").strip()))
        print("On Ubuntu 24.04 and GitHub-hosted runners, unprivileged user namespaces need:\n"
              "  sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0")
        return 1
    print("sandbox self-test: ok")
    return 0


def run_command(command, sandbox=True, binds=(), env=(), chdir=None, seconds=0, memory_mb=0, file_mb=0,
                stack_unlimited=False, stdout=None, stderr=None, bwrap="bwrap", report=None):
    """The same as the command line, for the judge's own Python scripts.  binds is a list of
    (mode, source, destination) with mode "ro" or "rw"; env a list of (name, value).
    Returns the report dictionary (and writes it to the file named by report)."""
    ns = argparse.Namespace(command=list(command), no_sandbox=not sandbox, binds=list(binds), setenv=list(env),
                            chdir=chdir, seconds=seconds, memory_mb=memory_mb, file_mb=file_mb,
                            stack_unlimited=stack_unlimited, stdout=stdout, stderr=stderr, bwrap=bwrap)
    rep, _ = run(ns)
    if report:
        with open(report, "w", encoding="utf-8") as f:
            json.dump(rep, f, indent=1); f.write("\n")
    return rep


class _Bind(argparse.Action):
    """--ro and --rw share one list, so that the order of the mounts is the order given."""

    def __call__(self, parser, namespace, values, option_string=None):
        namespace.binds.append((option_string[2:], values[0], values[1]))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--self-test", action="store_true")
    ap.add_argument("--no-sandbox", action="store_true")
    ap.add_argument("--bwrap", default="bwrap")
    ap.add_argument("--ro", nargs=2, action=_Bind, dest="binds", default=[], metavar=("SRC", "DEST"))
    ap.add_argument("--rw", nargs=2, action=_Bind, dest="binds", metavar=("SRC", "DEST"))
    ap.add_argument("--setenv", nargs=2, action="append", default=[], metavar=("NAME", "VALUE"))
    ap.add_argument("--chdir")
    ap.add_argument("--seconds", type=float, default=0)
    ap.add_argument("--memory-mb", type=int, default=0)
    ap.add_argument("--file-mb", type=int, default=0)
    ap.add_argument("--stack-unlimited", action="store_true")
    ap.add_argument("--stdout"); ap.add_argument("--stderr"); ap.add_argument("--report")
    ap.add_argument("command", nargs="*")
    args = ap.parse_args()
    if args.self_test:
        return self_test(args.bwrap)
    if not args.command:
        ap.error("no command")
    report, code = run(args)
    if args.report:
        with open(args.report, "w", encoding="utf-8") as f:
            json.dump(report, f, indent=1); f.write("\n")
    if report["status"] not in ("ok", "exit"):
        sys.stderr.write("sandbox.py: %s: %s\n" % (args.command[0], report.get("error") or report["status"]))
    return code


if __name__ == "__main__":
    sys.exit(main())
