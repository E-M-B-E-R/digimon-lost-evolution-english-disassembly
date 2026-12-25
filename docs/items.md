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
| 4-5 | +8 | u32 price: the item detail code (`0x020908BC`..) reads `[rec,#8]` as a whole word, uses it as is when buying and halved (`lsr #1`) when selling. Word 5 is non-zero only above 65535 (not yet boot-tested) |
| 6 | +0xC | index into the category's effect table; `0x020ACC0C` turns it into a pointer at boot (a pointer in RAM, an index in the ROM) |
| 7 | +0xE | always 0 |

## Shops

`data/shops.txt` (`tools/shop_data.py`) covers the shop stock in overlay 0: 12 shop records (5 bytes at `0x0226137E`: four stock-list numbers and a type byte 0/1/2; 0 = consumables, 1 = equipment/farm goods lists, 2 = special) and 18 stock lists of s16 item ids ended by -1 (pointer table `0x022613BC`). The shop id is the operand of script op 120 `spawn_task` (id 0 = the Item Shop in script 6 and 9). Lists are packed tightly, so a list may shrink but not grow. Which list slot is used where (inferred from the shop code at `0x02250110`): slot 0 = menu state 3, slot 1 = state 2, slot 2 = state 8, slot 3 = state 9. The type meanings are inferred from the list contents only and are not boot-tested.

## Quest rewards

`data/quests.txt` (`tools/quest_data.py`) covers `SUBQUEST.PAK` entry 0: 52 records of 0x108 bytes. Script op 172 (handler `0x020A2A18`) hands out the reward when a quest is turned in. Fields: three item ids (s16 at +0x1C/+0x1E/+0x20, -1 = empty) with counts (+0x22/+0x24/+0x26), u32 Bits at +0x28, and a u32 at +0x2C (1500-2500, probably EXP, unconfirmed). Other bytes are preserved. This is how most "Obtained ..." pickups work.

Starting inventory (new game) is not located; item add goes through `InventoryAddItem` (`0x020AD428`), whose callers are mostly UI/shop/quest code.

Effect tables (pointer = base + index * record size, selected by the category in word 0): category 0 `0x021246C4`,
1 `0x02124C18`, 2 `0x0212500C`, 3 `0x02125400`, 4 `0x02125928`, 5 `0x02126BE8`, 6 `0x02124478` (see
`0x020ACC4C` for the sizes). The overlay 2 accessors (`0x0223EE1C`-`0x0223EEE8`) read fields at +0, +2, +4, +6 and
+8 of that effect record (flag bits and small numbers); they are not decoded yet.

An earlier note guessed this was the skill table; the skill table is `docs/skills.md`.
