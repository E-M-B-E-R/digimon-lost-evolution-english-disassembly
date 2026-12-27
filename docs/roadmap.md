# Roadmap: toward a pokecrystal / pokeemerald style project

End goal: a clean clone builds a byte-identical ROM from source alone (`make compare` against
`rom.sha1`), and every piece of game content is a human-editable source file: code as assembly or C,
data as text/JSON, graphics as PNG, audio as sequence source. No ROM is needed to build.

Today the project needs the user's own ROM, because everything not yet converted is extracted from it
into `extracted/` (about 220 MB). The conversion is therefore the main work.

## Where we are

| Area | State |
|---|---|
| Code (ARM9, ARM7, overlays) | Disassembled to `asm/`, lossless, named incrementally (Ghidra symbols) |
| Game data tables | Editable text in `data/`: species, enemies, items, skills, shops, encounters, gifts, evolution, quests |
| Text | Editable source in `text/*.tsv`, built into the MSG packs |
| Scripts | Editable source in `data/scripts/` |
| Sprites, plates, backgrounds, map pictures | PNG export and import (`make graphics`, `docs/graphics.md`); the originals stay in `extracted/` |
| Maps | Editable: walls as PNG, objects in `data/maps.txt`, exits and positions in `data/scripts/` (`docs/maps.md`) |
| Everything else (sound, effects) | Opaque blobs in `extracted/` |

Size of what is left to convert (from `extracted/data`): `SPR_NCGR.PAK` 20 MB (sprite graphics),
`sound_data.sdat` 8.8 MB, `P2D_DATA.PAK` 6.5 MB (UI), `SCRIPT_DATA_ROM.PAK` 4.6 MB (event scripts),
`MAP_NCGR/NSCR/COLL` about 5.4 MB (maps), `SPR_NANR`/`NCER`/`NCLR` about 4 MB, `BG_*` about 2 MB,
`BTLEFFPK` 1.6 MB.

## Phases

1. **Finish code coverage.** Name the remaining functions, split `asm/` into per-feature files, replace
   raw addresses in the listings with symbols/labels, and move to a layout that the linker places (so
   code can grow without hooks). Exit: code edits need no free-space bookkeeping.
2. **Scripts as source.** Turn `SCRIPT_DATA_ROM.PAK` entries into assembler-style text using
   `tools/script_ops.py`, with a reassembler. Exit: scripts round-trip byte-identically.
3. **Text as source.** Make `text/*.tsv` the only copy of the strings and rebuild the MSG packs from it
   (with pointer tables recomputed).
4. **Graphics.** Convert NCGR/NCLR/NCER/NANR sprites, backgrounds and map tiles to PNG plus small
   metadata, with a converter in `tools/` that reproduces the original bytes. Start with `SPR_*`
   (largest), then `BG_*`, `MAP_*`, `P2D_DATA`.
5. **Battle effects.** `BTLEFF.BIN` / `BTLEFFPK` as
   readable text.
6. **Audio.** Unpack the SDAT into sequences, banks and waves; store sequences as text, samples as WAV.
7. **Drop the ROM requirement.** When `extracted/` is empty, remove the extract step, keep
   `rom.sha1` as the `make compare` check, and update the README.

Every step keeps the invariant that an unedited build matches `rom.sha1`, so each conversion is checked
byte for byte before it replaces the blob.

## Legal note

Converted game content is still copyrighted by the owners of the game (`NOTICE.md`). The disassembly, scripts, tables and text are published
here, as pokecrystal and pokeemerald do. `*.nds`, `/extracted/` and `/build/` stay ignored. Publishing pictures and sound as source files
would be a new step (phases 4 and 6) and needs its own decision by the owner of this repository.
