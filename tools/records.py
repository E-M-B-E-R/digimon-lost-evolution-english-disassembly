"""Named-field text format shared by data/enemies.txt, items.txt, skills.txt and species.txt.

    enemy 0  # Numemon
        species            Numemon
        level              5
        hp                 90

* A record starts at the margin with the table's word and an id; its fields follow, one per line.
* A value is a number (decimal or 0x hex), a word such as `rookie`, or a species or skill name.
* A name shared by several entries needs the number instead.  `none` is an empty skill slot.
* Fields and records that are left out keep the original game's value.
* `#` starts a comment.

Names are the original game's; a name you gave something in text/MESPAK00.tsv works too.  Fields called unk_XX
(XX = byte offset in the record, hex) are not understood yet.
"""
import difflib
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import species_table  # noqa: E402
import tables  # noqa: E402

BASE = 0x02000000
SKILLS, SKILL_SIZE, SKILL_COUNT, SKILL_NAME = 0x0212D9C0, 0x1E, 650, 0x1A
NONE = 0xFFFF
CODES = {"u8": "B", "s8": "b", "u16": "H", "s16": "h", "u32": "I"}
MAX_ERRORS = 20


class Names:
    """Species and skill names <-> ids."""

    def __init__(self, arm9, strings):
        self.arm9, self.strings = bytes(arm9), strings
        self.msgs = {"species": {}, "skill": {}}   # kind -> {id: name message id}
        for sid in range(species_table.IDS):
            s, t = struct.unpack_from("<II", self.arm9, species_table.INDEX + sid * 8 - BASE)
            if NONE not in (s & NONE, t & NONE):
                self.msgs["species"][sid] = self._u16(species_table.TEXT + t * species_table.TEXT_SIZE + 0xE)
        for i in range(SKILL_COUNT):
            self.msgs["skill"][i] = self._u16(SKILLS + i * SKILL_SIZE + SKILL_NAME)
        self.ids = {k: self._index(k, self.message) for k in self.msgs}
        self.new = None

    @classmethod
    def from_extracted(cls, ex=None):
        ex = ex or os.path.join(ROOT, "extracted")
        with open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb") as f:
            return cls(f.read(), tables._names(ex))

    @classmethod
    def from_rom(cls, rom):
        """From the original game, whatever has been edited in `rom` so far."""
        if not hasattr(rom, "record_names"):
            pak = rom.pak("MSG/MESPAK00.PAK")
            rom.record_names = cls(rom.arm9.orig, tables.decode_msg_page(pak.orig[0]))
        return rom.record_names

    def _u16(self, addr):
        return struct.unpack_from("<H", self.arm9, addr - BASE)[0]

    def message(self, mid):
        return " ".join(self.strings[mid].split()) if mid < len(self.strings) else "?"

    def _index(self, kind, text_of):
        out = {}
        for i, mid in self.msgs[kind].items():
            out.setdefault(text_of(mid).casefold(), []).append(i)
        return out

    def _renamed(self):
        """Index of the names in text/MESPAK00.tsv, read only when an original name does not match."""
        if self.new is None:
            import text_data
            path = os.path.join(text_data.DEFAULT_DIR, text_data.file_name(0) + ".tsv")
            text = {k[1]: v[0] for k, v in text_data.parse(path, 0).items()} if os.path.exists(path) else {}
            self.new = {k: self._index(k, lambda m: " ".join(text.get(m, "").split())) for k in self.msgs}
        return self.new

    def name(self, kind, i):
        return self.message(self.msgs[kind][i]) if i in self.msgs[kind] else "?"

    def show(self, kind, i):
        """(value, comment) for an id: its name, or the number when the name is not unique or unusable."""
        if i == NONE and kind == "skill":
            return "none", ""
        name = self.name(kind, i)
        if len(self.ids[kind].get(name.casefold(), ())) == 1 and "#" not in name and _int(name) is None:
            return name, ""
        return str(i), name

    def find(self, kind, text):
        if text.casefold() == "none" and kind == "skill":
            return NONE
        v = _int(text)
        if v is not None:
            if v in self.msgs[kind] or (v == NONE and kind == "skill"):
                return v
            raise ValueError("there is no %s %s" % (kind, text))
        key = " ".join(text.split()).casefold()
        got = self.ids[kind].get(key) or self._renamed()[kind].get(key)
        if not got:
            raise ValueError("no %s is called '%s'%s" % (kind, text, self._hint(kind, key)))
        if len(got) > 1:
            raise ValueError("%d %s entries are called '%s'; use the number: %s" % (
                len(got), kind, text, ", ".join(map(str, got))))
        return got[0]

    def _hint(self, kind, key):
        near = difflib.get_close_matches(key, list(self.ids[kind]), 1)
        return "; did you mean '%s'?" % self.name(kind, self.ids[kind][near[0]][0]) if near else ""


def _int(text):
    try:
        return int(text, 0)
    except ValueError:
        return None


class Field:
    """name, storage type, then how it is written: None (decimal), "hex", "skill", "species", "message4" (a string
    of text/MESPAK04.tsv) or a tuple of words for the values 0, 1, 2, ..."""

    def __init__(self, name, code, style=None):
        self.name, self.code, self.style = name, CODES[code], style
        self.size = struct.calcsize(self.code)
        bits = self.size * 8
        self.lo, self.hi = (-(1 << bits - 1), (1 << bits - 1) - 1) if code[0] == "s" else (0, (1 << bits) - 1)

    def show(self, v, names):
        if self.style in ("skill", "species"):
            return names.show(self.style, v)
        if self.style == "hex":
            return "0x%0*X" % (self.size * 2, v), ""
        if self.style == "message4":
            return str(v), "text/MESPAK04.tsv %d:%02d" % divmod(v, 50)
        if isinstance(self.style, tuple) and v < len(self.style):
            return self.style[v], ""
        return str(v), ""

    def parse(self, text, names):
        if self.style in ("skill", "species"):
            return names.find(self.style, text)
        v = _int(text)
        if isinstance(self.style, tuple):
            if text.lower() in self.style:
                return self.style.index(text.lower())
            if v is None:
                raise ValueError("'%s' is not one of: %s" % (text, ", ".join(self.style)))
        if v is None:
            raise ValueError("'%s' is not a number" % text)
        if not self.lo <= v <= self.hi:
            raise ValueError("%s is out of range (%d to %d)" % (text, self.lo, self.hi))
        return v


class Table:
    def __init__(self, word, stem, addr, size, count, fields, head, title):
        self.word, self.stem, self.addr, self.size, self.count = word, stem, addr, size, count
        self.fields = [Field(*f) for f in fields]
        self.by_name = {f.name: f for f in self.fields}
        self.format = "<" + "".join(f.code for f in self.fields)
        self.head, self.title = head, title
        self.path = os.path.join(ROOT, "data", stem + ".txt")
        assert struct.calcsize(self.format) == size and len(self.by_name) == len(self.fields)

    # ---- records <-> text
    def unpack(self, raw):
        return dict(zip(self.by_name, struct.unpack(self.format, raw)))

    def pack(self, values):
        return struct.pack(self.format, *(values[f.name] for f in self.fields))

    def original(self, names, rec):
        o = self.addr + rec * self.size - BASE
        return self.unpack(names.arm9[o:o + self.size])

    def render(self, rec, values, names, note=None):
        title = self.title(names, rec, values)
        L = ["%s %d  # %s" % (self.word, rec, title if note is None else note)]
        for f in self.fields:
            text, comment = f.show(values[f.name], names)
            L.append("    %-18s %s%s" % (f.name, text, "  # " + comment if comment else ""))
        return L

    def header(self):
        return ["# " + h if h else "#" for h in self.head + [
            "Edit, then `make build`.  Names work instead of numbers; fields you delete keep the original value.",
            "The format is described in docs/data_tables.md."]]

    def parse(self, txt, names):
        """{record id: {field: value}} for what the file holds.  Stops with every bad line listed."""
        out, bad, cur, where = {}, [], None, {}
        shown = os.path.relpath(txt) if os.path.abspath(txt).startswith(os.getcwd() + os.sep) else txt
        with open(txt, encoding="utf-8-sig") as fh:
            lines = fh.read().split("\n")
        for n, line in enumerate(lines, 1):
            s = line.split("#")[0].split(None, 1)
            if not s:
                continue
            key, val = s[0], s[1].strip() if len(s) > 1 else ""
            try:
                if _int(key) is not None:
                    sys.exit("%s:%d: this file uses the old layout (rows of numbers).\n"
                             "Convert it, keeping your edits, with: make convert" % (shown, n))
                if key == self.word:
                    cur = None
                    rec = _int(val)
                    if rec is None or not 0 <= rec < self.count:
                        raise ValueError("expected `%s <0 to %d>`" % (self.word, self.count - 1))
                    if rec in out:
                        raise ValueError("%s %d is already at line %d" % (self.word, rec, where[rec]))
                    cur = out[rec] = {}
                    where[rec] = n
                    continue
                f = self.by_name.get(key)
                if f is None:
                    if not line[0].isspace():
                        cur = None                 # most likely a misspelled record line: skip its fields
                    near = difflib.get_close_matches(
                        key, [self.word] + [f for f in self.by_name if not f.startswith("unk_")], 1)
                    raise ValueError("unknown field '%s'%s" % (key, "; did you mean '%s'?" % near[0] if near else ""))
                if cur is None:
                    if not out and not bad:
                        raise ValueError("'%s' comes before any `%s <id>` line" % (key, self.word))
                    continue                       # fields of a record whose own line was bad
                if key in cur:
                    raise ValueError("'%s' is set twice in this record" % key)
                if not val:
                    raise ValueError("'%s' has no value" % key)
                cur[key] = f.parse(val, names)
            except ValueError as e:
                bad.append("%s:%d: %s" % (shown, n, e))
        if bad:
            more = len(bad) - MAX_ERRORS
            sys.exit("\n".join(bad[:MAX_ERRORS] + (["... and %d more" % more] if more > 0 else [])))
        return out

    def load(self, names, txt=None):
        """Every record as {field: value}: the file's values over the original ones."""
        txt = txt or self.path
        edits = self.parse(txt, names) if os.path.exists(txt) else {}
        return {r: {**self.original(names, r), **edits.get(r, {})} for r in range(self.count)}

    # ---- commands
    def export(self, ex, out):
        names = Names.from_extracted(ex)
        L = self.header()
        for rec in range(self.count):
            L += [""] + self.render(rec, self.original(names, rec), names)
        os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
        with open(out, "w", encoding="utf-8") as f:
            f.write("\n".join(L) + "\n")
        print("wrote %s (%d records)" % (out, self.count))

    def apply(self, rom, txt=None):
        txt = txt or self.path
        if not os.path.exists(txt):
            return False
        names, blob = Names.from_rom(rom), rom.arm9
        before = bytes(blob.data)
        for rec, edits in self.parse(txt, names).items():
            addr = self.addr + rec * self.size
            blob.write(addr, self.pack({**self.unpack(bytes(blob.read(addr, self.size))), **edits}))
        return bytes(blob.data) != before

    def main(self, argv, doc):
        if len(argv) >= 2 and argv[1] == "export":
            self.export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
                        argv[3] if len(argv) > 3 else self.path)
        elif len(argv) >= 4 and argv[1] == "apply":
            from rompatch import Rom
            rom = Rom(argv[2])
            self.apply(rom, argv[4] if len(argv) > 4 else None)
            print("changed:", rom.finish(argv[3]) or "none")
        else:
            sys.exit(doc)
