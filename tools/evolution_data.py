#!/usr/bin/env python3
"""Editable Digivolution Tree data (the 35 evolution "lines" in ARM9 and their node grids).

  evolution_data.py export [extracted_dir] [out.txt]    -> data/evolution.txt
  evolution_data.py apply  <rom.nds> <out.nds> [txt]

Line table: 35 records of 0x18 bytes at 0x0215AB08 (indexed by 0x020CF544).  Layout:
  +0  u32  pointer to the line's node list (not editable here)
  +4  u16  name message id of the tree ("Agumon Tree", MESPAK00)
  +6  u16  second id, name_msg + 364 (unknown use)
  +8  6 x u16 species ids of the main chain: key Digimon, in-training, rookie, champion, ultimate, mega
  +20 u16  extra species id (a special form, e.g. MMyotismon), 0xFFFF = none
  +22 u16  always 0
Node list: 12-byte nodes, the last one has kind 255.  A node is a cell of the tree grid:
  +0 u8 column (0-4)   +1 u8 row (0 = top, larger rows are lower stages)   +2 u8 kind (0 species,
  3 special/placeholder, 255 = end of list)   +3 u8 flag   +4 u16 species id (0xFFFF none)
  +6 u16, +8 u16 extra words (0xFFFF on normal species nodes)   +10 u16 link bits: bits 0-4 connect to
  the node in column <bit> of the row above, bit 11 to the node to its right (see 0x020CF624); the other
  bits are not understood.
Species ids are the script/runtime ids (data/species.txt names).  Only existing nodes can be edited; the
number of nodes per line is fixed.

Text format (see data/evolution.txt):
  line <i> <u16 x 10>                          # name
  node <line> <n> <x> <y> <kind> <flag> <species> <w6> <w8> <links>   # species name
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import species_table  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "evolution.txt")
BASE = species_table.BASE
LINES, LINE_SIZE, NODE_SIZE = 0x0215AB08, 0x18, 12
COUNT = 35


def _node_list(arm9, line):
    ptr = struct.unpack_from("<I", arm9, LINES + line * LINE_SIZE - BASE)[0]
    n = 0
    while arm9[ptr - BASE + n * NODE_SIZE + 2] != 0xFF:
        n += 1
    return ptr, n + 1  # the terminator node belongs to the list


def export(ex, out):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    msgs = tables._names(ex)
    names = {r["id"]: r["name"] for r in species_table.load(ex)}

    def nm(s):
        return "-" if s == 0xFFFF else names.get(s, "?")

    L = ["# Digivolution tree.  Layout: see tools/evolution_data.py.  Edit, then `make build`.",
         "# line <i> <name msg> <id2> <key> <in-training> <rookie> <champion> <ultimate> <mega> <extra> <0>",
         "# node <line> <n> <col> <row> <kind> <flag> <species> <w6> <w8> <links>"]
    for i in range(COUNT):
        w = struct.unpack_from("<10H", arm9, LINES + i * LINE_SIZE + 4 - BASE)
        L.append("")
        L.append("line %d %s  # %s: %s" % (i, " ".join("%d" % v for v in w), msgs[w[0]],
                                           " > ".join(nm(s) for s in w[2:8])))
        ptr, n = _node_list(arm9, i)
        for k in range(n):
            b = ptr - BASE + k * NODE_SIZE
            col, row, kind, flag, sp, w6, w8, links = struct.unpack_from("<4BHHHH", arm9, b)
            L.append("node %d %d %d %d %d %d %d %s %s 0x%04X  # %s" % (
                i, k, col, row, kind, flag, sp if sp != 0xFFFF else 65535,
                "0x%04X" % w6, "0x%04X" % w8, links, nm(sp) if kind != 255 else "end"))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d lines)" % (out, COUNT))


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    blob = rom.arm9
    before = bytes(blob.data)
    ptrs = {}
    for n, line in enumerate(open(txt), 1):
        s = line.split("#")[0].split()
        if not s:
            continue
        try:
            v = [int(x, 0) for x in s[1:]]
            if s[0] == "line" and len(v) == 11 and 0 <= v[0] < COUNT:
                blob.write(LINES + v[0] * LINE_SIZE + 4, struct.pack("<10H", *v[1:]))
            elif s[0] == "node" and len(v) == 10 and 0 <= v[0] < COUNT:
                if v[0] not in ptrs:
                    ptrs[v[0]] = _node_list(bytes(blob.data), v[0])
                ptr, cnt = ptrs[v[0]]
                if not 0 <= v[1] < cnt:
                    raise ValueError
                blob.write(ptr + v[1] * NODE_SIZE, struct.pack("<4BHHHH", *v[2:]))
            else:
                raise ValueError
        except (ValueError, struct.error):
            sys.exit("%s:%d: bad line: %s" % (txt, n, line.strip()))
    return bytes(blob.data) != before


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        print("changed:", rom.finish(argv[3]) or "none")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
