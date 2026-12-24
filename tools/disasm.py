#!/usr/bin/env python3
"""Disassemble the extracted ROM binaries (ARM9, ARM7, ARM9 overlays) to asm/.

Usage: disasm.py <extracted_dir> <asm_dir>

ARM9 and the overlays are BLZ-compressed in this ROM; they are decompressed
first. Code is found by recursive descent (ARM and Thumb aware) from the entry
point, BL/BLX targets and function-pointer-looking words. Anything that was not
reached as code is emitted as .word/.hword/.byte data. Every output line carries
its address and raw bytes in a comment, so the listing is lossless.
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import capstone as cs
from capstone import arm as carm


def blz_decompress(data):
    """Backward LZ ("BLZ", used by Nitro for static modules)."""
    n = len(data)
    hdr = struct.unpack_from("<I", data, n - 8)[0]
    extra = struct.unpack_from("<I", data, n - 4)[0]
    enc_len, hdr_len = hdr & 0xFFFFFF, hdr >> 24
    out = bytearray(data) + bytearray(extra)
    src = n - hdr_len
    dst = n + extra
    stop = n - enc_len
    while src > stop:
        src -= 1
        flags = out[src]
        for _ in range(8):
            if src <= stop:
                break
            if flags & 0x80:
                src -= 2
                b1, b2 = out[src + 1], out[src]
                length = (b1 >> 4) + 3
                disp = (((b1 & 0xF) << 8) | b2) + 3
                for _ in range(length):
                    dst -= 1
                    out[dst] = out[dst + disp]
            else:
                src -= 1
                dst -= 1
                out[dst] = out[src]
            flags = (flags << 1) & 0xFF
    return bytes(out)


class Module:
    def __init__(self, name, data, base, entries):
        self.name, self.data, self.base = name, data, base
        self.end = base + len(data)
        self.entries = entries
        self.insns = {}  # addr -> (size, thumb, insn)
        self.labels = set()
        self.funcs = set()  # function entry points (seeds, call targets, pointers)
        self.calls = {}  # call insn addr -> target
        self.lit_refs = {}  # ldr insn addr -> literal pool addr
        self.arm = cs.Cs(cs.CS_ARCH_ARM, cs.CS_MODE_ARM)
        self.thumb = cs.Cs(cs.CS_ARCH_ARM, cs.CS_MODE_THUMB)
        self.arm.detail = self.thumb.detail = True
        self.arm.skipdata = self.thumb.skipdata = False

    def inside(self, a):
        return self.base <= a < self.end

    def word(self, a):
        return struct.unpack_from("<I", self.data, a - self.base)[0]

    def hword(self, a):
        return struct.unpack_from("<H", self.data, a - self.base)[0]

    def looks_like_func(self, addr, thumb):
        if not self.inside(addr) or addr in self.insns:
            return False
        if thumb:
            return (addr & 1) == 0 and addr + 2 <= self.end and (self.hword(addr) >> 8) == 0xB5
        return (addr & 3) == 0 and addr + 4 <= self.end and (self.word(addr) & 0xFFFF4000) == 0xE92D4000

    def trace(self, addr, thumb):
        stack = [(addr, thumb)]
        while stack:
            a, t = stack.pop()
            while self.inside(a) and a not in self.insns:
                off = a - self.base
                md = self.thumb if t else self.arm
                if (a & (1 if t else 3)) or off + (2 if t else 4) > len(self.data):
                    break
                got = list(md.disasm(self.data[off:off + 4], a, 1))
                if not got:
                    break
                i = got[0]
                self.insns[a] = (i.size, t, i)
                stop, targets, pool = self.flow(i, t)
                for tgt, tt, lab, is_call in targets:
                    if self.inside(tgt):
                        if lab:
                            self.labels.add(tgt)
                        if is_call:
                            self.funcs.add(tgt)
                            self.calls[a] = tgt
                        stack.append((tgt, tt))
                for p in pool:
                    self.lit_refs[a] = p
                    self.pool_value(p)
                if stop:
                    break
                a += i.size

    def flow(self, i, t):
        m = i.mnemonic
        base = m.split(".")[0]
        cond = i.cc not in (carm.ARM_CC_AL, carm.ARM_CC_INVALID)
        targets, pool = [], []
        ops = i.operands
        if base.startswith("b") and base not in ("bic", "bics", "bfc", "bfi") and ops and ops[0].type == carm.ARM_OP_IMM:
            is_link = base.startswith("bl")
            to_thumb = t
            if base.startswith("blx"):
                to_thumb = not t
            targets.append((ops[0].imm, to_thumb, True, is_link))
            return (not cond and not is_link, targets, pool)
        if base.startswith("bx") and not base.startswith("bxj"):
            return (not cond, targets, pool)
        if base.startswith("blx"):
            return (False, targets, pool)
        writes_pc = False
        if base in ("pop", "ldm", "ldmia", "ldmib", "ldmda", "ldmdb", "ldmfd", "ldmed") or base.startswith("ldm") or base.startswith("pop"):
            writes_pc = any(o.type == carm.ARM_OP_REG and o.reg == carm.ARM_REG_PC for o in ops)
        elif ops and ops[0].type == carm.ARM_OP_REG and ops[0].reg == carm.ARM_REG_PC and base[:3] in (
            "ldr", "mov", "add", "sub", "orr", "eor", "and", "bic", "mvn"
        ) and not base.startswith(("cmp", "cmn")):
            writes_pc = True
        # literal pool loads
        if base.startswith("ldr") and len(ops) >= 2 and ops[1].type == carm.ARM_OP_MEM and ops[1].mem.base == carm.ARM_REG_PC and ops[1].mem.index == 0:
            pc = (i.address + (4 if t else 8)) & ~3
            lit = pc + ops[1].mem.disp
            if self.inside(lit) and lit + 4 <= self.end:
                pool.append(lit)
        return (writes_pc and not cond, targets, pool)

    def pool_value(self, lit):
        v = self.word(lit)
        if v & 1 and self.looks_like_func(v & ~1, True):
            self.labels.add(v & ~1)
            self.funcs.add(v & ~1)
            self.pending.append((v & ~1, True))
        elif not v & 3 and self.looks_like_func(v, False):
            self.labels.add(v)
            self.funcs.add(v)
            self.pending.append((v, False))

    def run(self):
        self.pending = [(e & ~1, bool(e & 1)) for e in self.entries]
        for a, t in self.pending:
            self.labels.add(a)
            self.funcs.add(a)
        while True:
            while self.pending:
                a, t = self.pending.pop()
                self.trace(a, t)
            # function pointers stored in data (tables, vtables)
            for a in range(self.base, self.end - 3, 4):
                if a in self.insns:
                    continue
                v = self.word(a)
                if self.inside(v & ~1):
                    t = bool(v & 1)
                    tgt = v & ~1 if t else v
                    if self.looks_like_func(tgt, t):
                        self.labels.add(tgt)
                        self.funcs.add(tgt)
                        self.pending.append((tgt, t))
            # function prologues in unreached space
            for a in range(self.base, self.end - 3, 4):
                if a not in self.insns and self.looks_like_func(a, False):
                    self.labels.add(a)
                    self.funcs.add(a)
                    self.pending.append((a, False))
            for a in range(self.base, self.end - 1, 2):
                if a not in self.insns and self.looks_like_func(a, True):
                    self.labels.add(a)
                    self.funcs.add(a)
                    self.pending.append((a, True))
            self.pending = [p for p in self.pending if p[0] not in self.insns]
            if not self.pending:
                break

    def label(self, a):
        return "loc_%08X" % a

    def render(self):
        out = ["@ %s  base=0x%08X size=0x%X" % (self.name, self.base, len(self.data)), "    .text", ""]
        covered = bytearray(len(self.data))
        for a, (sz, t, i) in self.insns.items():
            for k in range(sz):
                covered[a - self.base + k] = 1
        mode = None
        a = self.base
        n_code = 0
        while a < self.end:
            off = a - self.base
            if a in self.insns and covered[off]:
                sz, t, i = self.insns[a]
                if a in self.labels:
                    out.append("%s:" % self.label(a))
                if t != mode:
                    out.append("    .thumb" if t else "    .arm")
                    mode = t
                op = i.op_str
                for pre in ("#0x%x" % 0,):
                    pass
                if i.mnemonic.split(".")[0].startswith("b") and i.operands and i.operands[0].type == carm.ARM_OP_IMM:
                    tgt = i.operands[0].imm
                    if tgt in self.labels:
                        op = self.label(tgt)
                raw = self.data[off:off + sz].hex()
                out.append("    %-8s %-24s @ %08X %s" % (i.mnemonic, op, a, raw))
                a += sz
                n_code += 1
                continue
            # data run
            if a in self.labels:
                out.append("%s:" % self.label(a))
            if a % 4 == 0 and a + 4 <= self.end and not covered[off:off + 4].count(1):
                w = self.word(a)
                out.append("    .word    0x%08X          @ %08X" % (w, a))
                a += 4
            elif a % 2 == 0 and a + 2 <= self.end and not covered[off:off + 2].count(1):
                out.append("    .hword   0x%04X              @ %08X" % (self.hword(a), a))
                a += 2
            else:
                out.append("    .byte    0x%02X                @ %08X" % (self.data[off], a))
                a += 1
        return "\n".join(out) + "\n", n_code, int(sum(covered))


def main(ex, asm):
    os.makedirs(asm, exist_ok=True)
    hdr = open(os.path.join(ex, "header.bin"), "rb").read()
    arm9 = open(os.path.join(ex, "arm9.bin"), "rb").read()
    arm9_ram, arm9_entry = struct.unpack_from("<I", hdr, 0x28)[0], struct.unpack_from("<I", hdr, 0x24)[0]
    arm9_size = struct.unpack_from("<I", hdr, 0x2C)[0]
    body = arm9[:arm9_size]
    # module params: compressed_static_end != 0 means the static module is BLZ-compressed
    mp = body.find(struct.pack("<I", 0xDEC00621)) - 0x14
    comp_end = struct.unpack_from("<I", body, mp + 0x14)[0] if mp > 0 else 0
    if comp_end:
        body = blz_decompress(body)
    jobs = [("arm9", body, arm9_ram, [arm9_entry])]
    arm7 = open(os.path.join(ex, "arm7.bin"), "rb").read()
    jobs.append(("arm7", arm7, struct.unpack_from("<I", hdr, 0x38)[0], [struct.unpack_from("<I", hdr, 0x34)[0]]))
    y9 = open(os.path.join(ex, "y9.bin"), "rb").read()
    for n in range(len(y9) // 32):
        oid, ram, _, _, _, _, _, comp = struct.unpack_from("<8I", y9, n * 32)
        d = open(os.path.join(ex, "overlays", "overlay9_%04d.bin" % oid), "rb").read()
        if comp >> 24:
            d = blz_decompress(d)
        jobs.append(("overlay9_%04d" % oid, d, ram, []))
    mods = {}
    for name, data, base, entries in jobs:
        m = Module(name, data, base, entries)
        m.run()
        mods[name] = m
    from organize import organize
    organize(mods, asm)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
