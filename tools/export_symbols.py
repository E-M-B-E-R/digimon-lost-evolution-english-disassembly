#!/usr/bin/env python3
"""Export user-assigned function names from a running Ghidra (GhidraMCP plugin)
into symbols/<module>.sym ("<hex address> <name>" per line).

Usage: tools/export_symbols.py [module]   (default: arm9)

Merges with the existing file so names are never lost if a Ghidra session
only knows part of the program. Auto names (FUN_/thunk_FUN_) are skipped.
"""
import json
import os
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = "http://127.0.0.1:8080"


def fetch_all():
    off, out = 0, []
    while True:
        with urllib.request.urlopen(f"{BASE}/functions?offset={off}&limit=500") as r:
            d = json.load(r)["data"]
        out += d["items"]
        if not d["has_more"]:
            return out
        off += len(d["items"])


def load(path):
    syms = {}
    if os.path.exists(path):
        for line in open(path):
            line = line.split("#")[0].strip()
            if line:
                a, n = line.split()[:2]
                syms[int(a, 16)] = n
    return syms


def main():
    mod = sys.argv[1] if len(sys.argv) > 1 else "arm9"
    path = os.path.join(ROOT, "symbols", mod + ".sym")
    syms = load(path)
    for f in fetch_all():
        n = f["name"]
        if n.startswith(("FUN_", "thunk_FUN_", "LAB_")) or "<EXTERNAL>" in n or n.startswith("thunk_EXT"):
            continue
        syms[int(f["address"], 16)] = n
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as fh:
        for a in sorted(syms):
            fh.write(f"{a:08x} {syms[a]}\n")
    print(f"{len(syms)} symbols -> {path}")


if __name__ == "__main__":
    main()
