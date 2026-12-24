"""Boot test for the patcher: no gameplay change.

Stores ARM9 and every overlay uncompressed and rewrites one message pack through
the PAK repacker.  If the resulting ROM boots and plays like the original, the
code-patching and repacking paths are sound.  Disable once verified.
"""
ENABLED = False


def apply(rom):
    rom.force_rewrite("arm9", *range(len(rom.ovl)))
    p = rom.pak("MSG/MESPAK03.PAK")
    p.entries[0][:] = bytes(p.entries[0]) + b""  # no content change
    p.orig[0] = b""  # force re-encode of the entry
    rom.log("forced uncompressed ARM9/overlays and re-encoded MESPAK03 page 0")
