# Digimon Story: Lost Evolution (English patched) – disassembly

Tooling and disassembly for `Digimon Story - Lost Evolution Patched.nds`
(game code `BLEJ`). The ROM itself is **never committed** (`*.nds` is git-ignored);
place your own copy in the repo root (SHA-1 in `rom.sha1`).

New to ROM hacking? Start with [the tutorial](docs/tutorial.md): six small edits you can see in the first minutes of the game.

## Layout
- `tools/nds.py` – splits the ROM into header, ARM9/ARM7, overlays, FNT/FAT, banner and
  all data files (`extracted/`, git-ignored), and rebuilds a byte-identical ROM.
- `tools/disasm.py` – BLZ-decompresses ARM9 and overlays, disassembles ARM/Thumb by
  recursive descent (unreached bytes become `.word`/`.hword`/`.byte`).
- `tools/organize.py` – splits the listing into functions, classifies and names them
  (hardware registers via constant tracking, BIOS SWIs, CP15, strings, thunk/memcpy/strlen
  shapes, call-graph propagation) and writes chunk files with explanatory comments.
- `tools/pak.py` – unpacks the game's `2.01` PAK archives (LZSS) into
  `extracted/pak/` (`make pak`); formats are described in `docs/data_formats.md`.
- `tools/script_dis.py`, `tools/script_ops.py` – disassemble the event scripts in
  `SCRIPT_DATA_ROM.PAK` into `extracted/scripts/` (`make scripts`); see `docs/script_vm.md`.
- `tools/rompatch.py`, `tools/tables.py`, `patches/` – apply scripted patches (code, data files,
  PAK entries, text) and write a new ROM (`make patched`); table decoders; see `docs/patching.md`.
- `tools/verify_asm.py` – proves the chunked listings are lossless.
- `asm/<module>/` – one directory per binary (`arm9` @0x02000000, `arm7` @0x02380000,
  `overlay9_0000..0005`; overlays 0–2 share RAM base 0x0223BC00, 3–5 share 0x02264100).
  Files are named `NNN_<category>_<start>.s` (e.g. `017_timer_02031E7C.s`);
  `INDEX.txt` lists every function (address, size, category, name) and every file.

### Reading the asm
Each function has a header with category, size, hardware/BIOS/string usage, callees and
caller count. Inline `| note` comments mark hardware registers, BIOS calls, CP15 ops,
strings and function pointers. Names such as `display_02002420`, `strlen_0201E9F8`,
`thunk_...`, `bios_div_...` come from heuristics and are guesses, not ground truth;
`sub_` means unidentified. Categories are applied per function and smoothed along
addresses, so a file is only "mostly" its category.

### Symbols from Ghidra
`symbols/<module>.sym` (`<hex address> <name>`) holds names assigned in Ghidra. Run
`tools/export_symbols.py` with GhidraMCP serving the program (it merges into the file),
then `make asm verify` (before making code edits in `asm/`): `organize.py` uses these names in the listings and `INDEX.txt`.

## Quick start
You need your own copy of the (English-patched) ROM: game code `BLEJ`, SHA-1
`085f670ee12c7c20c06ba7930958f96d4b590690` (also in `rom.sha1`). It is never committed.
```
cp /path/to/your.rom "Digimon Story - Lost Evolution Patched.nds"   # or: make ROM=/path/to/rom.nds ...
make setup     # Python packages, in .venv/
make init      # once: extract the ROM, rebuild it untouched and check the SHA-1
make           # build your hack: asm/ + src/ + data/ + text/ + graphics/  ->  build/asm_rom.nds (same as `make build`)
make comments  # refresh the dialogue/name comments in data/scripts after editing text/ or data/
make graphics  # write sprites, plates, backgrounds, maps and walls as PNG to extracted/graphics/
make maps      # build, then draw every map with walls, exits and positions marked to build/maps/
make patch NAME=my-hack   # build, then write build/my-hack.bps, a patch to share your hack without the ROM
make export    # re-export every data/*.txt table from the ROM into build/export/ (data/ untouched)
make convert   # turn old-layout data tables (enemies, items, skills, ...) into named fields (keeps your edits)
```
### What you need
Git, GNU make and Python 3.9 or newer (tested with 3.9, 3.12 and 3.14). The build uses about 500 MB of disk space. The package versions are fixed in
`requirements.txt` and `requirements-asm.txt`.

| System | |
|---|---|
| Linux (x86-64) | Developed and tested here. On Ubuntu and Debian: `sudo apt install git make python3 python3-venv` |
| Windows | Use WSL: run `wsl --install` in PowerShell, restart, open Ubuntu and follow the Linux steps there. Clone into your Linux home folder (`~`), not `/mnt/c`, which is much slower. In Explorer the files are under `\\wsl.localhost\Ubuntu\home`; the emulator can stay a Windows program |
| macOS | `xcode-select --install` gives you git, make and Python |

Windows and macOS have not been tested yet. Reports are welcome.

#### Other systems
The assembler package `keystone-engine` has no ready-made version for Macs with Apple chips or for ARM Linux. There, `make setup` prints a
note and everything works except editing code (`asm/` and `src/`). You can try to compile the package yourself with
`.venv/bin/pip install -r requirements-asm.txt` (it needs CMake and a C++ compiler).

Typical hacking loop: edit `text/*.tsv` (dialogue, names), `data/*.txt` (encounters, gifts), `asm/` (instructions/data) or
`src/*.s` (new code), run `make build`, boot `build/asm_rom.nds` in an emulator.
`make build` with no edits reproduces the original ROM (SHA-1 above).

`make` never overwrites your files. Only `make asm` rewrites `asm/` from the original ROM (needed after changing
`symbols/`); it stops if `asm/` holds code or data edits. `make asm FORCE=1` overrides that, and the replaced files are
kept in `build/asm_backup/` (`make clean` deletes them).

### When the same thing can be edited in two places
Tables in `data/` are also raw words in `asm/`, gifts and scripted battles are also operands in `data/scripts/`, and
functions in `src/funcs/` are also in `asm/`. Edit whichever you like: the build keeps the edited copy. If both
copies are edited differently it stops and names both places.

`asm/arm7` is not built into the ROM yet; the build prints a warning if you edit it.

## Building a ROM from the asm
`make build` reassembles `asm/` into `build/asm_rom.nds` (an unmodified tree gives a
ROM identical to the original: SHA-1 in `rom.sha1`). Edit `.word`/`.hword`/`.byte` values
directly; to change an instruction, edit its text and delete the hex bytes after the address
(`; 02000222`) - it is then assembled with keystone and must keep its size (pad with `nop`).
Labels may be used as operands. Edited modules are written back uncompressed. See
`tools/build_asm.py`. ARM7 is not rebuilt from asm yet.

### Editable data
`make build` also applies these files:
- `text/MESPAK00-05.tsv` (`tools/text_data.py export`): every string of the game, keyed by message id: dialogue (03), names (00),
  menus (01), descriptions (02, 04). Strings can get longer and new ones can be added (`docs/text_system.md`).
- `graphics/{sprites,plates,backgrounds,maps,walls}/` (`make graphics`): copies of the exported PNG and palette files. Only what you
  changed is written (`docs/graphics.md`).
- `data/maps.txt` (`tools/map_data.py export`): pictures, walls, scenery objects and moving colours of every map. Exits and
  positions are at the end of each `data/scripts/*.s` (`docs/maps.md`).
- `data/encounters.txt` (`tools/data_text.py export`): map records, drop rows and wild-encounter
  tables of `STAGE_DATA.PAK`. Changing an enemy id changes which Digimon appear (`docs/encounters.md`).
- `docs/battle_animation.md`: how fast HP/MP bars drain (editable float constant), battle UI and death animations, and other battle timers.
- `docs/field_movement.md`: how the player, following Digimon and NPCs move on the field.
- `data/item_gifts.txt` (`tools/item_gifts.py export`): every constant `give_item` (op 121) site in the event scripts.
- `data/scripts/*.s` (`tools/script_asm.py export`): every event script as editable assembly; `make build` re-assembles them (code can be appended, see `docs/script_vm.md`).
- `data/gifts.txt` (`tools/gifts.py export`): every `give_digimon`/`scan_rate_set` in the event
  scripts (starters, partners, farm friends) with its species and level operands.
- `data/items.txt` (`tools/item_data.py export`): the 953 item records (name, price, ...; `docs/items.md`).
- `data/shops.txt` (`tools/shop_data.py export`): the 12 shop records and 18 stock lists (item ids; `docs/items.md`).
- `data/quests.txt` (`tools/quest_data.py export`): the 52 quest reward records (items, counts, Bits; `docs/items.md`).
- `data/evolution.txt` (`tools/evolution_data.py export`): the 35 Digivolution tree lines and their node grids (`docs/digimon_data.md`).
- `data/evolution_requirements.txt` (`tools/evolution_req_data.py export`): per-species Digivolution conditions (level, stats, friendship, revived/befriended Digimon, items) (`docs/digimon_data.md`).
- `data/item_effects.txt` (`tools/item_effect_data.py export`): the per-category item effect records (heal amounts, equipment stats; `docs/items.md`).
- `data/skills.txt` (`tools/skill_data.py export`): the 650 skill records (`docs/skills.md`).
- `data/enemies.txt` (`tools/enemy_data.py export`): the 582 enemy records (species, level, HP, stats,
  skills, Bits/EXP rewards) that wild enemy ids point to (`docs/enemies.md`).
- `data/battles.txt` (`tools/battles.py export`): the 189 scripted boss/tamer battles (script op 101) and
  which enemy ids stand in each formation slot (`docs/enemies.md`).
- `data/species.txt` (`tools/species_data.py export`): the 376 species stat records (base stats, stage,
  family, growth class, skills) from ARM9 `0x021325EC`; the species each record belongs to is in the comment.

The enemy, item, item effect, skill and species files use named fields, and species and skills can be written by name
(`docs/data_tables.md`). If your fork still has them as rows of numbers, run `make convert`.

### Adding code
`src/*.s` (`@free` / `@org` blocks, see `docs/hooks.md`) is assembled by `make build`. There is
room for about 130 KB of new code; the build finds the place for it.

- `@hook <addr>` patches one ARM instruction with a trampoline into your code.
- `@replace <Name> <addr> <size>` replaces a whole function (it moves to free space if it grows).
- `python tools/extract_func.py <module> <Name>` turns an existing function into an editable,
  verified `src/funcs/<Name>.s` (the wild-encounter and reward functions are already extracted).

To help with the project itself, see [CONTRIBUTING.md](CONTRIBUTING.md).

## License
The tools and documentation are under the [MIT license](LICENSE). The game's own code, data and text are not covered by it and belong to their
owners. This is an unofficial fan project; see [NOTICE.md](NOTICE.md).

## Notes / next steps
Next steps for ROM hacking:
1. Free-space ranges passed a marker test in melonDS; keep re-checking as more code is added.
2. Extract and verify more functions (`EncounterStructInit` failed; the battle code in overlay 2 is mostly untouched).
3. Name the remaining battle-setup ops and the `unk_` fields of the data tables.
4. Automatic relocation of `bl`/literal pools so more functions can grow safely.

Local labels are `loc_XXXXXXXX`; refining names, functions, splitting the ARM9 by
module and building with a real ARM toolchain are future work. The first 0x800 bytes of
ARM9 are the secure-area header, not code.
