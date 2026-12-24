#!/usr/bin/env python3
"""Write decompressed, flat binaries for importing into Ghidra as raw ARM images.

Usage: export_ghidra.py <extracted_dir> <out_dir>
Output names contain the load address: arm9_02000000.bin, overlay9_0000_0223BC00.bin ...
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from disasm import blz_decompress  # noqa: E402


def main(ex, out):
    os.makedirs(out, exist_ok=True)
    hdr = open(os.path.join(ex, "header.bin"), "rb").read()
    a9ram, a9size = struct.unpack_from("<I", hdr, 0x28)[0], struct.unpack_from("<I", hdr, 0x2C)[0]
    a7ram = struct.unpack_from("<I", hdr, 0x38)[0]
    arm9 = blz_decompress(open(os.path.join(ex, "arm9.bin"), "rb").read()[:a9size])
    jobs = [("arm9_%08X.bin" % a9ram, arm9),
            ("arm7_%08X.bin" % a7ram, open(os.path.join(ex, "arm7.bin"), "rb").read())]
    y9 = open(os.path.join(ex, "y9.bin"), "rb").read()
    for n in range(len(y9) // 32):
        oid, ram, *_, comp = struct.unpack_from("<8I", y9, n * 32)
        d = open(os.path.join(ex, "overlays", "overlay9_%04d.bin" % oid), "rb").read()
        jobs.append(("overlay9_%04d_%08X.bin" % (oid, ram), blz_decompress(d) if comp >> 24 else d))
    for name, data in jobs:
        open(os.path.join(out, name), "wb").write(data)
        print(name, len(data))


if __name__ == "__main__":
    main(*sys.argv[1:3])
