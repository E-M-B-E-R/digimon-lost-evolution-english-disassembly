"""Named-field text format shared by data/enemies.txt, items.txt, item_effects.txt, skills.txt and species.txt.

    enemy 0  # Numemon
        species            Numemon
        level              5
        hp                 90

* A record starts at the margin with the table's word and an id; its fields follow, one per line.
* A value is a number (decimal or 0x hex), a word such as `rookie`, or a species, skill or trait name.
* A name shared by several entries needs the number instead.  `none` is an empty skill or trait slot.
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
import checks  # noqa: E402
import species_table  # noqa: E402
import tables  # noqa: E402

BASE = 0x02000000
SKILLS, SKILL_SIZE, SKILL_COUNT, SKILL_NAME = 0x0212D9C0, 0x1E, 650, 0x1A
TRAITS, TRAIT_SIZE, TRAIT_COUNT, TRAIT_NAME = 0x02124948, 10, 72, 6
CAN_BE_NONE = ("skill", "trait")
NONE = 0xFFFF
CODES = {"u8": "B", "s8": "b", "u16": "H", "s16": "h", "u32": "I"}
MAX_ERRORS = 20


class Names:
    """Species, skill and trait names <-> ids."""

    def __init__(self, arm9, strings):
        self.arm9, self.strings = bytes(arm9), strings
        self.msgs = {"species": {}, "skill": {}, "trait": {}}   # kind -> {id: name message id}
        for sid in range(species_table.IDS):
            s, t = struct.unpack_from("<II", self.arm9, species_table.INDEX + sid * 8 - BASE)
            if NONE not in (s & NONE, t & NONE):
                self.msgs["species"][sid] = self._u16(species_table.TEXT + t * species_table.TEXT_SIZE + 0xE)
        for i in range(SKILL_COUNT):
            self.msgs["skill"][i] = self._u16(SKILLS + i * SKILL_SIZE + SKILL_NAME)
        for i in range(TRAIT_COUNT):
            self.msgs["trait"][i] = self._u16(TRAITS + i * TRAIT_SIZE + TRAIT_NAME)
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
        if i == NONE and kind in CAN_BE_NONE:
            return "none", ""
        name = self.name(kind, i)
        if len(self.ids[kind].get(name.casefold(), ())) == 1 and "#" not in name and _int(name) is None:
            return name, ""
        return str(i), name

    def find(self, kind, text):
        if text.casefold() == "none" and kind in CAN_BE_NONE:
            return NONE
        v = _int(text)
        if v is not None:
            if v in self.msgs[kind] or (v == NONE and kind in CAN_BE_NONE):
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
    """name, storage type, then how it is written: None (decimal), "hex", "skill", "species", "trait", "message4" (a string
    of text/MESPAK04.tsv), "amount" (`300` or `50%`; bit 0 = percent), a tuple of words for the values 0, 1, 2, ...
    or a list of words for bits 0, 1, 2, ... (written `beast bird`, `all` or `none`).  `limits`: the lowest and highest
    number the game can use, when the storage type holds more."""

    def __init__(self, name, code, style=None, limits=None):
        self.name, self.code, self.style = name, CODES[code], style
        self.size = struct.calcsize(self.code)
        bits = self.size * 8
        self.lo, self.hi = (-(1 << bits - 1), (1 << bits - 1) - 1) if code[0] == "s" else (0, (1 << bits) - 1)
        self.lo, self.hi = limits or (self.lo, self.hi)

    def show(self, v, names):
        if self.style in ("skill", "species", "trait"):
            return names.show(self.style, v)
        if self.style == "hex":
            return "0x%0*X" % (self.size * 2, v), ""
        if self.style == "message4":
            return str(v), "text/MESPAK04.tsv %d:%02d" % divmod(v, 50)
        if self.style == "amount":
            return "%d%s" % (v >> 1, "%" if v & 1 else ""), ""
        if isinstance(self.style, tuple) and v < len(self.style):
            return self.style[v], ""
        if isinstance(self.style, list):
            if v >> len(self.style):
                return "0x%04X" % v, ""
            on = [w for i, w in enumerate(self.style) if v >> i & 1]
            return "all" if on == self.style else " ".join(on) or "none", ""
        return str(v), ""

    def parse(self, text, names):
        if self.style in ("skill", "species", "trait"):
            return names.find(self.style, text)
        v = _int(text)
        if self.style == "amount":
            v = _int(text.rstrip("%").rstrip())
            if v is None or text.count("%") > 1:
                raise ValueError("'%s' is not a number or a percentage like 50%%" % text)
            if not 0 <= v <= self.hi >> 1:
                raise ValueError("%s is out of range (0 to %d)" % (text, self.hi >> 1))
            return v << 1 | ("%" in text)
        if isinstance(self.style, list) and v is None:
            words = text.lower().replace(",", " ").split()
            if words in (["all"], ["none"]):
                return (1 << len(self.style)) - 1 if words == ["all"] else 0
            for w in words:
                if w not in self.style:
                    raise ValueError("'%s' is not one of: %s, all, none" % (w, ", ".join(self.style)))
            return sum(1 << self.style.index(w) for w in set(words))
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


class Layout:
    """One kind of record: `word` starts it in the text, `addr`, `size` and `count` place the table in ARM9.
    `old`: {name a field had in earlier versions: its name now}; files may still use the old one."""

    def __init__(self, word, addr, size, count, fields, title, check=None, old=None):
        self.word, self.addr, self.size, self.count, self.title = word, addr, size, count, title
        self.fields = [Field(*f) for f in fields]
        self.check = check      # check(values) -> warnings; raises ValueError for what the game cannot use
        self.by_name = {f.name: f for f in self.fields}
        self.old = old or {}
        self.format = "<" + "".join(f.code for f in self.fields)
        assert struct.calcsize(self.format) == size and len(self.by_name) == len(self.fields)

    # ---- records <-> text
    def unpack(self, raw):
        return dict(zip(self.by_name, struct.unpack(self.format, raw)))

    def pack(self, values):
        return struct.pack(self.format, *(values[f.name] for f in self.fields))

    def original(self, names, rec):
        o = self.addr + rec * self.size - BASE
        return self.unpack(names.arm9[o:o + self.size])

    def render(self, rec, values, names):
        L = ["%s %d  # %s" % (self.word, rec, self.title(names, rec, values))]
        for f in self.fields:
            text, comment = f.show(values[f.name], names)
            L.append("    %-18s %s%s" % (f.name, text, "  # " + comment if comment else ""))
        return L


class File:
    """data/<stem>.txt, holding the records of one or more layouts."""

    def __init__(self, stem, layouts, head):
        self.stem, self.layouts, self.head = stem, layouts, head
        self.by_word = {t.word: t for t in layouts}
        self.path = os.path.join(ROOT, "data", stem + ".txt")

    def header(self):
        return ["# " + h if h else "#" for h in self.head + [
            "Edit, then `make build`.  Names work instead of numbers; fields you delete keep the original value.",
            "The format is described in docs/data_tables.md."]]

    def parse(self, txt, names):
        """{word: {record id: {field: value}}} for what the file holds.  Stops with every bad line listed."""
        out, bad, cur, where = {w: {} for w in self.by_word}, [], None, {}
        table = self.layouts[0]
        shown = checks.shown(txt)
        lines = checks.Rows(txt).lines
        for n, line in enumerate(lines, 1):
            s = line.split("#")[0].split(None, 1)
            if not s:
                continue
            key, val = s[0], s[1].strip() if len(s) > 1 else ""
            try:
                if _int(key) is not None:
                    sys.exit("%s:%d: this file uses the old layout (rows of numbers).\n"
                             "Convert it, keeping your edits, with: make convert" % (shown, n))
                if key in self.by_word:
                    cur, table = None, self.by_word[key]
                    rec = _int(val)
                    if rec is None or not 0 <= rec < table.count:
                        raise ValueError("expected `%s <0 to %d>`" % (key, table.count - 1))
                    if rec in out[key]:
                        raise ValueError("%s %d is already at line %d" % (key, rec, where[key, rec]))
                    cur = out[key][rec] = {}
                    where[key, rec] = n
                    continue
                key = table.old.get(key, key)
                f = table.by_name.get(key)
                if f is None:
                    if not line[0].isspace():
                        cur = None                 # most likely a misspelled record line: skip its fields
                    near = difflib.get_close_matches(
                        key, list(self.by_word) + [f for f in table.by_name if not f.startswith("unk_")], 1)
                    raise ValueError("unknown field '%s'%s" % (key, "; did you mean '%s'?" % near[0] if near else ""))
                if cur is None:
                    if not where and not bad:
                        raise ValueError("'%s' comes before any `%s <id>` line" % (key, table.word))
                    continue                       # fields of a record whose own line was bad
                if key in cur:
                    raise ValueError("'%s' is set twice in this record" % key)
                if not val:
                    raise ValueError("'%s' has no value" % key)
                try:
                    cur[key] = f.parse(val, names)
                except ValueError as e:
                    raise ValueError("%s: %s" % (key, e)) from None
            except ValueError as e:
                bad.append("%s:%d: %s" % (shown, n, e))
        if bad:
            more = len(bad) - MAX_ERRORS
            sys.exit("\n".join(bad[:MAX_ERRORS] + (["... and %d more" % more] if more > 0 else [])))
        return out

    def load(self, names, txt=None):
        """{word: every record as {field: value}}: the file's values over the original ones."""
        txt = txt or self.path
        edits = self.parse(txt, names) if os.path.exists(txt) else {}
        return {t.word: {r: {**t.original(names, r), **edits.get(t.word, {}).get(r, {})} for r in range(t.count)}
                for t in self.layouts}

    # ---- commands
    def export(self, ex, out):
        names = Names.from_extracted(ex)
        L = self.header()
        for t in self.layouts:
            for rec in range(t.count):
                L += [""] + t.render(rec, t.original(names, rec), names)
        os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
        with open(out, "w", encoding="utf-8") as f:
            f.write("\n".join(L) + "\n")
        print("wrote %s (%d records)" % (out, sum(t.count for t in self.layouts)))

    def apply(self, rom, txt=None, warnings=None):
        txt = txt or self.path
        if not os.path.exists(txt):
            return False
        names, blob = Names.from_rom(rom), rom.arm9
        before, bad = bytes(blob.data), []
        for word, recs in self.parse(txt, names).items():
            t = self.by_word[word]
            for rec, edits in recs.items():
                addr = t.addr + rec * t.size
                old = t.unpack(bytes(blob.read(addr, t.size)))
                new = {**old, **edits}
                if t.check and new != old:
                    where = "%s: %s %d: " % (checks.shown(txt), word, rec)
                    try:
                        found = t.check(new)
                    except ValueError as e:
                        bad.append(where + str(e))
                    else:
                        if warnings is not None:
                            warnings += [where + w for w in found]
                blob.write(addr, t.pack(new))
        if bad:
            sys.exit("\n".join(bad[:MAX_ERRORS]))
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
