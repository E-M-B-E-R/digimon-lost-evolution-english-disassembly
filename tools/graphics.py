#!/usr/bin/env python3
"""Export sprites and plate pictures to PNG, and put edited PNGs into the ROM (formats: docs/graphics.md).

    graphics.py export [extracted] [outdir] [--png kind number ...]   (`make graphics`: everything)
    graphics.py area <kind> <number> <out.png>   the drawable area of a picture, in white

Kinds: sprites, plates.  The build applies graphics/<kind>/NNNN*.png (pixels) and NNNN*.pal (colours).
Only pixels and colours that differ from the original are written.
"""
import math
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import png  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FOLDER = os.path.join(ROOT, "graphics")
KINDS = {"sprites": 3025, "plates": 749}
BITMAP_TABLE = 0x0211D160       # s16 per sprite: its entry in SPR_NCBR, a second copy of the tiles, or -1
TILE_UNIT = 128                 # bytes per step of a piece's tile number
SIZES = (((8, 8), (16, 16), (32, 32), (64, 64)), ((16, 8), (32, 8), (32, 16), (64, 32)),
         ((8, 16), (8, 32), (16, 32), (32, 64)))
CLEAR = -1                      # colour code of a transparent pixel; other codes are 15-bit colours
LOW, HIGH = bytes(b & 15 for b in range(256)), bytes(b >> 4 for b in range(256))


class GraphicsError(Exception):
    pass


# --- file formats ------------------------------------------------------------
def sections(d):
    """{name: offset} of the parts of a Nitro file."""
    o, n = struct.unpack_from("<HH", d, 12)
    out = {}
    for _ in range(n):
        if o + 8 > len(d):
            break
        out[bytes(d[o:o + 4])] = o
        o += struct.unpack_from("<I", d, o + 4)[0]
    return out


def tile_data(d):
    """(bits per pixel, offset, size) of the pixels of a tile file."""
    o = sections(d)[b"RAHC"] + 8
    fmt, size, off = struct.unpack_from("<I", d, o + 4)[0], *struct.unpack_from("<II", d, o + 16)
    return 4 if fmt == 3 else 8, o + off, size


def rgb(c):
    return tuple(v << 3 | v >> 2 for v in (c & 31, c >> 5 & 31, c >> 10 & 31))


def code(c):
    """15-bit colour nearest to (r, g, b)."""
    r, g, b = (int(v * 31 / 255 + 0.5) for v in c[:3])
    return r | g << 5 | b << 10


def css(c):
    return "#%02x%02x%02x" % rgb(c)


class Picture:
    """What export and import share: a sheet of palette numbers and the stored pixels behind each spot of it.

    w, h, sheet      the picture; one palette number per pixel
    palette          15-bit colours; `where[i]` is the byte offset of colour i in the palette file (None: not stored)
    group            colours per palette group: a stored pixel can only use the colours of its own group,
                     and colour 0 of every group is transparent
    """


class Plate(Picture):
    kind, cells, columns = "plates", 1, 1

    def __init__(self, get, n):
        d = get("P2D_DATA", n)
        s = sections(d)
        base = s[b"GMIF"] + 8
        parts = [struct.unpack_from("<II", d, s[b"BTAF"] + 12 + 8 * i) for i in range(3)]
        self.data_at, end = base + parts[1][0], base + parts[1][1]
        at, stop = base + parts[2][0], base + parts[2][1]
        self.w, self.h = 256, (end - self.data_at) // 256
        self.cw, self.ch = self.w, self.h
        self.sheet = bytearray(d[self.data_at:end])
        count = (stop - at) // 2
        self.palette = list(struct.unpack_from("<%dH" % count, d, at))
        self.where = [at + 2 * i for i in range(count)]
        self.group = count
        self.files = {"palette": ("P2D_DATA", n)}
        self.n = n

    def covers(self, x, y):
        return [(y * 256 + x, 0, self.sheet[y * 256 + x])]

    def store(self, rom_entry, writes):
        d = rom_entry("P2D_DATA", self.n)
        for q, v in writes.items():
            d[self.data_at + q] = v

    def redraw(self, writes):
        out = bytearray(self.sheet)
        for q, v in writes.items():
            out[q] = v
        return out


class Sprite(Picture):
    kind = "sprites"

    def __init__(self, get, n):
        self.n, self.get = n, get
        tiles = get("SPR_NCGR", n)
        self.bpp, o, size = tile_data(tiles)
        self.raw = bytes(tiles[o:o + size])
        self._cells(get("SPR_NCER", n))
        self._palette(get("SPR_NCLR", n))
        if self.bpp == 4:
            px = bytearray(2 * size)
            px[::2], px[1::2] = self.raw.translate(LOW), self.raw.translate(HIGH)
            self.px = bytes(px)
        else:
            self.px = self.raw
        x0 = min(p[0] for c in self.pieces for p in c)
        y0 = min(p[1] for c in self.pieces for p in c)
        self.cw = max(p[0] + p[2] for c in self.pieces for p in c) - x0
        self.ch = max(p[1] + p[3] for c in self.pieces for p in c) - y0
        self.origin = -x0, -y0
        self.cells = len(self.pieces)
        self.columns = max(1, min(self.cells, math.ceil(math.sqrt(self.cells * self.ch / self.cw))))
        self.w, self.h = self.cw * self.columns, self.ch * -(-self.cells // self.columns)
        self.sheet = self._draw(self.px)

    def _cells(self, d):
        o = sections(d)[b"KBEC"] + 8
        n, attr, off, _, part = struct.unpack_from("<HHIII", d, o)
        step = 16 if attr & 1 else 8
        oam = o + off + n * step
        blocks = [0] * n
        if part:                        # every cell has its own block of tiles
            first = o + part + struct.unpack_from("<I", d, o + part + 4)[0]
            blocks = [struct.unpack_from("<I", d, first + 8 * i)[0] for i in range(n)]
        self.pieces, self.bank = [], 0
        for i in range(n):
            count, _, p = struct.unpack_from("<HHI", d, o + off + i * step)
            cell = []
            for j in range(count):
                a, b, c = struct.unpack_from("<3H", d, oam + p + 6 * j)
                w, h = SIZES[a >> 14][b >> 14]
                x, y = (b & 511 ^ 256) - 256, (a & 255 ^ 128) - 128
                turned = a >> 8 & 1     # rotated by the animation: shown here as stored
                if turned and a >> 9 & 1:
                    x, y = x + w // 2, y + h // 2
                fx, fy = (0, 0) if turned else (b >> 12 & 1, b >> 13 & 1)
                start = (blocks[i] + (c & 1023) * TILE_UNIT) * 8 // self.bpp
                slot = c >> 12
                if self.bpp == 8:
                    self.bank, slot = slot, 0
                cell.append((x, y, w, h, fx, fy, start, slot))
            self.pieces.append(cell)

    def _palette(self, d):
        s = sections(d)
        o = s[b"TTLP"] + 8
        size, off = struct.unpack_from("<II", d, o + 8)
        at, slots = o + off, None
        if b"PMCP" in s:                # which palette slots the stored groups go to
            q = s[b"PMCP"] + 8
            slots = struct.unpack_from("<%dH" % struct.unpack_from("<H", d, q)[0], d, q + struct.unpack_from("<I", d, q + 4)[0])
        if self.bpp == 8:
            self.group = 256
            self.where = [at + 512 * self.bank + 2 * i for i in range(256)]
        else:
            self.group = 16
            slots = slots or range(size // 32)
            place = {slot: at + 32 * k for k, slot in enumerate(slots)}
            top = max([p[7] for c in self.pieces for p in c] + list(place)) + 1
            self.where = [place[i >> 4] + 2 * (i & 15) if i >> 4 in place else None for i in range(16 * top)]
        self.palette = [0 if w is None else struct.unpack_from("<H", d, w)[0] for w in self.where]
        self.files = {"palette": ("SPR_NCLR", self.n)}

    def corner(self, cell):
        return cell % self.columns * self.cw + self.origin[0], cell // self.columns * self.ch + self.origin[1]

    def _draw(self, px):
        out, W = bytearray(self.w * self.h), self.w
        for i, cell in enumerate(self.pieces):
            cx, cy = self.corner(i)
            for x, y, w, h, fx, fy, start, slot in reversed(cell):
                recolor = bytes(v and v + 16 * slot & 255 for v in range(256)) if slot else None
                line = 8 * w            # one row of tiles
                for r in range(h):
                    s = start + (r >> 3) * line + (r & 7) * 8
                    row = b"".join([px[k:k + 8] for k in range(s, s + line, 64)])
                    if not any(row):
                        continue
                    if fx:
                        row = row[::-1]
                    if slot:
                        row = row.translate(recolor)
                    p = (cy + y + (h - 1 - r if fy else r)) * W + cx + x
                    if 0 not in row:
                        out[p:p + w] = row
                    else:
                        for v in row:
                            if v:
                                out[p] = v
                            p += 1
        return out

    def covers(self, x, y):
        """[(stored pixel, first colour of its group, value)] of the pieces at a spot, front to back."""
        i = y // self.ch * self.columns + x // self.cw
        if i >= self.cells:
            return []
        cx, cy = self.corner(i)
        x, y, out = x - cx, y - cy, []
        for px, py, w, h, fx, fy, start, slot in self.pieces[i]:
            a, b = x - px, y - py
            if 0 <= a < w and 0 <= b < h:
                a, b = w - 1 - a if fx else a, h - 1 - b if fy else b
                q = start + ((b >> 3) * (w >> 3) + (a >> 3)) * 64 + (b & 7) * 8 + (a & 7)
                out.append((q, 16 * slot, self.px[q]))
        return out

    def _bitmap_places(self):
        """{tile pixel: pixel in the bitmap copy}: the same pieces, stored row by row instead of tile by tile."""
        out = {}
        for cell in self.pieces:
            for _, _, w, h, _, _, start, _ in cell:
                for b in range(h):
                    for a in range(w):
                        out[start + ((b >> 3) * (w >> 3) + (a >> 3)) * 64 + (b & 7) * 8 + (a & 7)] = start + b * w + a
        return out

    def store(self, rom_entry, writes):
        def put(d, spots):
            _, o, _ = tile_data(d)
            for q, v in spots:
                if self.bpp == 8:
                    d[o + q] = v
                else:
                    shift = 4 * (q & 1)
                    d[o + (q >> 1)] = d[o + (q >> 1)] & ~(15 << shift) & 255 | v << shift
        put(rom_entry("SPR_NCGR", self.n), writes.items())
        copy = rom_entry.bitmap_copy(self.n)
        if copy >= 0:
            places = self._bitmap_places()
            put(rom_entry("SPR_NCBR", copy), [(places[q], v) for q, v in writes.items()])

    def redraw(self, writes):
        px = bytearray(self.px)
        for q, v in writes.items():
            px[q] = v
        return self._draw(bytes(px))


CLASSES = {"sprites": Sprite, "plates": Plate}


# --- export ------------------------------------------------------------------
def from_extracted(ex):
    ext = {"SPR_NCGR": "ncg", "SPR_NCLR": "ncl", "SPR_NCER": "nce", "P2D_DATA": "bin"}

    def get(pak, i):
        with open(os.path.join(ex, "pak", pak, "%04d.%s" % (i, ext[pak])), "rb") as fh:
            return fh.read()
    return get


def clear_numbers(pic):
    return range(0, len(pic.palette), pic.group)


def sprite_names(ex):
    """{sprite: "agumon_field"} for the sprites listed in the species table."""
    import species_table as st
    with open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb") as fh:
        arm9 = fh.read()
    out = {}
    for r in st.load(ex):
        ids = struct.unpack_from("<6h", arm9, st.TEXT + r["text_rec"] * st.TEXT_SIZE - st.BASE)
        name = re.sub(r"[^a-z0-9]+", "_", r["name"].lower()).strip("_")
        for column, what in ((0, "field"), (2, "face"), (3, "battle"), (4, "small"), (5, "plate_outline")):
            if ids[column] >= 0:
                out.setdefault(ids[column], "%s_%s" % (name, what))
    return out


def write_pal(path, palette):
    with open(path, "w", newline="\r\n") as fh:
        fh.write("JASC-PAL\n0100\n%d\n" % len(palette))
        fh.writelines("%d %d %d\n" % rgb(c) for c in palette)


def _export_one(job):
    ex, out, kind, n, name = job
    pic = CLASSES[kind](from_extracted(ex), n)
    stem = "%04d%s" % (n, "_" + name if name else "")
    path = os.path.join(out, kind, stem)
    png.write(path + ".png", pic.w, pic.h, pic.sheet, [rgb(c) for c in pic.palette], clear_numbers(pic))
    write_pal(path + ".pal", pic.palette)
    return "%s/%s.png\t%d\t%dx%d\t%d\t%d" % (kind, stem, pic.cells, pic.cw, pic.ch, pic.columns, len(pic.palette))


def export(ex="extracted", out=None, only=None):
    import multiprocessing
    out = out or os.path.join(ex, "graphics")
    names, jobs = sprite_names(ex), []
    for kind, count in KINDS.items():
        os.makedirs(os.path.join(out, kind), exist_ok=True)
        jobs += [(ex, out, kind, n, names.get(n) if kind == "sprites" else None)
                 for n in (range(count) if only is None else [n for k, n in only if k == kind])]
    with multiprocessing.Pool(max(1, min(8, (os.cpu_count() or 2) - 1))) as pool:
        lines = pool.map(_export_one, jobs, 16)
    if only is None:
        with open(os.path.join(out, "index.txt"), "w", encoding="utf-8") as fh:
            fh.write("# file\tpictures\tsize of one\tpictures per row\tcolours\n" + "\n".join(lines) + "\n")
    print("%d pictures -> %s" % (len(lines), out))


def area(kind, n, path, ex="extracted"):
    pic = CLASSES[kind](from_extracted(ex), n)
    png.write(path, pic.w, pic.h, bytes(1 if pic.covers(x, y) else 0 for y in range(pic.h) for x in range(pic.w)),
              [(90, 90, 90), (255, 255, 255)])


# --- import ------------------------------------------------------------------
def read_pal(path, pic):
    with open(path, encoding="latin-1") as fh:
        lines = [x.strip() for x in fh if x.strip()]
    if lines[:1] != ["JASC-PAL"] or len(lines) < 3:
        raise GraphicsError("not a JASC-PAL palette")
    try:
        colors = [tuple(int(v) for v in x.split()[:3]) for x in lines[3:]]
    except ValueError:
        colors = [()]
    if any(len(c) != 3 or not all(0 <= v <= 255 for v in c) for c in colors):
        raise GraphicsError("every colour must be three numbers from 0 to 255")
    if len(colors) != len(pic.palette):
        raise GraphicsError("it has %d colours, the original has %d" % (len(colors), len(pic.palette)))
    return [code(c) for c in colors]


def codes(pic, palette):
    """Colour code of every pixel of the original picture."""
    clear = clear_numbers(pic)
    table = [CLEAR if i in clear else palette[i] & 0x7FFF for i in range(len(palette))]
    return [table[v] for v in pic.sheet]


def wanted_codes(pic, img):
    """Colour code of every pixel of the edited picture."""
    table = [code(c) if c[3] >= 128 else CLEAR for c in img.colors]
    if 0 in pic.sheet and CLEAR not in table:       # the editor dropped the transparency
        back = [pic.palette[i] & 0x7FFF for i in clear_numbers(pic)]
        real = {pic.palette[v] & 0x7FFF for v in set(pic.sheet) if v % pic.group}
        if table[img.pixels[pic.sheet.index(0)]] not in back or set(back) & real:
            raise GraphicsError("its transparency is gone: save it with a transparent background")
        table = [CLEAR if c in back else c for c in table]
    return [table[v] for v in img.pixels]


def spot(pic, i):
    x, y = i % pic.w, i // pic.w
    text = "x %d, y %d" % (x, y)
    if pic.cells > 1:
        text += " (picture %d)" % (y // pic.ch * pic.columns + x // pic.cw)
    return text


def place(pic, palette, i, want, writes, numbers):
    """Choose the stored pixels that make spot i show `want`; add them to writes. Returns an error or None."""
    spots = pic.covers(i % pic.w, i // pic.w)
    if want == CLEAR:
        options = [[(q, 0) for q, _, v in spots if v]]
    else:
        if not spots:
            return "outside", want
        front = next((k for k, s in enumerate(spots) if s[2]), 0)
        options = []
        for k in [front] + list(range(front)) + list(range(front + 1, len(spots))):
            q, base, _ = spots[k]
            if (base, want) not in numbers:
                group = palette[base:base + pic.group]
                numbers[base, want] = next((v for v in range(1, len(group)) if group[v] & 0x7FFF == want), None)
            if numbers[base, want] is not None:
                options.append([(s[0], 0) for s in spots[:k] if s[2]] + [(q, numbers[base, want])])
        if not options:
            stored = {c & 0x7FFF for j, c in enumerate(palette) if j % pic.group}
            return ("group" if want in stored else "colour"), want
    for option in options:
        if all(writes.get(q, v) == v for q, v in option) and len(dict(option)) == len(set(option)):
            writes.update(option)
            return None
    return "shared", want


def nearest(pic, palette, i, want):
    def distance(c):
        return sum((a - b) ** 2 for a, b in zip(rgb(c), rgb(want)))
    usable = [c & 0x7FFF for _, base, _ in pic.covers(i % pic.w, i // pic.w) for c in palette[base + 1:base + pic.group]]
    return css(min(usable, key=distance))


def solve(pic, palette, img):
    """({stored pixel: value}, notes) that turn the original into the edited picture."""
    have, want = codes(pic, palette), wanted_codes(pic, img)
    edited = [i for i, (a, b) in enumerate(zip(have, want)) if a != b]
    writes, numbers, bad = {}, {}, {}
    for i in edited:
        e = place(pic, palette, i, want[i], writes, numbers)
        if e:
            bad.setdefault(e, []).append(i)
    if bad:
        raise GraphicsError("; ".join(explain(pic, palette, kind, c, at) for (kind, c), at in summary(bad)))
    if not writes:
        return {}, []
    old, pic.sheet = pic.sheet, pic.redraw(writes)
    now, pic.sheet = codes(pic, palette), old
    touched = set(edited)
    wrong = [i for i in edited if now[i] != want[i]]
    if wrong:
        raise GraphicsError(explain(pic, palette, "shared", 0, wrong))
    also = sorted({i // pic.w // pic.ch * pic.columns + i % pic.w // pic.cw
                   for i, (a, b) in enumerate(zip(now, have)) if a != b and i not in touched})
    notes = ["the edit also shows in picture %s, which uses the same stored pixels" % ", ".join(map(str, also[:12]))
             + (", ..." if len(also) > 12 else "")] if also else []
    return writes, notes


def summary(bad):
    """At most one entry per kind of problem, except a few for unknown colours."""
    out, merged = [], {}
    for (kind, c), at in bad.items():
        if kind in ("outside", "shared"):
            merged.setdefault((kind, 0), []).extend(at)
        else:
            out.append(((kind, c), at))
    out.sort(key=lambda e: -len(e[1]))
    extra = len(out) - 4
    if extra > 0:
        out = out[:4] + [(("more", extra), [])]
    return out + [(k, sorted(v)) for k, v in merged.items()]


def explain(pic, palette, kind, c, at):
    if kind == "more":
        return "and %d more colours" % c
    count = "%d pixel%s, first at %s" % (len(at), "s" * (len(at) != 1), spot(pic, at[0]))
    if kind == "outside":
        return "drawn outside the area this picture can use (%s); `python3 tools/graphics.py area %s %d area.png` shows that area" % (
            count, pic.kind, pic.n)
    if kind == "shared":
        return "two places that use the same stored pixels were drawn differently (%s)" % count
    return "colour %s is %s (%s), nearest: %s" % (
        css(c), "not in the palette" if kind == "colour" else "in the palette, but this part cannot use it", count,
        nearest(pic, palette, at[0], c))


def recolored(pic, img):
    """New palette if a palette PNG has the original pixels but other colours, else None."""
    if not img.indexed or bytes(img.pixels) != bytes(pic.sheet):
        return None
    out = list(pic.palette)
    for v in set(pic.sheet):
        if v % pic.group and code(img.colors[v]) != out[v] & 0x7FFF:
            out[v] = code(img.colors[v])
    return out if out != pic.palette else None


def import_picture(pic, png_path=None, pal_path=None):
    """(new palette or None, writes, notes)."""
    palette = None
    if pal_path:
        try:
            new = read_pal(pal_path, pic)
        except GraphicsError as e:
            raise GraphicsError("%s: %s" % (rel(pal_path), e))
        new = [old if n == old & 0x7FFF else n for n, old in zip(new, pic.palette)]
        lost = [i for i, (n, old) in enumerate(zip(new, pic.palette)) if n != old and pic.where[i] is None]
        if lost:
            raise GraphicsError("%s: colour %d is not stored in the game, so it cannot be changed" % (rel(pal_path), lost[0]))
        palette = new if new != pic.palette else None
    if not png_path:
        return palette, {}, []
    try:
        img = png.read(png_path)
        if (img.w, img.h) != (pic.w, pic.h):
            raise GraphicsError("it is %dx%d, the original is %dx%d" % (img.w, img.h, pic.w, pic.h))
        if palette is None:
            new = recolored(pic, img)
            if new:
                return new, {}, []
            return (None,) + solve(pic, pic.palette, img)
        # with an edited palette the picture may be drawn in the new colours or still in the old ones
        try:
            return (palette,) + solve(pic, palette, img)
        except GraphicsError as first:
            try:
                return (palette,) + solve(pic, pic.palette, img)
            except GraphicsError:
                raise first
    except (GraphicsError, png.PngError) as e:
        raise GraphicsError("%s: %s" % (rel(png_path), e))


def rel(path):
    return os.path.relpath(path, ROOT)


def edited_files(folder=FOLDER):
    """{(kind, number): {".png": path, ".pal": path}}"""
    out, bad = {}, []
    for d, dirs, files in os.walk(folder):
        dirs.sort()
        for f in sorted(files):
            stem, ext = os.path.splitext(f)
            ext, path, kind = ext.lower(), os.path.join(d, f), os.path.relpath(d, folder)
            if ext not in (".png", ".pal") or f.startswith("."):
                continue
            m = re.match(r"(\d{4})(?!\d)", stem)
            if kind not in KINDS:
                bad.append("%s: put it in graphics/%s" % (rel(path), " or graphics/".join(KINDS)))
            elif not m or int(m.group(1)) >= KINDS[kind]:
                bad.append("%s: the name must start with the 4-digit number of the original (0000 to %04d)" % (
                    rel(path), KINDS[kind] - 1))
            elif ext in out.setdefault((kind, int(m.group(1))), {}):
                bad.append("%s: %s has the same number" % (rel(path), rel(out[kind, int(m.group(1))][ext])))
            else:
                out[kind, int(m.group(1))][ext] = path
    if bad:
        raise GraphicsError("\n".join(bad))
    return out


class RomEntries:
    def __init__(self, rom):
        self.rom = rom

    def __call__(self, pak, i):
        return self.rom.pak(pak + ".PAK").entries[i]

    def bitmap_copy(self, n):
        return struct.unpack("<h", self.rom.arm9.read(BITMAP_TABLE + 2 * n, 2))[0]


def apply(rom, folder=FOLDER, warnings=None):
    """Put the edited pictures into the ROM. Returns how many differ from the original."""
    entry, errors, count = RomEntries(rom), [], 0
    try:
        files = edited_files(folder)
    except GraphicsError as e:
        sys.exit(str(e))
    for (kind, n), f in sorted(files.items()):
        pic = CLASSES[kind](entry, n)
        try:
            palette, writes, notes = import_picture(pic, f.get(".png"), f.get(".pal"))
        except GraphicsError as e:
            errors.append(str(e))
            continue
        if warnings is not None:
            warnings += ["%s: %s" % (rel(f[".png"]), t) for t in notes]
        if writes:
            pic.store(entry, writes)
        if palette:
            d = entry(*pic.files["palette"])
            for i, c in enumerate(palette):
                if c != pic.palette[i]:
                    struct.pack_into("<H", d, pic.where[i], c)
        count += bool(writes or palette)
    if errors:
        sys.exit("\n".join(errors) + "\n%d picture(s) cannot be used" % len(errors))
    return count


def main(argv):
    if argv[1:2] == ["export"]:
        only = None
        if "--png" in argv:
            k = argv.index("--png")
            only, argv = [(argv[k + 1], int(n)) for n in argv[k + 2:]], argv[:k]
        export(*argv[2:4], only=only)
    elif argv[1:2] == ["area"] and len(argv) == 5 and argv[2] in KINDS:
        area(argv[2], int(argv[3]), argv[4])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
