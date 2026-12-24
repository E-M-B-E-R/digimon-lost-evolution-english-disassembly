#!/usr/bin/env python3
"""Unpack the game's "2.01" PAK archives.

Layout:
    u32 entry_count, "2.01", 8 bytes padding
    entry_count x { u32 offset, u32 size, u32 stored_size, u32 flags }
Flag 0x80000000 means the entry is stored raw (size == stored_size).
Otherwise the entry is: u32 (stored_size - 4) followed by an Okumura LZSS
stream (4096-byte zero-filled ring, start position 0xFEE, LSB-first flag
bytes, bit=1 literal, 2-byte refs = pos_lo, (pos_hi<<4)|(len-3)).

Usage:
    pak.py list <file.PAK>
    pak.py extract <file.PAK> <outdir>
    pak.py extract-all <data_dir> <outdir>   (every PAK + BPLAYER.BIN)
"""
import os
import struct
import sys

RAW = 0x80000000


def lzss_decode(src, out_size):
    ring = bytearray(4096)
    r = 4096 - 18
    out = bytearray()
    i = 0
    n = len(src)
    flags = 0
    while len(out) < out_size and i < n:
        flags >>= 1
        if not flags & 0x100:
            flags = src[i] | 0xFF00
            i += 1
            if i >= n:
                break
        if flags & 1:
            c = src[i]
            i += 1
            out.append(c)
            ring[r] = c
            r = (r + 1) & 4095
        else:
            if i + 1 >= n:
                break
            lo, hi = src[i], src[i + 1]
            i += 2
            pos = lo | ((hi & 0xF0) << 4)
            for k in range((hi & 0x0F) + 3):
                c = ring[(pos + k) & 4095]
                out.append(c)
                ring[r] = c
                r = (r + 1) & 4095
    return bytes(out[:out_size])


def entries(d):
    n, ver = struct.unpack_from("<I4s", d, 0)
    if ver != b"2.01":
        raise ValueError("not a 2.01 PAK")
    return [struct.unpack_from("<IIII", d, 0x10 + i * 16) for i in range(n)]


def read_entry(d, ent):
    off, size, stored, flags = ent
    raw = d[off:off + stored]
    if flags & RAW:
        return raw
    return lzss_decode(raw[4:], size)


def sniff(b):
    for magic, ext in ((b"RLCN", "ncl"), (b"RGCN", "ncg"), (b"RCSN", "nsc"),
                       (b"RECN", "nce"), (b"RNAN", "nan"), (b"RTFN", "nft"),
                       (b"RBCN", "ncb"), (b"MAPI", "mapi")):
        if b[:4] == magic:
            return ext
    return "bin"


def extract(path, outdir):
    d = open(path, "rb").read()
    os.makedirs(outdir, exist_ok=True)
    ents = entries(d)
    bad = 0
    for i, ent in enumerate(ents):
        data = read_entry(d, ent)
        if len(data) != ent[1]:
            bad += 1
        with open(os.path.join(outdir, "%04d.%s" % (i, sniff(data))), "wb") as fh:
            fh.write(data)
    return len(ents), bad


def main(argv):
    cmd = argv[1]
    if cmd == "list":
        d = open(argv[2], "rb").read()
        for i, e in enumerate(entries(d)):
            print("%4d off=%08X size=%8d stored=%8d flags=%08X" % ((i,) + e))
    elif cmd == "extract":
        print(extract(argv[2], argv[3]))
    elif cmd == "extract-all":
        for f in sorted(os.listdir(argv[2])):
            p = os.path.join(argv[2], f)
            if f.upper().endswith(".PAK") or f == "BPLAYER.BIN":
                n, bad = extract(p, os.path.join(argv[3], os.path.splitext(f)[0]))
                print("%-22s %5d entries, %d size mismatches" % (f, n, bad))


if __name__ == "__main__":
    main(sys.argv)
