# Enemy records and battle units

Wild encounter enemy ids (`data/encounters.txt`) are **not** species ids. They index a table of 582 enemy
records of 0x38 bytes at ARM9 `0x0213782C` (`enemy_get_record`, `0x020AC8B0`; returns 0 for out-of-range ids).
Each record names the species (word 0) and carries the level, HP, stats, skills and rewards. Edit them with
`data/enemies.txt` (`tools/enemy_data.py`).

## Code path
```
script op 96 -> encounter_build_wild_party        stores enemy ids at battle_struct+0xC+2i
   -> battle entry 0x02254E6C (overlay 2)         reads those ids
        Sub_0225309C(slot 6+i, enemy id, flag)    builds the enemy unit (0x114 bytes) at 0x022601F4 + slot*0x114
          Sub_0225311C: species_get_info(record.species), copies stats, skills and rewards
```
The player's team uses slots 0-5 and enemies use slots 6 and up (same unit array, stride 0x114).

## Record layout (u16 words; species, level, HP, stats, skill word 13, Bits and EXP boot-verified in-game; rest inferred)
| word | meaning |
|---|---|
| 0 | species id (script ids, `docs/digimon_data.md`) |
| 1 | low byte: flags (bits 1-7 are copied to unit+0x6F); high byte: level (verified: 0x32 showed Lv 50) |
| 2-3 | HP (u32, verified: 9999 gave visibly more HP; copied to unit+0x34/+0x38) |
| 4 | attack (verified: 999 hit far harder) |
| 5 | defense (verified: 999 made hits do almost nothing) |
| 6 | speed (verified: 999 acted first every turn) |
| 13-16 | skill ids (0xFFFF = none); word 13 verified: id 1 gave the enemy "Frothy Spit" |
| 22 | Bits reward (`battle_calc_reward` sums unit+0x24) |
| 24 | EXP reward (unit+0x20) |

The other words are not understood yet. A second table of 953 records of 0x10 bytes at `0x021559B0`
(`0x020AC8E4`) is read through another getter; it is probably the skill table.

## Scripted battles (bosses and tamers)
Fixed fights are set up by event scripts, not by `STAGE_DATA.PAK`. Before script op 96 (`encounter_start`) the
script runs a few ops that fill the battle struct (`0x022328F0 + 0xC`):

| op | handler | effect |
|---|---|---|
| 101 | `0x020A0BA0` | five operands: enemy id per formation slot (-1 = empty); writes ids at +0xC and slot numbers at +0x1C |
| 102 | `0x020A0C20` | bit mask, sets battle option flags in byte +0x21 (e.g. 0x08, 0x10, 0x02, 0x04, 0x20, 0x40) |
| 103 | `0x020A0CAC` | stores the operand at +0x26 |
| 104 | `0x020A0CC8` | stores the operand at +0x24 |
| 105 | `0x020A0CE4` | `EncounterStructInit` (clears the struct from the context values) |

Op 96 only rolls a wild party when the first enemy id is still -1, so a script that used op 101 gets exactly
those enemies. `data/battles.txt` (`tools/battles.py`) lists all 189 op-101 sites (script, offset, enemy ids with
names) and `make build` applies edits. The enemy ids index `data/enemies.txt`.

## Randomizing
Setting word 0 of a record changes which Digimon an enemy id is (name, sprite, learnable skills). Keep the
level/stats/rewards in step with the new species. To change one specific boss or tamer fight, edit its line in
`data/battles.txt` instead (records are shared by every use of an enemy id).
