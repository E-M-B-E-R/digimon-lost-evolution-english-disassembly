# Skill table

650 records of 0x1E bytes (15 u16 words) at ARM9 `0x0212D9C0`; the table ends exactly at the species stat table
(`0x021325EC`). The record pointer table `0x02153850` is filled at boot by `0x020ACA00`
(`0x0212D9C0 + 30 * id`) and read by `0x020AC828`. Skill ids are the ones in enemy records (`data/enemies.txt`)
and the species stats. `data/skills.txt` (`tools/skill_data.py export`) lists every record with its
name and named fields (`docs/data_tables.md`); `make build` applies edits.

Field names in `data/skills.txt`: `unk_00` (word 0), `mp_cost` (1), `element` and `kind` (2), `effect_a_type`,
`effect_a_subtype`, `effect_a_value` (3-4), `effect_b_*` (5-6), `flags` (7), `unk_10` and `accuracy` (8), `unk_12` to
`unk_15` (9-10), `use_msg_1`, `use_msg_2` (11-12), `name_msg` (13), `description_msg` (14). Type 255 is written -1.

Byte offsets read by the overlay 2 accessors (`asm/overlay9_0002/unknown/unknown_0223BC00.s`,
0x0223EB58-0x0223EDB8):

| word | offset | read as | meaning (confidence) |
|---|---|---|---|
| 0 | +0 | u16 | no accessor reads it. 2-80 on normal skills, 99 on boss/placeholder skills (484-503, 612+). Unknown (maybe learn level) |
| 1 | +2 | s16 | MP cost (boot-verified: the enemy AI at `0x02257248` picks the cheapest affordable attack skill, so a Numemon with skills 1-4 only used Frothy Spit, cost 1): `0x0223EC9C` subtracts a unit-stat percentage from it and the result is compared with the unit's current MP (enemies have 9999) |
| 2 | +4 (s8), +5 | | +4 = element/attack type 0-5 (0 wind-like, 1 dark, 2 neutral/steel, 3 fire, 4 water/ice, 5 thunder/light, from skill names; medium). +5 = kind: 0 attack, 1 buff/support, 2 recovery (from names; medium) |
| 3 | +6, +7 | s8, s8 | effect A: type, sub-type |
| 4 | +8 | s16 | effect A value (boot-verified on skill 1: 999 gave maximum damage) |
| 5 | +0xA, +0xB | s8, s8 | effect B: type, sub-type (type 255 = none) |
| 6 | +0xC | s16 | effect B value |
| 7 | +0xE | u16 | flags, see below |
| 8 | +0x10, +0x11 | u8, u8 | +0x11 is accuracy in percent (95-130, 255 = heals; boot-verified: Ice Blast with 0 always missed, Frothy Spit at 95 missed now and then), read by `0x022510A8` through `0x0223ED28`. +0x10 is 0 or 2, unknown |
| 9 | +0x12, +0x13 | u8, u8 | +0x12 is 0/5/8/9/10, +0x13 is 0-7. Accessors `0x0223EDA0` / `0x0223ED68` exist but have no direct callers. Unknown |
| 10 | +0x14 | u8 | 0 except 6 skills (20-50, boss moves). Accessor `0x0223ED84`, no direct callers |
| 11-12 | +0x16.. | | message ids (use text) |
| 13 | +0x1A | s16 | name message id (969 + id) |
| 14 | +0x1C | | description message id |

Flags word (+0xE): bits 11-15 are read as a 5-bit target mask by `0x0223EB80` (default 4 when there is no record):
bit 13 alone (0x2000) is the single-target value, 0x3000/0x7000 add neighbouring targets, 0xF800 is every
target. Bits 4-7 are read by `0x0223EBF0` (value 0 or 1, set on all-target skills and the HP/MP Disk style
items). Bits 8-10 are read by `0x0223ED44`; non-zero marks a support skill, and the battle code at `0x022578F4`
takes a different path for it than for attacks.

Effect types seen (type, sub-type -> value), from the names of the skills that use them:
* Effect A, support skills: (3,1) attack up, (4,1) guard up, (5,1) speed up, (6,1) counter stance, (15,1) revive
  (value = percent); (12,0) HP restore and (13,0) MP/status restore (value = amount, 300-3000); (1,0) and (2,0)
  are small positive values on whip/bind skills (status-like).
* Effect B on attacks (a rider on the damage): (3,1) / (4,1) / (5,1) with a negative value lower the target's
  attack / guard / speed by that percent; (7,0) 80-200; (8..11,0) 300-900 are status ailment style values
  (chance-like); (14,1) and (16,1) value 255 on the healing skills.
* Boot-tested: effect B (3,1) on an enemy attack shows the attack-down graphic on the target, and the target's
  "Offense has returned to normal" message appears at the start of its next turn. Setting +0x12=99, +0x13=7,
  +0x14=99 or the sub-type to 9 did not lengthen it, so the duration is not stored in those bytes (probably fixed
  in the battle code). The -90 value could therefore not be measured and stays unconfirmed.
* Attack-skill effect A is (0,0) with the value as the damage power (boot-verified).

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
