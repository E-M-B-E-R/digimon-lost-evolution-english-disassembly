#!/usr/bin/env python3
"""Editable scripted battles: script op 101 (battle_set_enemies), 189 sites in SCRIPT_DATA_ROM.PAK.

  battles.py export [extracted_dir] [out.txt]    -> data/battles.txt
  battles.py apply  <rom.nds> <out.nds> [txt]

Line format (everything after '#' is a comment):
  <script> <offset> battle_enemies <e0> <e1> <e2> <e3> <e4>
Op 101 fills the enemy slots of the next battle started by op 96: operand i is the enemy id (an index into
the enemy records of data/enemies.txt, see docs/enemies.md) placed in formation slot i, or -1 for an empty
slot.  Boss and tamer fights are set up this way; wild fights (no op 101) are rolled from
data/encounters.txt instead.  Only the five operands can be changed.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import script_dis  # noqa: E402
import species_table  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "battles.txt")
OP = 101
NARGS = 5
PAK_NAME = "SCRIPT_DATA_ROM.PAK"
ENEMY_TABLE, ENEMY_SIZE, ENEMY_COUNT = 0x0213782C, 0x38, 582


def enemy_names(ex):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    spec = {r["id"]: r["name"] for r in species_table.load(ex)}
    out = {}
    for i in range(ENEMY_COUNT):
        sid = struct.unpack_from("<h", arm9, ENEMY_TABLE + i * ENEMY_SIZE - species_table.BASE)[0]
        out[i] = spec.get(sid, "?")
    return out


def export(ex, out):
    names = enemy_names(ex)
    d = os.path.join(ex, "pak", "SCRIPT_DATA_ROM")
    L = ["# Scripted battles (script op 101).  <script> <offset> battle_enemies <e0..e4>  # enemy names",
         "# Enemy ids index data/enemies.txt; -1 = empty slot.  Edit, then `make build`.  See docs/enemies.md."]
    n = 0
    for f in sorted(os.listdir(d)):
        raw = open(os.path.join(d, f), "rb").read()
        if raw[:4] != b"daeh":
            continue
        s = script_dis.Script(raw)
        for pc, (op, args) in sorted(s.insns.items()):
            if op == OP and len(args) == NARGS:
                who = ", ".join(names.get(a, "?") if a >= 0 else "-" for a in args)
                L.append("%d 0x%X battle_enemies %s  # %s" % (int(f[:4]), pc, " ".join(str(a) for a in args), who))
                n += 1
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d sites)" % (out, n))


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    p = rom.pak(PAK_NAME)
    for n, line in enumerate(open(txt), 1):
        s = line.split("#")[0].split()
        if not s:
            continue
        try:
            idx, pc = int(s[0]), int(s[1], 0)
            if s[2] != "battle_enemies":
                raise ValueError
            args = [int(x, 0) for x in s[3:]]
            if len(args) != NARGS or any(not -1 <= a < ENEMY_COUNT for a in args):
                raise ValueError
            ent = p.entries[idx]
            assert struct.unpack_from("<I", ent, pc)[0] == OP
            struct.pack_into("<%di" % NARGS, ent, pc + 4, *args)
        except (ValueError, IndexError, AssertionError, struct.error):
            sys.exit("%s:%d: bad or stale line: %s" % (txt, n, line.strip()))
    return p.dirty()


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        print("changed:", rom.finish(argv[3]) or "none")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
