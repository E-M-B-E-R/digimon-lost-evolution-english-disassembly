@ FILE 005_unknown_022659E0.s  addr=0x022659E0-0x022659F0  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_022659E0  [arm]  addr=0x022659E0 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: ov4_decrypt_code_blocks
@   - Called from 0 known site(s)
@ ======================================================================
sub_022659E0:
    .arm
    stmdb    sp!, {lr}                @ 022659E0 00402de9
    add      r0, pc, #4               @ 022659E4 04008fe2
    bl       ov4_decrypt_code_blocks  @ 022659E8 3dfdffeb
    ldm      sp!, {pc}                @ 022659EC 0080bde8

