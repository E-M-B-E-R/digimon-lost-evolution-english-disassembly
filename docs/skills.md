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
| 1 | +2 | s16 | cost-like value; the cost routine (0x0223EC9C) scales it by a unit stat |
| 2 | +4 | s8 | read by 0x0223ED0C |
| 3 | +6, +7 | s8, s8 | effect A, first two bytes |
| 4 | +8 | s16 | effect A value (boot-verified on skill 1: 999 gave maximum damage) |
| 5 | +0xA, +0xB | s8, s8 | effect B, first two bytes |
| 6 | +0xC | s16 | effect B value |
| 7 | +0xE | u16 | bit flags |
| 8-9 | +0x10.. | | bytes at +0x11..+0x14 are read separately |
| 11-12 | +0x16.. | | message ids (use text) |
| 13 | +0x1A | s16 | name message id (969 + id) |
| 14 | +0x1C | | description message id |

Each skill has two effect slots. The battle action builder (`0x02257A04`, `0x02257B38`) loops i = 0, 1 and calls
the accessors `0x0223EC18` (+6 / +0xA), `0x0223EC44` (+7 / +0xB) and `0x0223EC70` (+8 / +0xC) with i, then
passes the three values to `0x02258B98`. The skill id passed in is the one in the action struct (+2), with no
offset added.

Boot tests (enemy id 0 set to use skill 1, one word changed at a time):
* skill 1 word 4 (3) = 999: the enemy's attack was a critical hit with maximum damage.
* skill 2 word 4 (30) = 999 with the enemy on skill 1 only: normal damage, so the enemy uses only the skill id it is
  given and a skill record edit only affects that skill.
* Earlier tests used the same bytes (skill 2 words 0, 1, 4) and seemed to change the fight (always hit, 1 damage).
  They are superseded: the always-hit result was probably luck, and the 1 damage result for words 1 = 24/999 is
  unexplained, so word 1 is not labelled.
