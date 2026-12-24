# Patching and data tables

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
