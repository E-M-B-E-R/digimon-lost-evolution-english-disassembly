# Digimon Story: Lost Evolution (English patched) – disassembly

Tooling and disassembly for `Digimon Story - Lost Evolution Patched.nds`
(game code `BLEJ`). The ROM itself is **never committed** (`*.nds` is git-ignored);
place your own copy in the repo root (SHA-1 in `rom.sha1`).

## Layout
- `tools/nds.py` – splits the ROM into header, ARM9/ARM7, overlays, FNT/FAT, banner and
  all data files (`extracted/`, git-ignored), and rebuilds a byte-identical ROM.
- `tools/disasm.py` – BLZ-decompresses ARM9 and overlays, then disassembles ARM/Thumb by
  recursive descent into `asm/*.s` (unreached bytes are emitted as `.word`/`.hword`/`.byte`).
- `tools/verify_asm.py` – proves the listings are lossless.
- `asm/` – `arm9.s` (0x02000000), `arm7.s` (0x02380000), `overlay9_0000..0005.s`.
  Overlays 0–2 share RAM base 0x0223BC00, 3–5 share 0x02264100.

## Usage
```
make setup   # venv with capstone
make         # extract, disassemble, verify, rebuild ROM and check SHA-1
```

## Notes / next steps
Labels are auto-generated (`loc_XXXXXXXX`); naming functions, splitting the ARM9 by
module and building with a real ARM toolchain are future work. The first 0x800 bytes of
ARM9 are the secure-area header, not code.
