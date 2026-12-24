@ FILE 107_unknown_02128B60.s  addr=0x02128B60-0x02128B98  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02128B60  [thumb]  addr=0x02128B60 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02128B60:
    .thumb
    push     {r1, r3, lr}             @ 02128B60 0ab5
    movs     r0, r0                   @ 02128B62 0000
    ldr      r2, [r0, #0x60]          @ 02128B64 026e
    movs     r0, r0                   @ 02128B66 0000
    ldrh     r4, [r0, r0]             @ 02128B68 045a
    movs     r0, r0                   @ 02128B6A 0000
    mov      r7, r0                   @ 02128B6C 0746
    movs     r0, r0                   @ 02128B6E 0000
    lsls     r6, r6, #2               @ 02128B70 b600
    movs     r0, r0                   @ 02128B72 0000
    lsls     r6, r6, #2               @ 02128B74 b600
    movs     r0, r0                   @ 02128B76 0000
    adds     r0, r0, #0               @ 02128B78 001c
    movs     r0, r0                   @ 02128B7A 0000
    ldrh     r2, [r0, #0x20]          @ 02128B7C 028c
    movs     r0, r0                   @ 02128B7E 0000
    ldr      r4, [r0, #0x10]          @ 02128B80 0469
    movs     r0, r0                   @ 02128B82 0000
    movs     r3, #5                   @ 02128B84 0523
    movs     r0, r0                   @ 02128B86 0000
    lsls     r7, r7, #3               @ 02128B88 ff00
    movs     r0, r0                   @ 02128B8A 0000
    lsls     r7, r6, #2               @ 02128B8C b700
    movs     r0, r0                   @ 02128B8E 0000
    lsls     r7, r6, #2               @ 02128B90 b700
    movs     r0, r0                   @ 02128B92 0000
    movs     r0, #0                   @ 02128B94 0020
    movs     r0, r0                   @ 02128B96 0000

