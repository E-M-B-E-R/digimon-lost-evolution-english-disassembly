@ FILE 001_unknown_022647AC.s  addr=0x022647AC-0x022647BC  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_022647AC  [arm]  addr=0x022647AC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: ov4_decrypt_code_blocks
@   - Called from 0 known site(s)
@ ======================================================================
sub_022647AC:
    .arm
    stmdb    sp!, {lr}                @ 022647AC 00402de9
    add      r0, pc, #4               @ 022647B0 04008fe2
    bl       ov4_decrypt_code_blocks  @ 022647B4 ca0100eb
    ldm      sp!, {pc}                @ 022647B8 0080bde8

