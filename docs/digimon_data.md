# Digimon data (species, save records, give-Digimon chain)

Findings from tracing ARM9 in Ghidra. Items marked (?) are inferred, not verified.

## Two species id spaces
* **Script / runtime ids (0..742)** - used by script ops 142/143 and the save. Master table: `tools/species_table.py`
  (index at `0x02154278`, 0x38-byte stat records at `0x021325EC`, 0x14-byte text records at `0x02129FC8`, name msg at text+0xE).
  Examples: 77 Agumon, 80 Dorumon, 85 Palmon, 90 ToyAgumon, 101 Falcomon, 109 Kudamon. Ids 0-53 are eggs.
* **BPDATA.BIN index** (253 records, battle data) is offset from the script id by about 18 for normal Digimon (Agumon: script 77, BPDATA 59).

## Save struct sub-objects (offsets from the save base)
| offset | object |
|---|---|
| +0x3AC | roster/party |
| +0x414 / +0x418 | Bits / Tamer Points (u32) |
| +0x460 | per-species dex: scan data % (field 2) |
| +0x1830 | Digimon pool: 40 slots x 0x78 bytes, uid 0 = empty |
| +0x2AF0 | item bag |
| +0x4070 | unique id generator |

## Digimon record (0x78 bytes, partly inferred)
+0x00 u64 uid, +0x08 owner, +0x0C s16 species, +0x0E char[0x12] nickname, +0x24 flags (0x40 set on creation),
+0x28/+0x2A HP max/cur, +0x2C MP, +0x30..+0x34 other stats (?), +0x38 u16 scan rate (100-255, scales stats),
+0x3A random byte, +0x44 u16 EXP (?), +0x46..+0x50 five skill slots (0xFFFF = empty), +0x5C 12-byte sub-struct.

## Give-Digimon chain
Script op 142 `scan_rate_set(species, pct)` calls `dex_set_scan_rate`. Script op 143 `give_digimon(species, level)` calls
`party_create_digimon`, which calls `digimon_init_record`. The new uid goes to the script result registers.
Scripts use 0x64 (100%) before granting. Farm Island friends are in script 0006; partner recruits (Agumon, Gabumon) in 0019/0021.
Randomising a starter would mean changing the species operand of op 143 in those scripts (script data, not code).

## Editing species stats
`data/species.txt` lists every 0x38-byte stat record as 28 u16 words (base stats in decimal), and `make build`
writes it back. Words 3-7 are the base stats; word 1's low byte is the evolution stage. Several script ids may
share one record. Words 15-19 are skill ids (indexes into `data/skills.txt`, 0xFFFF = none): Agumon has Petite
Breath, Sharp Claw and Pepper Breath, Numemon Petite Water, Hydro Water, Nume-Sludge. The number of skills a Digimon
can use is derived from words 16-18 (`0x0225B648`). The other words are not yet understood.

## Digivolution tree (`data/evolution.txt`, `tools/evolution_data.py`)
The game stores the evolution lines as a 35-record table at `0x0215AB08` (0x18 bytes each; `0x020CF544` indexes it).
Each record has a pointer to a node list and the main chain of the line:

| offset | meaning |
|---|---|
| +0 | u32 pointer to the node list (0x02141xxx-0x02142xxx) |
| +4 | name message id (`Agumon Tree`, MESPAK00) |
| +6 | second id (name id + 364, unknown use) |
| +8 | 6 x u16 species ids: key Digimon, in-training, rookie, champion, ultimate, mega (0xFFFF = none) |
| +20 | extra species id (a special form such as Gallantmon CM), 0xFFFF = none |

The node list is the tree grid shown in the Digivolution Tree screen: 12-byte nodes
`col, row, kind, flag, species(u16), w6, w8, links`. Row 5 is the baby, 4 rookie, 3 champion, 2 ultimate, 1 mega and
row 0 the special forms. `kind` 0 is a normal species node, 3 a special node (species ids 531-536, the "Spots Eggs",
whose extra words are not understood), and 255 ends the list. `links` bits 0-4 connect a node to the node in that column
of the row above and bit 11 to the node on its right (`0x020CF624`); the remaining bits are not understood.
The per-evolution requirements (level, stats) were not found in this table; the checks live elsewhere.

### Requirements search (unresolved)
Ruled out as holding the conditions: the line/node tables (`0x0215AB08`), the tree UI (`0x020D06D8`), the
Digivolve menu screens (`Sub_02107EDC`, `Format_02109B98`, `Sub_0210A3F8`, which only fetch the line name and
the species' stat word), and the message-id lookup lists at `0x02124F60`/`0x02154020`.
Best remaining candidate: species words 8-9 (`0x1404` Agumon, `0x0C03` Koromon, `0x2104` Greymon, `0x2C05`
MetalGreymon). The high byte of w8 rises along a line (12/20/33/44), matching the "MAX LVL" UI label or a
level threshold; w9 low byte (0x18-0x1D) is unexplained. Neither is confirmed. Confirming needs a boot test
(edit w8 high byte on one species, check the Digivolution Conditions screen) or tracing the condition screen
code in the overlays, which was not located statically.
Only existing nodes can be edited (the lists have a fixed size) and the edit is not boot-tested.
