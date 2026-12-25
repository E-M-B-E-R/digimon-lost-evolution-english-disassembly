# Item table

953 records of 0x10 bytes at ARM9 `0x021559B0`, read through the getter at `0x020AC8E4`. The index is the item id
used by drop rows (`docs/encounters.md`), shops and scripts. `data/items.txt` (`tools/item_data.py export`) lists
every record with its name; `make build` applies edits.

| word | meaning |
|---|---|
| 0 | category, 0x300-0x306 (inferred) |
| 1 | sub-type / rank 0-6 (inferred) |
| 2 | message id of the item name |
| 3 | message id of the description |
| 4 | price in Bits (inferred from values such as Bandage 50, Full Restore 10000) |
| 5, 7 | always 0 in the original |
| 6 | icon / sort index (inferred) |

Earlier notes guessed this was the skill table; it is the item table. The skill table (what skill id 1 "Frothy
Spit" refers to) has not been located yet.
