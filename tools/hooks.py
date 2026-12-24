#!/usr/bin/env python3
"""Hooks: add new code to the ROM and redirect existing code to it.

Source files are src/*.s.  Directives (one per line, everything else is ARM/Thumb assembly
for keystone; `;` or `@` start a comment only after a directive line is not needed - use `;`):

  @module arm9 | overlay9_NNNN    which binary the following blocks belong to (default arm9)
  @org  <addr> [arm|thumb]        assemble in place at <addr>, overwriting the existing bytes
  @free <Name> [arm|thumb]        assemble into free space; <Name> becomes a symbol

Inside any block, symbols (`Name` of @free blocks and every label of the asm/ listings, e.g.
`Display_02000A78`) are replaced by their plain address, so `bl MyFunc` works; to take the address
of a Thumb function for `bx`/function pointers write `.word MyFunc+1`.
Branches between ARM and Thumb need `blx`/`bx` as on real hardware; `bl` reaches +-32MB (ARM) /
+-4MB (Thumb).  Registers r4-r11 must be preserved by new functions (AAPCS).

Free space is listed in src/freespace.txt:  `<module> <addr> <size>`.  Blocks are placed
word-aligned, in file order; an overflow aborts the build.  Ranges must currently hold only zero
bytes.  The ARM9 has no spare RAM after its image (the BSS follows immediately), so new code can only
live in such padding or dead code - run a boot test after adding a range.
"""
import glob
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import keystone as ks  # noqa: E402
import build_asm  # noqa: E402

IDENT = build_asm.IDENT
DIRECTIVE = re.compile(r"^\s*@(module|org|free)\s+(.*?)\s*(?:;.*)?$")


def parse_sources(paths):
    """-> list of blocks {module, kind, name|addr, thumb, text, where}"""
    blocks, module = [], "arm9"
    for path in paths:
        cur = None
        for n, line in enumerate(open(path), 1):
            m = DIRECTIVE.match(line)
            if not m:
                if cur is not None:
                    cur["lines"].append(line.split(";")[0].rstrip())
                elif line.split(";")[0].strip():
                    sys.exit("%s:%d: code before any @org/@free" % (path, n))
                continue
            kind, rest = m.groups()
            parts = rest.split()
            if kind == "module":
                module, cur = parts[0], None
                continue
            thumb = len(parts) > 1 and parts[1] == "thumb"
            cur = dict(module=module, kind=kind, thumb=thumb, lines=[], where="%s:%d" % (path, n))
            if kind == "org":
                cur["addr"] = int(parts[0], 0)
            else:
                cur["name"] = parts[0]
            blocks.append(cur)
    for b in blocks:
        b["text"] = "\n".join(b["lines"])
    return blocks


def sub(text, syms):
    return IDENT.sub(lambda t: "0x%x" % syms[t.group(0)] if t.group(0) in syms else t.group(0), text)


def assemble(b, addr, syms):
    k = ks.Ks(ks.KS_ARCH_ARM, ks.KS_MODE_THUMB if b["thumb"] else ks.KS_MODE_ARM)
    try:
        out, _ = k.asm(sub(b["text"], syms), addr)
    except ks.KsError as e:
        sys.exit("%s: cannot assemble block: %s" % (b["where"], e))
    return bytes(out or b"")


def load_freespace(path):
    pools = {}
    if os.path.exists(path):
        for line in open(path):
            s = line.split("#")[0].split()
            if s:
                pools.setdefault(s[0], []).append([int(s[1], 0), int(s[2], 0)])
    return pools


def apply(rom, src_dir=None):
    src_dir = src_dir or os.path.join(ROOT, "src")
    paths = sorted(glob.glob(os.path.join(src_dir, "*.s")))
    if not paths:
        return False
    blocks = parse_sources(paths)
    pools = load_freespace(os.path.join(src_dir, "freespace.txt"))
    asm_dir = os.path.join(ROOT, "asm")
    modules = {}

    def blob(name):
        if name not in modules:
            if name == "arm9":
                modules[name] = rom.arm9
            else:
                oid = int(name.split("_")[1])
                modules[name] = rom.overlay(next(i for i, o in enumerate(rom.ovl) if o["id"] == oid))
        return modules[name]

    syms = {}
    for mod in {b["module"] for b in blocks}:
        syms.update(build_asm.parse_module(os.path.join(asm_dir, mod))[1])

    # pass 1: size and place the free blocks
    for b in (b for b in blocks if b["kind"] == "free"):
        size = len(assemble(b, 0, {**{f["name"]: 0 for f in blocks if f["kind"] == "free"}, **syms}))
        for pool in pools.get(b["module"], []):
            if pool[1] >= size:
                b["addr"] = pool[0]
                step = (size + 3) & ~3
                pool[0] += step
                pool[1] -= step
                break
        else:
            sys.exit("%s: no free space for %d bytes in %s (see src/freespace.txt)" % (b["where"], size, b["module"]))
        syms[b["name"]] = b["addr"]

    # pass 2: assemble for real and write
    for b in blocks:
        data = assemble(b, b["addr"] & ~1, syms)
        bl = blob(b["module"])
        if b["kind"] == "free" and any(bl.read(b["addr"], len(data))):
            sys.exit("%s: free space at 0x%08X is not zero-filled" % (b["where"], b["addr"]))
        bl.write(b["addr"], data)
    return True


def main(argv):
    from rompatch import Rom
    if len(argv) < 3:
        sys.exit(__doc__)
    rom = Rom(argv[1])
    apply(rom, argv[3] if len(argv) > 3 else None)
    print("changed:", rom.finish(argv[2]) or "none")


if __name__ == "__main__":
    main(sys.argv)
