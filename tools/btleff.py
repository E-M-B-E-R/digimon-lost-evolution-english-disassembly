#!/usr/bin/env python3
"""Decoder for BTLEFF.BIN, the battle effect scripts (docs/battle_animation.md).

  btleff.py [extracted_dir] [script id ...]     print decoded scripts (all when no id is given)

File layout: 1300 u32 offsets, then scripts of 8-byte commands (s16 op, a, b, c).  The interpreter
is arm9 0x0208ED34; a negative op ends the script.  Effect playback speed is in BTLEFFPK.PAK (FRMD
frame durations) and in the frame timer at arm9 0x0208E104, not in this file.
"""
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
NAMES = {0: "fade_target", 1: "fade_wait", 2: "nop", 3: "nop", 4: "spawn_sprite", 5: "spawn_frmd",
         6: "marker", 7: "wait_effects", 8: "spawn_frmd_b", 9: "set_flags", 10: "shake?", 11: "stop_cam?"}


def scripts(data):
    first = struct.unpack_from("<I", data, 0)[0]
    offs = list(struct.unpack_from("<%dI" % (first // 4), data)) + [len(data)]
    return [data[offs[i]:offs[i + 1]] for i in range(len(offs) - 1)]


def decode(blob):
    for i in range(0, len(blob) - 7, 8):
        yield struct.unpack_from("<4h", blob, i)


def main(argv):
    args = argv[1:]
    ex = args.pop(0) if args and os.path.isdir(args[0]) else os.path.join(ROOT, "extracted")
    data = open(os.path.join(ex, "data", "BTLEFF.BIN"), "rb").read()
    sc = scripts(data)
    ids = [int(a) for a in args] or range(len(sc))
    for n in ids:
        print("script %d (%d commands)" % (n, len(sc[n]) // 8))
        for op, a, b, c in decode(sc[n]):
            print("  %-14s %6d %6d %6d" % (NAMES.get(op, "op%d" % op) if op >= 0 else "end", a, b, c))


if __name__ == "__main__":
    main(sys.argv)
