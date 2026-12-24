@ FILE 109_unknown_02129650.s  addr=0x02129650-0x021296AE  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02129650  [thumb]  addr=0x02129650 size=0x5E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02129650:
    .thumb
    push     {r0, r3, lr}             @ 02129650 09b5
    movs     r0, r0                   @ 02129652 0000
    str      r6, [sp, #8]             @ 02129654 0296
    movs     r0, r0                   @ 02129656 0000
    str      r6, [sp, #0xc]           @ 02129658 0396
    movs     r0, r0                   @ 0212965A 0000
    lsls     r7, r7, #3               @ 0212965C ff00
    movs     r0, r0                   @ 0212965E 0000
    lsls     r2, r3, #4               @ 02129660 1a01
    movs     r0, r0                   @ 02129662 0000
    lsls     r2, r3, #4               @ 02129664 1a01
    movs     r0, r0                   @ 02129666 0000
    cmp      r0, #0                   @ 02129668 0028
    movs     r0, r0                   @ 0212966A 0000
    subs     r2, r1, r0               @ 0212966C 0a1a
    movs     r1, r0                   @ 0212966E 0100
    add      r2, sp, #0xc             @ 02129670 03aa
    movs     r0, r0                   @ 02129672 0000
    lsls     r6, r0, #0x18            @ 02129674 0606
    movs     r0, r0                   @ 02129676 0000
    lsls     r7, r7, #3               @ 02129678 ff00
    movs     r0, r0                   @ 0212967A 0000
    lsls     r3, r3, #4               @ 0212967C 1b01
    movs     r0, r0                   @ 0212967E 0000
    lsls     r3, r3, #4               @ 02129680 1b01
    movs     r0, r0                   @ 02129682 0000
    cmp      r1, #0                   @ 02129684 0029
    movs     r0, r0                   @ 02129686 0000
    subs     r2, r1, r4               @ 02129688 0a1b
    movs     r1, r0                   @ 0212968A 0100
    strh     r3, [r0, #0x10]          @ 0212968C 0382
    movs     r0, r0                   @ 0212968E 0000
    str      r6, [sp, #0x10]          @ 02129690 0496
    movs     r0, r0                   @ 02129692 0000
    str      r7, [r0, #0x40]          @ 02129694 0764
    movs     r0, r0                   @ 02129696 0000
    lsls     r4, r3, #4               @ 02129698 1c01
    movs     r0, r0                   @ 0212969A 0000
    lsls     r4, r3, #4               @ 0212969C 1c01
    movs     r0, r0                   @ 0212969E 0000
    movs     r7, #0                   @ 021296A0 0027
    movs     r0, r0                   @ 021296A2 0000
    adds     r2, r1, #0               @ 021296A4 0a1c
    movs     r1, r0                   @ 021296A6 0100
    add      r3, sp, #0x24            @ 021296A8 09ab
    movs     r0, r0                   @ 021296AA 0000
    bkpt     #2                       @ 021296AC 02be

