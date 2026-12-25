#!/usr/bin/env python3
"""Editable enemy records (the 582 x 0x38-byte table at 0x0213782C in ARM9).

Every enemy id used by wild encounters (data/encounters.txt) indexes this table through
enemy_get_record (0x020AC8B0); the battle overlay (Sub_0225309C, overlay 2) builds the enemy unit
from the record.

  enemy_data.py export [extracted_dir] [out.txt]    -> data/enemies.txt
  enemy_data.py apply  <rom.nds> <out.nds> [txt]

One line per record:
  <enemy id> <28 u16 words>   # <species name>
Known fields (see docs/enemies.md): word 0 = species id (script ids of docs/digimon_data.md),
word 1 = low byte flags, high byte level (verified), words 2-3 = HP (u32), word 4 = attack, 5 = defense, 6 = speed, words 13-16 = skills
(0xFFFF = none), word 22 = Bits reward, word 24 = EXP reward.  Decimal columns: 0, 2, 4, 5, 6, 22, 24;
the rest are hex and not fully understood.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import species_table  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "enemies.txt")
BASE, TABLE, REC_SIZE = species_table.BASE, 0x0213782C, 0x38
WORDS = REC_SIZE // 2
RECORDS = 582
DEC = (0, 2, 4, 5, 6, 22, 24)


def fmt(rec, w):
    cols = ["%d" % v if i in DEC else "0x%04X" % v for i, v in enumerate(w)]
    return "%d %s" % (rec, " ".join(cols))


def export(ex, out):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = {r["id"]: r["name"] for r in species_table.load(ex)}
    L = ["# Enemy records (ARM9 0x0213782C, 0x38 bytes each).  <enemy id> <28 u16 words>  # species",
         "# Edit, then `make build`.  See tools/enemy_data.py and docs/enemies.md."]
    for rec in range(RECORDS):
        w = struct.unpack_from("<%dH" % WORDS, arm9, TABLE + rec * REC_SIZE - BASE)
        L.append("%s  # %s" % (fmt(rec, w), names.get(w[0], "?")))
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
