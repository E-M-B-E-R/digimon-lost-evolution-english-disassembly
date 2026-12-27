# Adding code (hooks)

`src/*.s` holds new code; `make build` assembles it (`tools/hooks.py`) after the `asm/` modules.

```
@module arm9                 ; or overlay9_0002
@free MyRoutine arm          ; new code, placed in src/freespace.txt ranges; `MyRoutine` is a symbol
    add r0, r0, #5
    bx  lr

@org 0x020A0410 arm          ; overwrite existing code in place with a jump to it
    ldr pc, =MyRoutine       ; (or `b`/`bl MyRoutine` when in range)
    .word MyRoutine
```
Any label of the `asm/` listings (e.g. `Display_02000A78`) can be used as an operand; edited code keeps working
after the listings are renamed only if the label name is updated.  Preserve r4-r11 in new functions.
Thumb functions need `.word Name+1` when their address is stored for `bx`.

## Free space
The ARM9 has no spare RAM after its image (BSS follows directly), so new code must live in padding.
`src/freespace.txt` lists zero-filled candidates with no pointers into them.  The build refuses to place
code over non-zero bytes or to overflow a range.  This is a pragmatic first step; larger additions would need
the ARM9 autoload/BSS layout reworked (not done).  Always boot-test a build that uses it.

## `@hook` and `@replace`

- `@hook <addr>` (ARM only) replaces the instruction at `<addr>` with a branch to a stub in free space. The stub saves r0-r3, r12, lr and flags, runs your code, restores them, runs the displaced instruction and returns to `addr+4`. Branches, calls, returns and PC-relative instructions cannot be displaced.
- `@replace <Name> <addr> <size> [arm|thumb] [pinned]` replaces a whole function. If the new code fits it is nop-padded. If an ARM function grows it moves to free space and the old entry jumps to it. Thumb and `pinned` functions must fit.
- `python tools/extract_func.py <module> <Name|0xADDR>` writes a verified, editable `src/funcs/<Name>.s`. Edit it, then `make build`. Functions that do not disassemble cleanly are refused.

The ARM9 is ARMv5TE. The build refuses instructions it does not have, such as `movw`/`movt`, `uxtb` or `cbz`, because
they freeze the DS. The usual cause is an immediate that is not an encodable rotated byte (`mov r0, #286`). Use
`ldr r0, =286`, or build it with two instructions (`mov r0, #0x100` / `add r0, r0, #0x1E`).

A block that would overwrite an edit made in `asm/`, `data/` or another block also stops the build. An unedited
`src/funcs/*.s` file is ignored, so it never undoes an edit elsewhere.
