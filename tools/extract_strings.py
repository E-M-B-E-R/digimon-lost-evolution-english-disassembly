#!/usr/bin/env python3
"""Extract the game's text from the MSG packs into text/<pack>.tsv.

Strings are NUL-terminated ASCII (English patch), 4-byte aligned, and may
contain '\\n' line breaks and '^X' control codes. Each row is:
    file_offset <TAB> escaped_text

Usage: extract_strings.py <extracted_dir> <out_dir>
"""
import glob
import os
import re
import sys

STR = re.compile(rb"[\x20-\x7e\n]{3,}\x00")


def extract(path):
    d = open(path, "rb").read()
    out = []
    for m in STR.finditer(d):
        s = m.start()
        # pointer tables sit in front of the text; only keep 4-byte aligned starts
        # and strings that are not just table bytes
        if s % 4:
            # a string can start unaligned only if preceded by a longer printable run
            continue
        text = m.group()[:-1].decode("ascii")
        if re.fullmatch(r"[^A-Za-z]*", text) and "^" not in text:
            continue
        out.append((s, text))
    return out


def main(ex, out):
    os.makedirs(out, exist_ok=True)
    for p in sorted(glob.glob(os.path.join(ex, "data", "MSG", "*.PAK"))):
        rows = extract(p)
        name = os.path.splitext(os.path.basename(p))[0]
        with open(os.path.join(out, name + ".tsv"), "w") as fh:
            for off, t in rows:
                fh.write("%08X\t%s\n" % (off, t.replace("\\", "\\\\").replace("\n", "\\n")))
        print(name, len(rows), "strings")


if __name__ == "__main__":
    main(*sys.argv[1:3])
