# Digimon Story: Lost Evolution – disassembly

Everything you need to make a ROM hack of the English-patched *Digimon Story: Lost Evolution* (Nintendo DS): the game's code, dialogue,
scripts, maps, tables and pictures as files you can edit, and one command that builds them into a ROM.

**New to ROM hacking? Start with [the tutorial](docs/tutorial.md):** six small edits you can see in the first minutes of the game.
All other pages are listed in the [documentation index](docs/README.md).

**Made a ROM hack with this?** Tell us about it in the [Discussions tab](https://github.com/E-M-B-E-R/digimon-lost-evolution-english-disassembly/discussions)!
Share it as a patch (`make patch`), never as a ROM.

The ROM is not included. You need your own copy with the English patch: game code `BLEJ`, SHA-1
`085f670ee12c7c20c06ba7930958f96d4b590690`.

## Quick start

    cp /path/to/your.rom "Digimon Story - Lost Evolution Patched.nds"
    make setup     # once: Python packages, in .venv/
    make init      # once: check and extract the ROM
    make           # build your hack -> build/asm_rom.nds

Edit a file, run `make`, open `build/asm_rom.nds` in an emulator. Without edits the result is exactly the original ROM.
`make` never changes your files.

## What you can edit

| You want to change | Edit | Read |
|---|---|---|
| Dialogue, names, descriptions, menus | `text/*.tsv` | [text_system](docs/text_system.md) |
| Digimon stats, skills of a species | `data/species.txt`, `data/skills.txt` | [digimon_data](docs/digimon_data.md), [skills](docs/skills.md) |
| Digivolution tree and conditions | `data/evolution.txt`, `data/evolution_requirements.txt` | [digimon_data](docs/digimon_data.md) |
| Digimon you receive | `data/gifts.txt` | [digimon_data](docs/digimon_data.md) |
| Enemies, bosses and tamer battles | `data/enemies.txt`, `data/battles.txt` | [enemies](docs/enemies.md) |
| Wild encounters and drops | `data/encounters.txt` | [encounters](docs/encounters.md) |
| Items, shops, quest rewards, item pickups | `data/items.txt`, `item_effects.txt`, `shops.txt`, `quests.txt`, `item_gifts.txt` | [items](docs/items.md) |
| Scenes and events | `data/scripts/*.s` | [script_vm](docs/script_vm.md) |
| Maps: walls, exits, positions, scenery | `graphics/walls/`, `data/scripts/*.s`, `data/maps.txt` | [maps](docs/maps.md) |
| Sprites, DigiPlates, backgrounds, map pictures | `graphics/` | [graphics](docs/graphics.md) |
| Music, sound effects | `sound/` | [sound](docs/sound.md) |
| The game's code | `src/`, `asm/` | [hooks](docs/hooks.md), [asm](docs/asm.md) |

Not editable yet: battle effects, movies.

## Commands

| Command | |
|---|---|
| `make` | build your hack |
| `make patch NAME=my-hack` | build, then write `build/my-hack.bps`, a file to share your hack without the ROM ([patching](docs/patching.md)) |
| `make graphics` | write all pictures as PNG to `extracted/graphics/` |
| `make sound` | write all music and sounds as text, MIDI and WAV to `extracted/sound/` |
| `make maps` | build, then draw every map with walls, exits and positions to `build/maps/` |
| `make flags` | write the [list of event flags](docs/flag_list.md) again |
| `make comments` | refresh the dialogue, names, flag names and command names shown in `data/scripts/` after editing `text/` or `data/` |
| `make export` | write fresh copies of all tables, scripts and text to `build/export/` and `build/export_text/`, to compare with yours |
| `make convert` | update data files of an older fork to the current layout, keeping its edits |

## What you need
Git, GNU make, Python 3.9 or newer (tested with 3.9, 3.12 and 3.14) and about 500 MB of disk space.

| System | |
|---|---|
| Linux (x86-64) | Developed and tested here. On Ubuntu and Debian: `sudo apt install git make python3 python3-venv` |
| Windows | Use WSL: run `wsl --install` in PowerShell, restart, open Ubuntu and follow the Linux steps there. Clone into your Linux home folder (`~`), not `/mnt/c`, which is much slower. In Explorer the files are under `\\wsl.localhost\Ubuntu\home`; the emulator can stay a Windows program |
| macOS | `xcode-select --install` gives you git, make and Python |

Windows and macOS have not been tested yet. Reports are welcome.

### Other systems
The assembler package `keystone-engine` has no ready-made version for Macs with Apple chips or for ARM Linux. There, `make setup` prints a
note and everything works except editing code (`asm/` and `src/`). You can try to compile the package yourself with
`.venv/bin/pip install -r requirements-asm.txt` (it needs CMake and a C++ compiler).

## Help and license
To help with the project, see [CONTRIBUTING.md](CONTRIBUTING.md); it also explains how to update a fork.

The tools and documentation are under the [MIT license](LICENSE). The game's own code, data and text are not covered by it and belong to
their owners. This is an unofficial fan project; see [NOTICE.md](NOTICE.md).
