@ FILE 000_unknown_02264100.s  addr=0x02264100-0x02264160  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ ov5_all_flags_clear  [arm]  addr=0x02264100 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
ov5_all_flags_clear:
    .arm
    push     {r4, lr}                 @ 02264100 10402de9
    ldr      r0, [pc, #0x3c]          @ 02264104 3c009fe5
    bl       event_flag_test          @ 02264108 f323f9eb
    cmp      r0, #0                   @ 0226410C 000050e3
    bne      loc_02264138             @ 02264110 0800001a
    ldr      r4, [pc, #0x30]          @ 02264114 30409fe5
    mov      r0, r4                   @ 02264118 0400a0e1
    bl       event_flag_test          @ 0226411C ee23f9eb
    cmp      r0, #0                   @ 02264120 000050e3
    bne      loc_02264138             @ 02264124 0300001a
    sub      r0, r4, #0xbc0           @ 02264128 2f0d44e2
    bl       event_flag_test          @ 0226412C ea23f9eb
    cmp      r0, #0                   @ 02264130 000050e3
    beq      loc_02264140             @ 02264134 0100000a
loc_02264138:
    mov      r0, #0                   @ 02264138 0000a0e3
    pop      {r4, pc}                 @ 0226413C 1080bde8
loc_02264140:
    mov      r0, #1                   @ 02264140 0100a0e3
    pop      {r4, pc}                 @ 02264144 1080bde8
    .word    0x0000012B          @ 02264148
    .word    0x00001387          @ 0226414C
    .word    0x00000000          @ 02264150
    .word    0x00000000          @ 02264154
    .word    0x00000000          @ 02264158
    .word    0x00000000          @ 0226415C

