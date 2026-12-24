"""Tiny keystone wrapper for patches: armasm.asm(addr, "mov r0, #1", thumb=False) -> bytes."""
import keystone as ks


def asm(addr, text, thumb=False):
    k = ks.Ks(ks.KS_ARCH_ARM, ks.KS_MODE_THUMB if thumb else ks.KS_MODE_ARM)
    out, _ = k.asm(text, addr)
    return bytes(out)
