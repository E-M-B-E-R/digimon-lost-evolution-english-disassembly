#!/usr/bin/env python3
"""Editable text form of the wild-encounter data (STAGE_DATA.PAK) and its build step.

  data_text.py export [extracted_dir] [out.txt]    -> data/encounters.txt
  data_text.py apply  <rom.nds> <out.nds> [txt]    -> apply the text file to a ROM

Text format (comments start with '#', numbers are decimal or 0x hex, -1 = none):
  map  <16 words>                       one per map record  (see encounters.py for the fields)
  drop <6 x (chance_per_mille item)>    one per drop row
  stage <id> <h0> <h1>                  starts the encounter table of stage <id> (PAK entry id+2); h0<h1 set how often battles trigger
    <enemy> <cond1> <cond2> <cond3> <cond4> <weight> <drop_row>
Only stages listed in the file are rewritten, and only if they differ from the ROM.
Order of `map`/`drop` lines is the table order.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import encounters  # noqa: E402
import species_table  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "encounters.txt")
PAK_NAME = "STAGE_DATA.PAK"


def fmt(words):
    return " ".join(str(encounters.s32(w)) for w in words)


def export(ex, out):
    names = {r["id"]: r["name"] for r in species_table.load(ex)}
    maps, drops, stages = encounters.load(ex)
    L = ["# Wild encounter data (STAGE_DATA.PAK).  Edit, then `make build`.  See docs/encounters.md.",
         "# map: id, ?, ?, default_stage, ?, ?, ?, ?, flags, ?, ?, ?, cond1, cond2, group_size, group_percent"]
    for m in maps:
        L.append("map  " + fmt(m))
    L += ["", "# drop: 6 x (chance in 1/1000, item id)"]
    for d in drops:
        L.append("drop " + fmt(d))
    L += ["", "# stage <id> <h0> <h1> (battle frequency: h0/h1 = min/max per-frame step value, bigger = more battles), then: enemy cond1 cond2 cond3 cond4 weight drop_row",
          "# cond: -1 none, n>0 flag n must be set, n<0 flag -n must be clear"]
    for sid, st in stages.items():
        if st["kind"] != "records":
            continue
        L.append("")
        L.append("stage %d %d %d" % (sid - 2, *st["header"]))
        for r in st["records"]:
            L.append("  %s  # %s" % (fmt(r), names.get(r[0], "special/boss id")))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d maps, %d drop rows, %d stages)" % (out, len(maps), len(drops), len(stages)))


def parse(path):
    maps, drops, stages, cur = [], [], {}, None
    for n, line in enumerate(open(path), 1):
        s = line.split("#")[0].split()
        if not s:
            continue
        try:
            if s[0] == "map":
                v = [int(x, 0) & 0xFFFFFFFF for x in s[1:]]
                assert len(v) == 16
                maps.append(v)
            elif s[0] == "drop":
                v = [int(x, 0) & 0xFFFFFFFF for x in s[1:]]
                assert len(v) == 12
                drops.append(v)
            elif s[0] == "stage":
                sid, h0, h1 = (int(x, 0) for x in s[1:4])
                cur = stages[sid + 2] = {"kind": "records", "header": (h0, h1), "records": []}
            else:
                v = [int(x, 0) & 0xFFFFFFFF for x in s]
                assert len(v) == 7 and cur is not None
                cur["records"].append(tuple(v))
        except (ValueError, AssertionError):
            sys.exit("%s:%d: bad line: %s" % (path, n, line.strip()))
    return maps, drops, stages


def apply(rom, txt=DEFAULT_TXT):
    """Apply the text file to an open rompatch.Rom; returns True if anything changed."""
    import tables
    if not os.path.exists(txt):
        return False
    maps, drops, stages = parse(txt)
    p = rom.pak(PAK_NAME)
    if maps:
        p.entries[0][:] = b"".join(struct.pack("<16I", *m) for m in maps)
    if drops:
        p.entries[1][:] = b"".join(struct.pack("<12I", *d) for d in drops)
    for i, st in stages.items():
        p.entries[i][:] = tables.encode_stage(st)
    return p.dirty()


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        ex = argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted")
        export(ex, argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        print("changed:", rom.finish(argv[3]) or "none")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
