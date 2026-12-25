#!/usr/bin/env python3
"""Editable item effect records (the seven per-category tables in ARM9).

Item word 6 (data/items.txt) is an index into the table of the item's category; 0x020ACC0C turns it into a
pointer at boot.  Table layout (verified against the boot code and the record counts):

  cat 0 consumables  0x02124478  10 bytes x 24
  cat 1 weapons      0x02126BE8  34 bytes x 132
  cat 2 armor        0x02125928  34 bytes x 70
  cat 3 farm goods   0x02125400  22 bytes x 60
  cat 4 digimon      0x0212500C   4 bytes x 253
  cat 5 digimon link 0x02124C18   4 bytes x 253
  cat 6 key items    0x021246C4   4 bytes x 161

  item_effect_data.py export [extracted_dir] [out.txt]    -> data/item_effects.txt
  item_effect_data.py apply  <rom.nds> <out.nds> [txt]

One line per record:  <cat> <index> <u16 words>   # item id, name
Fields: see docs/items.md.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import species_table  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "item_effects.txt")
ITEMS_TXT = os.path.join(ROOT, "data", "items.txt")
BASE = species_table.BASE
# category -> (table address, record size, record count)
TABLES = {
    0: (0x02124478, 10, 24),
    1: (0x02126BE8, 34, 132),
    2: (0x02125928, 34, 70),
    3: (0x02125400, 22, 60),
    4: (0x0212500C, 4, 253),
    5: (0x02124C18, 4, 253),
    6: (0x021246C4, 4, 161),
}


def item_names(ex):
    names = tables._names(ex)
    by = {}
    for line in open(ITEMS_TXT):
        s = line.split("#")[0].split()
        if not s:
            continue
        by[(int(s[1], 0) & 255, int(s[7], 0))] = (int(s[0]), names[int(s[3])] if int(s[3]) < len(names) else "?")
    return by


def export(ex, out):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    by = item_names(ex)
    L = ["# Item effect records, per category.  <cat> <index> <u16 words>  # item id, name",
         "# Edit, then `make build`.  See tools/item_effect_data.py and docs/items.md."]
    n = 0
    for cat, (addr, size, count) in TABLES.items():
        for i in range(count):
            w = struct.unpack_from("<%dH" % (size // 2), arm9, addr + i * size - BASE)
            item = by.get((cat, i), ("-", "?"))
            L.append("%d %d %s  # %s %s" % (cat, i, " ".join("0x%04X" % v for v in w), item[0], item[1]))
            n += 1
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d records)" % (out, n))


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
            cat, idx, w = int(s[0]), int(s[1]), [int(x, 0) for x in s[2:]]
            addr, size, count = TABLES[cat]
            if not 0 <= idx < count or (cat, idx) in seen or len(w) != size // 2:
                raise ValueError
            seen.add((cat, idx))
            blob.write(addr + idx * size, struct.pack("<%dH" % len(w), *w))
        except (ValueError, KeyError, struct.error):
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
