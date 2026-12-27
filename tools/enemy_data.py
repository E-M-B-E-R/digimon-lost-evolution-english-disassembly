#!/usr/bin/env python3
"""Editable enemy records (the 582 x 0x38-byte table at 0x0213782C in ARM9).

Every enemy id used by wild encounters (data/encounters.txt) and scripted battles (data/battles.txt) indexes this
table through enemy_get_record (0x020AC8B0); the battle overlay (Sub_0225309C, overlay 2) builds the enemy unit
from the record.  Field meanings: docs/enemies.md.  File format: tools/records.py.

  enemy_data.py export [extracted_dir] [out.txt]    -> data/enemies.txt
  enemy_data.py apply  <rom.nds> <out.nds> [txt]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import records  # noqa: E402

def check(v):
    chance = [v["skill_%d_chance" % i] for i in range(1, 5)]
    out = [] if sum(chance) == 100 else ["the skill chances add up to %d, not 100" % sum(chance)]
    return out + ["skill_%d is none but has a chance of %d" % (i, c) for i, c in enumerate(chance, 1)
                  if c and v["skill_%d" % i] == records.NONE]


LAYOUT = records.Layout(
    "enemy", 0x0213782C, 0x38, 582,
    [("species", "u16", "species"), ("flags", "u8", "hex"), ("level", "u8", None, (1, 99)), ("hp", "u32", None, (1, 0x7FFFFFFF)),
     ("attack", "s16"), ("defense", "s16"), ("speed", "s16"),
     ("unk_0E", "s8"), ("unk_0F", "s8"), ("unk_10", "u8"), ("unk_11", "u8"),
     ("unk_12", "u16", "hex"), ("unk_14", "u16", "hex"), ("unk_16", "u16", "hex"), ("unk_18", "u16", "hex"),
     ("skill_1", "u16", "skill"), ("skill_2", "u16", "skill"), ("skill_3", "u16", "skill"), ("skill_4", "u16", "skill"),
     ("skill_1_chance", "u16"), ("skill_2_chance", "u16"), ("skill_3_chance", "u16"), ("skill_4_chance", "u16"),
     ("unk_2A", "u16", "hex"), ("bits", "u32"), ("exp", "u32"), ("unk_34", "u16", "hex"), ("unk_36", "u16", "hex")],
    lambda names, rec, v: names.name("species", v["species"]), check)
TABLE = records.File("enemies", [LAYOUT],
    ["Enemy records (ARM9 0x0213782C, 0x38 bytes each).  Fields: docs/enemies.md.",
     "The four skill chances of an enemy add up to 100 in the original game."])
export, apply = TABLE.export, TABLE.apply

if __name__ == "__main__":
    TABLE.main(sys.argv, __doc__)
