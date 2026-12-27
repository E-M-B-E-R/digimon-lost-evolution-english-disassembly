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


def extract(d):
    """Strings of one MSG pack given its bytes: [(file offset, text)]."""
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


def rows(d):
    return ["%08X\t%s" % (off, t.replace("\\", "\\\\").replace("\n", "\\n")) for off, t in extract(d)]


def edited(rom, text_dir):
    """[(path, line numbers)] of text/*.tsv files that differ from the strings of the original ROM."""
    out = []
    for p in sorted(glob.glob(os.path.join(text_dir, "*.tsv"))):
        rel = "MSG/%s.PAK" % os.path.splitext(os.path.basename(p))[0]
        if rel not in rom.paths:
            continue
        want, have = rows(bytes(rom.file(rel))), open(p).read().splitlines()
        if want != have:
            bad = [n for n, (a, b) in enumerate(zip(have, want), 1) if a != b]
            out.append((p, bad or [min(len(have), len(want)) + 1]))
    return out


def main(ex, out):
    os.makedirs(out, exist_ok=True)
    for p in sorted(glob.glob(os.path.join(ex, "data", "MSG", "*.PAK"))):
        lines = rows(open(p, "rb").read())
        name = os.path.splitext(os.path.basename(p))[0]
        with open(os.path.join(out, name + ".tsv"), "w") as fh:
            fh.writelines(ln + "\n" for ln in lines)
        print(name, len(lines), "strings")


if __name__ == "__main__":
    main(*sys.argv[1:3])
