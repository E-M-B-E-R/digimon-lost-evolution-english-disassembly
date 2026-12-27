#!/usr/bin/env python3
"""Editable map tables: data/maps.txt (formats and meanings: docs/maps.md).

  map_data.py export [extracted_dir] [out.txt]    -> data/maps.txt
  map_data.py apply  <rom.nds> <out.nds> [txt]

A `map` record says which pictures, walls and object list a map uses (ARM9 table 0x02121F64, 262 x 8 s16).
An `objects` record is an entry of MAP_INFO.PAK: scenery sprites and moving colours.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)

PATH = os.path.join(ROOT, "data", "maps.txt")
BASE = 0x02000000
TABLE, MAPS = 0x02121F64, 262           # objects, walls, then screen, tiles, palette of the ground and of the upper layer
WARPS = 0x0215960C                      # s16 pairs (map id, script), ended by -1
SPRITE_IDS, SPRITES = 0x0211E904, 3025  # u32 per sprite: the id MAP_INFO uses for it
MAX_OBJECTS, MAX_CYCLES = 16, 8         # what the game's loops handle
PAKS = ("MAP_INFO", "MAP_COLL", "MAP_NSCR", "MAP_NCGR", "MAP_NCLR", "MAP_NSCR", "MAP_NCGR", "MAP_NCLR")
COUNTS = {"MAP_COLL": 212, "MAP_NSCR": 349, "MAP_NCGR": 310, "MAP_NCLR": 193}
DEPTH = ("front", "normal", "back")
UPPER = ("over", "under", "map")
LAYERS = ("ground", "upper")
MOVES = ("loop", "swing")
HEAD = """# Maps: what each map is made of.  Edit, then `make`.  `make maps` draws the result.  See docs/maps.md.
#
# map <row>
#     objects, walls   numbers of an `objects` record below and of a picture in graphics/walls/
#     ground, upper    screen, tiles and palette of the two pictures (upper: or none)
# objects <number>
#     characters       over or under the upper picture
#     object           sprite, x, y, animation, depth (front, normal, back), over/under the upper picture (or map: like characters)
#     cycle            moving colours: loop or swing, colour group, first and last colour, frames per step, places per step
#     unused           values the game does not read
#
# Records you delete keep the original values, and so do settings, except that an `objects` record lists all of its
# objects and cycles: delete a line to remove one.
"""


class MapError(ValueError):
    pass


# --- names -------------------------------------------------------------------
def script_maps(arm9):
    """{script: map id} from the table the game uses for warps."""
    out, o = {}, WARPS - BASE
    while True:
        m, s = struct.unpack_from("<2h", arm9, o)
        if m == -1:
            return out
        out.setdefault(s, m)
        o += 4


def records(stage):
    """{map id: (row of the map table, place name number or -1)} from entry 0 of STAGE_DATA."""
    out = {}
    for o in range(0, len(stage) - 63, 64):
        r = struct.unpack_from("<16i", stage, o)
        out.setdefault(r[0], (r[1], r[5]))
    return out


class Places:
    """Place names of map rows and scripts."""

    def __init__(self, arm9, stage, strings):
        self.records, self.strings = records(stage), strings
        self.scripts = script_maps(arm9)

    @classmethod
    def from_rom(cls, rom):
        import tables
        page = tables.decode_msg_page(bytes(rom.pak("MSG/MESPAK01.PAK").entries[3]))
        return cls(rom.arm9.data, bytes(rom.pak("STAGE_DATA.PAK").entries[0]), page)

    @classmethod
    def from_extracted(cls, ex):
        import pak
        import tables

        def entry(name, i):
            with open(os.path.join(ex, "data", name), "rb") as fh:
                d = fh.read()
            return bytes(pak.read_entry(d, pak.entries(d)[i]))
        with open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb") as fh:
            return cls(fh.read(), entry("STAGE_DATA.PAK", 0), tables.decode_msg_page(entry("MSG/MESPAK01.PAK", 3)))

    def of_map(self, map_id):
        n = self.records.get(map_id, (0, -1))[1]
        return " ".join(self.strings[n].split()) if 0 <= n < len(self.strings) else ""

    def of_script(self, script):
        return self.of_map(self.scripts.get(script))

    def rows(self):
        """{row: "Chip Forest, map 2061, script 0045"}"""
        script, out = {}, {}
        for s, m in self.scripts.items():
            script.setdefault(m, s)
        for m, (row, _) in self.records.items():
            parts = [self.of_map(m), "map %d" % m, "script %04d" % script[m] if m in script else ""]
            out.setdefault(row, ", ".join(p for p in parts if p))
        return out


# --- MAP_INFO entries <-> text -------------------------------------------------
def unpack_info(d, sprites):
    """{"characters": 0/1, "unused": [...], "object": [...], "cycle": [...]}"""
    magic, version, a, under, b, x, y, n1, o1, n2, o2 = struct.unpack_from("<4sI2B3h4I", d)
    cycles = []
    for i in range(n1):
        move, slot, first, last, frames, _, step, _, _, _ = struct.unpack_from("<4bhhbbhI", d, o1 + 16 * i)
        cycles.append((move, slot, first, last, frames, step))
    objects = []
    for i in range(n2):
        h, x1, y1, anim, depth, upper, _ = struct.unpack_from("<I3h2bI", d, o2 + 16 * i)
        objects.append((sprites.index(h), x1, y1, anim, depth, upper))
    return {"characters": under, "unused": [a, b, x, y], "object": objects, "cycle": cycles}


def pack_info(v, sprites):
    n1, n2 = len(v["cycle"]), len(v["object"])
    a, b, x, y = v["unused"]
    out = struct.pack("<4sI2B3h4I", b"IPAM", 1, a, v["characters"], b, x, y, n1, 32 if n1 else 0, n2,
                      32 + 16 * n1 if n2 else 0)
    for move, slot, first, last, frames, step in v["cycle"]:
        out += struct.pack("<4bhhbbhI", move, slot, first, last, frames, 0, step, 0, 0, 0)
    for n, x1, y1, anim, depth, upper in v["object"]:
        out += struct.pack("<I3h2bI", sprites[n], x1, y1, anim, depth, upper, 0)
    return out


def word(words, v):
    return words[v] if 0 <= v < len(words) else str(v)


def show_info(n, v, users):
    out = ["", "objects %d%s" % (n, "  # %s" % users if users else ""),
           "    characters  %s" % word(UPPER, v["characters"])]
    out += ["    object      %d  %d %d  %d  %s %s" % (*o[:4], word(DEPTH, o[4]), word(UPPER, o[5])) for o in v["object"]]
    out += ["    cycle       %s %d  %d %d  %d %d" % (word(MOVES, c[0]), *c[1:]) for c in v["cycle"]]
    return out + ["    unused      %d %d %d %d" % tuple(v["unused"])]


def show_map(row, r, name):
    upper = "none" if r[5] == -1 else "%d %d %d" % r[5:8]
    return ["", "map %d%s" % (row, "  # %s" % name if name else ""),
            "    objects  %d" % r[0], "    walls    %d" % r[1], "    ground   %d %d %d" % r[2:5], "    upper    %s" % upper]


# --- parsing -------------------------------------------------------------------
def number(tok, lo, hi, what):
    try:
        v = int(tok, 0)
    except ValueError:
        raise MapError("%s must be a number, not '%s'" % (what, tok))
    if not lo <= v <= hi:
        raise MapError("%s must be %d to %d, not %s" % (what, lo, hi, tok))
    return v


def choice(tok, words, what):
    if tok.lower() in words:
        return words.index(tok.lower())
    raise MapError("%s must be %s, not '%s'" % (what, " or ".join(words), tok))


def want(vals, names, key):
    if len(vals) != len(names):
        raise MapError("%s takes %d value%s: %s" % (key, len(names), "s"[:len(names) != 1], ", ".join(names)))


def parse_map_line(key, vals, rec, counts):
    if key in ("objects", "walls"):
        want(vals, ["a number"], key)
        i = key == "walls"
        rec[i] = number(vals[0], 0, counts[i] - 1, key)
    elif key in LAYERS:
        at = 2 if key == "ground" else 5
        if key == "upper" and [v.lower() for v in vals] == ["none"]:
            rec[5] = rec[6] = rec[7] = -1
            return
        want(vals, ["screen", "tiles", "palette"], key)
        for i, what in enumerate(("screen", "tiles", "palette")):
            rec[at + i] = number(vals[i], 0, counts[at + i] - 1, what)
    else:
        raise MapError("unknown setting '%s' for a map; it can be objects, walls, ground or upper" % key)


def parse_info_line(key, vals, rec):
    if key == "characters":
        want(vals, ["over or under"], key)
        rec[key] = choice(vals[0], UPPER[:2], key)
    elif key == "object":
        want(vals, ["sprite", "x", "y", "animation", "depth", "over/under/map"], key)
        rec.setdefault(key, []).append((
            number(vals[0], 0, SPRITES - 1, "sprite"), number(vals[1], -32768, 32767, "x"),
            number(vals[2], -32768, 32767, "y"), number(vals[3], 0, 255, "animation"),
            choice(vals[4], DEPTH, "depth"), choice(vals[5], UPPER, "the last value")))
    elif key == "cycle":
        want(vals, ["loop or swing", "colour group", "first colour", "last colour", "frames per step", "places per step"], key)
        first = number(vals[2], 0, 15, "first colour")
        rec.setdefault(key, []).append((
            choice(vals[0], MOVES, "the first value"), number(vals[1], 0, 15, "colour group"), first,
            number(vals[3], first, 15, "last colour"), number(vals[4], 1, 127, "frames"),
            number(vals[5], -15, 15, "places per step")))
    elif key == "unused":
        want(vals, ["4 numbers"] * 4, key)
        rec[key] = [number(v, -32768 if i else 0, 32767 if i else 255, key) for i, v in enumerate(vals)]
    else:
        raise MapError("unknown setting '%s' for objects; it can be characters, object, cycle or unused" % key)


def parse(path, originals):
    """({row: [8 numbers]}, {number: info}) of the records in the file; originals = the same for the whole game."""
    rows, infos = originals
    counts = [len(infos), *(COUNTS[p] for p in PAKS[1:])]
    maps, objects, bad, cur, seen = {}, {}, [], None, set()
    with open(path, encoding="utf-8-sig") as fh:
        for n, line in enumerate(fh, 1):
            s = line.split("#")[0].split()
            if not s:
                continue
            key, vals = s[0].lower(), s[1:]
            try:
                if not line[0].isspace() and key in ("map", "objects"):
                    cur = None
                    want(vals, ["a number"], key)
                    limit = len(rows if key == "map" else infos)
                    i = number(vals[0], 0, limit - 1, key)
                    out = maps if key == "map" else objects
                    if i in out:
                        raise MapError("%s %d is in the file twice" % (key, i))
                    out[i] = list(rows[i]) if key == "map" else {}
                    cur, seen = (key, out[i]), set()
                    continue
                if not line[0].isspace():
                    cur = None
                    raise MapError("expected `map <row>` or `objects <number>`, not '%s'" % key)
                if cur is None:
                    continue
                if key in seen and key not in ("object", "cycle"):
                    raise MapError("'%s' is set twice" % key)
                seen.add(key)
                if cur[0] == "map":
                    parse_map_line(key, vals, cur[1], counts)
                else:
                    parse_info_line(key, vals, cur[1])
            except MapError as e:
                bad.append("%s:%d: %s" % (os.path.relpath(path, ROOT), n, e))
    # a record that is present lists all of its objects and cycles; the rest keeps the original value
    for i, rec in objects.items():
        for key, limit in (("object", MAX_OBJECTS), ("cycle", MAX_CYCLES)):
            if len(rec.setdefault(key, [])) > limit:
                bad.append("%s: objects %d has %d %s lines; the game handles %d" % (
                    os.path.relpath(path, ROOT), i, len(rec[key]), key, limit))
        objects[i] = {**infos[i], **rec}
    if bad:
        raise MapError("\n".join(bad[:20] + (["... and %d more" % (len(bad) - 20)] if len(bad) > 20 else [])))
    return maps, objects


# --- the original game -----------------------------------------------------------
def map_rows(arm9):
    return [struct.unpack_from("<8h", arm9, TABLE - BASE + 16 * m) for m in range(MAPS)]


def sprite_ids(arm9):
    return struct.unpack_from("<%dI" % SPRITES, arm9, SPRITE_IDS - BASE)


def picture_size(screen):
    import graphics
    return graphics.Screen.read_entries(screen)[:2]


def export(ex=None, out=PATH):
    ex = ex or os.path.join(ROOT, "extracted")
    with open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb") as fh:
        arm9 = fh.read()
    names, rows, ids = Places.from_extracted(ex).rows(), map_rows(arm9), sprite_ids(arm9)
    L = HEAD.rstrip("\n").split("\n")
    for m, r in enumerate(rows):
        L += show_map(m, r, names.get(m))
    folder = os.path.join(ex, "pak", "MAP_INFO")
    for f in sorted(os.listdir(folder)):
        with open(os.path.join(folder, f), "rb") as fh:
            d = fh.read()
        n = int(f[:4])
        v = unpack_info(d, ids)
        if pack_info(v, ids) != d:
            sys.exit("MAP_INFO entry %d does not round-trip" % n)
        users = [m for m, r in enumerate(rows) if r[0] == n]
        L += show_info(n, v, "map %s" % ", ".join(map(str, users)))
    os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
    with open(out, "w", encoding="utf-8") as fh:
        fh.write("\n".join(L) + "\n")
    print("wrote %s (%d maps)" % (out, len(rows)))


def apply(rom, path=PATH):
    if not os.path.exists(path):
        return False
    rows, ids = map_rows(rom.arm9.orig), sprite_ids(rom.arm9.orig)
    pak = rom.pak("MAP_INFO.PAK")
    changed = False
    try:
        maps, objects = parse(path, (rows, [unpack_info(pak.orig[i], ids) for i in range(len(pak.orig))]))
        for m, r in maps.items():
            if tuple(r) == rows[m]:
                continue
            size = picture_size(rom.pak("MAP_NSCR.PAK").orig[r[2]])
            upper = size if r[5] < 0 else picture_size(rom.pak("MAP_NSCR.PAK").orig[r[5]])
            walls = struct.unpack_from("<2I", rom.pak("MAP_COLL.PAK").orig[r[1]])
            if not size == upper == walls:
                raise MapError("%s: map %d: the ground is %dx%d, the upper picture %dx%d and the walls %dx%d; the game needs "
                               "the same size" % (os.path.relpath(path, ROOT), m, *size, *upper, *walls))
            rom.arm9.write(TABLE + 16 * m, struct.pack("<8h", *r))
            changed = True
        for i, v in objects.items():
            d = pack_info(v, ids)
            if d != pak.orig[i]:
                pak.entries[i][:] = d
                changed = True
    except MapError as e:
        sys.exit(str(e))
    return changed


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(*argv[2:4])
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, *argv[4:5])
        print("changed:", rom.finish(argv[3]) or "none")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
