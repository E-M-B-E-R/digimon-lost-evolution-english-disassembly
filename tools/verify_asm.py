#!/usr/bin/env python3
"""Check that asm/*.s listings are lossless: rebuild each binary from the
listing and compare it with the decompressed original.

Usage: verify_asm.py <extracted_dir> <asm_dir>
"""
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(__file__))
from disasm import blz_decompress  # noqa: E402

LINE = re.compile(r"^\s+(\S+)\s+(.*?)\s*@ ([0-9A-F]{8})(?: ([0-9a-f]+))?$")


def rebuild(path):
    base = None
    out = bytearray()
    for line in open(path):
        if line.startswith("@ "):
            base = int(re.search(r"base=0x([0-9A-F]+)", line).group(1), 16)
            continue
        m = LINE.match(line.rstrip("\n"))
        if not m:
            continue
        mn, op, addr, raw = m.groups()
        assert int(addr, 16) - base == len(out), (path, addr)
        if mn == ".word":
            out += struct.pack("<I", int(op, 16))
        elif mn == ".hword":
            out += struct.pack("<H", int(op, 16))
        elif mn == ".byte":
            out.append(int(op, 16))
        else:
            out += bytes.fromhex(raw)
    return bytes(out)


def main(ex, asm):
    hdr = open(os.path.join(ex, "header.bin"), "rb").read()
    arm9 = open(os.path.join(ex, "arm9.bin"), "rb").read()[: struct.unpack_from("<I", hdr, 0x2C)[0]]
    ref = {"arm9": blz_decompress(arm9), "arm7": open(os.path.join(ex, "arm7.bin"), "rb").read()}
    y9 = open(os.path.join(ex, "y9.bin"), "rb").read()
    for n in range(len(y9) // 32):
        oid, *_, comp = struct.unpack_from("<8I", y9, n * 32)
        d = open(os.path.join(ex, "overlays", "overlay9_%04d.bin" % oid), "rb").read()
        ref["overlay9_%04d" % oid] = blz_decompress(d) if comp >> 24 else d
    ok = True
    for name, data in ref.items():
        good = rebuild(os.path.join(asm, name + ".s")) == data
        ok &= good
        print("%-16s %s" % (name, "OK" if good else "MISMATCH"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main(*sys.argv[1:3])
