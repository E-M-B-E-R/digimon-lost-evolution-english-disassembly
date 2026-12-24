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
share one record. The remaining words are not yet understood.
