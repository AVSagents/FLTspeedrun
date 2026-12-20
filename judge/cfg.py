#!/usr/bin/env python3
"""Read one value from judge/config.json, for the shell scripts.

  cfg.py KEY.SUBKEY...      print the value (a list is printed one item per line)
  cfg.py --sha256           print the SHA-256 of config.json itself

Lists of objects can be indexed by number (build.packages.0.rev) or mapped with a
field name after '*' (build.packages.*.name prints every name).
"""
import hashlib, json, os, sys

CONFIG = os.path.join(os.path.dirname(os.path.abspath(__file__)), "config.json")


def load(path=CONFIG):
    with open(path, "rb") as f:
        raw = f.read()
    return json.loads(raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()


def lookup(cfg, key):
    values = [cfg]
    for part in key.split("."):
        nxt = []
        for v in values:
            if part == "*" and isinstance(v, list):
                nxt.extend(v)
            elif isinstance(v, list):
                nxt.append(v[int(part)])
            else:
                nxt.append(v[part])
        values = nxt
    return values


def main(argv):
    path = CONFIG
    if len(argv) >= 2 and argv[0] == "--config":
        path, argv = argv[1], argv[2:]
    cfg, digest = load(path)
    if argv == ["--sha256"]:
        print(digest)
        return 0
    if len(argv) != 1:
        sys.stderr.write(__doc__)
        return 2
    try:
        values = lookup(cfg, argv[0])
    except (KeyError, IndexError, ValueError, TypeError):
        sys.stderr.write("cfg.py: no such key: %s\n" % argv[0])
        return 1
    for v in values:
        for item in (v if isinstance(v, list) else [v]):
            if isinstance(item, (dict, list)):
                print(json.dumps(item, sort_keys=True))
            elif isinstance(item, bool):
                print("true" if item else "false")
            else:
                print(item)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
