#!/usr/bin/env python3
"""Build a ROM from the asm/ sources.

Also applies the code in src/ (hooks.py), the event scripts (script_asm.py), the game text (text_data.py) and every
data/*.txt table.

Some bytes can be edited in more than one place (a table in data/ is also `.word`s in asm/, a gift is also a
script operand).  Each source is compared with the original ROM: the edited one wins over the unedited one,
and two different edits of the same place stop the build.

Usage: build_asm.py <base.nds> <out.nds> [asm_dir]

Every module (arm9, overlay9_NNNN) is reassembled from its listing and written back
into the base ROM; modules whose bytes did not change are left untouched, so an
unmodified tree reproduces the original ROM exactly.

Editing rules
  * `.word` / `.hword` / `.byte` lines: just change the value.
  * Instruction lines carry the original encoding after the address
    (`; 02000220 0bdf`).  To change an instruction, edit its text and DELETE the
    hex bytes (keep `; 02000220`).  The line is then assembled with keystone and must
    keep the same size as the original (use `nop` to pad).
  * Labels (`Name::`, `.loc_XXXXXXXX`) may be used as operands of edited lines.
"""
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import armasm  # noqa: E402
from rompatch import Rom  # noqa: E402
import data_text  # noqa: E402
import gifts  # noqa: E402
import graphics  # noqa: E402
import sound  # noqa: E402
import item_gifts  # noqa: E402
import map_data  # noqa: E402
import script_asm  # noqa: E402
import species_data  # noqa: E402
import enemy_data  # noqa: E402
import item_data  # noqa: E402
import text_data  # noqa: E402
import skill_data  # noqa: E402
import checks  # noqa: E402
import shop_data  # noqa: E402
import quest_data  # noqa: E402
import item_effect_data  # noqa: E402
import evolution_data  # noqa: E402
import evolution_req_data  # noqa: E402
import battles  # noqa: E402

INSN = re.compile(r"^\s+(\S+)(?:\s+(.*?))?\s*; ([0-9A-F]{8})(?: ([0-9a-f]+))?$")
DATA = {".word": 4, ".hword": 2, ".byte": 1}
LABEL = re.compile(r"^(\.?[A-Za-z_][\w.]*)::?$")
IDENT = re.compile(r"\.?[A-Za-z_][\w.]*")


def parse_module(moddir):
    """Return (pieces, labels).  pieces: addr -> bytes | ('asm', mnemonic, operands, thumb)."""
    files = sorted(os.path.join(d, f) for d, _, fs in os.walk(moddir) for f in fs if f.endswith(".s"))
    pieces, labels, pending = {}, {}, []
    for path in files:
        thumb = False
        for ln, line in enumerate(open(path), 1):
            line = line.rstrip("\n")
            s = line.strip()
            if s == ".thumb":
                thumb = True
            elif s == ".arm":
                thumb = False
            m = LABEL.match(line)
            if m:
                pending.append(m.group(1))
                continue
            m = INSN.match(line)
            if not m:
                continue
            mn, op, addr, raw = m.groups()
            a = int(addr, 16)
            for name in pending:
                labels[name] = a
            pending = []
            if a in pieces:
                sys.exit("%s:%d: address %s is already used by an earlier line" % (path, ln, addr))
            if mn in DATA:
                try:
                    pieces[a] = int(op or "", 16).to_bytes(DATA[mn], "little")
                except (ValueError, OverflowError):
                    sys.exit("%s:%d: %s needs one hexadecimal number from 0x0 to 0x%X, not '%s'"
                             % (path, ln, mn, 256 ** DATA[mn] - 1, op or ""))
            elif raw:
                pieces[a] = bytes.fromhex(raw)
            else:
                pieces[a] = ("asm", mn, op or "", thumb, "%s:%d" % (path, ln))
    return pieces, labels


def assemble(piece, addr, labels):
    _, mn, op, thumb, where = piece
    op = IDENT.sub(lambda t: "0x%x" % labels[t.group(0)] if t.group(0) in labels else t.group(0), op)
    try:
        return armasm.asm(addr, "%s %s" % (mn, op), thumb)
    except armasm.AsmError as e:
        sys.exit("%s: cannot assemble '%s %s': %s" % (where, mn, op, e))


def build_module(moddir):
    pieces, labels = parse_module(moddir)
    out, pos = bytearray(), min(pieces)
    base = pos
    for a in sorted(pieces):
        if a != pos:
            sys.exit("%s: the line for address %08X is missing or cannot be read (the next one is %08X). Every line must "
                     "keep its `; address`" % (moddir, pos, a) if a > pos else
                     "%s: the line at %08X overlaps the one before it" % (moddir, a))
        p = pieces[a]
        if isinstance(p, tuple):
            p = assemble(p, a, labels)
            nxt = [x for x in sorted(pieces) if x > a]
            size = (nxt[0] - a) if nxt else len(p)
            if len(p) != size:
                sys.exit("%s: edited instruction at 0x%08X is %d bytes, original slot is %d"
                         % (moddir, a, len(p), size))
        out += p
        pos += len(p)
    return base, bytes(out)


def diff_words(a, b, base):
    """Addresses of the 4-byte words that differ between two equally long images."""
    out = []
    for p in range(0, len(a), 4096):
        if a[p:p + 4096] != b[p:p + 4096]:
            out += [base + o for o in range(p, min(p + 4096, len(a)), 4) if a[o:o + 4] != b[o:o + 4]]
    return out


def find_line(moddir, addr):
    """"path:line" of the listing line(s) that hold the word at `addr`."""
    want = re.compile("; (%s)( |$)" % "|".join("%08X" % (addr + i) for i in range(4)))
    for d, _, fs in os.walk(moddir):
        for f in sorted(fs):
            if f.endswith(".s"):
                for n, line in enumerate(open(os.path.join(d, f)), 1):
                    if want.search(line):
                        return "%s:%d" % (os.path.join(d, f), n)
    return "%s 0x%08X" % (moddir, addr)


# Tables stored inside a code module, which asm/ also lists as raw words
MODULE_TABLES = [(enemy_data, "enemies"), (item_data, "items"), (skill_data, "skills"),
                 (item_effect_data, "item_effects"), (shop_data, "shops"), (evolution_data, "evolution"),
                 (evolution_req_data, "evolution_requirements"), (species_data, "species"), (map_data, "maps")]

RECORD_TABLES = (enemy_data, item_data, skill_data, item_effect_data, species_data)   # these can also give warnings

def module_blob(rom, name):
    if name == "arm9":
        return rom.arm9
    oid = int(name.split("_")[1])
    return rom.overlay(next(i for i, o in enumerate(rom.ovl) if o["id"] == oid))


def main(rom_path, out_path, asm_dir="asm"):
    checks.read_rom(rom_path)
    rom = Rom(rom_path)
    changed, warnings, conflicts = [], [], []
    names = [n for n in sorted(os.listdir(asm_dir)) if os.path.isdir(os.path.join(asm_dir, n))]
    blobs = {n: module_blob(rom, n) for n in names if n == "arm9" or n.startswith("overlay9_")}

    owner = {}  # (module, word address) -> data file that edited it
    for tool, stem in MODULE_TABLES:
        before = {n: bytes(b.data) for n, b in blobs.items()}
        if tool.apply(rom, warnings=warnings) if tool in RECORD_TABLES else tool.apply(rom):
            path = "data/%s.txt" % stem
            changed.append(path)
            for n, b in blobs.items():
                owner.update({(n, a): path for a in diff_words(before[n], b.data, b.base)})

    for name in names:
        moddir = os.path.join(asm_dir, name)
        base, data = build_module(moddir)
        if name == "arm7":
            off, size = rom.u32(0x30), rom.u32(0x3C)
            if data != bytes(rom.buf[off:off + size]):
                warnings.append("asm/arm7 is edited, but ARM7 is not rebuilt yet: those edits are NOT in the ROM")
        if name not in blobs:
            continue
        blob = blobs[name]
        if blob.base != base or len(blob.data) != len(data):
            sys.exit("%s: size/base mismatch with the ROM (0x%X/%d vs 0x%X/%d)"
                     % (name, base, len(data), blob.base, len(blob.data)))
        edits = diff_words(blob.orig, data, base)
        for a in edits:
            o = a - base
            new, cur = data[o:o + 4], bytes(blob.data[o:o + 4])
            if cur != new and cur != blob.orig[o:o + 4]:
                conflicts.append("%s: 0x%08X is also edited in %s (asm %s, table %s, original %s)" % (
                    find_line(moddir, a), a, owner.get((name, a), "data/"),
                    *("0x%08X" % int.from_bytes(x, "little") for x in (new, cur, blob.orig[o:o + 4]))))
            blob.data[o:o + 4] = new
        if edits:
            changed.append(name)
    if conflicts:
        sys.exit("\n".join(conflicts[:20]) + "\n%d conflicting word(s): change one of the two files back" % len(conflicts))

    import hooks
    if hooks.apply(rom):
        changed.append("src/*.s hooks" + (", %d bytes in the extra code block" % len(rom.extra) if rom.extra else ""))
    # scripts first: gifts/item_gifts/battles merge into operands of the same script files
    for tool, path in [(data_text, "data/encounters.txt"), (script_asm, "data/scripts"), (gifts, "data/gifts.txt"),
                       (item_gifts, "data/item_gifts.txt"), (battles, "data/battles.txt"),
                       (quest_data, "data/quests.txt")]:
        if tool.apply(rom, warnings=warnings) if tool is script_asm else tool.apply(rom):
            changed.append(path)
    # after evolution_req_data, which regenerates some descriptions: a string edited by hand wins
    if text_data.apply(rom, warnings=warnings):
        changed.append("text")
    pictures = graphics.apply(rom, warnings=warnings)
    if pictures:
        changed.append("graphics (%d)" % pictures)
    songs = sound.apply(rom, warnings=warnings)
    if songs:
        changed.append("sound (%d)" % songs)
    rom.finish(out_path)
    if len(rom.buf) > 0x4000000:
        warnings.append("the ROM is %.1f MB; above 64 MB some flashcards and emulators may refuse it" % (len(rom.buf) / 0x100000))
    print("built %s (modules changed: %s)" % (out_path, ", ".join(changed) or "none"))
    for w in warnings:
        print("WARNING: " + w, file=sys.stderr)


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    main(*sys.argv[1:4])
