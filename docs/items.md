# Item table

953 records of 0x10 bytes at ARM9 `0x021559B0`, read through the getter at `0x020AC8E4`. The index is the item id
used by drop rows (`docs/encounters.md`), shops and scripts. `data/items.txt` (`tools/item_data.py export`) lists
every record with its name; `make build` applies edits.

| word | offset | meaning |
|---|---|---|
| 0 | +0 | low byte = category 0-6 (picks one of seven effect tables, see below); high byte 0x03 |
| 1 | +2 | sub-type / rank 0-6 (inferred) |
| 2 | +4 | name message id (read by `0x0223EDBC`) |
| 3 | +6 | description message id |
| 4 | +8 | 50 for Bandage, 10000 for Full Restore; looks like a price but no code that reads it was found (unconfirmed) |
| 5 | +0xA | always 0 |
| 6 | +0xC | index into the category's effect table; `0x020ACC0C` turns it into a pointer at boot (a pointer in RAM, an index in the ROM) |
| 7 | +0xE | always 0 |

Effect tables (pointer = base + index * record size, selected by the category in word 0): category 0 `0x021246C4`,
1 `0x02124C18`, 2 `0x0212500C`, 3 `0x02125400`, 4 `0x02125928`, 5 `0x02126BE8`, 6 `0x02124478` (see
`0x020ACC4C` for the sizes). The overlay 2 accessors (`0x0223EE1C`-`0x0223EEE8`) read fields at +0, +2, +4, +6 and
+8 of that effect record (flag bits and small numbers); they are not decoded yet.

An earlier note guessed this was the skill table; the skill table is `docs/skills.md`.
