#!/usr/bin/env python3
"""Editable species stat records (the 376 x 0x38-byte table at 0x021325EC in ARM9).

  species_data.py export [extracted_dir] [out.txt]    -> data/species.txt
  species_data.py apply  <rom.nds> <out.nds> [txt]

One line per stat record:
  <record> <28 u16 words>   # <species ids and names that use the record>
Words 3-7 are the base stats and are written in decimal; every other word is hex.  Known fields
(see docs/digimon_data.md): word 0 = record id, word 1 low byte = evolution stage,
words 3-7 = base stats, word 8 = growth/attribute class, words 15-19 = skill ids (index into
data/skills.txt, 0xFFFF = none; the skill count shown for a Digimon is derived from words 16-18, see
0x0225B648).  The other words are not understood yet, so edit them only when copying values from another record.
Only these words are written; ids, record numbers and the index table are not changed.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import species_table  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "species.txt")
BASE, STATS, STAT_SIZE = species_table.BASE, species_table.STATS, species_table.STAT_SIZE
WORDS = STAT_SIZE // 2
RECORDS = 376
DEC = range(3, 8)


def fmt(rec, w):
    cols = ["%d" % v if i in DEC else "0x%04X" % v for i, v in enumerate(w)]
    return "%d %s" % (rec, " ".join(cols))


def export(ex, out):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    users = {}
    for r in species_table.load(ex):
        users.setdefault(r["stat_rec"], []).append("%d %s" % (r["id"], r["name"]))
    L = ["# Species stat records (ARM9 0x021325EC, 0x38 bytes each).  <record> <28 u16 words>  # species",
         "# Words 3-7 decimal base stats, words 15-19 skill ids; see tools/species_data.py for what is known.  Edit, then `make build`."]
    for rec in range(RECORDS):
        w = struct.unpack_from("<%dH" % WORDS, arm9, STATS + rec * STAT_SIZE - BASE)
        L.append("%s  # %s" % (fmt(rec, w), ", ".join(users.get(rec, ["unused"]))))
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
            blob.write(STATS + rec * STAT_SIZE, struct.pack("<%dH" % WORDS, *w))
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
