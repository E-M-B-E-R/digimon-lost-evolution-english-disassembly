# Patching and data tables

## Sharing a hack (`make patch`)
`make patch NAME=my-hack` builds your hack and writes `build/my-hack.bps`, the difference between the original ROM and yours. Share
that file, not the ROM. The tool applies every patch it makes and compares the result before it reports success.

Players need the same English-patched ROM (SHA-1 in `rom.sha1`) and a program for BPS patches, such as Flips or
Rom Patcher JS. `python3 tools/bps.py apply original.nds my-hack.bps my-hack.nds` does the same and needs only Python. A BPS patch holds
checksums, so it refuses any other ROM. Tell players which ROM they need.

* Sizes measured: 1 to 5 KB for edits to scripts, text or map objects, 33 KB for the colours of one Digimon, and 1 to 1.1 MB as soon as the
  ARM9 changes: `asm/arm9`, new messages, new code blocks, and the tables stored there, such as items, enemies, skills and
  species. An edited ARM9 is stored uncompressed, so nearly all of it is new to the patch.
* Such a patch therefore holds most of the game's program code, not only your changes.
* Make patches with `make patch`, not from a ROM that was saved or trimmed by another program.

Format: `"BPS1"`, source, target and metadata size, then commands (copy from the same place, new bytes, copy from the source, copy from
the target) and the CRC-32 of source, target and patch.

## Building a modified ROM
`make patched` runs `tools/rompatch.py` on the original ROM and applies every
`patches/*.py` that does not set `ENABLED = False`; the result is `build/patched.nds`
(git-ignored, like all `.nds` files).  A single patch can be run with
`.venv/bin/python tools/rompatch.py "<orig>.nds" out.nds patches/NAME.py`.

A patch is a Python file with `apply(rom)`; see the docstring of `tools/rompatch.py` for
the API (`rom.arm9`, `rom.overlay(n)`, `rom.file(path)`, `rom.pak(path)`).  Code patches use RAM
addresses (the same ones as `symbols/*.sym` and the asm) and `Blob.patch(addr, new, expect=old)`
refuses to write if the bytes are not what you expect.

How it writes the ROM:
- Only changed files are written.  With no patches the output is byte-identical to the input.
- A file that still fits is rewritten in place; a bigger one is appended at the end of the ROM
  and its FAT entry repointed.  The header total size, cartridge capacity and header CRC16 are fixed up.
- ARM9 and the overlays are BLZ-compressed in the original.  A modified one is stored
  **uncompressed**: ARM9's `compressed_static_end` module parameter is zeroed, and the overlay's
  compressed flag in the overlay table is cleared.
- PAK entries that were not touched keep their original stored bytes; edited ones are re-encoded
  with the same raw/LZSS choice (`tools/pak.py: lzss_encode`, round-trip tested; the output is a bit
  larger than the original encoder's).

`patches/00_boot_test.py` (disabled by default) changes no gameplay: it forces ARM9/overlays to be
stored uncompressed and re-encodes a message page.  Run it first and check the game boots, to validate
the code-patching path on your emulator before applying real patches.

## Tables (`tools/tables.py`, `make tables`)
| Table | File | Status |
|---|---|---|
| species | `BPDATA.BIN` | 253 records x 29 u32, one per Digimon; `id`, `name_msg` (index into MESPAK00) confirmed; the other fields are not yet named |
| stage | `STAGE_DATA.PAK` | 113 of 115 entries = 4-word header + N x 7-word records (`raw` for entries 0 and 1); meaning not yet confirmed |
| mapinfo | `MAP_INFO.PAK` | header decoded, body left raw |
| messages | `MSG/MESPAK0N.PAK` | page decode/encode |

`python tools/tables.py species` prints the species table as TSV with names.
Encoders exist for species, stage and messages so patches can edit by field and write back.

## Findings so far (for patch writers)
- Save-data struct pointer lives in a global read by `get_player_name_ptr`; Bits are a `u32` at save+0x414
  (add function ARM9 `0x020AD83C`, cap 999,999), Tamer Points a `u32` at save+0x418 (`0x020AD8E8`).
  Script ops 122/123 add to them; the quest reward routine `0x020D627C` pays both.
- `patches/10_double_bits.py` (disabled) rewrites `0x020AD83C` in place to double every positive Bits gain,
  including shop sales and quest rewards.
- Battle rewards: overlay 2 `battle_calc_reward` (`0x02240214`) sums the per-enemy EXP (+0x20) and Bits
  (+0x24) of the 0x114-byte battle units, then applies the equipment percent bonuses (effect 0x17 EXP,
  0x16 Bits).  `battle_result_setup` (`0x02240304`) stores the EXP total and awards it,
  `battle_result_screen` (`0x02240e24`) shows it and pays the Bits.
- `patches/20_battle_rewards.py` (disabled example, not applied by default) rewrites the tail of `battle_calc_reward`: EXP +2.5% (integer
  maths, so totals under 40 gain nothing) and Bits x2.  Constants at the top of the file tune both.

## Naming more functions
`symbols/<module>.sym` holds names from Ghidra (manual). `make names` runs `tools/auto_name.py`, which writes
lower-priority guesses to `symbols/<module>.auto` from (1) library/asset strings and (2) "only called from family X"
propagation; each line records its reason. Manual names always win, and propagation grows as more manual names are added.
