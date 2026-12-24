"""Dump the master species table that lives in ARM9 (not in BPDATA.BIN).

Script ops (give_digimon, scan_rate_set) and the save data use *species ids* 0..742.  An id indexes
a 743-entry index table of two record numbers:

    0x02154278  id -> (stat record #, text record #), 8 bytes each, -1 = unused id
    0x021325EC  376 stat records of 0x38 bytes   (base stats, attribute, growth class, skill)
    0x02129FC8  text records of 0x14 bytes       (+0xE = u16 message id of the name in MESPAK00)

species_tables_init (0x020AC914) turns the record numbers into pointers at boot, and
species_get_info(id) (0x020AC7D8) returns the pointer pair.

Usage: species_table.py [extracted_dir]   (needs extracted/ghidra/arm9_02000000.bin)
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tables  # noqa: E402

BASE = 0x02000000
INDEX, STATS, TEXT = 0x02154278, 0x021325EC, 0x02129FC8
IDS, STAT_SIZE, TEXT_SIZE = 743, 0x38, 0x14


def load(ex):
    arm9 = open(os.path.join(ex, "ghidra/arm9_02000000.bin"), "rb").read()
    names = tables._names(ex)
    out = []
    for sid in range(IDS):
        s, t = struct.unpack_from("<II", arm9, INDEX + sid * 8 - BASE)
        if s == 0xFFFFFFFF or t == 0xFFFFFFFF:
            continue
        stats = struct.unpack_from("<%dH" % (STAT_SIZE // 2), arm9, STATS + s * STAT_SIZE - BASE)
        msg = struct.unpack_from("<H", arm9, TEXT + t * TEXT_SIZE + 0xE - BASE)[0]
        out.append(dict(id=sid, stat_rec=s, text_rec=t, name_msg=msg,
                        name=names[msg] if msg < len(names) else "?", stats=stats))
    return out


def main(argv):
    ex = argv[1] if len(argv) > 1 else os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "extracted")
    for r in load(ex):
        print("%3d (0x%03X)  %-22s stage %d  stat#%-3d msg %-4d  %s" % (
            r["id"], r["id"], r["name"], r["stats"][1] & 0xFF, r["stat_rec"], r["name_msg"], " ".join("%04X" % w for w in r["stats"][:14])))


if __name__ == "__main__":
    main(sys.argv)
