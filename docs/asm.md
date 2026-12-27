# The disassembly (`asm/`)

`make` turns `asm/` back into the game's code. Without edits it gives the original bytes.

| Folder | Loaded at | |
|---|---|---|
| `arm9` | `0x02000000` | main program and libraries |
| `overlay9_0000`, `0001`, `0002` | `0x0223BC00` | one of them at a time; 0002 is the battle |
| `overlay9_0003`, `0004`, `0005` | `0x02264100` | one of them at a time |
| `arm7` | `0x02380000` | sound, wireless and touch screen. Not built into the ROM: the build warns if you edit it |

The files are `<module>/<category>/<category>_<start address>.s`. `INDEX.txt` in each folder lists every function (address, size, category,
name) and every file, so search there first.

## Reading it

    Sub_0207D174::
    ; arm at 0x0207D174, 0xA4 bytes
    ; calls: HeapAlloc, AllocCountInc, MiCpuFill8
    ; called from 2 known site(s)
        push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207D174 f8432de9

* After the `;` come the address and the original bytes. Notes behind `|` mark hardware registers, BIOS calls, strings and function pointers.
* A name without an address at the end (`HeapAlloc`) was given by a person or by a rule that has a reason. The reason is in
  `symbols/`.
* A name that ends in its address was made by a program: `Display_02000A78` says only which hardware it touches, and `Sub_` means
  nothing is known. `loc_` is a jump target inside a function.
* The category of a file is a rough guess too.
* The documentation writes names as they are in `symbols/` (`battle_calc_reward`); the listings show the same name as `BattleCalcReward`.
* The first 0x800 bytes of the ARM9 are the cartridge's secure area, not code.

## Editing it

* **Numbers:** change the value of a `.word`, `.hword` or `.byte` line.
* **Instructions:** change the text and delete the hex bytes after the address (`; 02000222`). The new instruction must have the same size;
  fill up with `nop`. Labels may be used.
* Keep the `; address` of every line. Code here cannot grow. To add code or make a function longer, use `src/` ([hooks](hooks.md)).

An edited module is stored uncompressed in the ROM.

### When the same thing can be edited in two places
Tables in `data/` are also raw words in `asm/`, gifts and scripted battles are also operands in `data/scripts/`, and functions in
`src/funcs/` are also in `asm/`. Edit whichever you like: the build keeps the edited copy. If both copies are edited differently it stops
and names both places.

## Names

| File | |
|---|---|
| `symbols/<module>.sym` | `<hex address> <name>`: names given by people. They always win |
| `symbols/<module>.auto` | names given by `make names` (`tools/auto_name.py`), each with its reason |
| `symbols/<module>.cmt` | `<hex address> <text>`: a comment shown above the function |

To add names, edit the `.sym` file and run `make asm`, which writes the listings again. It stops if `asm/` holds edits of the game's code,
because they would be lost; `make asm FORCE=1` goes on and keeps the old files in `build/asm_backup/`. `make verify` proves that the
listings still match the ROM.

`make names` also names functions again from the current symbols, so new names lead to more names.

With Ghidra: `extracted/ghidra/` holds the unpacked modules, with the load address in the file name, and
`tools/export_symbols.py` copies names from a running GhidraMCP server into the `.sym` files.

## Tools behind it
`tools/disasm.py` unpacks and disassembles, `tools/organize.py` splits the result into functions, names and files, `tools/verify_asm.py`
compares it with the ROM, `tools/build_asm.py` builds. `tools/extract_func.py` turns one function into an editable file in `src/funcs/`.
