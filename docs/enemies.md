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

## Record layout (u16 words; partly inferred)
| word | meaning |
|---|---|
| 0 | species id (script ids, `docs/digimon_data.md`) |
| 1 | low byte: flags (bits 1-7 are copied to unit+0x6F); high byte: level (?) |
| 2-3 | HP (u32, copied to unit+0x34/+0x38) |
| 4-6 | three base stats (scaled by `Sub_02023CB0`) |
| 13-16 | skill ids (0xFFFF = none) |
| 22 | Bits reward (`battle_calc_reward` sums unit+0x24) |
| 24 | EXP reward (unit+0x20) |

The other words are not understood yet. A second table of 953 records of 0x10 bytes at `0x021559B0`
(`0x020AC8E4`) is read through another getter; it is probably the skill table.

## Randomizing
Setting word 0 of a record changes which Digimon an enemy id is (name, sprite, learnable skills). Keep the
level/stats/rewards in step with the new species. Tamer (trainer) teams were not found in this path.
