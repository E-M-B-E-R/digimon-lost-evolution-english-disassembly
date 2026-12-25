#!/usr/bin/env python3
"""Editable skill table (650 x 0x1E-byte records at 0x0212D9C0 in ARM9).

Skill ids are the ones in enemy records (data/enemies.txt words 13-16) and species stats.  The record
pointer table (0x02153850, filled by 0x020ACA00 as 0x0212D9C0 + 30 * id) shows the real record start, so
the numeric fields come BEFORE the name.  Word 13 is the name message id (969 + id).

  skill_data.py export [extracted_dir] [out.txt]    -> data/skills.txt
  skill_data.py apply  <rom.nds> <out.nds> [txt]

One line per record:  <skill id> <15 u16 words>   # name
Fields: see docs/skills.md (byte offsets used by the battle code: +2 s16, +4 s8, +6/+7 s8, +8 s16,
+0xA/+0xB s8, +0xC s16, +0xE flags u16, +0x11..+0x14 u8, +0x1A name msg, +0x1C description msg).
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import species_table  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "skills.txt")
BASE, TABLE, REC_SIZE = species_table.BASE, 0x0212D9C0, 0x1E
WORDS = REC_SIZE // 2
RECORDS = 650
DEC = (0, 1, 2, 3, 4, 11, 12, 13, 14)


def fmt(rec, w):
    cols = ["%d" % v if i in DEC else "0x%04X" % v for i, v in enumerate(w)]
    return "%d %s" % (rec, " ".join(cols))


def export(ex, out):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = tables._names(ex)
    L = ["# Skill records (ARM9 0x0212D9C0, 0x1E bytes each).  <skill id> <15 u16 words>  # name",
         "# Edit, then `make build`.  See tools/skill_data.py and docs/skills.md.",
         "# words: 0 w0(?) 1 MP-cost 2 element|kind<<8 3 effA type|sub<<8 4 effA value 5 effB type|sub<<8 6 effB value",
         "#        7 flags (bits 11-15 target mask, 8-10 support) 8 lo?|hi accuracy% 9 lo,hi bytes (+0x12,+0x13) 10 +0x14 11-12 use msgs 13 name msg 14 desc msg"]
    for rec in range(RECORDS):
        w = struct.unpack_from("<%dH" % WORDS, arm9, TABLE + rec * REC_SIZE - BASE)
        name = names[w[13]] if w[13] < len(names) else "?"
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
