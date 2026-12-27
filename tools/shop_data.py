#!/usr/bin/env python3
"""Editable shop stock (overlay 0, the shop screen code).

  shop_data.py export [extracted_dir] [out.txt]    -> data/shops.txt
  shop_data.py apply  <rom.nds> <out.nds> [txt]

Overlay 0 (base 0x0223BC00) holds
  * 12 shop records of 5 bytes at 0x0226137E: four s8 stock-list numbers (-1 = none) and a type byte;
    the shop id is the operand of script command shop_open_120;
  * 18 stock lists, pointed to by the table at 0x022613BC; each is s16 item ids ended by -1.

Line format (everything after '#' is a comment):
  list <n> <item id> ...          items stocked by list n (item ids: data/items.txt)
  shop <id> <l0> <l1> <l2> <l3> <type>
A list may hold at most as many items as the original (the lists are packed back to back, so
there is no room to grow); shorter lists are fine.  Which of the four slots a shop screen uses
for buying, selling etc. is not decoded yet.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import checks  # noqa: E402
import tables  # noqa: E402

DEFAULT_TXT = os.path.join(ROOT, "data", "shops.txt")
BASE = 0x0223BC00
SHOPS, N_SHOPS = 0x0226137E, 12
PTRS, N_LISTS = 0x022613BC, 18
ITEM_TABLE, ARM9_BASE = 0x021559B0, 0x02000000


def read_lists(read32, read16):
    out = []
    for i in range(N_LISTS):
        p, ids = read32(PTRS + 4 * i), []
        while True:
            v = read16(p + 2 * len(ids))
            if v == -1:
                break
            ids.append(v)
        out.append((p, ids))
    return out


def export(ex, out):
    ov = open(os.path.join(ex, "ghidra/overlay9_0000_0223BC00.bin"), "rb").read()
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = tables._names(ex)

    def item_name(i):
        name_msg = struct.unpack_from("<H", arm9, ITEM_TABLE + i * 16 + 4 - ARM9_BASE)[0]
        return names[name_msg] if name_msg < len(names) else "?"

    r32 = lambda a: struct.unpack_from("<I", ov, a - BASE)[0]
    r16 = lambda a: struct.unpack_from("<h", ov, a - BASE)[0]
    L = ["# Shop stock (overlay 0).  See tools/shop_data.py.  Edit, then `make build`.",
         "# shop <id> <list0> <list1> <list2> <list3> <type>   (-1 = no list)"]
    for s in range(N_SHOPS):
        v = struct.unpack_from("<4bB", ov, SHOPS + 5 * s - BASE)
        L.append("shop %d %d %d %d %d %d" % ((s,) + v))
    L.append("")
    for n, (p, ids) in enumerate(read_lists(r32, r16)):
        L.append("# list %d at 0x%08X" % (n, p))
        L.append("list %d %s" % (n, " ".join(map(str, ids))))
        L.append("#   " + ", ".join(item_name(i) for i in ids))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    open(out, "w").write("\n".join(L) + "\n")
    print("wrote %s (%d shops, %d lists)" % (out, N_SHOPS, N_LISTS))


def apply(rom, txt=DEFAULT_TXT):
    if not os.path.exists(txt):
        return False
    blob = rom.overlay(0)
    before = bytes(blob.data)
    orig = read_lists(blob.u32, lambda a: struct.unpack("<h", blob.read(a, 2))[0])
    rows = checks.Rows(txt)
    for n, w in rows:
        with rows.line(n):
            if w[0] == "shop":
                checks.columns(w[1:], ("shop", "list0", "list1", "list2", "list3", "type"))
                shop = checks.number(w[1], "shop", 0, N_SHOPS - 1)
                rows.once(n, ("shop", shop), "shop %d" % shop)
                slots = [checks.number(x, "list", 0, N_LISTS - 1, none=-1) for x in w[2:6]]
                blob.write(SHOPS + 5 * shop, struct.pack("<4bB", *slots, checks.number(w[6], "type", 0, 255)))
            elif w[0] == "list" and len(w) > 1:
                num = checks.number(w[1], "list", 0, N_LISTS - 1)
                rows.once(n, ("list", num), "list %d" % num)
                p, old = orig[num]
                ids = [checks.number(x, "item", 0, checks.ITEMS - 1) for x in w[2:]]
                if len(ids) > len(old):
                    raise ValueError("list %d holds at most %d items, found %d" % (num, len(old), len(ids)))
                blob.write(p, struct.pack("<%dh" % (len(old) + 1), *(ids + [-1] * (len(old) + 1 - len(ids)))))
            else:
                raise ValueError("a line starts with `shop <id>` or `list <n>`")
    rows.done()
    return bytes(blob.data) != before


def main(argv):
    if len(argv) >= 2 and argv[1] == "export":
        export(argv[2] if len(argv) > 2 else os.path.join(ROOT, "extracted"),
               argv[3] if len(argv) > 3 else DEFAULT_TXT)
    elif len(argv) >= 4 and argv[1] == "apply":
        from rompatch import Rom
        rom = Rom(argv[2])
        apply(rom, argv[4] if len(argv) > 4 else DEFAULT_TXT)
        rom.finish(argv[3])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
