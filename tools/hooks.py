#!/usr/bin/env python3
"""Hooks: add new code to the ROM and redirect existing code to it.

Source files are src/*.s.  Directives (one per line, everything else is ARM/Thumb assembly
for keystone; `;` or `@` start a comment only after a directive line is not needed - use `;`):

  @module arm9 | overlay9_NNNN    which binary the following blocks belong to (default arm9)
  @org  <addr> [arm|thumb]        assemble in place at <addr>, overwriting the existing bytes
  @free <Name> [arm|thumb]        assemble into free space; <Name> becomes a symbol
  @replace <Name> <addr> <size> [arm|thumb] [pinned]
                                  rewrite a whole function (see tools/extract_func.py)
  @hook <addr>                    run the block that follows before the ARM instruction at <addr>

@replace holds the full source of one function (labels, literal pools included).  It is assembled
back over the original <size> bytes (padded with nops) when it fits; if it grew, an ARM function is
moved to free space and its old entry becomes `ldr pc, =new`.  Thumb functions and `pinned` ones (other code
enters them mid-way) must fit.

@hook is the easy way to insert code without relocating anything: the instruction at <addr> is
replaced by a branch to a stub in free space.  The stub saves r0-r3, r12, lr and the flags, runs
your code (written in ARM, free to clobber those registers), restores them, executes the displaced
instruction and branches back to <addr>+4.  Only ARM-mode sites are supported, and the displaced
instruction must not be a branch or use the PC (checked with capstone).  Thumb code: use @org.

Inside any block, symbols (`Name` of @free blocks and every label of the asm/ listings, e.g.
`Display_02000A78`) are replaced by their plain address, so `bl MyFunc` works; to take the address
of a Thumb function for `bx`/function pointers write `.word MyFunc+1`.
Branches between ARM and Thumb need `blx`/`bx` as on real hardware; `bl` reaches +-32MB (ARM) /
+-4MB (Thumb).  Registers r4-r11 must be preserved by new functions (AAPCS).

Free space is listed in src/freespace.txt:  `<module> <addr> <size>`.  Blocks are placed word-aligned, in file
order.  Ranges must currently hold only zero bytes.  A block that fits in no range of its module goes to the extra
code block (rompatch.py): up to 128 KB that the start-up code loads after the last overlay.  It is always in memory,
so code of any module can use it.  The game's heap starts after it, so it costs only as much heap as it is long.
"""
import glob
import os
import re
import sys
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import armasm  # noqa: E402
import build_asm  # noqa: E402
from rompatch import EXTRA_BASE, EXTRA_MAX  # noqa: E402

IDENT = build_asm.IDENT
UNEDITED = re.compile(r";\s*unedited ([0-9A-F]{8})\s*$")
DIRECTIVE = re.compile(r"^\s*@(module|org|free|hook|replace)\s+(.*?)\s*(?:;.*)?$")


def checksum(b):
    """Of a @replace block: extract_func.py writes it into the file, so an untouched one can be skipped unassembled."""
    head = "%s %X %X %d %d\n" % (b["name"], b["addr"], b["size"], b["thumb"], b["pinned"])
    return "%08X" % zlib.crc32((head + b["text"].strip()).encode())


def stamp(path):
    """Add the checksum to a file that holds one unedited @replace block."""
    (b,), text = parse_sources([path]), open(path).read()
    with open(path, "w") as f:
        f.write(re.sub(r"(?m)^(@replace [^;\n]*?)\s*(;.*)?$", r"\1 ; unedited " + checksum(b), text))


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
            thumb = "thumb" in parts[1:]
            cur = dict(module=module, kind=kind, thumb=thumb, lines=[], where="%s:%d" % (path, n))
            if kind == "replace":
                cur.update(name=parts[0], addr=int(parts[1], 0), size=int(parts[2], 0), pinned="pinned" in parts)
                mark = UNEDITED.search(line)
                cur["mark"] = mark and mark.group(1)
                blocks.append(cur)
                continue
            if kind in ("org", "hook"):
                cur["addr"] = int(parts[0], 0)
            else:
                cur["name"] = parts[0]
            blocks.append(cur)
    for b in blocks:
        b["text"] = "\n".join(b["lines"])
    return blocks


def sub(text, syms):
    local = set(re.findall(r"^\s*(\.?[A-Za-z_][\w.]*):", text, re.M))
    return IDENT.sub(lambda t: "0x%x" % syms[t.group(0)] if t.group(0) in syms and t.group(0) not in local
                     else t.group(0), text)


def assemble(b, addr, syms, check=True):
    try:
        return armasm.asm(addr, sub(b["text"], syms), b["thumb"], check)
    except armasm.AsmError as e:
        sys.exit("%s: cannot assemble block: %s" % (b["where"], e))


def load_freespace(path):
    pools = {}
    if os.path.exists(path):
        for line in open(path):
            s = line.split("#")[0].split()
            if s:
                pools.setdefault(s[0], []).append([int(s[1], 0), int(s[2], 0)])
    return pools


def expand_hooks(rom, blocks):
    import capstone
    out = []
    for b in blocks:
        if b["kind"] != "hook":
            out.append(b)
            continue
        bl = (rom.arm9 if b["module"] == "arm9" else rom.overlay(
            next(i for i, o in enumerate(rom.ovl) if o["id"] == int(b["module"].split("_")[1]))))
        orig = bl.read(b["addr"], 4)
        cs = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_ARM)
        cs.detail = True
        ins = list(cs.disasm(orig, b["addr"]))
        if len(ins) != 1:
            sys.exit("%s: 0x%08X is not an ARM instruction" % (b["where"], b["addr"]))
        i = ins[0]
        if (i.group(capstone.CS_GRP_JUMP) or i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_RET)
                or "pc" in i.op_str or "r15" in i.op_str):
            sys.exit("%s: cannot displace '%s %s' (branch or PC use)" % (b["where"], i.mnemonic, i.op_str))
        name = "__hook_%08X" % b["addr"]
        body = ("    push {r0-r3, r12, lr}\n    mrs r0, cpsr\n    push {r0}\n" + b["text"] +
                "\n    pop {r0}\n    msr cpsr_f, r0\n    pop {r0-r3, r12, lr}\n    .word 0x%08x\n    b 0x%x\n"
                % (int.from_bytes(orig, "little"), b["addr"] + 4))
        out.append(dict(module=b["module"], kind="free", name=name, thumb=False, text=body, where=b["where"]))
        out.append(dict(module=b["module"], kind="org", addr=b["addr"], thumb=False, text="    b %s" % name,
                        where=b["where"], displaced=True))
    return out


def apply(rom, src_dir=None):
    src_dir = src_dir or os.path.join(ROOT, "src")
    paths = sorted(glob.glob(os.path.join(src_dir, "**", "*.s"), recursive=True))
    if not paths:
        return False
    blocks = parse_sources(paths)
    blocks = expand_hooks(rom, blocks)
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

    claimed = []  # (module, start, end, where) of the original code each block takes over

    def claim(b, addr, size, displaced=False):
        """Stop if another block or an asm/ or data/ edit already changed the bytes this block replaces."""
        for mod, s, e, where in claimed:
            if mod == b["module"] and addr < e and s < addr + size:
                sys.exit("%s: overlaps the block at %s (0x%08X)" % (b["where"], where, max(addr, s)))
        claimed.append((b["module"], addr, addr + size, b["where"]))
        bl = blob(b["module"])
        if displaced:  # @hook runs the instruction it found there, edited or not
            return
        o = addr - bl.base
        for i in range(size):
            if bl.data[o + i] != bl.orig[o + i]:
                sys.exit("%s: conflicts with an edit in asm/ or data/ at 0x%08X, which this block would overwrite. "
                         "Keep the change in one place." % (b["where"], (addr + i) & ~3))

    holders = {f["name"]: 0 for f in blocks if f["kind"] in ("free", "replace")}
    placed = []
    for b in blocks:
        if b["kind"] != "replace":
            placed.append(b)
            continue
        if b["mark"] == checksum(b):
            continue
        o = b["addr"] - blob(b["module"]).base
        if assemble(b, b["addr"], {**holders, **syms}, check=False) == blob(b["module"]).orig[o:o + b["size"]]:
            continue  # unedited extract_func.py output: nothing to replace, and asm/ or data/ edits stay
        size = len(assemble(b, b["addr"], {**holders, **syms}))
        if size <= b["size"]:
            placed.append(dict(b, kind="org", pad=b["size"] - size))
        elif b["pinned"]:
            sys.exit("%s: function grew but other code branches into the middle of it (pinned); "
                     "keep it within %d bytes" % (b["where"], b["size"]))
        elif not b["thumb"] and b["size"] >= 8:
            placed.append(dict(b, kind="free"))
            claim(b, b["addr"], b["size"])
            start, left = (b["addr"] + 8 + 3) & ~3, b["size"] - 8
            blob(b["module"]).write(b["addr"] + 8, b"\0" * left)
            pools.setdefault(b["module"], []).append([start, b["addr"] + b["size"] - start])
            placed.append(dict(module=b["module"], kind="org", addr=b["addr"], thumb=False, where=b["where"],
                               claimed=True, text="    ldr pc, [pc, #-4]\n    .word %s" % b["name"]))
        else:
            sys.exit("%s: function grew from %d to %d bytes and cannot be moved (Thumb or too small)"
                     % (b["where"], b["size"], size))
    blocks = placed

    # pass 1: size and place the free blocks
    first = extra = (len(rom.extra) + 3) & ~3       # new records of data/ come before the code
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
            b["addr"], b["extra"] = EXTRA_BASE + extra, True
            extra += (size + 3) & ~3
            if extra > EXTRA_MAX:
                sys.exit("%s: no room for %d bytes: the extra code block holds %d bytes and %d are in use"
                         % (b["where"], size, EXTRA_MAX, extra - ((size + 3) & ~3)))
        syms[b["name"]] = b["addr"]

    # pass 2: assemble for real and write
    changed = extra > first
    rom.extra += bytes(extra - len(rom.extra)) if changed else b""
    for b in blocks:
        data = assemble(b, b["addr"] & ~1, syms)
        if b.get("pad"):
            nop = armasm.NOP[b["thumb"]]
            data += nop * (b["pad"] // len(nop))
        if b.get("extra"):
            o = b["addr"] - EXTRA_BASE
            rom.extra[o:o + len(data)] = data
            continue
        bl = blob(b["module"])
        if b["kind"] == "free" and any(bl.read(b["addr"], len(data))):
            sys.exit("%s: free space at 0x%08X is not zero-filled" % (b["where"], b["addr"]))
        if b["kind"] == "org" and not b.get("claimed"):
            o = b["addr"] - bl.base
            if bl.orig[o:o + len(data)] == data:
                continue  # same as the original (e.g. an unedited src/funcs file): leave asm/ and data/ edits alone
            claim(b, b["addr"], len(data), b.get("displaced"))
        if bl.read(b["addr"], len(data)) != data:
            changed = True
        bl.write(b["addr"], data)
    return changed


def main(argv):
    from rompatch import Rom
    if len(argv) < 3:
        sys.exit(__doc__)
    rom = Rom(argv[1])
    apply(rom, argv[3] if len(argv) > 3 else None)
    print("changed:", rom.finish(argv[2]) or "none")


if __name__ == "__main__":
    main(sys.argv)
