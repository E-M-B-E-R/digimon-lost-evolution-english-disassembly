# Skill table

650 records of 0x1E bytes (15 u16 words) at ARM9 `0x0212D9C0`; the table ends exactly at the species stat table
(`0x021325EC`). The record pointer table `0x02153850` is filled at boot by `0x020ACA00`
(`0x0212D9C0 + 30 * id`) and read by `0x020AC828`. Skill ids are the ones in enemy records (`data/enemies.txt`
words 13-16) and the species stats. `data/skills.txt` (`tools/skill_data.py export`) lists every record with its
name; `make build` applies edits.

Byte offsets read by the overlay 2 accessors (`asm/overlay9_0002/unknown/unknown_0223BC00.s`,
0x0223EB58-0x0223EDB8):

| word | offset | read as | note |
|---|---|---|---|
| 0 | +0 | | numeric (Ice Blast 9) |
| 1 | +2 | s16 | numeric, used through a table lookup (0x0223EC9C) |
| 2 | +4 | s8 | numeric |
| 3 | +6 | s8 | numeric |
| 4 | +8 | s16 | chance value, boot-verified on skill 1: 999 gave a critical hit with maximum damage (an alternative value at +0xC is chosen by a flag argument) |
| 5 | +0xA | s8 | |
| 6 | +0xC | s16 | |
| 7 | +0xE | u16 | bit flags |
| 8-9 | +0x10.. | | bytes at +0x11..+0x14 are read separately |
| 11-12 | +0x16.. | | message ids (use text) |
| 13 | +0x1A | s16 | name message id (969 + id) |
| 14 | +0x1C | | description message id |

Boot tests (enemy id 0 set to use skill 1, one word changed at a time):
* skill 1 word 4 (3) = 999: the enemy's attack was a critical hit with maximum damage.
* Earlier tests, done with an alignment 10 bytes off so they hit the skill 2 record (Ice Blast): word 4 (30) = 999
  made every attack hit, word 1 (12) = 24 or 999 gave 1 damage, word 0 (9) = 999 had no visible effect.
  It is unclear why an enemy set to skill 1 reacted to skill 2's record (the enemy may also use skill 2).
