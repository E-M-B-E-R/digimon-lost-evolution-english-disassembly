#!/usr/bin/env python3
"""Editable item table (953 x 0x10-byte records at 0x021559B0 in ARM9).

Read through the getter at 0x020AC8E4.  Item ids are the ids used by drop rows, shops and scripts.

  item_data.py export [extracted_dir] [out.txt]    -> data/items.txt
  item_data.py apply  <rom.nds> <out.nds> [txt]

One line per record:
  <item id> <8 u16 words>   # name
Known fields (see docs/items.md): word 0 low byte = category (0-6), word 1 = sub-type/rank (0-6),
word 2 = name message id, word 3 = description message id, word 4 = looks like a price (unconfirmed),
word 6 = index into the category's effect table.
Words 0-1 and 5, 7 are hex/unverified; the rest are decimal.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import species_table  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "items.txt")
BASE, TABLE, REC_SIZE = species_table.BASE, 0x021559B0, 0x10
WORDS = REC_SIZE // 2
RECORDS = 953
DEC = (1, 2, 3, 4, 6)


def fmt(rec, w):
    cols = ["%d" % v if i in DEC else "0x%04X" % v for i, v in enumerate(w)]
    return "%d %s" % (rec, " ".join(cols))


def export(ex, out):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = tables._names(ex)
    L = ["# Item records (ARM9 0x021559B0, 0x10 bytes each).  <item id> <8 u16 words>  # name",
         "# Edit, then `make build`.  See tools/item_data.py and docs/items.md."]
    for rec in range(RECORDS):
        w = struct.unpack_from("<%dH" % WORDS, arm9, TABLE + rec * REC_SIZE - BASE)
        name = names[w[2]] if w[2] < len(names) else "?"
        L.append("%s  # %s" % (fmt(rec, w), name))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d records)" % (out, RECORDS))


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    blob = rom.arm9
    before = bytes(blob.data)
    seen = set()
    for n, line in enumerate(open(txt), 1):
        s = line.split("#")[0].split()
        if not s:
            continue
        try:
            rec, w = int(s[0]), [int(x, 0) for x in s[1:]]
            if not 0 <= rec < RECORDS or rec in seen or len(w) != WORDS:
                raise ValueError
            seen.add(rec)
            blob.write(TABLE + rec * REC_SIZE, struct.pack("<%dH" % WORDS, *w))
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
