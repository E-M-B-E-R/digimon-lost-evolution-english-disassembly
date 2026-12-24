@ FILE 010_cache_mpu_020161D0.s  addr=0x020161D0-0x020195E0  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020161D0  [arm]  addr=0x020161D0 size=0x24  category=unknown
@   - Contains a loop
@   - Calls: sub_020161F4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020161D0:
    .arm
    asr      r3, r1, #1               @ 020161D0 c130a0e1
    cmp      r3, #0                   @ 020161D4 000053e3
    mov      r2, #0                   @ 020161D8 0020a0e3
    ble      sub_020161F4             @ 020161DC 040000da
loc_020161E0:
    ldrh     r1, [r0], #2             @ 020161E0 b210d0e0
    sub      r3, r3, #1               @ 020161E4 013043e2
    cmp      r3, #0                   @ 020161E8 000053e3
    add      r2, r2, r1               @ 020161EC 012082e0
    bgt      loc_020161E0             @ 020161F0 faffffca

@ ======================================================================
@ sub_020161F4  [arm]  addr=0x020161F4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020161F4:
    .arm
    lsl      r0, r2, #0x10            @ 020161F4 0208a0e1
    lsr      r0, r0, #0x10            @ 020161F8 2008a0e1
    add      r1, r0, r2, lsr #16      @ 020161FC 221880e0
    ldr      r0, [pc, #0x10]          @ 02016200 10009fe5
    add      r1, r1, r1, lsr #16      @ 02016204 211881e0
    eor      r0, r1, r0               @ 02016208 000021e0
    lsl      r0, r0, #0x10            @ 0201620C 0008a0e1
    lsr      r0, r0, #0x10            @ 02016210 2008a0e1
    bx       lr                       @ 02016214 1eff2fe1
    .word    0x0000FFFF          @ 02016218

@ ======================================================================
@ sub_0201621C  [arm]  addr=0x0201621C size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007E90, sub_0201630C, sub_02007EF0, sub_02007EA8, strlen_02016424
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201621C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0201621C f0412de9
    mov      r6, r0                   @ 02016220 0060a0e1
    mov      r7, #0                   @ 02016224 0070a0e3
    mov      r5, r1                   @ 02016228 0150a0e1
    mov      r4, r2                   @ 0201622C 0240a0e1
    mov      r0, r7                   @ 02016230 0700a0e1
    mov      r1, r6                   @ 02016234 0610a0e1
    mov      r2, #0x4c0               @ 02016238 132da0e3
    bl       sub_02007E90             @ 0201623C 13c7ffeb
    mov      r8, #1                   @ 02016240 0180a0e3
    ldr      r0, [r5, #0xc]           @ 02016244 0c0095e5
    mov      r1, r6                   @ 02016248 0610a0e1
    mov      r2, r8                   @ 0201624C 0820a0e1
    strb     r7, [r6, #0x4b2]         @ 02016250 b274c6e5
    bl       sub_0201630C             @ 02016254 2c0000eb
    cmp      r0, #0                   @ 02016258 000050e3
    movne    r8, r7                   @ 0201625C 0780a011
    mov      r7, #0                   @ 02016260 0070a0e3
    ldr      r0, [r5, #0x10]          @ 02016264 100095e5
    mov      r1, r6                   @ 02016268 0610a0e1
    mov      r2, r7                   @ 0201626C 0720a0e1
    bl       sub_0201630C             @ 02016270 250000eb
    cmp      r0, #0                   @ 02016274 000050e3
    moveq    r7, #1                   @ 02016278 0170a003
    orrs     r0, r8, r7               @ 0201627C 070098e1
    beq      loc_0201629C             @ 02016280 0500000a
    mov      r3, #1                   @ 02016284 0130a0e3
    mov      r1, r6                   @ 02016288 0610a0e1
    mov      r0, #0                   @ 0201628C 0000a0e3
    mov      r2, #0x220               @ 02016290 222ea0e3
    strb     r3, [r6, #0x4b2]         @ 02016294 b234c6e5
    bl       sub_02007EF0             @ 02016298 14c7ffeb
loc_0201629C:
    ldr      r0, [r5, #0x14]          @ 0201629C 140095e5
    cmp      r4, #0                   @ 020162A0 000054e3
    str      r0, [r6, #0x4b8]         @ 020162A4 b80486e5
    beq      loc_020162BC             @ 020162A8 0300000a
    mov      r0, r4                   @ 020162AC 0400a0e1
    add      r1, r6, #0x220           @ 020162B0 221e86e2
    mov      r2, #0x16                @ 020162B4 1620a0e3
    bl       sub_02007EA8             @ 020162B8 fac6ffeb
loc_020162BC:
    ldrb     r1, [r5, #0x18]          @ 020162BC 1810d5e5
    ldr      r0, [r5, #4]             @ 020162C0 040095e5
    strb     r1, [r6, #0x236]         @ 020162C4 3612c6e5
    bl       strlen_02016424          @ 020162C8 550000eb
    lsl      r2, r0, #0x11            @ 020162CC 8028a0e1
    ldr      r0, [r5, #4]             @ 020162D0 040095e5
    add      r1, r6, #0x238           @ 020162D4 8e1f86e2
    lsr      r2, r2, #0x10            @ 020162D8 2228a0e1
    bl       sub_02007EA8             @ 020162DC f1c6ffeb
    ldr      r0, [r5, #8]             @ 020162E0 080095e5
    add      r1, r6, #0x298           @ 020162E4 a61f86e2
    mov      r2, #0xc0                @ 020162E8 c020a0e3
    bl       sub_02007EA8             @ 020162EC edc6ffeb
    mov      r2, #1                   @ 020162F0 0120a0e3
    add      r0, r6, #0x300           @ 020162F4 030c86e2
    add      r1, r6, #0x400           @ 020162F8 011b86e2
    strb     r2, [r6, #0x358]         @ 020162FC 5823c6e5
    strh     r2, [r0, #0x5a]          @ 02016300 ba25c0e1
    strh     r2, [r1, #0xb0]          @ 02016304 b02bc1e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02016308 f081bde8

@ ======================================================================
@ sub_0201630C  [arm]  addr=0x0201630C size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200B2EC, sub_0200B43C, sub_0200B4D4, sub_0200B4C0, sub_0200B5B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201630C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0201630C f0412de9
    sub      sp, sp, #0x48            @ 02016310 48d04de2
    mov      r8, r0                   @ 02016314 0080a0e1
    mov      r7, r1                   @ 02016318 0170a0e1
    mov      r6, #0x200               @ 0201631C 026ca0e3
    cmp      r2, #0                   @ 02016320 000052e3
    moveq    r6, #0x20                @ 02016324 2060a003
    cmp      r2, #0                   @ 02016328 000052e3
    addne    r7, r7, #0x20            @ 0201632C 20708712
    cmp      r8, #0                   @ 02016330 000058e3
    addeq    sp, sp, #0x48            @ 02016334 48d08d02
    moveq    r0, #0                   @ 02016338 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0201633C f081bd08
    add      r5, sp, #0               @ 02016340 00508de2
    mov      r0, r5                   @ 02016344 0500a0e1
    bl       sub_0200B2EC             @ 02016348 e7d3ffeb
    mov      r4, #1                   @ 0201634C 0140a0e3
    mov      r0, r5                   @ 02016350 0500a0e1
    mov      r1, r8                   @ 02016354 0810a0e1
    mov      r2, r4                   @ 02016358 0420a0e1
    bl       sub_0200B43C             @ 0201635C 36d4ffeb
    cmp      r0, #0                   @ 02016360 000050e3
    addeq    sp, sp, #0x48            @ 02016364 48d08d02
    moveq    r0, #0                   @ 02016368 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0201636C f081bd08
    mov      r0, r5                   @ 02016370 0500a0e1
    bl       sub_0200B4D4             @ 02016374 56d4ffeb
    cmp      r6, r0                   @ 02016378 000056e1
    mov      r0, r5                   @ 0201637C 0500a0e1
    beq      loc_02016394             @ 02016380 0300000a
    bl       sub_0200B4C0             @ 02016384 4dd4ffeb
    add      sp, sp, #0x48            @ 02016388 48d08de2
    mov      r0, #0                   @ 0201638C 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02016390 f081bde8
loc_02016394:
    mov      r1, r7                   @ 02016394 0710a0e1
    mov      r2, r6                   @ 02016398 0620a0e1
    bl       sub_0200B5B0             @ 0201639C 83d4ffeb
    mov      r0, r5                   @ 020163A0 0500a0e1
    bl       sub_0200B4C0             @ 020163A4 45d4ffeb
    mov      r0, r4                   @ 020163A8 0400a0e1
    add      sp, sp, #0x48            @ 020163AC 48d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020163B0 f081bde8

@ ======================================================================
@ sub_020163B4  [arm]  addr=0x020163B4 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020163B4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020163B4 f8402de9
    mov      r7, r0                   @ 020163B8 0070a0e1
    mov      r6, r2                   @ 020163BC 0260a0e1
    add      r4, r7, #0x5e            @ 020163C0 5e4087e2
    mov      r0, r1                   @ 020163C4 0100a0e1
    add      r1, r4, #0x300           @ 020163C8 031c84e2
    ldr      r2, [pc, #0x4c]          @ 020163CC 4c209fe5
    mov      r5, r3                   @ 020163D0 0350a0e1
    mov      r4, #1                   @ 020163D4 0140a0e3
    bl       sub_02007EA8             @ 020163D8 b2c6ffeb
    mov      r2, #0                   @ 020163DC 0020a0e3
    mov      r1, #2                   @ 020163E0 0210a0e3

@ ======================================================================
@ sub_020163E4  [arm]  addr=0x020163E4 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020163E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020163E4:
    .arm
    tst      r6, r1, lsl r2           @ 020163E4 110216e1
    addne    r0, r4, #1               @ 020163E8 01008412
    add      r2, r2, #1               @ 020163EC 012082e2
    andne    r4, r0, #0xff            @ 020163F0 ff400012
    cmp      r2, #0xf                 @ 020163F4 0f0052e3
    blt      sub_020163E4             @ 020163F8 f9ffffba
    ldrb     r1, [r7, #0x4b4]         @ 020163FC b414d7e5
    add      r0, r7, #0x300           @ 02016400 030c87e2
    orr      r2, r6, #1               @ 02016404 012086e3
    add      r1, r1, #1               @ 02016408 011081e2
    strb     r4, [r7, #0x358]         @ 0201640C 5843c7e5
    strh     r2, [r0, #0x5a]          @ 02016410 ba25c0e1
    strh     r5, [r0, #0x5c]          @ 02016414 bc55c0e1
    strb     r1, [r7, #0x4b4]         @ 02016418 b414c7e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0201641C f880bde8
    .word    0x0000014A          @ 02016420

@ ======================================================================
@ strlen_02016424  [arm]  addr=0x02016424 size=0x28  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_02016424:
    .arm
    ldrh     r1, [r0], #2             @ 02016424 b210d0e0
    mov      r2, #0                   @ 02016428 0020a0e3
    cmp      r1, #0                   @ 0201642C 000051e3
    beq      loc_02016444             @ 02016430 0300000a
loc_02016434:
    ldrh     r1, [r0], #2             @ 02016434 b210d0e0
    add      r2, r2, #1               @ 02016438 012082e2
    cmp      r1, #0                   @ 0201643C 000051e3
    bne      loc_02016434             @ 02016440 fbffff1a
loc_02016444:
    mov      r0, r2                   @ 02016444 0200a0e1
    bx       lr                       @ 02016448 1eff2fe1

@ ======================================================================
@ memcpy_0201644C  [arm]  addr=0x0201644C size=0x44  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_0201644C:
    .arm
    ldr      r1, [pc, #0x38]          @ 0201644C 38109fe5
    ldr      r2, [r1, #0x18]          @ 02016450 182091e5
    cmp      r2, #0                   @ 02016454 000052e3
    streq    r0, [r1, #0x18]          @ 02016458 18008105
    beq      loc_02016480             @ 0201645C 0700000a
    ldr      r1, [r2, #0x4bc]         @ 02016460 bc1492e5
    cmp      r1, #0                   @ 02016464 000051e3
    beq      loc_0201647C             @ 02016468 0300000a
loc_0201646C:
    mov      r2, r1                   @ 0201646C 0120a0e1
    ldr      r1, [r1, #0x4bc]         @ 02016470 bc1491e5
    cmp      r1, #0                   @ 02016474 000051e3
    bne      loc_0201646C             @ 02016478 fbffff1a
loc_0201647C:
    str      r0, [r2, #0x4bc]         @ 0201647C bc0482e5
loc_02016480:
    mov      r1, #0                   @ 02016480 0010a0e3
    str      r1, [r0, #0x4bc]         @ 02016484 bc1480e5
    bx       lr                       @ 02016488 1eff2fe1
    .word    0x0215F908          @ 0201648C

@ ======================================================================
@ sub_02016490  [arm]  addr=0x02016490 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016490:
    .arm
    ldr      r0, [pc, #0x1c]          @ 02016490 1c009fe5
    mov      r2, #0                   @ 02016494 0020a0e3
    str      r2, [r0, #0x18]          @ 02016498 182080e5
    str      r2, [r0, #0x1c]          @ 0201649C 1c2080e5
    mov      r1, #1                   @ 020164A0 0110a0e3
    strb     r1, [r0, #0x24]          @ 020164A4 2410c0e5
    ldr      ip, [pc, #8]             @ 020164A8 08c09fe5 | func pointer
    str      r2, [r0, #0x14]          @ 020164AC 142080e5
    bx       ip                       @ 020164B0 1cff2fe1
    .word    0x0215F908          @ 020164B4
    .word    0x020164BC          @ 020164B8 | func pointer -> sub_020164BC

@ ======================================================================
@ sub_020164BC  [arm]  addr=0x020164BC size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020164BC:
    .arm
    ldr      r0, [pc, #0x18]          @ 020164BC 18009fe5
    mov      r1, #0                   @ 020164C0 0010a0e3
    strb     r1, [r0, #0x25]          @ 020164C4 2510c0e5
    strb     r1, [r0, #0x26]          @ 020164C8 2610c0e5
    strb     r1, [r0, #0x27]          @ 020164CC 2710c0e5
    strb     r1, [r0, #0x28]          @ 020164D0 2810c0e5
    strb     r1, [r0, #0x29]          @ 020164D4 2910c0e5
    bx       lr                       @ 020164D8 1eff2fe1
    .word    0x0215F908          @ 020164DC

@ ======================================================================
@ memcpy_020164E0  [arm]  addr=0x020164E0 size=0x8C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020164E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020164E0 f8402de9
    ldr      r4, [pc, #0x7c]          @ 020164E4 7c409fe5
    mov      r7, r0                   @ 020164E8 0070a0e1
    mov      r6, r1                   @ 020164EC 0160a0e1
    mov      r5, r2                   @ 020164F0 0250a0e1
loc_020164F4:
    ldrb     r0, [r4, #0x24]          @ 020164F4 2400d4e5
    cmp      r0, #6                   @ 020164F8 060050e3
    addls    pc, pc, r0, lsl #2       @ 020164FC 00f18f90
    b        loc_020164F4             @ 02016500 fbffffea
    .word    0xEA000005          @ 02016504
    .word    0xEA000004          @ 02016508
    .word    0xEA000007          @ 0201650C
    .word    0xEA000008          @ 02016510
    .word    0xEA00000C          @ 02016514
    .word    0xEA00000D          @ 02016518
    .word    0xEAFFFFF4          @ 0201651C
    .word    0xEB000011          @ 02016520
    .word    0xE3500000          @ 02016524
    .word    0x1AFFFFF1          @ 02016528
    .word    0xE8BD80F8          @ 0201652C
    .word    0xEB000035          @ 02016530
    .word    0xEAFFFFEE          @ 02016534
    .word    0xE1A00007          @ 02016538
    .word    0xE1A01006          @ 0201653C
    .word    0xE1A02005          @ 02016540
    .word    0xEB000043          @ 02016544
    .word    0xE8BD80F8          @ 02016548
    .word    0xEB00009A          @ 0201654C
    .word    0xEAFFFFE7          @ 02016550
    .word    0xE1A00007          @ 02016554
    .word    0xE1A01006          @ 02016558
    .word    0xE1A02005          @ 0201655C
    .word    0xEB0000A1          @ 02016560
    .word    0xE8BD80F8          @ 02016564
    .word    0x0215F908          @ 02016568

@ ======================================================================
@ sub_0201656C  [arm]  addr=0x0201656C size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020187A4, sub_020187B8, sub_02013E70, sub_020164BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201656C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201656C 38402de9
    sub      sp, sp, #8               @ 02016570 08d04de2
    ldr      r0, [pc, #0x88]          @ 02016574 88009fe5
    ldr      r1, [r0, #0x18]          @ 02016578 181090e5
    cmp      r1, #0                   @ 0201657C 000051e3
    bne      loc_020165C0             @ 02016580 0e00001a
    bl       sub_020187A4             @ 02016584 860800eb
    mov      r5, r0                   @ 02016588 0050a0e1
    bl       sub_020187B8             @ 0201658C 890800eb
    mov      r4, #0                   @ 02016590 0040a0e3
    str      r0, [sp]                 @ 02016594 00008de5
    mov      ip, #8                   @ 02016598 08c0a0e3
    ldr      r1, [pc, #0x64]          @ 0201659C 64109fe5
    mov      r0, r4                   @ 020165A0 0400a0e1
    mov      r3, r5                   @ 020165A4 0530a0e1
    mov      r2, #0x70                @ 020165A8 7020a0e3
    str      ip, [sp, #4]             @ 020165AC 04c08de5
    bl       sub_02013E70             @ 020165B0 2ef6ffeb
    add      sp, sp, #8               @ 020165B4 08d08de2
    mov      r0, r4                   @ 020165B8 0400a0e1
    pop      {r3, r4, r5, pc}         @ 020165BC 3880bde8
loc_020165C0:
    ldr      r0, [r0, #0x1c]          @ 020165C0 1c0090e5
    ldr      r4, [pc, #0x38]          @ 020165C4 38409fe5
    cmp      r0, #0                   @ 020165C8 000050e3
    ldrne    r0, [r0, #0x4bc]         @ 020165CC bc049015
    cmpne    r0, #0                   @ 020165D0 00005013
    ldreq    r0, [pc, #0x28]          @ 020165D4 28009f05
    ldreq    r0, [r0, #0x18]          @ 020165D8 18009005
    str      r0, [r4, #0x1c]          @ 020165DC 1c0084e5
    bl       sub_020164BC             @ 020165E0 b5ffffeb
    ldr      r0, [r4, #0x1c]          @ 020165E4 1c0094e5
    mov      r1, #2                   @ 020165E8 0210a0e3
    ldrb     r2, [r0, #0x4b4]         @ 020165EC b424d0e5
    mov      r0, #1                   @ 020165F0 0100a0e3
    strb     r2, [r4, #0x26]          @ 020165F4 2620c4e5
    strb     r1, [r4, #0x24]          @ 020165F8 2410c4e5
    add      sp, sp, #8               @ 020165FC 08d08de2
    pop      {r3, r4, r5, pc}         @ 02016600 3880bde8
    .word    0x0215F908          @ 02016604
    .word    0x0215F940          @ 02016608
    .word    0xE59F0040          @ 0201660C
    .word    0xE5D01024          @ 02016610
    .word    0xE3510002          @ 02016614
    .word    0x112FFF1E          @ 02016618
    .word    0xE590201C          @ 0201661C
    .word    0xE5D214B2          @ 02016620
    .word    0xE3510000          @ 02016624
    .word    0x03A01009          @ 02016628
    .word    0x05C01028          @ 0201662C
    .word    0x05802020          @ 02016630
    .word    0x13A01004          @ 02016634
    .word    0x15C01028          @ 02016638
    .word    0x12821E22          @ 0201663C
    .word    0x15801020          @ 02016640
    .word    0xE59F0008          @ 02016644
    .word    0xE3A01003          @ 02016648
    .word    0xE5C01024          @ 0201664C
    .word    0xE12FFF1E          @ 02016650
    .word    0x0215F908          @ 02016654

@ ======================================================================
@ sub_02016658  [arm]  addr=0x02016658 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020166B8, sub_02007E90
@   - Called from 0 known site(s)
@ ======================================================================
sub_02016658:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02016658 f0412de9
    sub      sp, sp, #8               @ 0201665C 08d04de2
    ldr      r3, [pc, #0x144]         @ 02016660 44319fe5
    mov      r6, r0                   @ 02016664 0060a0e1
    ldr      r4, [r3, #0x1c]          @ 02016668 1c4093e5
    ldr      r0, [r3, #0x20]          @ 0201666C 200093e5
    add      r7, r4, #0x358           @ 02016670 d67f84e2
    add      r3, r0, #0x62            @ 02016674 623080e2
    cmp      r3, r7                   @ 02016678 070053e1
    mov      r5, r1                   @ 0201667C 0150a0e1
    ldrls    r0, [pc, #0x128]         @ 02016680 28019f95
    movls    r1, #0x62                @ 02016684 6210a093
    mov      r4, r2                   @ 02016688 0240a0e1
    strbls   r1, [r0, #0xc]           @ 0201668C 0c10c095
    bls      sub_020166B8             @ 02016690 0800009a
    sub      r7, r7, r0               @ 02016694 007047e0
    and      r1, r7, #0xff            @ 02016698 ff1007e2
    ldr      r0, [pc, #0x110]         @ 0201669C 10019fe5
    ldr      r3, [pc, #0x108]         @ 020166A0 08319fe5
    rsb      r2, r1, #0x62            @ 020166A4 622061e2
    add      r1, r0, r1               @ 020166A8 011080e0
    mov      r0, #0                   @ 020166AC 0000a0e3
    strb     r7, [r3, #0xc]           @ 020166B0 0c70c3e5
    bl       sub_02007E90             @ 020166B4 f5c5ffeb

@ ======================================================================
@ sub_020166B8  [arm]  addr=0x020166B8 size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EA8, sub_020161D0, sub_02013E70
@   - Called from 1 known site(s)
@ ======================================================================
sub_020166B8:
    .arm
    ldr      r8, [pc, #0xf0]          @ 020166B8 f0809fe5
    ldr      r7, [pc, #0xe8]          @ 020166BC e8709fe5
    ldrb     r2, [r8, #0xc]           @ 020166C0 0c20d8e5
    ldr      r0, [r7, #0x20]          @ 020166C4 200097e5
    ldr      r1, [pc, #0xe4]          @ 020166C8 e4109fe5
    bl       sub_02007EA8             @ 020166CC f5c5ffeb
    ldrb     r0, [r7, #0x27]          @ 020166D0 2700d7e5
    ldr      r2, [r7, #0x1c]          @ 020166D4 1c2097e5
    mov      r3, #0                   @ 020166D8 0030a0e3
    strb     r0, [r8, #0xa]           @ 020166DC 0a00c8e5
    ldrb     ip, [r7, #0x28]          @ 020166E0 28c0d7e5
    ldr      r0, [pc, #0xcc]          @ 020166E4 cc009fe5
    mov      r1, #0x68                @ 020166E8 6810a0e3
    strb     ip, [r8, #0xb]           @ 020166EC 0bc0c8e5
    ldrb     lr, [r8, #4]             @ 020166F0 04e0d8e5
    ldrb     ip, [r2, #0x4b2]         @ 020166F4 b2c4d2e5
    bic      lr, lr, #3               @ 020166F8 03e0cee3
    and      ip, ip, #3               @ 020166FC 03c00ce2
    orr      ip, lr, ip               @ 02016700 0cc08ee1
    strb     ip, [r8, #4]             @ 02016704 04c0c8e5
    ldrb     lr, [r2, #0x4b3]         @ 02016708 b3e4d2e5
    and      ip, ip, #0xff            @ 0201670C ffc00ce2
    bic      ip, ip, #0xfc            @ 02016710 fcc0cce3
    strb     lr, [r8, #5]             @ 02016714 05e0c8e5
    ldrb     lr, [r7, #0x26]          @ 02016718 26e0d7e5
    strb     lr, [r8, #6]             @ 0201671C 06e0c8e5
    ldr      lr, [r2, #0x4b8]         @ 02016720 b8e492e5
    str      lr, [r8]                 @ 02016724 00e088e5
    ldrb     r2, [r2, #0x4b5]         @ 02016728 b524d2e5
    lsl      r2, r2, #0x1a            @ 0201672C 022da0e1
    orr      r2, ip, r2, lsr #24      @ 02016730 222c8ce1
    strb     r2, [r8, #4]             @ 02016734 0420c8e5
    ldrb     ip, [r7, #0x29]          @ 02016738 29c0d7e5
    add      r2, ip, #1               @ 0201673C 01208ce2
    strb     r2, [r7, #0x29]          @ 02016740 2920c7e5
    strb     ip, [r8, #7]             @ 02016744 07c0c8e5
    strh     r3, [r8, #8]             @ 02016748 b830c8e1
    bl       sub_020161D0             @ 0201674C 9ffeffeb
    strh     r0, [r8, #8]             @ 02016750 b800c8e1
    ldrb     r0, [r7, #0x27]          @ 02016754 2700d7e5
    mov      r3, r6                   @ 02016758 0630a0e1
    mov      r2, #0x70                @ 0201675C 7020a0e3
    add      r1, r0, #1               @ 02016760 011080e2
    strb     r1, [r7, #0x27]          @ 02016764 2710c7e5
    ldrb     r0, [r7, #0x28]          @ 02016768 2800d7e5
    and      r1, r1, #0xff            @ 0201676C ff1001e2
    cmp      r1, r0                   @ 02016770 000051e1
    ldrlo    r0, [r7, #0x20]          @ 02016774 20009735
    ldr      r1, [pc, #0x30]          @ 02016778 30109fe5
    addlo    r0, r0, #0x62            @ 0201677C 62008032
    strlo    r0, [r7, #0x20]          @ 02016780 20008735
    movhs    r0, #4                   @ 02016784 0400a023
    strbhs   r0, [r7, #0x24]          @ 02016788 2400c725
    orr      r0, r4, #3               @ 0201678C 030084e3
    and      r4, r0, #0xff            @ 02016790 ff4000e2
    str      r5, [sp]                 @ 02016794 00508de5
    mov      r0, #0                   @ 02016798 0000a0e3
    str      r4, [sp, #4]             @ 0201679C 04408de5
    bl       sub_02013E70             @ 020167A0 b2f5ffeb
    add      sp, sp, #8               @ 020167A4 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020167A8 f081bde8
    .word    0x0215F908          @ 020167AC
    .word    0x0215F940          @ 020167B0
    .word    0x0215F94E          @ 020167B4
    .word    0x0215F948          @ 020167B8

@ ======================================================================
@ sub_020167BC  [arm]  addr=0x020167BC size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020167BC:
    .arm
    ldr      r1, [pc, #0x24]          @ 020167BC 24109fe5
    mov      r3, #1                   @ 020167C0 0130a0e3
    ldr      r0, [r1, #0x1c]          @ 020167C4 1c0091e5
    mov      r2, #5                   @ 020167C8 0520a0e3
    add      r0, r0, #0x400           @ 020167CC 010b80e2
    strh     r3, [r0, #0xb0]          @ 020167D0 b03bc0e1
    ldr      r0, [r1, #0x1c]          @ 020167D4 1c0091e5
    ldrb     r0, [r0, #0x4b4]         @ 020167D8 b404d0e5
    strb     r0, [r1, #0x26]          @ 020167DC 2600c1e5
    strb     r2, [r1, #0x24]          @ 020167E0 2420c1e5
    bx       lr                       @ 020167E4 1eff2fe1
    .word    0x0215F908          @ 020167E8

@ ======================================================================
@ sub_020167EC  [arm]  addr=0x020167EC size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020167BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020167EC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020167EC f04f2de9
    sub      sp, sp, #0x14            @ 020167F0 14d04de2
    ldr      r7, [pc, #0x240]         @ 020167F4 40729fe5
    str      r0, [sp, #8]             @ 020167F8 08008de5
    ldr      r0, [r7, #0x1c]          @ 020167FC 1c0097e5
    ldrb     r3, [r7, #0x26]          @ 02016800 2630d7e5
    ldrb     r0, [r0, #0x4b4]         @ 02016804 b404d0e5
    str      r1, [sp, #0xc]           @ 02016808 0c108de5
    str      r2, [sp, #0x10]          @ 0201680C 10208de5
    cmp      r3, r0                   @ 02016810 000053e1
    beq      loc_0201681C             @ 02016814 0000000a
    bl       sub_020167BC             @ 02016818 e7ffffeb
loc_0201681C:
    ldr      r2, [pc, #0x21c]         @ 0201681C 1c229fe5
    ldrb     r0, [r2, #4]             @ 02016820 0400d2e5
    bic      r0, r0, #3               @ 02016824 0300c0e3
    orr      r1, r0, #2               @ 02016828 021080e3
    strb     r1, [r2, #4]             @ 0201682C 0410c2e5
    ldr      r0, [r7, #0x1c]          @ 02016830 1c0097e5
    and      r1, r1, #0xff            @ 02016834 ff1001e2
    ldrb     r3, [r0, #0x4b3]         @ 02016838 b334d0e5
    bic      r4, r1, #0xfc            @ 0201683C fc40c1e3
    add      r1, r0, #0x300           @ 02016840 031c80e2
    strb     r3, [r2, #5]             @ 02016844 0530c2e5
    ldrb     r3, [r7, #0x26]          @ 02016848 2630d7e5
    strb     r3, [r2, #6]             @ 0201684C 0630c2e5
    ldr      r3, [r0, #0x4b8]         @ 02016850 b83490e5
    str      r3, [r2]                 @ 02016854 003082e5
    ldrb     r3, [r0, #0x4b5]         @ 02016858 b534d0e5
    lsl      r3, r3, #0x1a            @ 0201685C 033da0e1
    orr      r3, r4, r3, lsr #24      @ 02016860 233c84e1
    strb     r3, [r2, #4]             @ 02016864 0430c2e5
    ldrb     r4, [r7, #0x29]          @ 02016868 2940d7e5
    add      r3, r4, #1               @ 0201686C 013084e2
    strb     r3, [r7, #0x29]          @ 02016870 2930c7e5
    strb     r4, [r2, #7]             @ 02016874 0740c2e5
    ldrb     r3, [r0, #0x358]         @ 02016878 5833d0e5
    strb     r3, [r2, #0xa]           @ 0201687C 0a30c2e5
    ldrh     r3, [r1, #0x5a]          @ 02016880 ba35d1e1
    strh     r3, [r2, #0xc]           @ 02016884 bc30c2e1
    ldrh     r1, [r1, #0x5c]          @ 02016888 bc15d1e1
    strh     r1, [r2, #0xe]           @ 0201688C be10c2e1
    ldr      r1, [r7, #0x10]          @ 02016890 101097e5
    cmp      r1, #0                   @ 02016894 000051e3
    bne      loc_020168B0             @ 02016898 0400001a
    ldr      r1, [r7, #0x14]          @ 0201689C 141097e5
    cmp      r1, #0                   @ 020168A0 000051e3
    beq      loc_020168B0             @ 020168A4 0100000a
    ldr      r0, [r0, #0x4b8]         @ 020168A8 b80490e5
    blx      r1                       @ 020168AC 31ff2fe1
loc_020168B0:
    mov      sb, #0                   @ 020168B0 0090a0e3
    ldr      r2, [r7, #0x1c]          @ 020168B4 1c2097e5
    ldr      r0, [pc, #0x184]         @ 020168B8 84019fe5
    b        loc_020168D0             @ 020168BC 030000ea

@ ======================================================================
@ sub_020168C0  [arm]  addr=0x020168C0 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020168C0, sub_02007E90
@   - Called from 1 known site(s)
@ ======================================================================
sub_020168C0:
    .arm
    add      r1, r2, sb               @ 020168C0 091082e0
    ldrb     r1, [r1, #0x4a8]         @ 020168C4 a814d1e5
    strb     r1, [r0, sb]             @ 020168C8 0910c0e7
    add      sb, sb, #1               @ 020168CC 019089e2
loc_020168D0:
    cmp      sb, #8                   @ 020168D0 080059e3
    blt      sub_020168C0             @ 020168D4 f9ffffba
    ldr      fp, [pc, #0x168]         @ 020168D8 68b19fe5
    mov      sl, #0                   @ 020168DC 00a0a0e3
    mov      r0, sl                   @ 020168E0 0a00a0e1
    mov      r1, fp                   @ 020168E4 0b10a0e1
    mov      r2, #0x58                @ 020168E8 5820a0e3
    bl       sub_02007E90             @ 020168EC 67c5ffeb
    ldr      r1, [r7, #0x1c]          @ 020168F0 1c1097e5
    mov      r4, #0x16                @ 020168F4 1640a0e3
    add      r0, r1, #0x400           @ 020168F8 010b81e2
    add      r1, r1, #0x300           @ 020168FC 031c81e2
    ldrh     r2, [r0, #0xb0]          @ 02016900 b02bd0e1
    ldrh     r0, [r1, #0x5a]          @ 02016904 ba05d1e1
    mov      sb, sl                   @ 02016908 0a90a0e1
    mov      r8, #2                   @ 0201690C 0280a0e3
    eor      r0, r2, r0               @ 02016910 000022e0
    lsl      r6, r0, #0x10            @ 02016914 0068a0e1
    mov      r5, r4                   @ 02016918 0450a0e1
    b        loc_02016974             @ 0201691C 140000ea

@ ======================================================================
@ sub_02016920  [arm]  addr=0x02016920 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016920:
    .arm
    lsl      r0, r8, sb               @ 02016920 1809a0e1
    tst      r0, r6, lsr #16          @ 02016924 260810e1
    beq      loc_02016970             @ 02016928 1000000a
    ldr      r0, [r7, #0x1c]          @ 0201692C 1c0097e5

@ ======================================================================
@ sub_02016930  [thumb]  addr=0x02016930 size=0x120  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02016920, sub_020161D0, sub_02013E70
@   - Called from 0 known site(s)
@ ======================================================================
sub_02016930:
    .thumb
    push     {r1, r3, r4, r7, lr}     @ 02016930 9ab5
    b        loc_02016978             @ 02016932 21e0
    .word    0xE280005E          @ 02016934
    .word    0xE2800C03          @ 02016938
    .word    0xE0200499          @ 0201693C
    .word    0xE3A02016          @ 02016940
    .word    0xEBFFC557          @ 02016944
    .word    0xE597101C          @ 02016948
    .word    0xE1A00918          @ 0201694C
    .word    0xE2811B01          @ 02016950
    .word    0xE28AA001          @ 02016954
    .word    0xE1D12BB0          @ 02016958
    .word    0xE1A00800          @ 0201695C
    .word    0xE35A0004          @ 02016960
    .word    0xE1820820          @ 02016964
    .word    0xE1C10BB0          @ 02016968
    .word    0x0A000002          @ 0201696C
    .arm
loc_02016970:
    add      sb, sb, #1               @ 02016970 019089e2
loc_02016974:
    cmp      sb, #0xf                 @ 02016974 0f0059e3
loc_02016978:
    blt      sub_02016920             @ 02016978 e8ffffba
    cmp      sl, #4                   @ 0201697C 04005ae3
    ldr      r4, [pc, #0xb4]          @ 02016980 b4409fe5
    bhs      loc_020169A0             @ 02016984 0500002a
    mov      r0, #0x16                @ 02016988 1600a0e3
    mul      r1, sl, r0               @ 0201698C 9a0001e0
    ldr      r2, [pc, #0xb0]          @ 02016990 b0209fe5
    ldrb     r0, [r2, r1]             @ 02016994 0100d2e7
    bic      r0, r0, #0xf0            @ 02016998 f000c0e3
    strb     r0, [r2, r1]             @ 0201699C 0100c2e7
loc_020169A0:
    ldr      r5, [pc, #0x98]          @ 020169A0 98509fe5
    mov      r1, #0                   @ 020169A4 0010a0e3
    strh     r1, [r5, #8]             @ 020169A8 b810c5e1
    ldr      r0, [pc, #0x98]          @ 020169AC 98009fe5
    mov      r1, #0x68                @ 020169B0 6810a0e3
    bl       sub_020161D0             @ 020169B4 05feffeb
    strh     r0, [r5, #8]             @ 020169B8 b800c5e1
    ldr      r1, [r4, #0x1c]          @ 020169BC 1c1094e5
    ldr      r3, [sp, #8]             @ 020169C0 08309de5
    add      r0, r1, #0x400           @ 020169C4 010b81e2
    add      r1, r1, #0x300           @ 020169C8 031c81e2
    ldrh     r2, [r0, #0xb0]          @ 020169CC b02bd0e1
    ldrh     r0, [r1, #0x5a]          @ 020169D0 ba05d1e1
    ldr      r1, [pc, #0x64]          @ 020169D4 64109fe5
    cmp      r2, r0                   @ 020169D8 000052e1
    moveq    r0, #1                   @ 020169DC 0100a003
    strbeq   r0, [r4, #0x24]          @ 020169E0 2400c405
    ldr      r0, [sp, #0x10]          @ 020169E4 10009de5
    orr      r2, r0, #3               @ 020169E8 032080e3
    ldr      r0, [sp, #0xc]           @ 020169EC 0c009de5
    and      r5, r2, #0xff            @ 020169F0 ff5002e2
    str      r0, [sp]                 @ 020169F4 00008de5
    mov      r0, #0                   @ 020169F8 0000a0e3
    mov      r2, #0x70                @ 020169FC 7020a0e3
    str      r5, [sp, #4]             @ 02016A00 04508de5
    bl       sub_02013E70             @ 02016A04 19f5ffeb
    ldr      r0, [r4, #0x10]          @ 02016A08 100094e5
    cmp      r0, #1                   @ 02016A0C 010050e3
    addne    sp, sp, #0x14            @ 02016A10 14d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02016A14 f08fbd18
    ldr      r1, [r4, #0x14]          @ 02016A18 141094e5
    cmp      r1, #0                   @ 02016A1C 000051e3
    addeq    sp, sp, #0x14            @ 02016A20 14d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02016A24 f08fbd08
    ldr      r0, [r4, #0x1c]          @ 02016A28 1c0094e5
    ldr      r0, [r0, #0x4b8]         @ 02016A2C b80490e5
    blx      r1                       @ 02016A30 31ff2fe1
    add      sp, sp, #0x14            @ 02016A34 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02016A38 f08fbde8
    .word    0x0215F908          @ 02016A3C
    .word    0x0215F940          @ 02016A40
    .word    0x0215F9A8          @ 02016A44
    .word    0x0215F950          @ 02016A48
    .word    0x0215F948          @ 02016A4C

@ ======================================================================
@ sub_02016A50  [arm]  addr=0x02016A50 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016A50:
    .arm
    ldrh     r1, [r0, #0x40]          @ 02016A50 b014d0e1
    cmp      r1, #1                   @ 02016A54 010051e3
    bne      loc_02016A68             @ 02016A58 0200001a
    ldrb     r0, [r0, #0x4b]          @ 02016A5C 4b00d0e5
    tst      r0, #2                   @ 02016A60 020010e3
    bne      loc_02016A70             @ 02016A64 0100001a
loc_02016A68:
    mov      r0, #0                   @ 02016A68 0000a0e3
    bx       lr                       @ 02016A6C 1eff2fe1
loc_02016A70:
    mov      r0, #1                   @ 02016A70 0100a0e3
    bx       lr                       @ 02016A74 1eff2fe1

@ ======================================================================
@ sub_02016A78  [arm]  addr=0x02016A78 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020120A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016A78:
    .arm
    push     {r4, lr}                 @ 02016A78 10402de9
    mov      r4, r0                   @ 02016A7C 0040a0e1
    bl       sub_020120A0             @ 02016A80 86edffeb
    cmp      r0, #0                   @ 02016A84 000050e3
    moveq    r0, #0                   @ 02016A88 0000a003
    popeq    {r4, pc}                 @ 02016A8C 1080bd08
    ldrh     ip, [r4, #6]             @ 02016A90 b6c0d4e1
    mov      r3, #0                   @ 02016A94 0030a0e3
    mov      r2, #1                   @ 02016A98 0120a0e3
    mov      lr, ip                   @ 02016A9C 0ce0a0e1

@ ======================================================================
@ sub_02016AA0  [arm]  addr=0x02016AA0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02016AA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016AA0:
    .arm
    tst      r0, lr                   @ 02016AA0 0e0010e1
    cmpne    ip, lr                   @ 02016AA4 0e005c11
    strhne   lr, [r4, #6]             @ 02016AA8 b6e0c411
    bne      loc_02016AD8             @ 02016AAC 0900001a
    add      r1, r3, #1               @ 02016AB0 011083e2
    lsl      r1, r1, #0x10            @ 02016AB4 0118a0e1
    cmp      lr, #0                   @ 02016AB8 00005ee3
    lsr      r3, r1, #0x10            @ 02016ABC 2138a0e1
    moveq    r1, r2                   @ 02016AC0 0210a001
    lslne    r1, lr, #1               @ 02016AC4 8e10a011
    lsl      r1, r1, #0x10            @ 02016AC8 0118a0e1
    cmp      r3, #0x10                @ 02016ACC 100053e3
    lsr      lr, r1, #0x10            @ 02016AD0 21e8a0e1
    blo      sub_02016AA0             @ 02016AD4 f1ffff3a
loc_02016AD8:
    mov      r0, #1                   @ 02016AD8 0100a0e3
    pop      {r4, pc}                 @ 02016ADC 1080bde8

@ ======================================================================
@ sub_02016AE0  [arm]  addr=0x02016AE0 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016AE0:
    .arm
    ldr      r1, [pc, #0x54]          @ 02016AE0 54109fe5
    mov      r0, #0                   @ 02016AE4 0000a0e3
    ldr      ip, [r1, #0xc]           @ 02016AE8 0cc091e5
    mov      r3, r0                   @ 02016AEC 0030a0e1
    add      r1, ip, #0x500           @ 02016AF0 051c8ce2
    ldrh     r1, [r1, #0x28]          @ 02016AF4 b812d1e1
    mov      r2, r0                   @ 02016AF8 0020a0e1
    cmp      r1, #1                   @ 02016AFC 010051e3
    ldrbeq   r1, [ip, #0x50c]         @ 02016B00 0c15dc05
    cmpeq    r1, #0                   @ 02016B04 00005103
    moveq    r3, #1                   @ 02016B08 0130a003
    cmp      r3, #0                   @ 02016B0C 000053e3
    beq      loc_02016B24             @ 02016B10 0300000a
    add      r1, ip, #0x500           @ 02016B14 051c8ce2
    ldrh     r1, [r1, #0x26]          @ 02016B18 b612d1e1
    cmp      r1, #0                   @ 02016B1C 000051e3
    moveq    r2, #1                   @ 02016B20 0120a003
loc_02016B24:
    cmp      r2, #0                   @ 02016B24 000052e3
    addne    r1, ip, #0x500           @ 02016B28 051c8c12
    ldrhne   r1, [r1, #0x2a]          @ 02016B2C ba12d111
    cmpne    r1, #0                   @ 02016B30 00005113
    movne    r0, #1                   @ 02016B34 0100a013
    bx       lr                       @ 02016B38 1eff2fe1
    .word    0x0215F9B0          @ 02016B3C

@ ======================================================================
@ sub_02016B40  [arm]  addr=0x02016B40 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011D08, sub_0201884C, sub_02013F88
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016B40:
    .arm
    push     {r3, r4, lr}             @ 02016B40 18402de9
    sub      sp, sp, #4               @ 02016B44 04d04de2
    ldr      r4, [pc, #0x44]          @ 02016B48 44409fe5 | func pointer
    mov      r0, r4                   @ 02016B4C 0400a0e1
    bl       sub_02011D08             @ 02016B50 6cecffeb
    mov      r1, r0                   @ 02016B54 0010a0e1
    mov      r0, #0x80                @ 02016B58 8000a0e3
    bl       sub_0201884C             @ 02016B5C 3a0700eb
    ldr      r3, [pc, #0x30]          @ 02016B60 30309fe5 | ptr 0x021461A4
    mov      r0, r4                   @ 02016B64 0400a0e1
    ldrh     r1, [r3]                 @ 02016B68 b010d3e1
    str      r1, [sp]                 @ 02016B6C 00108de5
    ldrh     r1, [r3, #4]             @ 02016B70 b410d3e1
    ldrh     r2, [r3, #2]             @ 02016B74 b220d3e1
    ldrh     r3, [r3, #6]             @ 02016B78 b630d3e1
    bl       sub_02013F88             @ 02016B7C 01f5ffeb
    mov      r1, r0                   @ 02016B80 0010a0e1
    mov      r0, #0x1d                @ 02016B84 1d00a0e3
    bl       sub_0201884C             @ 02016B88 2f0700eb
    add      sp, sp, #4               @ 02016B8C 04d08de2
    pop      {r3, r4, pc}             @ 02016B90 1880bde8
    .word    0x02016BE0          @ 02016B94 | func pointer -> sub_02016BE0
    .word    0x021461A4          @ 02016B98

@ ======================================================================
@ sub_02016B9C  [arm]  addr=0x02016B9C size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02016B9C:
    .arm
    push     {r3, lr}                 @ 02016B9C 08402de9
    ldr      r2, [pc, #0x34]          @ 02016BA0 34209fe5
    mov      ip, #0                   @ 02016BA4 00c0a0e3
    ldr      r3, [r2, #0xc]           @ 02016BA8 0c3092e5
    mov      r1, r0                   @ 02016BAC 0010a0e1
    strb     ip, [r3, #0x50d]         @ 02016BB0 0dc5c3e5
    ldr      r0, [r2, #0x10]          @ 02016BB4 100092e5
    add      r0, r0, #0x1300          @ 02016BB8 130c80e2
    strh     ip, [r0, #0x16]          @ 02016BBC b6c1c0e1
    ldr      r0, [r2, #0xc]           @ 02016BC0 0c0092e5
    ldr      r2, [r0, #0x51c]         @ 02016BC4 1c2590e5
    cmp      r2, #0                   @ 02016BC8 000052e3
    popeq    {r3, pc}                 @ 02016BCC 0880bd08
    mov      r0, #0x11                @ 02016BD0 1100a0e3
    blx      r2                       @ 02016BD4 32ff2fe1
    pop      {r3, pc}                 @ 02016BD8 0880bde8
    .word    0x0215F9B0          @ 02016BDC

@ ======================================================================
@ sub_02016BE0  [arm]  addr=0x02016BE0 size=0x7D4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201268C, sub_0201884C, sub_020127B8, sub_02016B9C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02016BE0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02016BE0 f8412de9
    sub      sp, sp, #0x1c            @ 02016BE4 1cd04de2
    mov      r8, r0                   @ 02016BE8 0080a0e1
    ldrh     r1, [r8]                 @ 02016BEC b010d8e1
    mov      r5, #1                   @ 02016BF0 0150a0e3
    mov      r6, #0                   @ 02016BF4 0060a0e3
    cmp      r1, #0x19                @ 02016BF8 190051e3
    ldr      r4, [pc, #0x7a0]         @ 02016BFC a0479fe5
    bgt      loc_02016C58             @ 02016C00 140000ca
    cmp      r1, #0x19                @ 02016C04 190051e3
    bge      loc_02016D24             @ 02016C08 450000aa
    cmp      r1, #0xf                 @ 02016C0C 0f0051e3
    addls    pc, pc, r1, lsl #2       @ 02016C10 01f18f90
    b        loc_02017388             @ 02016C14 db0100ea
    .word    0xEA000015          @ 02016C18
    .word    0xEA000157          @ 02016C1C
    .word    0xEA00018E          @ 02016C20
    .word    0xEA0001D7          @ 02016C24
    .word    0xEA0001D6          @ 02016C28
    .word    0xEA0001D5          @ 02016C2C
    .word    0xEA0001D4          @ 02016C30
    .word    0xEA00002D          @ 02016C34
    .word    0xEA00005E          @ 02016C38
    .word    0xEA0001D1          @ 02016C3C
    .word    0xEA0001D0          @ 02016C40
    .word    0xEA0001CF          @ 02016C44
    .word    0xEA0001CE          @ 02016C48
    .word    0xEA000193          @ 02016C4C
    .word    0xEA0000E1          @ 02016C50
    .word    0xEA000106          @ 02016C54
loc_02016C58:
    cmp      r1, #0x1d                @ 02016C58 1d0051e3
    bgt      loc_02016C68             @ 02016C5C 010000ca
    beq      loc_02016CA8             @ 02016C60 1000000a
    b        loc_02017388             @ 02016C64 c70100ea
loc_02016C68:
    cmp      r1, #0x80                @ 02016C68 800051e3
    beq      loc_020172D8             @ 02016C6C 9901000a
    b        loc_02017388             @ 02016C70 c40100ea
    .word    0xE1D800B2          @ 02016C74
    .word    0xE3500000          @ 02016C78
    .word    0x0A000006          @ 02016C7C
    .word    0xE594000C          @ 02016C80
    .word    0xE1A01008          @ 02016C84
    .word    0xE590251C          @ 02016C88
    .word    0xE3A00C01          @ 02016C8C
    .word    0xE12FFF32          @ 02016C90
    .word    0xE28DD01C          @ 02016C94
    .word    0xE8BD81F8          @ 02016C98
    .word    0xEBFFFFA7          @ 02016C9C
    .word    0xE28DD01C          @ 02016CA0
    .word    0xE8BD81F8          @ 02016CA4
loc_02016CA8:
    ldrh     r0, [r8, #2]             @ 02016CA8 b200d8e1
    cmp      r0, #0                   @ 02016CAC 000050e3
    beq      loc_02016CD0             @ 02016CB0 0600000a
    ldr      r0, [r4, #0xc]           @ 02016CB4 0c0094e5
    mov      r1, r8                   @ 02016CB8 0810a0e1
    ldr      r2, [r0, #0x51c]         @ 02016CBC 1c2590e5
    mov      r0, #0x100               @ 02016CC0 010ca0e3
    blx      r2                       @ 02016CC4 32ff2fe1
    add      sp, sp, #0x1c            @ 02016CC8 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02016CCC f881bde8
loc_02016CD0:
    ldr      r1, [r4, #0xc]           @ 02016CD0 0c1094e5
    ldr      r0, [pc, #0x6cc]         @ 02016CD4 cc069fe5 | func pointer
    bl       sub_0201268C             @ 02016CD8 6beeffeb
    mov      r1, r0                   @ 02016CDC 0010a0e1
    mov      r0, #7                   @ 02016CE0 0700a0e3
    bl       sub_0201884C             @ 02016CE4 d80600eb
    add      sp, sp, #0x1c            @ 02016CE8 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02016CEC f881bde8
    .word    0xE594000C          @ 02016CF0
    .word    0xE1A01008          @ 02016CF4
    .word    0xE590251C          @ 02016CF8
    .word    0xE3A00015          @ 02016CFC
    .word    0xE12FFF32          @ 02016D00
    .word    0xE59F069C          @ 02016D04
    .word    0xE1A01005          @ 02016D08
    .word    0xEBFFF488          @ 02016D0C
    .word    0xE1A01000          @ 02016D10
    .word    0xE3A00019          @ 02016D14
    .word    0xEB0006CB          @ 02016D18
    .word    0xE28DD01C          @ 02016D1C
    .word    0xE8BD81F8          @ 02016D20
loc_02016D24:
    ldr      r3, [r4, #0xc]           @ 02016D24 0c3094e5
    add      r1, r3, #0x500           @ 02016D28 051c83e2
    ldrh     r2, [r1, #0x26]          @ 02016D2C b622d1e1
    cmp      r2, #0                   @ 02016D30 000052e3
    bne      loc_02016D80             @ 02016D34 1100001a
    ldrh     r0, [r8, #2]             @ 02016D38 b200d8e1
    cmp      r0, #0                   @ 02016D3C 000050e3
    beq      loc_02016D5C             @ 02016D40 0500000a
    ldr      r2, [r3, #0x51c]         @ 02016D44 1c2593e5
    mov      r1, r8                   @ 02016D48 0810a0e1
    mov      r0, #0x100               @ 02016D4C 010ca0e3
    blx      r2                       @ 02016D50 32ff2fe1
    add      sp, sp, #0x1c            @ 02016D54 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02016D58 f881bde8
loc_02016D5C:
    ldr      r1, [pc, #0x648]         @ 02016D5C 48169fe5 | ptr 0x021461A4
    ldr      r0, [pc, #0x640]         @ 02016D60 40069fe5 | func pointer
    ldr      r1, [r1, #8]             @ 02016D64 081091e5
    bl       sub_020127B8             @ 02016D68 92eeffeb
    mov      r1, r0                   @ 02016D6C 0010a0e1
    mov      r0, #8                   @ 02016D70 0800a0e3
    bl       sub_0201884C             @ 02016D74 b40600eb
    add      sp, sp, #0x1c            @ 02016D78 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02016D7C f881bde8
loc_02016D80:
    ldrh     r2, [r8, #2]             @ 02016D80 b220d8e1
    cmp      r2, #0                   @ 02016D84 000052e3
    beq      loc_02016DAC             @ 02016D88 0700000a
    strh     r6, [r1, #0x26]          @ 02016D8C b662c1e1
    ldr      r0, [r4, #0xc]           @ 02016D90 0c0094e5
    mov      r1, r8                   @ 02016D94 0810a0e1
    ldr      r2, [r0, #0x51c]         @ 02016D98 1c2590e5
    mov      r0, #0x100               @ 02016D9C 010ca0e3
    blx      r2                       @ 02016DA0 32ff2fe1
    add      sp, sp, #0x1c            @ 02016DA4 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02016DA8 f881bde8
loc_02016DAC:
    bl       sub_02016B9C             @ 02016DAC 7affffeb
    add      sp, sp, #0x1c            @ 02016DB0 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02016DB4 f881bde8
    .word    0xE1D800B2          @ 02016DB8
    .word    0xE3500000          @ 02016DBC
    .word    0x0A000006          @ 02016DC0
    .word    0xE594000C          @ 02016DC4
    .word    0xE1A01008          @ 02016DC8
    .word    0xE590251C          @ 02016DCC
    .word    0xE3A00C01          @ 02016DD0
    .word    0xE12FFF32          @ 02016DD4
    .word    0xE28DD01C          @ 02016DD8
    .word    0xE8BD81F8          @ 02016DDC
    .word    0xE1D800B8          @ 02016DE0
    .word    0xE3500007          @ 02016DE4
    .word    0xCA000008          @ 02016DE8
    .word    0xAA000017          @ 02016DEC
    .word    0xE3500002          @ 02016DF0
    .word    0xCA000071          @ 02016DF4
    .word    0xE3500000          @ 02016DF8
    .word    0xBA00006F          @ 02016DFC
    .word    0x0A00000A          @ 02016E00
    .word    0xE3500002          @ 02016E04
    .word    0x0A000060          @ 02016E08
    .word    0xEA00006B          @ 02016E0C
    .word    0xE3500009          @ 02016E10
    .word    0xCA000001          @ 02016E14
    .word    0x0A00004D          @ 02016E18
    .word    0xEA000067          @ 02016E1C
    .word    0xE350001A          @ 02016E20
    .word    0x028DD01C          @ 02016E24
    .word    0x08BD81F8          @ 02016E28
    .word    0xEA000063          @ 02016E2C
    .word    0xE594000C          @ 02016E30
    .word    0xE28DD01C          @ 02016E34
    .word    0xE2800C05          @ 02016E38
    .word    0xE1C062BA          @ 02016E3C
    .word    0xE594000C          @ 02016E40
    .word    0xE2800C05          @ 02016E44
    .word    0xE1C062B8          @ 02016E48
    .word    0xE8BD81F8          @ 02016E4C
    .word    0xE594000C          @ 02016E50
    .word    0xE2802C05          @ 02016E54
    .word    0xE1D202B6          @ 02016E58
    .word    0xE3500001          @ 02016E5C
    .word    0x028DD01C          @ 02016E60
    .word    0x08BD81F8          @ 02016E64
    .word    0xE1D801B0          @ 02016E68
    .word    0xE1A07005          @ 02016E6C
    .word    0xE1D232BA          @ 02016E70
    .word    0xE1A00017          @ 02016E74
    .word    0xE1A01800          @ 02016E78
    .word    0xE1831821          @ 02016E7C
    .word    0xE1C212BA          @ 02016E80
    .word    0xE594200C          @ 02016E84
    .word    0xE1A00006          @ 02016E88
    .word    0xE592251C          @ 02016E8C
    .word    0xE1A01008          @ 02016E90
    .word    0xE12FFF32          @ 02016E94
    .word    0xE594000C          @ 02016E98
    .word    0xE2800C05          @ 02016E9C
    .word    0xE1D002B8          @ 02016EA0
    .word    0xE3500000          @ 02016EA4
    .word    0x05940010          @ 02016EA8
    .word    0x02800A01          @ 02016EAC
    .word    0x0590131C          @ 02016EB0
    .word    0x03510000          @ 02016EB4
    .word    0x1A00001A          @ 02016EB8
    .word    0xE580731C          @ 02016EBC
    .word    0xE594000C          @ 02016EC0
    .word    0xE594300C          @ 02016EC4
    .word    0xE2800C05          @ 02016EC8
    .word    0xE1D002BC          @ 02016ECC
    .word    0xE2831C05          @ 02016ED0
    .word    0xE1D121B8          @ 02016ED4
    .word    0xE3500000          @ 02016ED8
    .word    0x11A07006          @ 02016EDC
    .word    0xE1A00807          @ 02016EE0
    .word    0xE1A00820          @ 02016EE4
    .word    0xE58D2000          @ 02016EE8
    .word    0xE98D0041          @ 02016EEC
    .word    0xE58D600C          @ 02016EF0
    .word    0xE58D6010          @ 02016EF4
    .word    0xE58D5014          @ 02016EF8
    .word    0xE58D5018          @ 02016EFC
    .word    0xE1D121BA          @ 02016F00
    .word    0xE5931504          @ 02016F04
    .word    0xE59F0498          @ 02016F08
    .word    0xE2833040          @ 02016F0C
    .word    0xEBFFEF8B          @ 02016F10
    .word    0xE1A01000          @ 02016F14
    .word    0xE3A0000E          @ 02016F18
    .word    0xEB00064A          @ 02016F1C
    .word    0xE28DD01C          @ 02016F20
    .word    0xE8BD81F8          @ 02016F24
    .word    0xEBFFFEEC          @ 02016F28
    .word    0xE3500000          @ 02016F2C
    .word    0x028DD01C          @ 02016F30
    .word    0x08BD81F8          @ 02016F34
    .word    0xE594100C          @ 02016F38
    .word    0xE3A00019          @ 02016F3C
    .word    0xE591251C          @ 02016F40
    .word    0xE3A01000          @ 02016F44
    .word    0xE12FFF32          @ 02016F48
    .word    0xE28DD01C          @ 02016F4C
    .word    0xE8BD81F8          @ 02016F50
    .word    0xE594000C          @ 02016F54
    .word    0xE1D811B0          @ 02016F58
    .word    0xE2803C05          @ 02016F5C
    .word    0xE1A00005          @ 02016F60
    .word    0xE1E01110          @ 02016F64
    .word    0xE1A02801          @ 02016F68
    .word    0xE1D352BA          @ 02016F6C
    .word    0xE1A01008          @ 02016F70
    .word    0xE0052822          @ 02016F74
    .word    0xE1C322BA          @ 02016F78
    .word    0xE594200C          @ 02016F7C
    .word    0xE592251C          @ 02016F80
    .word    0xE12FFF32          @ 02016F84
    .word    0xE28DD01C          @ 02016F88
    .word    0xE8BD81F8          @ 02016F8C
    .word    0xE594100C          @ 02016F90
    .word    0xE2810C05          @ 02016F94
    .word    0xE1D002B6          @ 02016F98
    .word    0xE3500001          @ 02016F9C
    .word    0x028DD01C          @ 02016FA0
    .word    0x08BD81F8          @ 02016FA4
    .word    0xE591251C          @ 02016FA8
    .word    0xE1A01008          @ 02016FAC
    .word    0xE3A0001C          @ 02016FB0
    .word    0xE12FFF32          @ 02016FB4
    .word    0xE28DD01C          @ 02016FB8
    .word    0xE8BD81F8          @ 02016FBC
    .word    0xE594000C          @ 02016FC0
    .word    0xE1A01008          @ 02016FC4
    .word    0xE590251C          @ 02016FC8
    .word    0xE3A00C01          @ 02016FCC
    .word    0xE12FFF32          @ 02016FD0
    .word    0xE28DD01C          @ 02016FD4
    .word    0xE8BD81F8          @ 02016FD8
    .word    0xE5940010          @ 02016FDC
    .word    0xE1A01006          @ 02016FE0
    .word    0xE2800A01          @ 02016FE4
    .word    0xE580131C          @ 02016FE8
    .word    0xE1D800B4          @ 02016FEC
    .word    0xE350000A          @ 02016FF0
    .word    0x0A000002          @ 02016FF4
    .word    0xE350000B          @ 02016FF8
    .word    0x0A00000E          @ 02016FFC
    .word    0xEA000014          @ 02017000
    .word    0xE594000C          @ 02017004
    .word    0xE2800C05          @ 02017008
    .word    0xE1C052B8          @ 0201700C
    .word    0xE594200C          @ 02017010
    .word    0xE2820C05          @ 02017014
    .word    0xE1D002B6          @ 02017018
    .word    0xE3500000          @ 0201701C
    .word    0x128DD01C          @ 02017020
    .word    0x18BD81F8          @ 02017024
    .word    0xE592251C          @ 02017028
    .word    0xE3A00019          @ 0201702C
    .word    0xE12FFF32          @ 02017030
    .word    0xE28DD01C          @ 02017034
    .word    0xE8BD81F8          @ 02017038
    .word    0xE594000C          @ 0201703C
    .word    0xE5981008          @ 02017040
    .word    0xE590251C          @ 02017044
    .word    0xE3A00003          @ 02017048
    .word    0xE12FFF32          @ 0201704C
    .word    0xE28DD01C          @ 02017050
    .word    0xE8BD81F8          @ 02017054
    .word    0xE594000C          @ 02017058
    .word    0xE1A01008          @ 0201705C
    .word    0xE590251C          @ 02017060
    .word    0xE3A00C01          @ 02017064
    .word    0xE12FFF32          @ 02017068
    .word    0xE28DD01C          @ 0201706C
    .word    0xE8BD81F8          @ 02017070
    .word    0xE5943010          @ 02017074
    .word    0xE2830A07          @ 02017078
    .word    0xE59004C8          @ 0201707C
    .word    0xE3500000          @ 02017080
    .word    0x0A000010          @ 02017084
    .word    0xE1A02006          @ 02017088
    .word    0xE1A01002          @ 0201708C
    .word    0xE0830101          @ 02017090
    .word    0xE2800A01          @ 02017094
    .word    0xE59004E8          @ 02017098
    .word    0xE3500000          @ 0201709C
    .word    0x0A000002          @ 020170A0
    .word    0xE2822001          @ 020170A4
    .word    0xE3520002          @ 020170A8
    .word    0x2A000002          @ 020170AC
    .word    0xE2811001          @ 020170B0
    .word    0xE351000F          @ 020170B4
    .word    0x3AFFFFF4          @ 020170B8
    .word    0xE3520001          @ 020170BC
    .word    0x1A000001          @ 020170C0
    .word    0xE59F02E4          @ 020170C4
    .word    0xEBFFC0A8          @ 020170C8
    .word    0xE594000C          @ 020170CC
    .word    0xE5C0650C          @ 020170D0
    .word    0xE1D800B2          @ 020170D4
    .word    0xE3500000          @ 020170D8
    .word    0x1A000010          @ 020170DC
    .word    0xE594000C          @ 020170E0
    .word    0xE1A01008          @ 020170E4
    .word    0xE590251C          @ 020170E8
    .word    0xE3A00002          @ 020170EC
    .word    0xE12FFF32          @ 020170F0
    .word    0xE594100C          @ 020170F4
    .word    0xE2810C05          @ 020170F8
    .word    0xE1D002B6          @ 020170FC
    .word    0xE3500000          @ 02017100
    .word    0x128DD01C          @ 02017104
    .word    0x18BD81F8          @ 02017108
    .word    0xE591251C          @ 0201710C
    .word    0xE1A01006          @ 02017110
    .word    0xE3A00019          @ 02017114
    .word    0xE12FFF32          @ 02017118
    .word    0xE28DD01C          @ 0201711C
    .word    0xE8BD81F8          @ 02017120
    .word    0xE350000A          @ 02017124
    .word    0xE594000C          @ 02017128
    .word    0xE1A01008          @ 0201712C
    .word    0xE590251C          @ 02017130
    .word    0x1A000003          @ 02017134
    .word    0xE3A0002A          @ 02017138
    .word    0xE12FFF32          @ 0201713C
    .word    0xE28DD01C          @ 02017140
    .word    0xE8BD81F8          @ 02017144
    .word    0xE3A00013          @ 02017148
    .word    0xE12FFF32          @ 0201714C
    .word    0xE594100C          @ 02017150
    .word    0xE2810C05          @ 02017154
    .word    0xE1D002B6          @ 02017158
    .word    0xE3500000          @ 0201715C
    .word    0x128DD01C          @ 02017160
    .word    0x18BD81F8          @ 02017164
    .word    0xE591251C          @ 02017168
    .word    0xE1A01006          @ 0201716C
    .word    0xE3A00019          @ 02017170
    .word    0xE12FFF32          @ 02017174
    .word    0xE28DD01C          @ 02017178
    .word    0xE8BD81F8          @ 0201717C
    .word    0xE5940010          @ 02017180
    .word    0xE2800A01          @ 02017184
    .word    0xE5900320          @ 02017188
    .word    0xE3500000          @ 0201718C
    .word    0x1A000017          @ 02017190
    .word    0xE1D800B2          @ 02017194
    .word    0xE3500000          @ 02017198
    .word    0xE594000C          @ 0201719C
    .word    0xE2800C05          @ 020171A0
    .word    0x0A000007          @ 020171A4
    .word    0xE1C062B6          @ 020171A8
    .word    0xE594000C          @ 020171AC
    .word    0xE1A01008          @ 020171B0
    .word    0xE590251C          @ 020171B4
    .word    0xE3A00C01          @ 020171B8
    .word    0xE12FFF32          @ 020171BC
    .word    0xE28DD01C          @ 020171C0
    .word    0xE8BD81F8          @ 020171C4
    .word    0xE1C062BA          @ 020171C8
    .word    0xE594100C          @ 020171CC
    .word    0xE59F01D0          @ 020171D0
    .word    0xE2811C05          @ 020171D4
    .word    0xE1C162B8          @ 020171D8
    .word    0xEBFFED19          @ 020171DC
    .word    0xE1A01000          @ 020171E0
    .word    0xE3A00002          @ 020171E4
    .word    0xEB000597          @ 020171E8
    .word    0xE28DD01C          @ 020171EC
    .word    0xE8BD81F8          @ 020171F0
    .word    0xE1A01006          @ 020171F4
    .word    0xE1A02006          @ 020171F8
    .word    0xE1A00005          @ 020171FC
    .word    0xEBFFEAD1          @ 02017200
    .word    0xE1A00006          @ 02017204
    .word    0xEBFFEABE          @ 02017208
    .word    0xE1D800B2          @ 0201720C
    .word    0xE3500000          @ 02017210
    .word    0x0A000009          @ 02017214
    .word    0xE594000C          @ 02017218
    .word    0xE1A01008          @ 0201721C
    .word    0xE2800C05          @ 02017220
    .word    0xE1C062B6          @ 02017224
    .word    0xE594200C          @ 02017228
    .word    0xE3A00C01          @ 0201722C
    .word    0xE592251C          @ 02017230
    .word    0xE12FFF32          @ 02017234
    .word    0xE28DD01C          @ 02017238
    .word    0xE8BD81F8          @ 0201723C
    .word    0xE59F0160          @ 02017240
    .word    0xE1A01006          @ 02017244
    .word    0xEBFFF339          @ 02017248
    .word    0xE1A01000          @ 0201724C
    .word    0xE3A00019          @ 02017250
    .word    0xEB00057C          @ 02017254
    .word    0xE28DD01C          @ 02017258
    .word    0xE8BD81F8          @ 0201725C
    .word    0xE1D810B2          @ 02017260
    .word    0xE3510000          @ 02017264
    .word    0x0A000009          @ 02017268
    .word    0xE594000C          @ 0201726C
    .word    0xE1A01008          @ 02017270
    .word    0xE2800C05          @ 02017274
    .word    0xE1C062B6          @ 02017278
    .word    0xE594000C          @ 0201727C
    .word    0xE590251C          @ 02017280
    .word    0xE3A00C01          @ 02017284
    .word    0xE12FFF32          @ 02017288
    .word    0xE28DD01C          @ 0201728C
    .word    0xE8BD81F8          @ 02017290
    .word    0xEBFFFE40          @ 02017294
    .word    0xE28DD01C          @ 02017298
    .word    0xE8BD81F8          @ 0201729C
    .word    0xE1D800B2          @ 020172A0
    .word    0xE3500000          @ 020172A4
    .word    0x128DD01C          @ 020172A8
    .word    0x18BD81F8          @ 020172AC
    .word    0xE594100C          @ 020172B0
    .word    0xE1D800BA          @ 020172B4
    .word    0xE2811C05          @ 020172B8
    .word    0xE1D122BA          @ 020172BC
    .word    0xE1E00000          @ 020172C0
    .word    0xE1A00800          @ 020172C4
    .word    0xE0020820          @ 020172C8
    .word    0xE1C102BA          @ 020172CC
    .word    0xE28DD01C          @ 020172D0
    .word    0xE8BD81F8          @ 020172D4
loc_020172D8:
    ldrh     r0, [r8, #4]             @ 020172D8 b400d8e1
    sub      r0, r0, #0x10            @ 020172DC 100040e2
    cmp      r0, #7                   @ 020172E0 070050e3
    addls    pc, pc, r0, lsl #2       @ 020172E4 00f18f90
    b        loc_0201739C             @ 020172E8 2b0000ea
    .word    0xEA000006          @ 020172EC
    .word    0xEA00000C          @ 020172F0
    .word    0xEA000012          @ 020172F4
    .word    0xEA000018          @ 020172F8
    .word    0xEA000026          @ 020172FC
    .word    0xEA000025          @ 02017300
    .word    0xEA00001C          @ 02017304
    .word    0xEA000023          @ 02017308
    .word    0xE594000C          @ 0201730C
    .word    0xE1A01008          @ 02017310
    .word    0xE590251C          @ 02017314
    .word    0xE3A0001D          @ 02017318
    .word    0xE12FFF32          @ 0201731C
    .word    0xE28DD01C          @ 02017320
    .word    0xE8BD81F8          @ 02017324
    .word    0xE594000C          @ 02017328
    .word    0xE1A01008          @ 0201732C
    .word    0xE590251C          @ 02017330
    .word    0xE3A0001F          @ 02017334
    .word    0xE12FFF32          @ 02017338
    .word    0xE28DD01C          @ 0201733C
    .word    0xE8BD81F8          @ 02017340
    .word    0xE594000C          @ 02017344
    .word    0xE1A01008          @ 02017348
    .word    0xE590251C          @ 0201734C
    .word    0xE3A00020          @ 02017350
    .word    0xE12FFF32          @ 02017354
    .word    0xE28DD01C          @ 02017358
    .word    0xE8BD81F8          @ 0201735C
    .word    0xE594000C          @ 02017360
    .word    0xE1A01008          @ 02017364
    .word    0xE590251C          @ 02017368
    .word    0xE3A00021          @ 0201736C
    .word    0xE12FFF32          @ 02017370
    .word    0xE28DD01C          @ 02017374
    .word    0xE8BD81F8          @ 02017378
    .word    0xEBFFC0C8          @ 0201737C
    .word    0xE28DD01C          @ 02017380
    .word    0xE8BD81F8          @ 02017384
loc_02017388:
    ldr      r0, [r4, #0xc]           @ 02017388 0c0094e5
    mov      r1, r8                   @ 0201738C 0810a0e1
    ldr      r2, [r0, #0x51c]         @ 02017390 1c2590e5
    mov      r0, #0x100               @ 02017394 010ca0e3
    blx      r2                       @ 02017398 32ff2fe1
loc_0201739C:
    add      sp, sp, #0x1c            @ 0201739C 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020173A0 f881bde8
    .word    0x0215F9B0          @ 020173A4
    .word    0x02016BE0          @ 020173A8 | func pointer -> sub_02016BE0
    .word    0x021461A4          @ 020173AC
    .word    0x00001964          @ 020173B0

@ ======================================================================
@ sub_020173B4  [arm]  addr=0x020173B4 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020173B4:
    .arm
    push     {r3, lr}                 @ 020173B4 08402de9
    mov      r1, r0                   @ 020173B8 0010a0e1
    ldrh     r0, [r1, #2]             @ 020173BC b200d1e1
    cmp      r0, #0                   @ 020173C0 000050e3
    popne    {r3, pc}                 @ 020173C4 0880bd18
    ldrh     r0, [r1, #4]             @ 020173C8 b400d1e1
    cmp      r0, #0x15                @ 020173CC 150050e3
    bgt      loc_020173E8             @ 020173D0 040000ca
    bge      loc_020173F8             @ 020173D4 070000aa
    cmp      r0, #9                   @ 020173D8 090050e3
    popgt    {r3, pc}                 @ 020173DC 0880bdc8
    cmp      r0, #7                   @ 020173E0 070050e3
    pop      {r3, pc}                 @ 020173E4 0880bde8
loc_020173E8:
    cmp      r0, #0x1a                @ 020173E8 1a0050e3
    popgt    {r3, pc}                 @ 020173EC 0880bdc8
    cmp      r0, #0x19                @ 020173F0 190050e3
    pop      {r3, pc}                 @ 020173F4 0880bde8
loc_020173F8:
    ldr      r2, [pc, #0x10]          @ 020173F8 10209fe5
    mov      r0, #9                   @ 020173FC 0900a0e3
    ldr      r2, [r2, #0xc]           @ 02017400 0c2092e5
    ldr      r2, [r2, #0x51c]         @ 02017404 1c2592e5
    blx      r2                       @ 02017408 32ff2fe1
    pop      {r3, pc}                 @ 0201740C 0880bde8
    .word    0x0215F9B0          @ 02017410

@ ======================================================================
@ sub_02017414  [arm]  addr=0x02017414 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02017460
@   - Called from 0 known site(s)
@ ======================================================================
sub_02017414:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02017414 f84f2de9
    sub      sp, sp, #0x28            @ 02017418 28d04de2
    ldrh     r2, [r0]                 @ 0201741C b020d0e1
    ldr      r4, [pc, #0x978]         @ 02017420 78499fe5
    str      r0, [sp, #0x1c]          @ 02017424 1c008de5
    ldr      r1, [pc, #0x974]         @ 02017428 74199fe5
    cmp      r2, #0x15                @ 0201742C 150052e3
    ldr      fp, [r4, #0xc]           @ 02017430 0cb094e5
    mov      r5, #0                   @ 02017434 0050a0e3
    mov      r6, #1                   @ 02017438 0160a0e3
    bgt      loc_020174A0             @ 0201743C 170000ca
    cmp      r2, #0xe                 @ 02017440 0e0052e3
    blt      sub_02017460             @ 02017444 050000ba
    beq      loc_02017BCC             @ 02017448 df01000a
    cmp      r2, #0xf                 @ 0201744C 0f0052e3
    beq      loc_02017C34             @ 02017450 f701000a
    cmp      r2, #0x15                @ 02017454 150052e3
    beq      loc_02017D44             @ 02017458 3902000a
    b        sub_02017D88             @ 0201745C 490200ea

@ ======================================================================
@ sub_02017460  [arm]  addr=0x02017460 size=0x1A8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02017D88, sub_02013F88, sub_0201884C, sub_02012874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017460:
    .arm
    cmp      r2, #0xb                 @ 02017460 0b0052e3
    bgt      loc_02017494             @ 02017464 0a0000ca
    bge      loc_02017A18             @ 02017468 6a0100aa
    cmp      r2, #2                   @ 0201746C 020052e3
    bgt      sub_02017D88             @ 02017470 440200ca
    cmp      r2, #0                   @ 02017474 000052e3
    blt      sub_02017D88             @ 02017478 420200ba
    beq      loc_020174C4             @ 0201747C 1000000a
    cmp      r2, #1                   @ 02017480 010052e3
    beq      loc_02017CA8             @ 02017484 0702000a
    cmp      r2, #2                   @ 02017488 020052e3
    beq      loc_02017D08             @ 0201748C 1d02000a
    b        sub_02017D88             @ 02017490 3c0200ea
loc_02017494:
    cmp      r2, #0xc                 @ 02017494 0c0052e3
    beq      loc_02017A68             @ 02017498 7201000a
    b        sub_02017D88             @ 0201749C 390200ea
loc_020174A0:
    cmp      r2, #0x26                @ 020174A0 260052e3
    bgt      loc_020174B8             @ 020174A4 030000ca
    bge      loc_020175B4             @ 020174A8 410000aa
    cmp      r2, #0x1d                @ 020174AC 1d0052e3
    beq      loc_02017528             @ 020174B0 1c00000a
    b        sub_02017D88             @ 020174B4 330200ea
loc_020174B8:
    cmp      r2, #0x80                @ 020174B8 800052e3
    beq      loc_02017D6C             @ 020174BC 2a02000a
    b        sub_02017D88             @ 020174C0 300200ea
loc_020174C4:
    ldrh     r0, [r0, #2]             @ 020174C4 b200d0e1
    ldr      r2, [fp, #0x51c]         @ 020174C8 1c259be5
    cmp      r0, #0                   @ 020174CC 000050e3
    beq      loc_020174E8             @ 020174D0 0400000a
    ldr      r1, [sp, #0x1c]          @ 020174D4 1c109de5
    mov      r0, #0x100               @ 020174D8 010ca0e3
    blx      r2                       @ 020174DC 32ff2fe1
    add      sp, sp, #0x28            @ 020174E0 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020174E4 f88fbde8
loc_020174E8:
    ldr      r1, [sp, #0x1c]          @ 020174E8 1c109de5
    mov      r0, #0x15                @ 020174EC 1500a0e3
    blx      r2                       @ 020174F0 32ff2fe1
    ldr      r3, [pc, #0x8ac]         @ 020174F4 ac389fe5 | ptr 0x021461A4
    ldr      r0, [pc, #0x8ac]         @ 020174F8 ac089fe5 | func pointer
    ldrh     r1, [r3]                 @ 020174FC b010d3e1
    str      r1, [sp]                 @ 02017500 00108de5
    ldrh     r1, [r3, #4]             @ 02017504 b410d3e1
    ldrh     r2, [r3, #2]             @ 02017508 b220d3e1
    ldrh     r3, [r3, #6]             @ 0201750C b630d3e1
    bl       sub_02013F88             @ 02017510 9cf2ffeb
    mov      r1, r0                   @ 02017514 0010a0e1
    mov      r0, #0x1d                @ 02017518 1d00a0e3
    bl       sub_0201884C             @ 0201751C ca0400eb
    add      sp, sp, #0x28            @ 02017520 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017524 f88fbde8
loc_02017528:
    ldrh     r0, [r0, #2]             @ 02017528 b200d0e1
    cmp      r0, #0                   @ 0201752C 000050e3
    beq      loc_0201754C             @ 02017530 0500000a
    ldr      r2, [fp, #0x51c]         @ 02017534 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017538 1c109de5
    mov      r0, #0x100               @ 0201753C 010ca0e3
    blx      r2                       @ 02017540 32ff2fe1
    add      sp, sp, #0x28            @ 02017544 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017548 f88fbde8
loc_0201754C:
    ldrh     r0, [r1, #6]             @ 0201754C b600d1e1
    cmp      r0, #0                   @ 02017550 000050e3
    strheq   r6, [r1, #6]             @ 02017554 b660c101
    ldrh     r0, [r1, #8]             @ 02017558 b800d1e1
    cmp      r0, #0                   @ 0201755C 000050e3
    moveq    r0, #0xc8                @ 02017560 c800a003
    strheq   r0, [r1, #8]             @ 02017564 b800c101
    ldr      r1, [pc, #0x834]         @ 02017568 34189fe5
    mov      r0, #0xff                @ 0201756C ff00a0e3
    strb     r0, [r1, #0xa]           @ 02017570 0a00c1e5
    strb     r0, [r1, #0xb]           @ 02017574 0b00c1e5
    strb     r0, [r1, #0xc]           @ 02017578 0c00c1e5
    strb     r0, [r1, #0xd]           @ 0201757C 0d00c1e5
    strb     r0, [r1, #0xe]           @ 02017580 0e00c1e5
    strb     r0, [r1, #0xf]           @ 02017584 0f00c1e5
    strh     r6, [r1, #0x10]          @ 02017588 b061c1e1
    strh     r5, [r1, #0x12]          @ 0201758C b251c1e1
    str      r6, [fp, #0x5e4]         @ 02017590 e4658be5
    ldr      r0, [pc, #0x810]         @ 02017594 10089fe5 | func pointer
    str      r6, [fp, #0x5e8]         @ 02017598 e8658be5
    bl       sub_02012874             @ 0201759C b4ecffeb
    mov      r1, r0                   @ 020175A0 0010a0e1
    mov      r0, #0x26                @ 020175A4 2600a0e3
    bl       sub_0201884C             @ 020175A8 a70400eb
    add      sp, sp, #0x28            @ 020175AC 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020175B0 f88fbde8
loc_020175B4:
    ldrh     r0, [r0, #2]             @ 020175B4 b200d0e1
    cmp      r0, #0                   @ 020175B8 000050e3
    beq      loc_020175D8             @ 020175BC 0500000a
    ldr      r2, [fp, #0x51c]         @ 020175C0 1c259be5
    ldr      r1, [sp, #0x1c]          @ 020175C4 1c109de5
    mov      r0, #0x100               @ 020175C8 010ca0e3
    blx      r2                       @ 020175CC 32ff2fe1
    add      sp, sp, #0x28            @ 020175D0 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020175D4 f88fbde8
loc_020175D8:
    ldr      r0, [sp, #0x1c]          @ 020175D8 1c009de5
    ldrh     r0, [r0, #8]             @ 020175DC b800d0e1
    cmp      r0, #3                   @ 020175E0 030050e3
    addeq    sp, sp, #0x28            @ 020175E4 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020175E8 f88fbd08
    cmp      r0, #4                   @ 020175EC 040050e3
    beq      loc_020179A0             @ 020175F0 ea00000a
    cmp      r0, #5                   @ 020175F4 050050e3
    bne      loc_02017A00             @ 020175F8 0001001a
    mov      r0, r5                   @ 020175FC 0500a0e1
    str      r0, [sp, #0x20]          @ 02017600 20008de5
    b        loc_0201791C             @ 02017604 c40000ea

@ ======================================================================
@ sub_02017608  [arm]  addr=0x02017608 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02017640
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017608:
    .arm
    ldr      r1, [sp, #0x1c]          @ 02017608 1c109de5
    ldr      r0, [sp, #0x24]          @ 0201760C 24009de5
    mov      r2, #0                   @ 02017610 0020a0e3
    add      r0, r1, r0, lsl #2       @ 02017614 000181e0
    ldr      r4, [r0, #0x10]          @ 02017618 104090e5
    mov      r3, r2                   @ 0201761C 0230a0e1
    ldrh     r1, [r4, #0x3c]          @ 02017620 bc13d4e1
    mov      r6, r2                   @ 02017624 0260a0e1
    mov      r0, r2                   @ 02017628 0200a0e1
    cmp      r1, #0x10                @ 0201762C 100051e3
    add      r5, fp, #0x600           @ 02017630 065c8be2
    blo      sub_02017640             @ 02017634 0100003a
    cmp      r1, #0x80                @ 02017638 800051e3
    movls    r0, #1                   @ 0201763C 0100a093

@ ======================================================================
@ sub_02017640  [arm]  addr=0x02017640 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02016A50
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017640:
    .arm
    cmp      r0, #0                   @ 02017640 000050e3
    beq      loc_02017658             @ 02017644 0300000a
    ldrb     r0, [r4, #0x4a]          @ 02017648 4a00d4e5
    add      r0, r0, #0x10            @ 0201764C 100080e2
    cmp      r1, r0                   @ 02017650 000051e1
    moveq    r6, #1                   @ 02017654 0160a003
loc_02017658:
    cmp      r6, #0                   @ 02017658 000056e3
    mov      r7, #1                   @ 0201765C 0170a0e3
    beq      loc_02017670             @ 02017660 0200000a
    ldrh     r0, [r4, #0x40]          @ 02017664 b004d4e1
    cmp      r0, #1                   @ 02017668 010050e3
    moveq    r3, r7                   @ 0201766C 0730a001
loc_02017670:
    cmp      r3, #0                   @ 02017670 000053e3
    beq      loc_0201768C             @ 02017674 0400000a
    ldrh     r0, [r4, #0x3c]          @ 02017678 bc03d4e1
    ldrh     r1, [r4]                 @ 0201767C b010d4e1
    add      r0, r0, #0x41            @ 02017680 410080e2
    cmp      r1, r0, lsr #1           @ 02017684 a00051e1
    moveq    r2, #1                   @ 02017688 0120a003
loc_0201768C:
    cmp      r2, #0                   @ 0201768C 000052e3
    beq      loc_020176A4             @ 02017690 0300000a
    mov      r0, r4                   @ 02017694 0400a0e1
    bl       sub_02016A50             @ 02017698 ecfcffeb
    cmp      r0, #0                   @ 0201769C 000050e3
    bne      loc_020176B8             @ 020176A0 0400001a
loc_020176A4:
    ldr      r0, [sp, #0x20]          @ 020176A4 20009de5
    add      r0, r0, #1               @ 020176A8 010080e2
    and      r0, r0, #0xff            @ 020176AC ff0000e2
    str      r0, [sp, #0x20]          @ 020176B0 20008de5
    b        loc_02017910             @ 020176B4 950000ea
loc_020176B8:
    ldr      r0, [pc, #0x6e0]         @ 020176B8 e0069fe5
    ldr      r0, [r0, #8]             @ 020176BC 080090e5
    cmp      r0, #1                   @ 020176C0 010050e3
    bne      loc_020176F8             @ 020176C4 0b00001a
    ldr      r0, [pc, #0x6d8]         @ 020176C8 d8069fe5 | ptr 0x021461A4
    ldr      r2, [r4, #0x44]          @ 020176CC 442094e5
    ldr      r1, [r0, #0x14]          @ 020176D0 141090e5
    ldr      r0, [r0, #0x10]          @ 020176D4 100090e5
    and      r2, r2, r1               @ 020176D8 012002e0
    and      r0, r0, r1               @ 020176DC 010000e0
    cmp      r2, r0                   @ 020176E0 000052e1
    ldreq    r0, [sp, #0x20]          @ 020176E4 20009d05
    addeq    r0, r0, #1               @ 020176E8 01008002
    andeq    r0, r0, #0xff            @ 020176EC ff000002
    streq    r0, [sp, #0x20]          @ 020176F0 20008d05
    beq      loc_02017910             @ 020176F4 8500000a
loc_020176F8:
    mov      r6, #0                   @ 020176F8 0060a0e3
    add      r0, fp, #0x500           @ 020176FC 050c8be2
    b        loc_02017850             @ 02017700 520000ea

@ ======================================================================
@ sub_02017704  [arm]  addr=0x02017704 size=0x4B0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: cache_mpu_0200611C, cache_mpu_020079A4, sub_02017704, mi_cpu_copy8, sub_02007EA8, sub_02017608, sub_02016A78, sub_020183FC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017704:
    .arm
    mov      r1, #0x180               @ 02017704 061da0e3
    mla      r2, r6, r1, r5           @ 02017708 965122e0
    ldrb     r3, [r4, #4]             @ 0201770C 0430d4e5
    ldrb     r1, [r2, #0xca]          @ 02017710 ca10d2e5
    mov      ip, #0                   @ 02017714 00c0a0e3
    mov      sl, ip                   @ 02017718 0ca0a0e1
    cmp      r3, r1                   @ 0201771C 010053e1
    ldrbeq   r1, [r2, #0xcb]          @ 02017720 cb10d205
    ldrbeq   r2, [r4, #5]             @ 02017724 0520d405
    mov      lr, ip                   @ 02017728 0ce0a0e1
    mov      r8, ip                   @ 0201772C 0c80a0e1
    cmpeq    r2, r1                   @ 02017730 01005201
    moveq    sl, r7                   @ 02017734 07a0a001
    mov      sb, ip                   @ 02017738 0c90a0e1
    cmp      sl, #0                   @ 0201773C 00005ae3
    beq      loc_0201775C             @ 02017740 0500000a
    mov      r2, #0x180               @ 02017744 062da0e3
    mla      r2, r6, r2, r5           @ 02017748 965222e0
    ldrb     r1, [r4, #6]             @ 0201774C 0610d4e5
    ldrb     r2, [r2, #0xcc]          @ 02017750 cc20d2e5
    cmp      r1, r2                   @ 02017754 020051e1
    moveq    sb, r7                   @ 02017758 0790a001
loc_0201775C:
    cmp      sb, #0                   @ 0201775C 000059e3
    beq      loc_0201777C             @ 02017760 0500000a
    mov      r1, #0x180               @ 02017764 061da0e3
    mla      r1, r6, r1, r5           @ 02017768 965121e0
    ldrb     r2, [r4, #7]             @ 0201776C 0720d4e5
    ldrb     r1, [r1, #0xcd]          @ 02017770 cd10d1e5
    cmp      r2, r1                   @ 02017774 010052e1
    moveq    r8, r7                   @ 02017778 0780a001
loc_0201777C:
    cmp      r8, #0                   @ 0201777C 000058e3
    beq      loc_0201779C             @ 02017780 0500000a
    mov      r1, #0x180               @ 02017784 061da0e3
    mla      r1, r6, r1, r5           @ 02017788 965121e0
    ldrb     r2, [r4, #8]             @ 0201778C 0820d4e5
    ldrb     r1, [r1, #0xce]          @ 02017790 ce10d1e5
    cmp      r2, r1                   @ 02017794 010052e1
    moveq    lr, r7                   @ 02017798 07e0a001
loc_0201779C:
    cmp      lr, #0                   @ 0201779C 00005ee3
    beq      loc_020177BC             @ 020177A0 0500000a
    mov      r1, #0x180               @ 020177A4 061da0e3
    mla      r1, r6, r1, r5           @ 020177A8 965121e0
    ldrb     r2, [r4, #9]             @ 020177AC 0920d4e5
    ldrb     r1, [r1, #0xcf]          @ 020177B0 cf10d1e5
    cmp      r2, r1                   @ 020177B4 010052e1
    moveq    ip, r7                   @ 020177B8 07c0a001
loc_020177BC:
    cmp      ip, #0                   @ 020177BC 00005ce3
    beq      loc_0201784C             @ 020177C0 2100000a
    mov      r0, #0x180               @ 020177C4 060da0e3
    mla      r0, r6, r0, r5           @ 020177C8 965020e0
    ldrh     r1, [r4, #0x3c]          @ 020177CC bc13d4e1
    add      r8, r4, #0x40            @ 020177D0 408084e2
    add      r7, r0, #0xf8            @ 020177D4 f87080e2
    strh     r1, [r0, #0xf6]          @ 020177D8 b61fc0e1
    mov      r5, #8                   @ 020177DC 0850a0e3
loc_020177E0:
    ldm      r8!, {r0, r1, r2, r3}    @ 020177E0 0f00b8e8
    stm      r7!, {r0, r1, r2, r3}    @ 020177E4 0f00a7e8
    subs     r5, r5, #1               @ 020177E8 015055e2
    bne      loc_020177E0             @ 020177EC fbffff1a
    add      r0, fp, #0x600           @ 020177F0 060c8be2
    mov      r7, #0x180               @ 020177F4 067da0e3
    mla      r0, r6, r7, r0           @ 020177F8 960720e0
    mov      r5, #0xc0                @ 020177FC c050a0e3
    mov      r1, r5                   @ 02017800 0510a0e1
    bl       cache_mpu_0200611C       @ 02017804 44baffeb
    add      r1, fp, #0x600           @ 02017808 061c8be2
    mla      r2, r6, r7, r1           @ 0201780C 961722e0
    ldr      r0, [pc, #0x588]         @ 02017810 88059fe5
    mov      r7, #1                   @ 02017814 0170a0e3
    ldrh     r0, [r0]                 @ 02017818 b000d0e1
    mov      r1, r4                   @ 0201781C 0410a0e1
    mov      r3, r5                   @ 02017820 0530a0e1
    str      r7, [sp]                 @ 02017824 00708de5
    bl       cache_mpu_020079A4       @ 02017828 5dc0ffeb
    ldr      r0, [sp, #0x1c]          @ 0201782C 1c009de5
    str      r6, [fp, #0x5ec]         @ 02017830 ec658be5
    add      r1, r0, #0x50            @ 02017834 501080e2
    ldr      r0, [sp, #0x24]          @ 02017838 24009de5
    ldr      r2, [fp, #0x51c]         @ 0201783C 1c259be5
    add      r1, r1, r0, lsl #1       @ 02017840 801081e0
    mov      r0, #4                   @ 02017844 0400a0e3
    b        loc_0201794C             @ 02017848 3f0000ea
loc_0201784C:
    add      r6, r6, #1               @ 0201784C 016086e2
loc_02017850:
    ldrh     r1, [r0, #0xe0]          @ 02017850 b01ed0e1
    cmp      r6, r1                   @ 02017854 010056e1
    blt      sub_02017704             @ 02017858 a9ffffba
    cmp      r6, #0x10                @ 0201785C 100056e3
    ldr      r8, [pc, #0x538]         @ 02017860 38859fe5
    mov      r7, #0x180               @ 02017864 067da0e3
    mov      sb, #1                   @ 02017868 0190a0e3
    bge      loc_02017910             @ 0201786C 270000aa
    mla      r1, r6, r7, r5           @ 02017870 965721e0
    add      sl, r6, #1               @ 02017874 01a086e2
    add      r3, fp, #0x500           @ 02017878 053c8be2
    add      r0, r4, #4               @ 0201787C 040084e2
    add      r1, r1, #0xca            @ 02017880 ca1081e2
    mov      r2, #6                   @ 02017884 0620a0e3
    strh     sl, [r3, #0xe0]          @ 02017888 b0aec3e1
    bl       mi_cpu_copy8             @ 0201788C 1bc2ffeb
    mla      r3, r6, r7, r5           @ 02017890 965723e0
    ldrh     r2, [r4, #0x36]          @ 02017894 b623d4e1
    ldr      r0, [sp, #0x24]          @ 02017898 24009de5
    ldr      r1, [sp, #0x1c]          @ 0201789C 1c109de5
    strh     r2, [r3, #0xd0]          @ 020178A0 b02dc3e1
    add      r1, r1, r0, lsl #1       @ 020178A4 801081e0
    ldrh     r5, [r1, #0x50]          @ 020178A8 b055d1e1
    add      r0, r4, #0x40            @ 020178AC 400084e2
    add      r1, r3, #0xf8            @ 020178B0 f81083e2
    mov      r2, #0x80                @ 020178B4 8020a0e3
    strh     r5, [r3, #0xd2]          @ 020178B8 b25dc3e1
    bl       sub_02007EA8             @ 020178BC 79c1ffeb
    add      r0, fp, #0x600           @ 020178C0 060c8be2
    mov      r5, #0xc0                @ 020178C4 c050a0e3
    mla      r0, r6, r7, r0           @ 020178C8 960720e0
    mov      r1, r5                   @ 020178CC 0510a0e1
    bl       cache_mpu_0200611C       @ 020178D0 11baffeb
    add      r2, fp, #0x600           @ 020178D4 062c8be2
    ldrh     r0, [r8]                 @ 020178D8 b000d8e1
    mla      r2, r6, r7, r2           @ 020178DC 962722e0
    mov      r1, r4                   @ 020178E0 0410a0e1
    mov      r3, r5                   @ 020178E4 0530a0e1
    str      sb, [sp]                 @ 020178E8 00908de5
    bl       cache_mpu_020079A4       @ 020178EC 2cc0ffeb
    ldr      r0, [sp, #0x1c]          @ 020178F0 1c009de5
    str      r6, [fp, #0x5ec]         @ 020178F4 ec658be5
    add      r1, r0, #0x50            @ 020178F8 501080e2
    ldr      r0, [sp, #0x24]          @ 020178FC 24009de5
    ldr      r2, [fp, #0x51c]         @ 02017900 1c259be5
    add      r1, r1, r0, lsl #1       @ 02017904 801081e0
    mov      r0, #4                   @ 02017908 0400a0e3
    b        loc_0201794C             @ 0201790C 0e0000ea
loc_02017910:
    ldr      r0, [sp, #0x24]          @ 02017910 24009de5
    add      r0, r0, #1               @ 02017914 010080e2
    and      r0, r0, #0xff            @ 02017918 ff0000e2
loc_0201791C:
    str      r0, [sp, #0x24]          @ 0201791C 24008de5
    ldr      r0, [sp, #0x1c]          @ 02017920 1c009de5
    ldrh     r1, [r0, #0xe]           @ 02017924 be10d0e1
    ldr      r0, [sp, #0x24]          @ 02017928 24009de5
    cmp      r0, r1                   @ 0201792C 010050e1
    blt      sub_02017608             @ 02017930 34ffffba
    ldr      r0, [sp, #0x20]          @ 02017934 20009de5
    cmp      r1, r0                   @ 02017938 000051e1
    bne      loc_02017950             @ 0201793C 0300001a
    ldr      r2, [fp, #0x51c]         @ 02017940 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017944 1c109de5
    mov      r0, #5                   @ 02017948 0500a0e3
loc_0201794C:
    blx      r2                       @ 0201794C 32ff2fe1
loc_02017950:
    ldr      r0, [fp, #0x5e4]         @ 02017950 e4059be5
    cmp      r0, #0                   @ 02017954 000050e3
    addeq    sp, sp, #0x28            @ 02017958 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201795C f88fbd08
    ldr      r0, [fp, #0x5e8]         @ 02017960 e8059be5
    cmp      r0, #0                   @ 02017964 000050e3
    beq      loc_02017980             @ 02017968 0400000a
    ldr      r0, [pc, #0x430]         @ 0201796C 30049fe5
    bl       sub_02016A78             @ 02017970 40fcffeb
    cmp      r0, #0                   @ 02017974 000050e3
    bne      loc_02017980             @ 02017978 0000001a
    bl       sub_020183FC             @ 0201797C 9e0200eb
loc_02017980:
    ldr      r0, [pc, #0x424]         @ 02017980 24049fe5 | func pointer
    ldr      r1, [pc, #0x418]         @ 02017984 18149fe5
    bl       sub_02012874             @ 02017988 b9ebffeb
    mov      r1, r0                   @ 0201798C 0010a0e1
    mov      r0, #0x26                @ 02017990 2600a0e3
    bl       sub_0201884C             @ 02017994 ac0300eb
    add      sp, sp, #0x28            @ 02017998 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201799C f88fbde8
loc_020179A0:
    ldr      r2, [fp, #0x51c]         @ 020179A0 1c259be5
    ldr      r1, [sp, #0x1c]          @ 020179A4 1c109de5
    mov      r0, #5                   @ 020179A8 0500a0e3
    blx      r2                       @ 020179AC 32ff2fe1
    ldr      r0, [fp, #0x5e4]         @ 020179B0 e4059be5
    cmp      r0, #0                   @ 020179B4 000050e3
    addeq    sp, sp, #0x28            @ 020179B8 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020179BC f88fbd08
    ldr      r0, [fp, #0x5e8]         @ 020179C0 e8059be5
    cmp      r0, #0                   @ 020179C4 000050e3
    beq      loc_020179E0             @ 020179C8 0400000a
    ldr      r0, [pc, #0x3d0]         @ 020179CC d0039fe5
    bl       sub_02016A78             @ 020179D0 28fcffeb
    cmp      r0, #0                   @ 020179D4 000050e3
    bne      loc_020179E0             @ 020179D8 0000001a
    bl       sub_020183FC             @ 020179DC 860200eb
loc_020179E0:
    ldr      r0, [pc, #0x3c4]         @ 020179E0 c4039fe5 | func pointer
    ldr      r1, [pc, #0x3b8]         @ 020179E4 b8139fe5
    bl       sub_02012874             @ 020179E8 a1ebffeb
    mov      r1, r0                   @ 020179EC 0010a0e1
    mov      r0, #0x26                @ 020179F0 2600a0e3
    bl       sub_0201884C             @ 020179F4 940300eb
    add      sp, sp, #0x28            @ 020179F8 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020179FC f88fbde8
loc_02017A00:
    ldr      r2, [fp, #0x51c]         @ 02017A00 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017A04 1c109de5
    mov      r0, #0x100               @ 02017A08 010ca0e3
    blx      r2                       @ 02017A0C 32ff2fe1
    add      sp, sp, #0x28            @ 02017A10 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017A14 f88fbde8
loc_02017A18:
    ldrh     r0, [r0, #2]             @ 02017A18 b200d0e1
    cmp      r0, #0                   @ 02017A1C 000050e3
    beq      loc_02017A3C             @ 02017A20 0500000a
    ldr      r2, [fp, #0x51c]         @ 02017A24 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017A28 1c109de5
    mov      r0, #0x100               @ 02017A2C 010ca0e3
    blx      r2                       @ 02017A30 32ff2fe1
    add      sp, sp, #0x28            @ 02017A34 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017A38 f88fbde8
loc_02017A3C:
    ldr      r1, [fp, #0x520]         @ 02017A3C 20159be5
    mov      r2, r5                   @ 02017A40 0520a0e1
    ldr      r0, [pc, #0x360]         @ 02017A44 60039fe5 | func pointer
    mov      r3, r6                   @ 02017A48 0630a0e1
    str      r2, [sp]                 @ 02017A4C 00208de5
    bl       sub_02012A08             @ 02017A50 ecebffeb
    mov      r1, r0                   @ 02017A54 0010a0e1
    mov      r0, #0xc                 @ 02017A58 0c00a0e3
    bl       sub_0201884C             @ 02017A5C 7a0300eb
    add      sp, sp, #0x28            @ 02017A60 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017A64 f88fbde8
loc_02017A68:
    ldrh     r0, [r0, #2]             @ 02017A68 b200d0e1
    cmp      r0, #0                   @ 02017A6C 000050e3
    beq      loc_02017A94             @ 02017A70 0700000a
    add      r0, fp, #0x500           @ 02017A74 050c8be2
    strh     r5, [r0, #0xe0]          @ 02017A78 b05ec0e1
    ldr      r2, [fp, #0x51c]         @ 02017A7C 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017A80 1c109de5
    mov      r0, #0xb                 @ 02017A84 0b00a0e3
    blx      r2                       @ 02017A88 32ff2fe1
    add      sp, sp, #0x28            @ 02017A8C 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017A90 f88fbde8
loc_02017A94:
    ldr      r0, [sp, #0x1c]          @ 02017A94 1c009de5
    ldrh     r0, [r0, #8]             @ 02017A98 b800d0e1
    cmp      r0, #9                   @ 02017A9C 090050e3
    bgt      loc_02017AC4             @ 02017AA0 070000ca
    cmp      r0, #6                   @ 02017AA4 060050e3
    blt      sub_02017BB4             @ 02017AA8 410000ba
    beq      loc_02017AD4             @ 02017AAC 0800000a
    cmp      r0, #7                   @ 02017AB0 070050e3
    beq      loc_02017AE8             @ 02017AB4 0b00000a
    cmp      r0, #9                   @ 02017AB8 090050e3
    beq      loc_02017B90             @ 02017ABC 3300000a
    b        sub_02017BB4             @ 02017AC0 3b0000ea
loc_02017AC4:
    cmp      r0, #0x1a                @ 02017AC4 1a0050e3
    addeq    sp, sp, #0x28            @ 02017AC8 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017ACC f88fbd08
    b        sub_02017BB4             @ 02017AD0 370000ea
loc_02017AD4:
    add      r0, fp, #0x500           @ 02017AD4 050c8be2
    strh     r5, [r0, #0x2a]          @ 02017AD8 ba52c0e1
    add      sp, sp, #0x28            @ 02017ADC 28d08de2
    strh     r6, [r0, #0x28]          @ 02017AE0 b862c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017AE4 f88fbde8
loc_02017AE8:
    ldr      r0, [sp, #0x1c]          @ 02017AE8 1c009de5
    ldr      r1, [sp, #0x1c]          @ 02017AEC 1c109de5
    ldrh     r2, [r0, #0xa]           @ 02017AF0 ba20d0e1
    add      r0, fp, #0x500           @ 02017AF4 050c8be2
    strh     r2, [r0, #0xe2]          @ 02017AF8 b22ec0e1
    ldr      r2, [fp, #0x51c]         @ 02017AFC 1c259be5
    mov      r0, #6                   @ 02017B00 0600a0e3
    blx      r2                       @ 02017B04 32ff2fe1
    mov      r4, r5                   @ 02017B08 0540a0e1
    add      r3, fp, #0x500           @ 02017B0C 053c8be2
    ldr      r1, [pc, #0x298]         @ 02017B10 98129fe5 | func pointer
    mov      r0, r6                   @ 02017B14 0600a0e1
    mov      r2, r4                   @ 02017B18 0420a0e1
    strh     r6, [r3, #0x2a]          @ 02017B1C ba62c3e1
    bl       sub_02011D4C             @ 02017B20 89e8ffeb
    cmp      r0, #0                   @ 02017B24 000050e3
    addne    sp, sp, #0x28            @ 02017B28 28d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017B2C f88fbd18
    add      r0, fp, #0x500           @ 02017B30 050c8be2
    ldrh     r0, [r0, #0x2c]          @ 02017B34 bc02d0e1
    add      r1, fp, #0x500           @ 02017B38 051c8be2
    ldrh     r2, [r1, #0x18]          @ 02017B3C b821d1e1
    cmp      r0, #0                   @ 02017B40 000050e3
    moveq    r4, r6                   @ 02017B44 0640a001
    lsl      r0, r4, #0x10            @ 02017B48 0408a0e1
    lsr      r0, r0, #0x10            @ 02017B4C 2008a0e1
    str      r2, [sp]                 @ 02017B50 00208de5
    stmib    sp, {r0, r5}             @ 02017B54 21008de9
    str      r5, [sp, #0xc]           @ 02017B58 0c508de5
    str      r5, [sp, #0x10]          @ 02017B5C 10508de5
    str      r6, [sp, #0x14]          @ 02017B60 14608de5
    str      r6, [sp, #0x18]          @ 02017B64 18608de5
    ldrh     r2, [r1, #0x1a]          @ 02017B68 ba21d1e1
    ldr      r1, [fp, #0x504]         @ 02017B6C 04159be5
    ldr      r0, [pc, #0x234]         @ 02017B70 34029fe5 | func pointer
    add      r3, fp, #0x40            @ 02017B74 40308be2
    bl       sub_02012D44             @ 02017B78 71ecffeb
    mov      r1, r0                   @ 02017B7C 0010a0e1
    mov      r0, #0xe                 @ 02017B80 0e00a0e3
    bl       sub_0201884C             @ 02017B84 300300eb
    add      sp, sp, #0x28            @ 02017B88 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017B8C f88fbde8
loc_02017B90:
    ldr      r2, [fp, #0x51c]         @ 02017B90 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017B94 1c109de5
    mov      r0, #0xa                 @ 02017B98 0a00a0e3
    blx      r2                       @ 02017B9C 32ff2fe1
    add      r0, fp, #0x500           @ 02017BA0 050c8be2
    strh     r5, [r0, #0x2a]          @ 02017BA4 ba52c0e1
    add      sp, sp, #0x28            @ 02017BA8 28d08de2
    strh     r5, [r0, #0x28]          @ 02017BAC b852c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017BB0 f88fbde8

@ ======================================================================
@ sub_02017BB4  [arm]  addr=0x02017BB4 size=0x1D4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02016AE0, sub_02012648, sub_0201884C, sub_02016B9C, cache_mpu_020076A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017BB4:
    .arm
    ldr      r2, [fp, #0x51c]         @ 02017BB4 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017BB8 1c109de5
    mov      r0, #0x100               @ 02017BBC 010ca0e3
    blx      r2                       @ 02017BC0 32ff2fe1
    add      sp, sp, #0x28            @ 02017BC4 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017BC8 f88fbde8
loc_02017BCC:
    ldrh     r0, [r0, #4]             @ 02017BCC b400d0e1
    cmp      r0, #0xa                 @ 02017BD0 0a0050e3
    beq      loc_02017BEC             @ 02017BD4 0400000a
    cmp      r0, #0xc                 @ 02017BD8 0c0050e3
    cmpne    r0, #0xd                 @ 02017BDC 0d005013
    addeq    sp, sp, #0x28            @ 02017BE0 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017BE4 f88fbd08
    b        loc_02017C1C             @ 02017BE8 0b0000ea
loc_02017BEC:
    add      r0, fp, #0x500           @ 02017BEC 050c8be2
    strh     r6, [r0, #0x28]          @ 02017BF0 b862c0e1
    bl       sub_02016AE0             @ 02017BF4 b9fbffeb
    cmp      r0, #0                   @ 02017BF8 000050e3
    addeq    sp, sp, #0x28            @ 02017BFC 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017C00 f88fbd08
    ldr      r2, [fp, #0x51c]         @ 02017C04 1c259be5
    mov      r0, #0x19                @ 02017C08 1900a0e3
    mov      r1, r5                   @ 02017C0C 0510a0e1
    blx      r2                       @ 02017C10 32ff2fe1
    add      sp, sp, #0x28            @ 02017C14 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017C18 f88fbde8
loc_02017C1C:
    ldr      r2, [fp, #0x51c]         @ 02017C1C 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017C20 1c109de5
    mov      r0, #0x100               @ 02017C24 010ca0e3
    blx      r2                       @ 02017C28 32ff2fe1
    add      sp, sp, #0x28            @ 02017C2C 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017C30 f88fbde8
loc_02017C34:
    strb     r5, [fp, #0x50c]         @ 02017C34 0c55cbe5
    ldrh     r0, [r0, #2]             @ 02017C38 b200d0e1
    cmp      r0, #0                   @ 02017C3C 000050e3
    bne      loc_02017C54             @ 02017C40 0300001a
    ldr      r2, [fp, #0x51c]         @ 02017C44 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017C48 1c109de5
    mov      r0, #8                   @ 02017C4C 0800a0e3
    b        loc_02017C74             @ 02017C50 070000ea
loc_02017C54:
    cmp      r0, #9                   @ 02017C54 090050e3
    ldr      r2, [fp, #0x51c]         @ 02017C58 1c259be5
    bne      loc_02017C6C             @ 02017C5C 0200001a
    ldr      r1, [sp, #0x1c]          @ 02017C60 1c109de5
    mov      r0, #0x29                @ 02017C64 2900a0e3
    b        loc_02017C74             @ 02017C68 010000ea
loc_02017C6C:
    ldr      r1, [sp, #0x1c]          @ 02017C6C 1c109de5
    mov      r0, #0x12                @ 02017C70 1200a0e3
loc_02017C74:
    blx      r2                       @ 02017C74 32ff2fe1
    ldr      r0, [r4, #0xc]           @ 02017C78 0c0094e5
    add      r0, r0, #0x500           @ 02017C7C 050c80e2
    ldrh     r0, [r0, #0x26]          @ 02017C80 b602d0e1
    cmp      r0, #0                   @ 02017C84 000050e3
    addne    sp, sp, #0x28            @ 02017C88 28d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017C8C f88fbd18
    ldr      r2, [fp, #0x51c]         @ 02017C90 1c259be5
    mov      r0, #0x19                @ 02017C94 1900a0e3
    mov      r1, #0                   @ 02017C98 0010a0e3
    blx      r2                       @ 02017C9C 32ff2fe1
    add      sp, sp, #0x28            @ 02017CA0 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017CA4 f88fbde8
loc_02017CA8:
    ldrh     r0, [r0, #2]             @ 02017CA8 b200d0e1
    cmp      r0, #0                   @ 02017CAC 000050e3
    beq      loc_02017CD4             @ 02017CB0 0700000a
    add      r0, fp, #0x500           @ 02017CB4 050c8be2
    strh     r5, [r0, #0x26]          @ 02017CB8 b652c0e1
    ldr      r2, [fp, #0x51c]         @ 02017CBC 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017CC0 1c109de5
    mov      r0, #0x100               @ 02017CC4 010ca0e3
    blx      r2                       @ 02017CC8 32ff2fe1
    add      sp, sp, #0x28            @ 02017CCC 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017CD0 f88fbde8
loc_02017CD4:
    ldr      r0, [r4, #0xc]           @ 02017CD4 0c0094e5
    add      r0, r0, #0x500           @ 02017CD8 050c80e2
    strh     r5, [r0, #0x2a]          @ 02017CDC ba52c0e1
    ldr      r1, [r4, #0xc]           @ 02017CE0 0c1094e5
    ldr      r0, [pc, #0xc0]          @ 02017CE4 c0009fe5 | func pointer
    add      r1, r1, #0x500           @ 02017CE8 051c81e2
    strh     r5, [r1, #0x28]          @ 02017CEC b852c1e1
    bl       sub_02012648             @ 02017CF0 54eaffeb
    mov      r1, r0                   @ 02017CF4 0010a0e1
    mov      r0, #2                   @ 02017CF8 0200a0e3
    bl       sub_0201884C             @ 02017CFC d20200eb
    add      sp, sp, #0x28            @ 02017D00 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D04 f88fbde8
loc_02017D08:
    mov      r1, r0                   @ 02017D08 0010a0e1
    ldrh     r1, [r1, #2]             @ 02017D0C b210d1e1
    cmp      r1, #0                   @ 02017D10 000051e3
    beq      loc_02017D38             @ 02017D14 0700000a
    add      r0, fp, #0x500           @ 02017D18 050c8be2
    strh     r5, [r0, #0x26]          @ 02017D1C b652c0e1
    ldr      r2, [fp, #0x51c]         @ 02017D20 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017D24 1c109de5
    mov      r0, #0x100               @ 02017D28 010ca0e3
    blx      r2                       @ 02017D2C 32ff2fe1
    add      sp, sp, #0x28            @ 02017D30 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D34 f88fbde8
loc_02017D38:
    bl       sub_02016B9C             @ 02017D38 97fbffeb
    add      sp, sp, #0x28            @ 02017D3C 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D40 f88fbde8
loc_02017D44:
    bl       sub_02016AE0             @ 02017D44 65fbffeb
    cmp      r0, #0                   @ 02017D48 000050e3
    addeq    sp, sp, #0x28            @ 02017D4C 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D50 f88fbd08
    ldr      r2, [fp, #0x51c]         @ 02017D54 1c259be5
    mov      r0, #0x19                @ 02017D58 1900a0e3
    mov      r1, r5                   @ 02017D5C 0510a0e1
    blx      r2                       @ 02017D60 32ff2fe1
    add      sp, sp, #0x28            @ 02017D64 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D68 f88fbde8
loc_02017D6C:
    ldrh     r0, [r0, #4]             @ 02017D6C b400d0e1
    cmp      r0, #0x16                @ 02017D70 160050e3
    addne    sp, sp, #0x28            @ 02017D74 28d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D78 f88fbd18
    bl       cache_mpu_020076A4       @ 02017D7C 48beffeb
    add      sp, sp, #0x28            @ 02017D80 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D84 f88fbde8

@ ======================================================================
@ sub_02017D88  [arm]  addr=0x02017D88 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017D88:
    .arm
    ldr      r2, [fp, #0x51c]         @ 02017D88 1c259be5
    ldr      r1, [sp, #0x1c]          @ 02017D8C 1c109de5
    mov      r0, #0x100               @ 02017D90 010ca0e3
    blx      r2                       @ 02017D94 32ff2fe1
    add      sp, sp, #0x28            @ 02017D98 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02017D9C f88fbde8
    .word    0x0215F9B0          @ 02017DA0
    .word    0x0215F9E0          @ 02017DA4
    .word    0x021461A4          @ 02017DA8
    .word    0x02017414          @ 02017DAC | func pointer -> sub_02017414
    .word    0x020173B4          @ 02017DB0 | func pointer -> sub_020173B4

@ ======================================================================
@ sub_02017DB4  [arm]  addr=0x02017DB4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200747C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017DB4:
    .arm
    push     {r4, lr}                 @ 02017DB4 10402de9
    sub      sp, sp, #8               @ 02017DB8 08d04de2
    add      r4, sp, #0               @ 02017DBC 00408de2
    mov      r0, r4                   @ 02017DC0 0400a0e1
    bl       sub_0200747C             @ 02017DC4 acbdffeb
    mov      r1, #0                   @ 02017DC8 0010a0e3
    mov      r3, r1                   @ 02017DCC 0130a0e1

@ ======================================================================
@ sub_02017DD0  [arm]  addr=0x02017DD0 size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02017DD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017DD0:
    .arm
    ldrb     r0, [r4, r1]             @ 02017DD0 0100d4e7
    add      r1, r1, #1               @ 02017DD4 011081e2
    cmp      r1, #6                   @ 02017DD8 060051e3
    add      r3, r3, r0               @ 02017DDC 003083e0
    blt      sub_02017DD0             @ 02017DE0 faffffba
    ldr      r1, [pc, #0x28]          @ 02017DE4 28109fe5
    ldr      r0, [pc, #0x28]          @ 02017DE8 28009fe5
    ldr      r1, [r1]                 @ 02017DEC 001091e5
    mov      r2, #0x14                @ 02017DF0 1420a0e3
    add      r1, r3, r1               @ 02017DF4 011083e0
    rsb      r3, r1, r1, lsl #3       @ 02017DF8 813161e0
    umull    r1, r0, r3, r0           @ 02017DFC 931080e0
    lsr      r0, r0, #4               @ 02017E00 2002a0e1
    umull    r0, r1, r2, r0           @ 02017E04 920081e0
    sub      r0, r3, r0               @ 02017E08 000043e0
    add      sp, sp, #8               @ 02017E0C 08d08de2
    pop      {r4, pc}                 @ 02017E10 1080bde8
    .word    0x02FFFC3C          @ 02017E14
    .word    0xCCCCCCCD          @ 02017E18

@ ======================================================================
@ sub_02017E1C  [arm]  addr=0x02017E1C size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020123D8, os_disable_irq, sub_02007EC4, sub_02007E90, sub_02017F04
@   - Called from 0 known site(s)
@ ======================================================================
sub_02017E1C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02017E1C f0472de9
    ldr      r4, [pc, #0x1c0]         @ 02017E20 c0419fe5
    mov      r7, r1                   @ 02017E24 0170a0e1
    ldr      r1, [r4, #0x10]          @ 02017E28 101094e5
    mov      r5, r2                   @ 02017E2C 0250a0e1
    cmp      r1, #0                   @ 02017E30 000051e3
    addne    r1, r1, #0x1300          @ 02017E34 131c8112
    ldrhne   r1, [r1, #0x16]          @ 02017E38 b611d111
    mov      r4, r3                   @ 02017E3C 0340a0e1
    cmpne    r1, #0                   @ 02017E40 00005113
    movne    r0, #2                   @ 02017E44 0200a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02017E48 f087bd18
    add      r0, r0, #0x1f            @ 02017E4C 1f0080e2
    bic      r8, r0, #0x1f            @ 02017E50 1f80c0e3
    add      r0, r8, #0x1f            @ 02017E54 1f0088e2
    add      r0, r0, #0x1e00          @ 02017E58 1e0c80e2
    cmp      r4, #0x10000             @ 02017E5C 010854e3
    bic      sb, r0, #0x1f            @ 02017E60 1f90c0e3
    bne      loc_02017E70             @ 02017E64 0100001a
    bl       sub_020123D8             @ 02017E68 5ae9ffeb
    mov      r4, r0                   @ 02017E6C 0040a0e1
loc_02017E70:
    bl       os_disable_irq           @ 02017E70 1fbdffeb
    ldr      r3, [pc, #0x170]         @ 02017E74 70319fe5
    ldr      r1, [pc, #0x170]         @ 02017E78 70119fe5 | ptr 0x021461A4
    mov      r2, #5                   @ 02017E7C 0520a0e3
    strh     r3, [r1, #4]             @ 02017E80 b430c1e1
    strh     r2, [r1, #6]             @ 02017E84 b620c1e1
    mov      r2, #0x28                @ 02017E88 2820a0e3
    strh     r2, [r1, #2]             @ 02017E8C b220c1e1
    strh     r2, [r1]                 @ 02017E90 b020c1e1
    mov      r6, #1                   @ 02017E94 0160a0e3
    ldr      r2, [sp, #0x20]          @ 02017E98 20209de5
    ldr      r3, [pc, #0x144]         @ 02017E9C 44319fe5
    str      r6, [r1, #8]             @ 02017EA0 086081e5
    strh     r2, [r3]                 @ 02017EA4 b020c3e1
    str      r8, [r3, #0xc]           @ 02017EA8 0c8083e5
    mov      r6, #0                   @ 02017EAC 0060a0e3
    mov      sl, r0                   @ 02017EB0 00a0a0e1
    mov      r0, r6                   @ 02017EB4 0600a0e1
    mov      r1, r8                   @ 02017EB8 0810a0e1
    mov      r2, #0x1e00              @ 02017EBC 1e2ca0e3
    str      sb, [r3, #0x10]          @ 02017EC0 109083e5
    bl       sub_02007EC4             @ 02017EC4 febfffeb
    mov      r0, r6                   @ 02017EC8 0600a0e1
    mov      r1, sb                   @ 02017ECC 0910a0e1
    mov      r2, #0x1340              @ 02017ED0 4d2da0e3
    bl       sub_02007E90             @ 02017ED4 edbfffeb
    ldrb     r0, [r7, #1]             @ 02017ED8 0100d7e5
    add      r2, r8, #0x530           @ 02017EDC 532e88e2
    cmp      r0, #0                   @ 02017EE0 000050e3
    ble      sub_02017F04             @ 02017EE4 060000da

@ ======================================================================
@ sub_02017EE8  [arm]  addr=0x02017EE8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02017EE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017EE8:
    .arm
    add      r0, r7, r6, lsl #1       @ 02017EE8 860087e0
    ldrh     r1, [r0, #2]             @ 02017EEC b210d0e1
    ldrb     r0, [r7, #1]             @ 02017EF0 0100d7e5
    add      r6, r6, #1               @ 02017EF4 016086e2
    strh     r1, [r2], #2             @ 02017EF8 b210c2e0
    cmp      r6, r0                   @ 02017EFC 000056e1
    blt      sub_02017EE8             @ 02017F00 f8ffffba

@ ======================================================================
@ sub_02017F04  [arm]  addr=0x02017F04 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017F04:
    .arm
    add      r0, r8, #0x138           @ 02017F04 4e0f88e2
    add      r3, r0, #0x400           @ 02017F08 013b80e2
    ldr      r0, [pc, #0xdc]          @ 02017F0C dc009fe5 | ptr 0x021461A4
    mov      r6, #0                   @ 02017F10 0060a0e3
    ldr      r1, [r0, #0xc]           @ 02017F14 0c1090e5

@ ======================================================================
@ sub_02017F18  [arm]  addr=0x02017F18 size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02017F18, mi_cpu_copy8, sub_02017DB4, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017F18:
    .arm
    ldrh     r2, [r1]                 @ 02017F18 b020d1e1
    cmp      r2, #0                   @ 02017F1C 000052e3
    beq      loc_02017F3C             @ 02017F20 0500000a
    add      r1, r1, #2               @ 02017F24 021081e2
    add      r6, r6, #1               @ 02017F28 016086e2
    str      r1, [r0, #0xc]           @ 02017F2C 0c1080e5
    cmp      r6, #0x10                @ 02017F30 100056e3
    strh     r2, [r3], #2             @ 02017F34 b220c3e0
    blt      sub_02017F18             @ 02017F38 f6ffffba
loc_02017F3C:
    mov      r0, r7                   @ 02017F3C 0700a0e1
    add      r1, sb, #0x1300          @ 02017F40 131c89e2
    mov      r2, #0x16                @ 02017F44 1620a0e3
    bl       mi_cpu_copy8             @ 02017F48 6cc0ffeb
    ldrb     r0, [r7, #1]             @ 02017F4C 0100d7e5
    mov      r7, #0                   @ 02017F50 0070a0e3
    mov      r6, #1                   @ 02017F54 0160a0e3
    cmp      r0, #0xa                 @ 02017F58 0a0050e3
    addlo    r0, sb, r0, lsl #1       @ 02017F5C 80008930
    addlo    r0, r0, #0x1300          @ 02017F60 130c8032
    movlo    r1, #0                   @ 02017F64 0010a033
    strhlo   r1, [r0, #2]             @ 02017F68 b210c031
    add      r0, r8, #0x500           @ 02017F6C 050c88e2
    mov      r1, #0x100               @ 02017F70 011ca0e3
    strh     r1, [r0]                 @ 02017F74 b010c0e1
    mov      r1, #8                   @ 02017F78 0810a0e3
    strh     r1, [r0, #2]             @ 02017F7C b210c0e1
    strh     r7, [r0, #0x18]          @ 02017F80 b871c0e1
    strh     r7, [r0, #0x1a]          @ 02017F84 ba71c0e1
    strh     r6, [r0, #0x2c]          @ 02017F88 bc62c0e1
    add      r0, sb, #0x400           @ 02017F8C 010b89e2
    str      r0, [r8, #0x504]         @ 02017F90 040588e5
    strh     r7, [r8, #0xe]           @ 02017F94 be70c8e1
    strh     r7, [r8, #0x12]          @ 02017F98 b271c8e1
    strh     r6, [r8, #0x16]          @ 02017F9C b661c8e1
    strh     r7, [r8, #0x14]          @ 02017FA0 b471c8e1
    str      r5, [r8, #8]             @ 02017FA4 085088e5
    strh     r4, [r8, #0xc]           @ 02017FA8 bc40c8e1
    bl       sub_02017DB4             @ 02017FAC 80ffffeb
    add      r0, r0, #0xc8            @ 02017FB0 c80080e2
    strh     r0, [r8, #0x18]          @ 02017FB4 b801c8e1
    mov      r0, #0xf                 @ 02017FB8 0f00a0e3
    strh     r0, [r8, #0x10]          @ 02017FBC b001c8e1
    strb     r7, [r8, #0x50c]         @ 02017FC0 0c75c8e5
    strb     r7, [r8, #0x50d]         @ 02017FC4 0d75c8e5
    add      r1, sb, #0x1300          @ 02017FC8 131c89e2
    strh     r6, [r1, #0x16]          @ 02017FCC b661c1e1
    add      r1, sb, #0x1000          @ 02017FD0 011a89e2
    mov      r0, sl                   @ 02017FD4 0a00a0e1
    str      r7, [r1, #0x31c]         @ 02017FD8 1c7381e5
    bl       os_restore_irq           @ 02017FDC c9bcffeb
    mov      r0, r7                   @ 02017FE0 0700a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02017FE4 f087bde8
    .word    0x0215F9B0          @ 02017FE8
    .word    0x0000FFFF          @ 02017FEC
    .word    0x021461A4          @ 02017FF0

@ ======================================================================
@ sub_02017FF4  [arm]  addr=0x02017FF4 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02017FF4:
    .arm
    ldr      r3, [pc, #0x60]          @ 02017FF4 60309fe5
    cmp      r0, r3                   @ 02017FF8 030050e1
    bhi      loc_02018008             @ 02017FFC 0100008a
    cmp      r0, #0xe4                @ 02018000 e40050e3
    bhs      loc_02018010             @ 02018004 0100002a
loc_02018008:
    mov      r0, #0                   @ 02018008 0000a0e3
    bx       lr                       @ 0201800C 1eff2fe1
loc_02018010:
    cmp      r1, #0x10                @ 02018010 100051e3
    bhi      loc_02018020             @ 02018014 0100008a
    cmp      r1, #8                   @ 02018018 080051e3
    bhs      loc_02018028             @ 0201801C 0100002a
loc_02018020:
    mov      r0, #0                   @ 02018020 0000a0e3
    bx       lr                       @ 02018024 1eff2fe1
loc_02018028:
    add      r0, r0, #0x26            @ 02018028 260080e2
    lsl      r0, r0, #2               @ 0201802C 0001a0e1
    add      r1, r1, #0x20            @ 02018030 201081e2
    add      r0, r0, #0x4a            @ 02018034 4a0080e2
    lsl      r1, r1, #2               @ 02018038 0111a0e1
    add      r3, r0, #0x100           @ 0201803C 013c80e2
    add      r0, r1, #0x70            @ 02018040 700081e2
    mla      r1, r2, r0, r3           @ 02018044 923021e0
    ldr      r0, [pc, #0x10]          @ 02018048 10009fe5
    cmp      r1, r0                   @ 0201804C 000051e1
    movlt    r0, #1                   @ 02018050 0100a0b3
    movge    r0, #0                   @ 02018054 0000a0a3
    bx       lr                       @ 02018058 1eff2fe1
    .word    0x000001FE          @ 0201805C
    .word    0x000015E0          @ 02018060

@ ======================================================================
@ sub_02018064  [arm]  addr=0x02018064 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, sub_02017FF4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02018064:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02018064 f0412de9
    mov      r7, r0                   @ 02018068 0070a0e1
    mov      r6, r1                   @ 0201806C 0160a0e1
    bl       os_disable_irq           @ 02018070 9fbcffeb
    ldr      r8, [pc, #0x78]          @ 02018074 78809fe5
    mov      r5, r0                   @ 02018078 0050a0e1
    ldr      r1, [r8, #0xc]           @ 0201807C 0c1098e5
    ldrb     r1, [r1, #0x50d]         @ 02018080 0d15d1e5
    cmp      r1, #0                   @ 02018084 000051e3
    beq      loc_02018098             @ 02018088 0200000a
    bl       os_restore_irq           @ 0201808C 9dbcffeb
    mov      r0, #0                   @ 02018090 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02018094 f081bde8
loc_02018098:
    mov      r4, #8                   @ 02018098 0840a0e3
    mov      r0, r7                   @ 0201809C 0700a0e1
    mov      r1, r4                   @ 020180A0 0410a0e1
    mov      r2, r6                   @ 020180A4 0620a0e1
    bl       sub_02017FF4             @ 020180A8 d1ffffeb
    cmp      r0, #0                   @ 020180AC 000050e3
    bne      loc_020180C4             @ 020180B0 0300001a
    mov      r0, r5                   @ 020180B4 0500a0e1
    bl       os_restore_irq           @ 020180B8 92bcffeb
    mov      r0, #0                   @ 020180BC 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020180C0 f081bde8
loc_020180C4:
    ldr      r1, [r8, #0xc]           @ 020180C4 0c1098e5
    mov      r0, r5                   @ 020180C8 0500a0e1
    strh     r6, [r1, #0x10]          @ 020180CC b061c1e1
    ldr      r1, [r8, #0xc]           @ 020180D0 0c1098e5
    add      r1, r1, #0x500           @ 020180D4 051c81e2
    strh     r7, [r1]                 @ 020180D8 b070c1e1
    ldr      r1, [r8, #0xc]           @ 020180DC 0c1098e5
    add      r1, r1, #0x500           @ 020180E0 051c81e2
    strh     r4, [r1, #2]             @ 020180E4 b240c1e1
    bl       os_restore_irq           @ 020180E8 86bcffeb
    mov      r0, #1                   @ 020180EC 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020180F0 f081bde8
    .word    0x0215F9B0          @ 020180F4

@ ======================================================================
@ sub_020180F8  [arm]  addr=0x020180F8 size=0xCC  category=unknown
@   - Contains a loop
@   - Calls: thunk_02018660, thunk_02012594, sub_02011D08, sub_02016B40
@   - Called from 1 known site(s)
@ ======================================================================
sub_020180F8:
    .arm
    push     {r3, r4, r5, lr}         @ 020180F8 38402de9
    ldr      r5, [pc, #0xbc]          @ 020180FC bc509fe5
    mov      r4, #0                   @ 02018100 0040a0e3
    ldr      r1, [r5, #0xc]           @ 02018104 0c1095e5
    mov      r0, #0x1e                @ 02018108 1e00a0e3
    add      r1, r1, #0x500           @ 0201810C 051c81e2
    strh     r4, [r1, #0x28]          @ 02018110 b842c1e1
    ldr      r1, [r5, #0xc]           @ 02018114 0c1095e5
    add      r1, r1, #0x500           @ 02018118 051c81e2
    strh     r4, [r1, #0x2a]          @ 0201811C ba42c1e1
    ldr      r1, [r5, #0xc]           @ 02018120 0c1095e5
    add      r1, r1, #0x500           @ 02018124 051c81e2
    strh     r4, [r1, #0x26]          @ 02018128 b642c1e1
    ldr      r1, [r5, #0xc]           @ 0201812C 0c1095e5
    add      r1, r1, #0x500           @ 02018130 051c81e2
    strh     r4, [r1, #0x48]          @ 02018134 b844c1e1
    bl       thunk_02018660           @ 02018138 480100eb
    ldr      r0, [r5, #0x10]          @ 0201813C 100095e5
    add      r0, r0, #0x1000          @ 02018140 010a80e2
    ldr      r0, [r0, #0x320]         @ 02018144 200390e5
    cmp      r0, #0                   @ 02018148 000050e3
    bne      loc_0201819C             @ 0201814C 1200001a
loc_02018150:
    ldr      r1, [r5, #0xc]           @ 02018150 0c1095e5
    ldrh     r2, [r5]                 @ 02018154 b020d5e1
    ldr      r0, [r5, #4]             @ 02018158 040095e5
    ldr      r1, [r1, #0x508]         @ 0201815C 081591e5
    bl       thunk_02012594           @ 02018160 0be9ffeb
    cmp      r0, #4                   @ 02018164 040050e3
    beq      loc_02018150             @ 02018168 f8ffff0a
    cmp      r0, #2                   @ 0201816C 020050e3
    movne    r0, #8                   @ 02018170 0800a013
    popne    {r3, r4, r5, pc}         @ 02018174 3880bd18
    ldr      r4, [pc, #0x40]          @ 02018178 40409fe5
    ldr      r0, [r4, #0xc]           @ 0201817C 0c0094e5
    ldr      r0, [r0, #0x508]         @ 02018180 080590e5
    bl       sub_02011D08             @ 02018184 dfe6ffeb
    ldr      r0, [r4, #0xc]           @ 02018188 0c0094e5
    mov      r1, #1                   @ 0201818C 0110a0e3
    strb     r1, [r0, #0x50d]         @ 02018190 0d15c0e5
    mov      r0, #0                   @ 02018194 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02018198 3880bde8
loc_0201819C:
    ldr      r0, [r5, #0xc]           @ 0201819C 0c0095e5
    ldr      r0, [r0, #0x508]         @ 020181A0 080590e5
    bl       sub_02011D08             @ 020181A4 d7e6ffeb
    ldr      r0, [r5, #0xc]           @ 020181A8 0c0095e5
    mov      r1, #1                   @ 020181AC 0110a0e3
    strb     r1, [r0, #0x50d]         @ 020181B0 0d15c0e5
    bl       sub_02016B40             @ 020181B4 61faffeb
    mov      r0, r4                   @ 020181B8 0400a0e1
    pop      {r3, r4, r5, pc}         @ 020181BC 3880bde8
    .word    0x0215F9B0          @ 020181C0

@ ======================================================================
@ sub_020181C4  [arm]  addr=0x020181C4 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02007E90, sub_020140BC, sub_02018D1C, sub_02018D48
@   - Called from 0 known site(s)
@ ======================================================================
sub_020181C4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020181C4 f8402de9
    mov      r5, r0                   @ 020181C8 0050a0e1
    bl       os_disable_irq           @ 020181CC 48bcffeb
    ldr      r4, [pc, #0x1a8]         @ 020181D0 a8419fe5
    mov      r6, #0                   @ 020181D4 0060a0e3
    ldr      r1, [r4, #0xc]           @ 020181D8 0c1094e5
    mov      r7, r0                   @ 020181DC 0070a0e1
    strh     r5, [r1, #0x32]          @ 020181E0 b253c1e1
    ldr      r1, [r4, #0x10]          @ 020181E4 101094e5
    ldr      r2, [pc, #0x194]         @ 020181E8 94219fe5
    add      r0, r1, #0x1f            @ 020181EC 1f0081e2
    add      r0, r0, #0x7d00          @ 020181F0 7d0c80e2
    bic      r0, r0, #0x1f            @ 020181F4 1f00c0e3
    str      r0, [r4, #4]             @ 020181F8 040084e5
    add      r0, r1, #0x1000          @ 020181FC 010a81e2
    ldr      r5, [r0, #0x4e4]         @ 02018200 e45490e5
    mov      r0, r6                   @ 02018204 0600a0e1
    add      r1, r1, #0x1340          @ 02018208 4d1d81e2
    bl       sub_02007E90             @ 0201820C 1fbfffeb
    mov      r0, r5                   @ 02018210 0500a0e1
    bl       sub_020140BC             @ 02018214 a8efffeb
    ldr      r0, [r4, #0xc]           @ 02018218 0c0094e5
    ldr      r1, [r4, #0x10]          @ 0201821C 101094e5
    add      r0, r0, #0x500           @ 02018220 050c80e2
    ldrh     r2, [r0]                 @ 02018224 b020d0e1
    add      r0, r1, #0x1000          @ 02018228 010a81e2
    sub      r1, r2, #6               @ 0201822C 061042e2
    str      r1, [r0, #0x318]         @ 02018230 181380e5
    ldr      r0, [r4, #0xc]           @ 02018234 0c0094e5
    add      r0, r0, #0x500           @ 02018238 050c80e2
    ldrh     r0, [r0, #2]             @ 0201823C b200d0e1
    bl       sub_02018D1C             @ 02018240 b50200eb
    ldr      r0, [r4, #0x10]          @ 02018244 100094e5
    add      r0, r0, #0x138           @ 02018248 4e0f80e2
    add      r0, r0, #0x1400          @ 0201824C 050b80e2
    bl       sub_02018D48             @ 02018250 bc0200eb
    mov      r5, r6                   @ 02018254 0650a0e1
    mvn      r1, #0                   @ 02018258 0010e0e3

@ ======================================================================
@ sub_0201825C  [arm]  addr=0x0201825C size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201825C, sub_02007E90, mi_cpu_fill8, sub_02016490, sub_020180F8, os_restore_irq, sub_02009E34
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201825C:
    .arm
    ldr      r0, [r4, #0x10]          @ 0201825C 100094e5
    add      r0, r0, r6, lsl #2       @ 02018260 060180e0
    add      r0, r0, #0x1000          @ 02018264 010a80e2
    str      r5, [r0, #0x4e8]         @ 02018268 e85480e5
    ldr      r0, [r4, #0x10]          @ 0201826C 100094e5
    add      r0, r0, r6               @ 02018270 060080e0
    add      r0, r0, #0x1000          @ 02018274 010a80e2
    add      r6, r6, #1               @ 02018278 016086e2
    strb     r1, [r0, #0x526]         @ 0201827C 2615c0e5
    cmp      r6, #0xf                 @ 02018280 0f0056e3
    blt      sub_0201825C             @ 02018284 f4ffffba
    ldr      r4, [pc, #0xf0]          @ 02018288 f0409fe5
    ldr      r2, [pc, #0xf4]          @ 0201828C f4209fe5
    ldr      r1, [r4, #0x10]          @ 02018290 101094e5
    mov      r0, r5                   @ 02018294 0500a0e1
    add      r1, r1, #0x1000          @ 02018298 011a81e2
    strb     r5, [r1, #0x524]         @ 0201829C 2455c1e5
    ldr      r1, [r4, #0x10]          @ 020182A0 101094e5
    add      r1, r1, #0x388           @ 020182A4 e21f81e2
    add      r1, r1, #0x1400          @ 020182A8 051b81e2
    bl       sub_02007E90             @ 020182AC f7beffeb
    ldr      r0, [r4, #0x10]          @ 020182B0 100094e5
    mov      r1, r5                   @ 020182B4 0510a0e1
    add      r0, r0, #0x354           @ 020182B8 d50f80e2
    add      r0, r0, #0x1400          @ 020182BC 050b80e2
    mov      r2, #0x1e                @ 020182C0 1e20a0e3
    bl       mi_cpu_fill8             @ 020182C4 2fbfffeb
    ldr      r0, [r4, #0xc]           @ 020182C8 0c0094e5
    mov      r5, #1                   @ 020182CC 0150a0e3
    add      r0, r0, #0x500           @ 020182D0 050c80e2
    strh     r5, [r0, #0x24]          @ 020182D4 b452c0e1
    ldr      r0, [r4, #0xc]           @ 020182D8 0c0094e5
    ldr      r2, [pc, #0xa8]          @ 020182DC a8209fe5 | func pointer
    ldr      r1, [pc, #0xa8]          @ 020182E0 a8109fe5 | func pointer
    str      r2, [r0, #0x51c]         @ 020182E4 1c2580e5
    ldr      r0, [r4, #0xc]           @ 020182E8 0c0094e5
    str      r1, [r0, #0x508]         @ 020182EC 081580e5
    ldr      r1, [r4, #0xc]           @ 020182F0 0c1094e5
    add      r0, r1, #0x500           @ 020182F4 050c81e2
    ldrh     r0, [r0]                 @ 020182F8 b000d0e1
    strh     r0, [r1, #0x34]          @ 020182FC b403c1e1
    ldr      r0, [r4, #0xc]           @ 02018300 0c0094e5
    ldrh     r1, [r0, #0x34]          @ 02018304 b413d0e1
    add      r0, r0, #0x500           @ 02018308 050c80e2
    add      r1, r1, #0x23            @ 0201830C 231081e2
    bic      r1, r1, #0x1f            @ 02018310 1f10c1e3
    strh     r1, [r0, #0x18]          @ 02018314 b811c0e1
    ldr      r1, [r4, #0xc]           @ 02018318 0c1094e5
    add      r0, r1, #0x500           @ 0201831C 050c81e2
    ldrh     r0, [r0, #2]             @ 02018320 b200d0e1
    strh     r0, [r1, #0x36]          @ 02018324 b603c1e1
    ldr      r0, [r4, #0xc]           @ 02018328 0c0094e5
    ldrh     r1, [r0, #0x36]          @ 0201832C b613d0e1
    add      r0, r0, #0x500           @ 02018330 050c80e2
    add      r1, r1, #0xe             @ 02018334 0e1081e2
    rsb      r1, r1, r1, lsl #4       @ 02018338 011261e0
    add      r1, r1, #0x29            @ 0201833C 291081e2
    bic      r1, r1, #0x1f            @ 02018340 1f10c1e3
    lsl      r1, r1, #1               @ 02018344 8110a0e1
    strh     r1, [r0, #0x1a]          @ 02018348 ba11c0e1
    bl       sub_02016490             @ 0201834C 4ff8ffeb
    bl       sub_020180F8             @ 02018350 68ffffeb
    mov      r6, r0                   @ 02018354 0060a0e1
    mov      r0, r7                   @ 02018358 0700a0e1
    bl       os_restore_irq           @ 0201835C e9bbffeb
    mov      r1, r5                   @ 02018360 0510a0e1
    mov      r0, #0xf                 @ 02018364 0f00a0e3
    bl       sub_02009E34             @ 02018368 b1c6ffeb
    ldr      r1, [r4, #0x10]          @ 0201836C 101094e5
    add      r1, r1, #0x7000          @ 02018370 071a81e2
    str      r0, [r1, #0x4c8]         @ 02018374 c80481e5
    mov      r0, r6                   @ 02018378 0600a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0201837C f880bde8
    .word    0x0215F9B0          @ 02018380
    .word    0x000069C0          @ 02018384
    .word    0x00005D40          @ 02018388
    .word    0x02014300          @ 0201838C | func pointer -> sub_02014300
    .word    0x02016BE0          @ 02018390 | func pointer -> sub_02016BE0
    .word    0xE59F1014          @ 02018394
    .word    0xE59FC014          @ 02018398
    .word    0xE5911010          @ 0201839C
    .word    0xE3A02001          @ 020183A0
    .word    0xE2811A01          @ 020183A4
    .word    0xE5812320          @ 020183A8
    .word    0xE12FFF1C          @ 020183AC
    .word    0x0215F9B0          @ 020183B0
    .word    0x020181C4          @ 020183B4 | func pointer -> sub_020181C4

@ ======================================================================
@ sub_020183B8  [arm]  addr=0x020183B8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201260C, sub_0201884C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020183B8:
    .arm
    push     {r4, lr}                 @ 020183B8 10402de9
    ldr      r0, [pc, #0x28]          @ 020183BC 28009fe5
    ldr      r0, [r0, #0xc]           @ 020183C0 0c0090e5
    ldr      r0, [r0, #0x508]         @ 020183C4 080590e5
    bl       sub_0201260C             @ 020183C8 8fe8ffeb
    mov      r4, r0                   @ 020183CC 0040a0e1
    mov      r1, r4                   @ 020183D0 0410a0e1
    mov      r0, #1                   @ 020183D4 0100a0e3
    bl       sub_0201884C             @ 020183D8 1b0100eb
    cmp      r4, #2                   @ 020183DC 020054e3
    moveq    r4, #0                   @ 020183E0 0040a003
    mov      r0, r4                   @ 020183E4 0400a0e1
    pop      {r4, pc}                 @ 020183E8 1080bde8
    .word    0x0215F9B0          @ 020183EC
    .word    0xE59FC000          @ 020183F0
    .word    0xE12FFF1C          @ 020183F4
    .word    0x020183B8          @ 020183F8 | func pointer -> sub_020183B8

@ ======================================================================
@ sub_020183FC  [arm]  addr=0x020183FC size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02016B9C, sub_02018B28, sub_02018CD4, sub_020183B8, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_020183FC:
    .arm
    push     {r4, r5, r6, lr}         @ 020183FC 70402de9
    mov      r4, #1                   @ 02018400 0140a0e3
    bl       os_disable_irq           @ 02018404 babbffeb
    ldr      r1, [pc, #0x74]          @ 02018408 74109fe5
    mov      r5, r0                   @ 0201840C 0050a0e1
    ldr      r2, [r1, #0xc]           @ 02018410 0c2091e5
    ldrb     r0, [r2, #0x50d]         @ 02018414 0d05d2e5
    cmp      r0, #0                   @ 02018418 000050e3
    bne      loc_0201842C             @ 0201841C 0200001a
    mov      r0, #0                   @ 02018420 0000a0e3
    bl       sub_02016B9C             @ 02018424 dcf9ffeb
    b        loc_02018474             @ 02018428 110000ea
loc_0201842C:
    add      r0, r2, #0x500           @ 0201842C 050c82e2
    ldrh     r0, [r0, #0x26]          @ 02018430 b602d0e1
    cmp      r0, #0                   @ 02018434 000050e3
    bne      loc_02018474             @ 02018438 0d00001a
    mov      r6, #0                   @ 0201843C 0060a0e3
    str      r6, [r2, #0x5e4]         @ 02018440 e46582e5
    ldr      r0, [r1, #0xc]           @ 02018444 0c0091e5
    add      r0, r0, #0x500           @ 02018448 050c80e2
    strh     r4, [r0, #0x26]          @ 0201844C b642c0e1
    bl       sub_02018B28             @ 02018450 b40100eb
    cmp      r0, #0                   @ 02018454 000050e3
    beq      loc_0201846C             @ 02018458 0300000a
    ldr      r0, [pc, #0x24]          @ 0201845C 24009fe5 | ptr 0x020183F0
    bl       sub_02018CD4             @ 02018460 1b0200eb
    mov      r4, r6                   @ 02018464 0640a0e1
    b        loc_02018474             @ 02018468 010000ea
loc_0201846C:
    bl       sub_020183B8             @ 0201846C d1ffffeb
    mov      r4, r0                   @ 02018470 0040a0e1
loc_02018474:
    mov      r0, r5                   @ 02018474 0500a0e1
    bl       os_restore_irq           @ 02018478 a2bbffeb
    mov      r0, r4                   @ 0201847C 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02018480 7080bde8
    .word    0x0215F9B0          @ 02018484
    .word    0x020183F0          @ 02018488

@ ======================================================================
@ cache_mpu_0201848C  [arm]  addr=0x0201848C size=0x3C  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, cache_mpu_020076A4, sub_020183FC, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_0201848C:
    .arm
    push     {r4, lr}                 @ 0201848C 10402de9
    bl       os_disable_irq           @ 02018490 97bbffeb
    ldr      r1, [pc, #0x28]          @ 02018494 28109fe5
    mov      r4, r0                   @ 02018498 0040a0e1
    ldr      r0, [r1, #0x10]          @ 0201849C 100091e5
    add      r0, r0, #0x1000          @ 020184A0 010a80e2
    ldr      r0, [r0, #0x320]         @ 020184A4 200390e5
    cmp      r0, #0                   @ 020184A8 000050e3
    bne      loc_020184B4             @ 020184AC 0000001a
    bl       cache_mpu_020076A4       @ 020184B0 7bbcffeb
loc_020184B4:
    bl       sub_020183FC             @ 020184B4 d0ffffeb
    mov      r0, r4                   @ 020184B8 0400a0e1
    bl       os_restore_irq           @ 020184BC 91bbffeb
    pop      {r4, pc}                 @ 020184C0 1080bde8
    .word    0x0215F9B0          @ 020184C4

@ ======================================================================
@ sub_020184C8  [arm]  addr=0x020184C8 size=0x198  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02012AD4, mi_cpu_fill8, sub_02018D68
@   - Called from 0 known site(s)
@ ======================================================================
sub_020184C8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020184C8 f8432de9
    mov      r8, r0                   @ 020184CC 0080a0e1
    ldr      r0, [pc, #0x180]         @ 020184D0 80019fe5 | func pointer
    mov      r1, r8                   @ 020184D4 0810a0e1
    bl       sub_02012AD4             @ 020184D8 7de9ffeb
    cmp      r8, #0                   @ 020184DC 000058e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020184E0 f883bd08
    cmp      r8, #0x10                @ 020184E4 100058e3
    pophs    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020184E8 f883bd28
    ldr      r4, [pc, #0x168]         @ 020184EC 68419fe5
    mov      r6, #0                   @ 020184F0 0060a0e3
    ldr      r0, [r4, #0x10]          @ 020184F4 100094e5
    sub      r7, r8, #1               @ 020184F8 017048e2
    add      r0, r0, r7, lsl #1       @ 020184FC 870080e0
    add      r0, r0, #0x1400          @ 02018500 050b80e2
    strh     r6, [r0, #0x8a]          @ 02018504 ba68c0e1
    ldr      r0, [r4, #0x10]          @ 02018508 100094e5
    mov      r5, #4                   @ 0201850C 0450a0e3
    add      r0, r0, #0xa8            @ 02018510 a80080e2
    add      r0, r0, #0x1400          @ 02018514 050b80e2
    mov      r1, r6                   @ 02018518 0610a0e1
    mov      r2, r5                   @ 0201851C 0520a0e1
    add      r0, r0, r7, lsl #2       @ 02018520 070180e0
    bl       mi_cpu_fill8             @ 02018524 97beffeb
    ldr      r0, [r4, #0x10]          @ 02018528 100094e5
    mov      sb, #0x16                @ 0201852C 1690a0e3
    add      r0, r0, #0x1340          @ 02018530 4d0d80e2
    mla      r0, r7, sb, r0           @ 02018534 970920e0
    mov      r1, r6                   @ 02018538 0610a0e1
    mov      r2, sb                   @ 0201853C 0920a0e1
    bl       mi_cpu_fill8             @ 02018540 90beffeb
    mov      r0, r8                   @ 02018544 0800a0e1
    bl       sub_02018D68             @ 02018548 060200eb
    ldr      r0, [r4, #0x10]          @ 0201854C 100094e5
    sub      r1, sb, #0x17            @ 02018550 171049e2
    add      r0, r0, r7, lsl #1       @ 02018554 870080e0
    add      r0, r0, #0x1700          @ 02018558 170c80e2
    strh     r6, [r0, #0x54]          @ 0201855C b465c0e1
    ldr      r2, [r4, #0x10]          @ 02018560 102094e5
    add      r0, r2, r7               @ 02018564 070082e0
    add      r0, r0, #0x1500          @ 02018568 150c80e2
    ldrsb    r0, [r0, #0x26]          @ 0201856C d602d0e1
    cmp      r0, r1                   @ 02018570 010050e1
    beq      loc_020185F4             @ 02018574 1e00000a
    and      r1, r0, #0xff            @ 02018578 ff1000e2
    add      r0, r5, #0x5d0           @ 0201857C 5d0e85e2
    mul      r0, r1, r0               @ 02018580 910000e0
    mov      r1, #1                   @ 02018584 0110a0e3
    add      r2, r2, r0               @ 02018588 002082e0
    add      r3, r2, #0x1d00          @ 0201858C 1d3c82e2
    mvn      r2, r1, lsl r8           @ 02018590 1128e0e1
    ldrh     r5, [r3, #0x4e]          @ 02018594 be54d3e1
    lsl      r2, r2, #0x10            @ 02018598 0228a0e1
    lsl      r6, r1, r8               @ 0201859C 1168a0e1
    and      r5, r5, r2, lsr #16      @ 020185A0 225805e0
    strh     r5, [r3, #0x4e]          @ 020185A4 be54c3e1
    ldr      r5, [r4, #0x10]          @ 020185A8 105094e5
    lsl      r3, r6, #0x10            @ 020185AC 0638a0e1
    add      r5, r5, r0               @ 020185B0 005085e0
    add      r5, r5, #0x1d00          @ 020185B4 1d5c85e2
    ldrh     lr, [r5, #0x50]          @ 020185B8 b0e5d5e1
    sub      ip, r1, #2               @ 020185BC 02c041e2
    mov      r6, r7                   @ 020185C0 0760a0e1
    orr      r1, lr, r3, lsr #16      @ 020185C4 23188ee1
    strh     r1, [r5, #0x50]          @ 020185C8 b015c5e1
    ldr      r1, [r4, #0x10]          @ 020185CC 101094e5
    add      r1, r1, r6               @ 020185D0 061081e0
    add      r1, r1, #0x1000          @ 020185D4 011a81e2
    strb     ip, [r1, #0x526]         @ 020185D8 26c5c1e5
    ldr      r1, [r4, #0x10]          @ 020185DC 101094e5
    add      r0, r1, r0               @ 020185E0 000081e0
    add      r0, r0, #0x1d00          @ 020185E4 1d0c80e2
    ldrh     r1, [r0, #0x4c]          @ 020185E8 bc14d0e1
    and      r1, r1, r2, lsr #16      @ 020185EC 221801e0
    strh     r1, [r0, #0x4c]          @ 020185F0 bc14c0e1
loc_020185F4:
    ldr      r1, [pc, #0x60]          @ 020185F4 60109fe5
    mov      r4, #1                   @ 020185F8 0140a0e3
    ldr      r2, [r1, #0x10]          @ 020185FC 102091e5
    add      r0, r2, #0x1500          @ 02018600 150c82e2
    ldrh     r0, [r0, #0x36]          @ 02018604 b603d0e1
    tst      r0, r4, lsl r8           @ 02018608 140810e1
    beq      loc_0201863C             @ 0201860C 0a00000a
    add      r0, r2, #0x1000          @ 02018610 010a82e2
    ldrb     r3, [r0, #0x535]         @ 02018614 3535d0e5
    mvn      r2, r4, lsl r8           @ 02018618 1428e0e1
    sub      r3, r3, #1               @ 0201861C 013043e2
    strb     r3, [r0, #0x535]         @ 02018620 3535c0e5
    ldr      r1, [r1, #0x10]          @ 02018624 101091e5
    lsl      r0, r2, #0x10            @ 02018628 0208a0e1
    add      r1, r1, #0x1500          @ 0201862C 151c81e2
    ldrh     r2, [r1, #0x36]          @ 02018630 b623d1e1
    and      r0, r2, r0, lsr #16      @ 02018634 200802e0
    strh     r0, [r1, #0x36]          @ 02018638 b603c1e1
loc_0201863C:
    ldr      r0, [pc, #0x18]          @ 0201863C 18009fe5
    mov      r1, #0                   @ 02018640 0010a0e3
    ldr      r0, [r0, #0x10]          @ 02018644 100090e5
    add      r0, r0, r7, lsl #2       @ 02018648 070180e0
    add      r0, r0, #0x1000          @ 0201864C 010a80e2
    str      r1, [r0, #0x4e8]         @ 02018650 e81480e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02018654 f883bde8
    .word    0x02016BE0          @ 02018658 | func pointer -> sub_02016BE0
    .word    0x0215F9B0          @ 0201865C

@ ======================================================================
@ thunk_02018660  [arm]  addr=0x02018660 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02018660:
    .arm
    ldr      r1, [pc, #4]             @ 02018660 04109fe5
    strh     r0, [r1, #8]             @ 02018664 b800c1e1
    bx       lr                       @ 02018668 1eff2fe1
    .word    0x0215F9E0          @ 0201866C

@ ======================================================================
@ sub_02018670  [arm]  addr=0x02018670 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02012E50, sub_0201884C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018670:
    .arm
    push     {r3, r4, lr}             @ 02018670 18402de9
    sub      sp, sp, #0xc             @ 02018674 0cd04de2
    ldrh     r4, [sp, #0x18]          @ 02018678 b841dde1
    mov      r3, r2                   @ 0201867C 0230a0e1
    mov      r2, r1                   @ 02018680 0120a0e1
    str      r4, [sp]                 @ 02018684 00408de5
    mov      r4, #1                   @ 02018688 0140a0e3
    str      r4, [sp, #4]             @ 0201868C 04408de5
    mov      r4, #3                   @ 02018690 0340a0e3
    mov      r1, #0                   @ 02018694 0010a0e3
    str      r4, [sp, #8]             @ 02018698 08408de5
    bl       sub_02012E50             @ 0201869C ebe9ffeb
    mov      r4, r0                   @ 020186A0 0040a0e1
    mov      r1, r4                   @ 020186A4 0410a0e1
    mov      r0, #0xf                 @ 020186A8 0f00a0e3
    bl       sub_0201884C             @ 020186AC 660000eb
    mov      r0, r4                   @ 020186B0 0400a0e1
    add      sp, sp, #0xc             @ 020186B4 0cd08de2
    pop      {r3, r4, pc}             @ 020186B8 1880bde8

@ ======================================================================
@ sub_020186BC  [arm]  addr=0x020186BC size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02018670
@   - Called from 1 known site(s)
@ ======================================================================
sub_020186BC:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020186BC 78402de9
    sub      sp, sp, #4               @ 020186C0 04d04de2
    ldr      r5, [pc, #0xd0]          @ 020186C4 d0509fe5
    lsl      ip, r1, #0x10            @ 020186C8 01c8a0e1
    ldr      r3, [r5, #0xc]           @ 020186CC 0c3095e5
    lsl      lr, r2, #0x10            @ 020186D0 02e8a0e1
    add      r4, r3, #0x500           @ 020186D4 054c83e2
    ldrh     r6, [r4, #0x28]          @ 020186D8 b862d4e1
    mov      r1, r0                   @ 020186DC 0010a0e1
    lsr      r2, ip, #0x10            @ 020186E0 2c28a0e1
    cmp      r6, #0                   @ 020186E4 000056e3
    ldrhne   r0, [r4, #0x26]          @ 020186E8 b602d411
    lsr      r6, lr, #0x10            @ 020186EC 2e68a0e1
    cmpne    r0, #1                   @ 020186F0 01005013
    addeq    sp, sp, #4               @ 020186F4 04d08d02
    moveq    r0, #1                   @ 020186F8 0100a003
    popeq    {r3, r4, r5, r6, pc}     @ 020186FC 7880bd08
    ldrh     r0, [r4, #0x24]          @ 02018700 b402d4e1
    cmp      r0, #1                   @ 02018704 010050e3
    beq      loc_02018718             @ 02018708 0200000a
    cmp      r0, #2                   @ 0201870C 020050e3
    beq      loc_02018760             @ 02018710 1200000a
    b        loc_02018790             @ 02018714 1d0000ea
loc_02018718:
    ldrh     r0, [r4, #0x2c]          @ 02018718 bc02d4e1
    cmp      r0, #0                   @ 0201871C 000050e3
    moveq    r0, #0x3e8               @ 02018720 fa0fa003
    movne    r0, #0                   @ 02018724 0000a013
    str      r6, [sp]                 @ 02018728 00608de5
    lsl      ip, r0, #0x10            @ 0201872C 00c8a0e1
    ldr      r0, [r3, #0x508]         @ 02018730 080593e5
    lsr      r3, ip, #0x10            @ 02018734 2c38a0e1
    bl       sub_02018670             @ 02018738 ccffffeb
    cmp      r0, #2                   @ 0201873C 020050e3
    ldreq    r1, [pc, #0x54]          @ 02018740 54109f05
    moveq    r2, #1                   @ 02018744 0120a003
    ldreq    r1, [r1, #0xc]           @ 02018748 0c109105
    add      sp, sp, #4               @ 0201874C 04d08de2
    strbeq   r2, [r1, #0x50c]         @ 02018750 0c25c105
    cmp      r0, #2                   @ 02018754 020050e3
    moveq    r0, #0                   @ 02018758 0000a003
    pop      {r3, r4, r5, r6, pc}     @ 0201875C 7880bde8
loc_02018760:
    ldr      r0, [pc, #0x38]          @ 02018760 38009fe5 | func pointer
    mov      r3, #0                   @ 02018764 0030a0e3
    str      r6, [sp]                 @ 02018768 00608de5
    bl       sub_02018670             @ 0201876C bfffffeb
    cmp      r0, #2                   @ 02018770 020050e3
    ldreq    r1, [r5, #0xc]           @ 02018774 0c109505
    moveq    r2, #1                   @ 02018778 0120a003
    strbeq   r2, [r1, #0x50c]         @ 0201877C 0c25c105
    cmp      r0, #2                   @ 02018780 020050e3
    add      sp, sp, #4               @ 02018784 04d08de2
    moveq    r0, #0                   @ 02018788 0000a003
    pop      {r3, r4, r5, r6, pc}     @ 0201878C 7880bde8
loc_02018790:
    mov      r0, #1                   @ 02018790 0100a0e3
    add      sp, sp, #4               @ 02018794 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 02018798 7880bde8
    .word    0x0215F9B0          @ 0201879C
    .word    0x02017414          @ 020187A0 | func pointer -> sub_02017414

@ ======================================================================
@ sub_020187A4  [arm]  addr=0x020187A4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020187A4:
    .arm
    ldr      r0, [pc, #8]             @ 020187A4 08009fe5
    ldr      r0, [r0, #0xc]           @ 020187A8 0c0090e5
    ldr      r0, [r0, #8]             @ 020187AC 080090e5
    bx       lr                       @ 020187B0 1eff2fe1
    .word    0x0215F9B0          @ 020187B4

@ ======================================================================
@ sub_020187B8  [arm]  addr=0x020187B8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020187B8:
    .arm
    ldr      r0, [pc, #8]             @ 020187B8 08009fe5
    ldr      r0, [r0, #0xc]           @ 020187BC 0c0090e5
    ldrh     r0, [r0, #0xc]           @ 020187C0 bc00d0e1
    bx       lr                       @ 020187C4 1eff2fe1
    .word    0x0215F9B0          @ 020187C8

@ ======================================================================
@ sub_020187CC  [arm]  addr=0x020187CC size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020187CC:
    .arm
    ldr      r0, [pc, #0x54]          @ 020187CC 54009fe5
    mov      r2, #2                   @ 020187D0 0220a0e3
    ldr      r1, [r0, #0xc]           @ 020187D4 0c1090e5
    mov      r3, #1                   @ 020187D8 0130a0e3
    ldrh     r0, [r1, #0x12]          @ 020187DC b201d1e1
    mov      ip, #4                   @ 020187E0 04c0a0e3
    cmp      r0, #0                   @ 020187E4 000050e3
    ldrh     r0, [r1, #0xe]           @ 020187E8 be00d1e1
    moveq    r2, #0                   @ 020187EC 0020a003
    cmp      r0, #0                   @ 020187F0 000050e3
    ldrh     r0, [r1, #0x14]          @ 020187F4 b401d1e1
    moveq    r3, #0                   @ 020187F8 0030a003
    cmp      r0, #0                   @ 020187FC 000050e3
    ldrh     r0, [r1, #0x16]          @ 02018800 b601d1e1
    moveq    ip, #0                   @ 02018804 00c0a003
    mov      r1, #8                   @ 02018808 0810a0e3
    cmp      r0, #0                   @ 0201880C 000050e3
    orr      r0, r3, r2               @ 02018810 020083e1
    moveq    r1, #0                   @ 02018814 0010a003
    orr      r0, ip, r0               @ 02018818 00008ce1
    orr      r0, r1, r0               @ 0201881C 000081e1
    and      r0, r0, #0xff            @ 02018820 ff0000e2
    bx       lr                       @ 02018824 1eff2fe1
    .word    0x0215F9B0          @ 02018828

@ ======================================================================
@ sub_0201882C  [arm]  addr=0x0201882C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201882C:
    .arm
    ldr      r0, [pc, #0x14]          @ 0201882C 14009fe5
    ldr      r0, [r0, #0xc]           @ 02018830 0c0090e5
    ldrb     r0, [r0, #0x50d]         @ 02018834 0d05d0e5
    cmp      r0, #1                   @ 02018838 010050e3
    moveq    r0, #1                   @ 0201883C 0100a003
    movne    r0, #0                   @ 02018840 0000a013
    bx       lr                       @ 02018844 1eff2fe1
    .word    0x0215F9B0          @ 02018848

@ ======================================================================
@ sub_0201884C  [arm]  addr=0x0201884C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_0201884C:
    .arm
    push     {r3, lr}                 @ 0201884C 08402de9
    cmp      r1, #2                   @ 02018850 020051e3
    cmpne    r1, #0                   @ 02018854 00005113
    popeq    {r3, pc}                 @ 02018858 0880bd08
    ldr      r2, [pc, #0x1c]          @ 0201885C 1c209fe5
    strh     r0, [sp]                 @ 02018860 b000cde1
    ldr      r0, [r2, #0xc]           @ 02018864 0c0092e5
    strh     r1, [sp, #2]             @ 02018868 b210cde1
    ldr      r2, [r0, #0x51c]         @ 0201886C 1c2590e5
    add      r1, sp, #0               @ 02018870 00108de2
    mov      r0, #0xff                @ 02018874 ff00a0e3
    blx      r2                       @ 02018878 32ff2fe1
    pop      {r3, pc}                 @ 0201887C 0880bde8
    .word    0x0215F9B0          @ 02018880

@ ======================================================================
@ sub_02018884  [arm]  addr=0x02018884 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018884:
    .arm
    ldr      ip, [pc, #8]             @ 02018884 08c09fe5 | func pointer
    mov      r1, #0                   @ 02018888 0010a0e3
    mov      r2, #0x70                @ 0201888C 7020a0e3
    bx       ip                       @ 02018890 1cff2fe1
    .word    0x02007F88          @ 02018894 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ cache_mpu_02018898  [arm]  addr=0x02018898 size=0x30  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020188C8, cache_mpu_020076A4
@   - Called from 3 known site(s)
@ ======================================================================
cache_mpu_02018898:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02018898 f8432de9
    mov      r4, r0                   @ 0201889C 0040a0e1
    mov      sb, r1                   @ 020188A0 0190a0e1
    mov      r8, r2                   @ 020188A4 0280a0e1
    mov      r7, r3                   @ 020188A8 0370a0e1
    bl       os_disable_irq           @ 020188AC 90baffeb
    add      r6, r4, #0x30            @ 020188B0 306084e2
    mov      r5, r0                   @ 020188B4 0050a0e1
    add      r4, r4, #0x70            @ 020188B8 704084e2
loc_020188BC:
    cmp      r6, r4                   @ 020188BC 040056e1
    blo      sub_020188C8             @ 020188C0 0000003a
    bl       cache_mpu_020076A4       @ 020188C4 76bbffeb

@ ======================================================================
@ sub_020188C8  [arm]  addr=0x020188C8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020188C8:
    .arm
    ldr      r0, [r6, #0xc]           @ 020188C8 0c0096e5
    cmp      r0, #0                   @ 020188CC 000050e3
    bne      loc_020188EC             @ 020188D0 0500001a
    str      sb, [r6]                 @ 020188D4 009086e5
    str      r8, [r6, #4]             @ 020188D8 048086e5
    ldr      r0, [sp, #0x20]          @ 020188DC 20009de5
    str      r7, [r6, #8]             @ 020188E0 087086e5
    str      r0, [r6, #0xc]           @ 020188E4 0c0086e5
    b        loc_020188F4             @ 020188E8 010000ea
loc_020188EC:
    add      r6, r6, #0x10            @ 020188EC 106086e2
    b        loc_020188BC             @ 020188F0 f1ffffea
loc_020188F4:
    mov      r0, r5                   @ 020188F4 0500a0e1
    bl       os_restore_irq           @ 020188F8 82baffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020188FC f883bde8

@ ======================================================================
@ sub_02018900  [arm]  addr=0x02018900 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018900:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02018900 f8432de9
    mov      sb, r0                   @ 02018904 0090a0e1
    mov      r8, r1                   @ 02018908 0180a0e1
    mov      r7, r2                   @ 0201890C 0270a0e1
    mov      r6, r3                   @ 02018910 0360a0e1
    mov      r4, #0                   @ 02018914 0040a0e3
    bl       os_disable_irq           @ 02018918 75baffeb
    add      r2, sb, #0x30            @ 0201891C 302089e2
    add      r1, sb, #0x70            @ 02018920 701089e2
    mov      r5, r0                   @ 02018924 0050a0e1
    cmp      r2, r1                   @ 02018928 010052e1
    bhs      loc_02018988             @ 0201892C 1500002a

@ ======================================================================
@ sub_02018930  [arm]  addr=0x02018930 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201897C, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018930:
    .arm
    ldr      r0, [r2, #0xc]           @ 02018930 0c0092e5
    cmp      r0, #2                   @ 02018934 020050e3
    blo      sub_0201897C             @ 02018938 0f00003a
    ldr      r0, [r2]                 @ 0201893C 000092e5
    subs     r0, r8, r0               @ 02018940 000058e0
    bmi      sub_0201897C             @ 02018944 0c00004a
    ldr      r3, [r2, #4]             @ 02018948 043092e5
    add      ip, r0, r6               @ 0201894C 06c080e0
    cmp      ip, r3                   @ 02018950 03005ce1
    bhi      sub_0201897C             @ 02018954 0800008a
    ldr      r3, [r2, #8]             @ 02018958 083092e5
    mov      r1, r7                   @ 0201895C 0710a0e1
    mov      r2, r6                   @ 02018960 0620a0e1
    add      r0, r3, r0               @ 02018964 000083e0
    bl       mi_cpu_copy8             @ 02018968 e4bdffeb
    mov      r0, #0                   @ 0201896C 0000a0e3
    str      r0, [sb]                 @ 02018970 000089e5
    mov      r4, #1                   @ 02018974 0140a0e3
    b        loc_02018988             @ 02018978 020000ea

@ ======================================================================
@ sub_0201897C  [arm]  addr=0x0201897C size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02018930, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201897C:
    .arm
    add      r2, r2, #0x10            @ 0201897C 102082e2
    cmp      r2, r1                   @ 02018980 010052e1
    blo      sub_02018930             @ 02018984 e9ffff3a
loc_02018988:
    mov      r0, r5                   @ 02018988 0500a0e1
    bl       os_restore_irq           @ 0201898C 5dbaffeb
    mov      r0, r4                   @ 02018990 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02018994 f883bde8

@ ======================================================================
@ sub_02018998  [arm]  addr=0x02018998 size=0x110  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02005884, sub_020056AC, os_restore_irq, thunk_0200592C, sub_020054BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02018998:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02018998 f8402de9
    mov      r7, r0                   @ 0201899C 0070a0e1
loc_020189A0:
    bl       os_disable_irq           @ 020189A0 53baffeb
    ldr      r1, [r7, #0xc0]          @ 020189A4 c01097e5
    mov      r5, r0                   @ 020189A8 0050a0e1
    cmp      r1, #0                   @ 020189AC 000051e3
    bne      loc_020189D8             @ 020189B0 0800001a
    mov      r4, #0                   @ 020189B4 0040a0e3
loc_020189B8:
    mov      r0, r7                   @ 020189B8 0700a0e1
    mov      r1, r4                   @ 020189BC 0410a0e1
    bl       sub_02005884             @ 020189C0 afb3ffeb
    mov      r0, r4                   @ 020189C4 0400a0e1
    bl       sub_020056AC             @ 020189C8 37b3ffeb
    ldr      r0, [r7, #0xc0]          @ 020189CC c00097e5
    cmp      r0, #0                   @ 020189D0 000050e3
    beq      loc_020189B8             @ 020189D4 f7ffff0a
loc_020189D8:
    ldr      r0, [r7, #0xc0]          @ 020189D8 c00097e5
    mov      r4, r0                   @ 020189DC 0040a0e1
    ldr      r1, [r0]                 @ 020189E0 001090e5
    mov      r0, r7                   @ 020189E4 0700a0e1
    str      r1, [r7, #0xc0]          @ 020189E8 c01087e5
    ldr      r1, [r4, #4]             @ 020189EC 041094e5
    lsr      r1, r1, #1               @ 020189F0 a110a0e1
    bl       sub_02005884             @ 020189F4 a2b3ffeb
    mov      r0, r5                   @ 020189F8 0500a0e1
    bl       os_restore_irq           @ 020189FC 41baffeb
    ldr      r1, [r4, #8]             @ 02018A00 081094e5
    cmp      r1, #0                   @ 02018A04 000051e3
    beq      loc_02018A14             @ 02018A08 0100000a
    mov      r0, r4                   @ 02018A0C 0400a0e1
    blx      r1                       @ 02018A10 31ff2fe1
loc_02018A14:
    bl       os_disable_irq           @ 02018A14 36baffeb
    mov      r5, r0                   @ 02018A18 0050a0e1
    mov      r0, r7                   @ 02018A1C 0700a0e1
    ldr      r6, [r4, #0xc]           @ 02018A20 0c6094e5
    bl       thunk_0200592C           @ 02018A24 c0b3ffeb
    ldr      r1, [r7, #0xc0]          @ 02018A28 c01097e5
    cmp      r1, #0                   @ 02018A2C 000051e3
    moveq    r1, #0                   @ 02018A30 0010a003
    beq      loc_02018A54             @ 02018A34 0600000a
    ldr      r1, [r7, #0xc0]          @ 02018A38 c01097e5
    ldr      r1, [r1, #4]             @ 02018A3C 041091e5
    cmp      r0, r1, lsr #1           @ 02018A40 a10050e1
    ldrlo    r1, [r7, #0xc0]          @ 02018A44 c0109735
    ldrlo    r1, [r1, #4]             @ 02018A48 04109135
    lsrlo    r1, r1, #1               @ 02018A4C a110a031
    movhs    r1, r0                   @ 02018A50 0010a021
loc_02018A54:
    cmp      r1, r0                   @ 02018A54 000051e1
    beq      loc_02018A64             @ 02018A58 0100000a
    mov      r0, r7                   @ 02018A5C 0700a0e1
    bl       sub_02005884             @ 02018A60 87b3ffeb
loc_02018A64:
    mov      r0, #0                   @ 02018A64 0000a0e3
    str      r0, [r4]                 @ 02018A68 000084e5
    ldr      r0, [r4, #4]             @ 02018A6C 040094e5
    cmp      r6, #0                   @ 02018A70 000056e3
    bic      r0, r0, #1               @ 02018A74 0100c0e3
    str      r0, [r4, #4]             @ 02018A78 040084e5
    beq      loc_02018A88             @ 02018A7C 0100000a
    mov      r0, r4                   @ 02018A80 0400a0e1
    blx      r6                       @ 02018A84 36ff2fe1
loc_02018A88:
    add      r0, r7, #0xc4            @ 02018A88 c40087e2
    cmp      r4, r0                   @ 02018A8C 000054e1
    beq      loc_02018AA0             @ 02018A90 0200000a
    mov      r0, r5                   @ 02018A94 0500a0e1
    bl       os_restore_irq           @ 02018A98 1abaffeb
    b        loc_020189A0             @ 02018A9C bfffffea
loc_02018AA0:
    bl       sub_020054BC             @ 02018AA0 85b2ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02018AA4 f880bde8

@ ======================================================================
@ sub_02018AA8  [arm]  addr=0x02018AA8 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02018B44, sub_020053CC, sub_02005764, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018AA8:
    .arm
    push     {r4, r5, r6, lr}         @ 02018AA8 70402de9
    sub      sp, sp, #8               @ 02018AAC 08d04de2
    mov      r5, r0                   @ 02018AB0 0050a0e1
    mov      r6, r1                   @ 02018AB4 0160a0e1
    bl       os_disable_irq           @ 02018AB8 0dbaffeb
    ldr      r1, [pc, #0x5c]          @ 02018ABC 5c109fe5
    mov      r4, r0                   @ 02018AC0 0040a0e1
    ldr      r0, [r1]                 @ 02018AC4 000091e5
    cmp      r0, #0                   @ 02018AC8 000050e3
    bne      loc_02018B10             @ 02018ACC 0f00001a
    add      r0, r5, #0xc4            @ 02018AD0 c40085e2
    str      r5, [r1]                 @ 02018AD4 005081e5
    bl       sub_02018B44             @ 02018AD8 190000eb
    sub      r0, r6, #0xe4            @ 02018ADC e40046e2
    mov      lr, #0                   @ 02018AE0 00e0a0e3
    bic      ip, r0, #3               @ 02018AE4 03c0c0e3
    add      r3, r5, #0xe4            @ 02018AE8 e43085e2
    str      lr, [r5, #0xc0]          @ 02018AEC c0e085e5
    ldr      r1, [pc, #0x2c]          @ 02018AF0 2c109fe5 | func pointer
    mov      r0, r5                   @ 02018AF4 0500a0e1
    mov      r2, r5                   @ 02018AF8 0520a0e1
    add      r3, r3, ip               @ 02018AFC 0c3083e0
    stm      sp, {ip, lr}             @ 02018B00 00508de8
    bl       sub_020053CC             @ 02018B04 30b2ffeb
    mov      r0, r5                   @ 02018B08 0500a0e1
    bl       sub_02005764             @ 02018B0C 14b3ffeb
loc_02018B10:
    mov      r0, r4                   @ 02018B10 0400a0e1
    bl       os_restore_irq           @ 02018B14 fbb9ffeb
    add      sp, sp, #8               @ 02018B18 08d08de2
    pop      {r4, r5, r6, pc}         @ 02018B1C 7080bde8
    .word    0x0215FA24          @ 02018B20
    .word    0x02018998          @ 02018B24 | func pointer -> sub_02018998

@ ======================================================================
@ sub_02018B28  [arm]  addr=0x02018B28 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02018B28:
    .arm
    ldr      r0, [pc, #0x10]          @ 02018B28 10009fe5
    ldr      r0, [r0]                 @ 02018B2C 000090e5
    cmp      r0, #0                   @ 02018B30 000050e3
    movne    r0, #1                   @ 02018B34 0100a013
    moveq    r0, #0                   @ 02018B38 0000a003
    bx       lr                       @ 02018B3C 1eff2fe1
    .word    0x0215FA24          @ 02018B40

@ ======================================================================
@ sub_02018B44  [arm]  addr=0x02018B44 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02018B44:
    .arm
    ldr      ip, [pc, #8]             @ 02018B44 08c09fe5 | func pointer
    mov      r1, #0                   @ 02018B48 0010a0e3
    mov      r2, #0x20                @ 02018B4C 2020a0e3
    bx       ip                       @ 02018B50 1cff2fe1
    .word    0x02007F88          @ 02018B54 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_02018B58  [arm]  addr=0x02018B58 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018B58:
    .arm
    ldr      r0, [r0, #4]             @ 02018B58 040090e5
    lsl      r0, r0, #0x1f            @ 02018B5C 800fa0e1
    lsrs     r0, r0, #0x1f            @ 02018B60 a00fb0e1
    movne    r0, #1                   @ 02018B64 0100a013
    moveq    r0, #0                   @ 02018B68 0000a003
    bx       lr                       @ 02018B6C 1eff2fe1

@ ======================================================================
@ sub_02018B70  [arm]  addr=0x02018B70 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02018B28, sub_02018BF4, thunk_0200592C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02018B70:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02018B70 f0412de9
    ldr      r4, [pc, #0x154]         @ 02018B74 54419fe5
    mov      r8, r0                   @ 02018B78 0080a0e1
    ldr      r4, [r4]                 @ 02018B7C 004094e5
    mov      r7, r1                   @ 02018B80 0170a0e1
    mov      r5, r2                   @ 02018B84 0250a0e1
    mov      r6, r3                   @ 02018B88 0360a0e1
    bl       sub_02018B28             @ 02018B8C e5ffffeb
    cmp      r0, #0                   @ 02018B90 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 02018B94 f081bd08
    ldr      r0, [r8, #4]             @ 02018B98 040098e5
    lsl      r0, r0, #0x1f            @ 02018B9C 800fa0e1
    lsrs     r0, r0, #0x1f            @ 02018BA0 a00fb0e1
    popne    {r4, r5, r6, r7, r8, pc} @ 02018BA4 f081bd18
    cmp      r6, #0x1f                @ 02018BA8 1f0056e3
    bls      sub_02018BF4             @ 02018BAC 1000009a
    mov      r0, r4                   @ 02018BB0 0400a0e1
    bl       thunk_0200592C           @ 02018BB4 5cb3ffeb
    cmp      r6, #0x20                @ 02018BB8 200056e3
    bne      loc_02018BD0             @ 02018BBC 0300001a
    sub      r6, r0, #1               @ 02018BC0 016040e2
    cmp      r0, #0                   @ 02018BC4 000050e3
    moveq    r6, #0                   @ 02018BC8 0060a003
    b        sub_02018BF4             @ 02018BCC 080000ea
loc_02018BD0:
    cmp      r6, #0x21                @ 02018BD0 210056e3
    bne      loc_02018BE8             @ 02018BD4 0300001a
    add      r6, r0, #1               @ 02018BD8 016080e2
    cmp      r0, #0x1f                @ 02018BDC 1f0050e3
    movhs    r6, #0x1f                @ 02018BE0 1f60a023
    b        sub_02018BF4             @ 02018BE4 020000ea
loc_02018BE8:
    cmp      r6, #0x22                @ 02018BE8 220056e3
    moveq    r6, r0                   @ 02018BEC 0060a001
    movne    r6, #0x1f                @ 02018BF0 1f60a013

@ ======================================================================
@ sub_02018BF4  [arm]  addr=0x02018BF4 size=0xE0  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02005764, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018BF4:
    .arm
    bl       os_disable_irq           @ 02018BF4 beb9ffeb
    ldr      r1, [r8, #4]             @ 02018BF8 041098e5
    str      r5, [r8, #0xc]           @ 02018BFC 0c5088e5
    bic      r1, r1, #1               @ 02018C00 0110c1e3
    orr      r1, r1, #1               @ 02018C04 011081e3
    and      r1, r1, #1               @ 02018C08 011001e2
    orr      r1, r1, r6, lsl #1       @ 02018C0C 861081e1
    mov      r5, r0                   @ 02018C10 0050a0e1
    str      r7, [r8, #8]             @ 02018C14 087088e5
    str      r1, [r8, #4]             @ 02018C18 041088e5
    ldr      r1, [r4, #0xc0]          @ 02018C1C c01094e5
    add      r0, r4, #0xc4            @ 02018C20 c40084e2
    cmp      r1, #0                   @ 02018C24 000051e3
    bne      loc_02018C4C             @ 02018C28 0700001a
    cmp      r8, r0                   @ 02018C2C 000058e1
    ldreq    r0, [pc, #0x98]          @ 02018C30 98009f05
    moveq    r1, #0                   @ 02018C34 0010a003
    streq    r1, [r0]                 @ 02018C38 00108005
    mov      r0, r4                   @ 02018C3C 0400a0e1
    str      r8, [r4, #0xc0]          @ 02018C40 c08084e5
    bl       sub_02005764             @ 02018C44 c6b2ffeb
    b        loc_02018CC4             @ 02018C48 1d0000ea
loc_02018C4C:
    cmp      r8, r0                   @ 02018C4C 000058e1
    ldr      r1, [r4, #0xc0]          @ 02018C50 c01094e5
    bne      loc_02018C88             @ 02018C54 0b00001a
    ldr      r0, [r1]                 @ 02018C58 000091e5
    cmp      r0, #0                   @ 02018C5C 000050e3
    beq      loc_02018C74             @ 02018C60 0300000a
loc_02018C64:
    mov      r1, r0                   @ 02018C64 0010a0e1
    ldr      r0, [r0]                 @ 02018C68 000090e5
    cmp      r0, #0                   @ 02018C6C 000050e3
    bne      loc_02018C64             @ 02018C70 fbffff1a
loc_02018C74:
    ldr      r0, [pc, #0x54]          @ 02018C74 54009fe5
    str      r8, [r1]                 @ 02018C78 008081e5
    mov      r1, #0                   @ 02018C7C 0010a0e3
    str      r1, [r0]                 @ 02018C80 001080e5
    b        loc_02018CC4             @ 02018C84 0e0000ea
loc_02018C88:
    ldr      r0, [r1, #4]             @ 02018C88 040091e5
    cmp      r6, r0, lsr #1           @ 02018C8C a00056e1
    bhs      loc_02018CA4             @ 02018C90 0300002a
    str      r8, [r4, #0xc0]          @ 02018C94 c08084e5
    str      r1, [r8]                 @ 02018C98 001088e5
    b        loc_02018CC4             @ 02018C9C 080000ea
loc_02018CA0:
    mov      r1, r2                   @ 02018CA0 0210a0e1
loc_02018CA4:
    ldr      r2, [r1]                 @ 02018CA4 002091e5
    cmp      r2, #0                   @ 02018CA8 000052e3
    beq      loc_02018CBC             @ 02018CAC 0200000a
    ldr      r0, [r2, #4]             @ 02018CB0 040092e5
    cmp      r6, r0, lsr #1           @ 02018CB4 a00056e1
    bhs      loc_02018CA0             @ 02018CB8 f8ffff2a
loc_02018CBC:
    str      r2, [r8]                 @ 02018CBC 002088e5
    str      r8, [r1]                 @ 02018CC0 008081e5
loc_02018CC4:
    mov      r0, r5                   @ 02018CC4 0500a0e1
    bl       os_restore_irq           @ 02018CC8 8eb9ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02018CCC f081bde8
    .word    0x0215FA24          @ 02018CD0

@ ======================================================================
@ sub_02018CD4  [arm]  addr=0x02018CD4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02018B28, sub_02018B70, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018CD4:
    .arm
    push     {r3, r4, r5, lr}         @ 02018CD4 38402de9
    mov      r5, r0                   @ 02018CD8 0050a0e1
    bl       os_disable_irq           @ 02018CDC 84b9ffeb
    mov      r4, r0                   @ 02018CE0 0040a0e1
    bl       sub_02018B28             @ 02018CE4 8fffffeb
    cmp      r0, #0                   @ 02018CE8 000050e3
    beq      loc_02018D0C             @ 02018CEC 0600000a
    ldr      r0, [pc, #0x20]          @ 02018CF0 20009fe5
    mov      r1, #0                   @ 02018CF4 0010a0e3
    ldr      r0, [r0]                 @ 02018CF8 000090e5
    mov      r2, r5                   @ 02018CFC 0520a0e1
    mov      r3, r1                   @ 02018D00 0130a0e1
    add      r0, r0, #0xc4            @ 02018D04 c40080e2
    bl       sub_02018B70             @ 02018D08 98ffffeb
loc_02018D0C:
    mov      r0, r4                   @ 02018D0C 0400a0e1
    bl       os_restore_irq           @ 02018D10 7cb9ffeb
    pop      {r3, r4, r5, pc}         @ 02018D14 3880bde8
    .word    0x0215FA24          @ 02018D18

@ ======================================================================
@ sub_02018D1C  [arm]  addr=0x02018D1C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023F68
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018D1C:
    .arm
    push     {r3, r4, r5, lr}         @ 02018D1C 38402de9
    ldr      r4, [pc, #0x1c]          @ 02018D20 1c409fe5
    sub      r1, r0, #2               @ 02018D24 021040e2
    mov      r5, #0x1e                @ 02018D28 1e50a0e3
    mov      r0, r5                   @ 02018D2C 0500a0e1
    str      r1, [r4, #8]             @ 02018D30 081084e5
    bl       sub_02023F68             @ 02018D34 8b2c00eb
    str      r0, [r4, #0xc]           @ 02018D38 0c0084e5
    str      r5, [r4, #0x10]          @ 02018D3C 105084e5
    pop      {r3, r4, r5, pc}         @ 02018D40 3880bde8
    .word    0x0215FA28          @ 02018D44

@ ======================================================================
@ sub_02018D48  [arm]  addr=0x02018D48 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018D48:
    .arm
    ldr      r3, [pc, #0x10]          @ 02018D48 10309fe5
    ldr      ip, [pc, #0x10]          @ 02018D4C 10c09fe5 | func pointer
    mov      r1, #0                   @ 02018D50 0010a0e3
    mov      r2, #0x21c               @ 02018D54 872fa0e3
    str      r0, [r3, #4]             @ 02018D58 040083e5
    bx       ip                       @ 02018D5C 1cff2fe1
    .word    0x0215FA28          @ 02018D60
    .word    0x02007F88          @ 02018D64 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_02018D68  [arm]  addr=0x02018D68 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02018D68:
    .arm
    push     {r4, r5, r6, lr}         @ 02018D68 70402de9
    ldr      r4, [pc, #0x30]          @ 02018D6C 30409fe5
    ldr      r2, [r4, #4]             @ 02018D70 042094e5
    cmp      r2, #0                   @ 02018D74 000052e3
    popeq    {r4, r5, r6, pc}         @ 02018D78 7080bd08
    sub      r6, r0, #1               @ 02018D7C 016040e2
    mov      r5, #0                   @ 02018D80 0050a0e3
    mov      r1, r5                   @ 02018D84 0510a0e1
    add      r0, r2, r6, lsl #5       @ 02018D88 860282e0
    mov      r2, #0x1e                @ 02018D8C 1e20a0e3
    bl       mi_cpu_fill8             @ 02018D90 7cbcffeb
    ldr      r0, [r4, #4]             @ 02018D94 040094e5
    add      r0, r0, r6, lsl #2       @ 02018D98 060180e0
    str      r5, [r0, #0x1e0]         @ 02018D9C e05180e5
    pop      {r4, r5, r6, pc}         @ 02018DA0 7080bde8
    .word    0x0215FA28          @ 02018DA4

@ ======================================================================
@ sub_02018DA8  [arm]  addr=0x02018DA8 size=0x78  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02018DA8:
    .arm
    ldrb     r2, [r0]                 @ 02018DA8 0020d0e5
    mov      ip, r1                   @ 02018DAC 01c0a0e1
    add      ip, ip, #1               @ 02018DB0 01c08ce2
    strb     r2, [r1]                 @ 02018DB4 0020c1e5
    cmp      r2, #6                   @ 02018DB8 060052e3
    addls    pc, pc, r2, lsl #2       @ 02018DBC 02f18f90
    b        loc_02018E10             @ 02018DC0 120000ea
    .word    0xEA000011          @ 02018DC4
    .word    0xEA000012          @ 02018DC8
    .word    0xEA000011          @ 02018DCC
    .word    0xEA000010          @ 02018DD0
    .word    0xEA000001          @ 02018DD4
    .word    0xEA00000E          @ 02018DD8
    .word    0xEA00000D          @ 02018DDC
    .word    0xE1D030B2          @ 02018DE0
    .word    0xE1D010B4          @ 02018DE4
    .word    0xE2032CFF          @ 02018DE8
    .word    0xE2010CFF          @ 02018DEC
    .word    0xE1A02442          @ 02018DF0
    .word    0xE1A00440          @ 02018DF4
    .word    0xE5CC3000          @ 02018DF8
    .word    0xE5CC2001          @ 02018DFC
    .word    0xE5CC1002          @ 02018E00
    .word    0xE5CC0003          @ 02018E04
    .word    0xE28CC004          @ 02018E08
    .word    0xEA000001          @ 02018E0C
loc_02018E10:
    mov      r0, #0                   @ 02018E10 0000a0e3
    bx       lr                       @ 02018E14 1eff2fe1
    .word    0xE1A0000C          @ 02018E18
    .word    0xE12FFF1E          @ 02018E1C

@ ======================================================================
@ sub_02018E20  [arm]  addr=0x02018E20 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02018FBC, mi_cpu_copy8, sub_02018F3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018E20:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02018E20 f8402de9
    mov      r6, r0                   @ 02018E24 0060a0e1
    ldrb     r0, [r6]                 @ 02018E28 0000d6e5
    mov      r5, r1                   @ 02018E2C 0150a0e1
    mov      r4, r2                   @ 02018E30 0240a0e1
    strb     r0, [r5]                 @ 02018E34 0000c5e5
    cmp      r0, #7                   @ 02018E38 070050e3
    beq      loc_02018E54             @ 02018E3C 0400000a
    cmp      r0, #8                   @ 02018E40 080050e3
    beq      loc_02018EB4             @ 02018E44 1a00000a
    cmp      r0, #9                   @ 02018E48 090050e3
    beq      loc_02018EE0             @ 02018E4C 2300000a
    b        loc_02018F28             @ 02018E50 340000ea
loc_02018E54:
    mov      r0, r4                   @ 02018E54 0400a0e1
    bl       sub_02018FBC             @ 02018E58 570000eb
    cmp      r0, #0                   @ 02018E5C 000050e3
    ldrne    r0, [pc, #0xd0]          @ 02018E60 d0009f15
    subne    r1, r4, #1               @ 02018E64 01104412
    ldrne    r0, [r0, #4]             @ 02018E68 04009015
    addne    r0, r0, r1, lsl #5       @ 02018E6C 81028010
    popne    {r3, r4, r5, r6, r7, pc} @ 02018E70 f880bd18
    ldrb     r2, [r6, #1]             @ 02018E74 0120d6e5
    ldr      r0, [pc, #0xb8]          @ 02018E78 b8009fe5
    strb     r2, [r5, #2]             @ 02018E7C 0220c5e5
    ldr      r1, [r0, #0xc]           @ 02018E80 0c1090e5
    cmp      r2, r1                   @ 02018E84 010052e1
    movgt    r0, #0                   @ 02018E88 0000a0c3
    popgt    {r3, r4, r5, r6, r7, pc} @ 02018E8C f880bdc8
    ldr      r2, [r0, #8]             @ 02018E90 082090e5
    add      r0, r6, #2               @ 02018E94 020086e2
    add      r1, r5, #3               @ 02018E98 031085e2
    bl       mi_cpu_copy8             @ 02018E9C 97bcffeb
    mov      r0, r5                   @ 02018EA0 0500a0e1
    mov      r1, r4                   @ 02018EA4 0410a0e1
    bl       sub_02018F3C             @ 02018EA8 230000eb
    mov      r4, r0                   @ 02018EAC 0040a0e1
    b        loc_02018F30             @ 02018EB0 1e0000ea
loc_02018EB4:
    ldrb     r0, [r6, #1]             @ 02018EB4 0100d6e5
    add      r4, r6, #3               @ 02018EB8 034086e2
    strh     r0, [r5, #2]             @ 02018EBC b200c5e1
    ldrb     r0, [r6, #2]             @ 02018EC0 0200d6e5
    ldrh     r1, [r5, #2]             @ 02018EC4 b210d5e1
    lsl      r0, r0, #8               @ 02018EC8 0004a0e1
    and      r0, r0, #0xff00          @ 02018ECC ff0c00e2
    lsl      r0, r0, #0x10            @ 02018ED0 0008a0e1
    orr      r0, r1, r0, lsr #16      @ 02018ED4 200881e1
    strh     r0, [r5, #2]             @ 02018ED8 b200c5e1
    b        loc_02018F30             @ 02018EDC 130000ea
loc_02018EE0:
    ldrb     r0, [r6, #1]             @ 02018EE0 0100d6e5
    add      r4, r6, #3               @ 02018EE4 034086e2
    ldr      r7, [pc, #0x48]          @ 02018EE8 48709fe5
    strh     r0, [r5, #2]             @ 02018EEC b200c5e1
    ldrb     r1, [r6, #2]             @ 02018EF0 0210d6e5
    ldrh     r2, [r5, #2]             @ 02018EF4 b220d5e1
    mov      r0, r4                   @ 02018EF8 0400a0e1
    lsl      r1, r1, #8               @ 02018EFC 0114a0e1
    and      r1, r1, #0xff00          @ 02018F00 ff1c01e2
    lsl      r1, r1, #0x10            @ 02018F04 0118a0e1
    orr      r1, r2, r1, lsr #16      @ 02018F08 211882e1
    strh     r1, [r5, #2]             @ 02018F0C b210c5e1
    ldr      r2, [r7, #8]             @ 02018F10 082097e5
    add      r1, r5, #4               @ 02018F14 041085e2
    bl       mi_cpu_copy8             @ 02018F18 78bcffeb
    ldr      r0, [r7, #8]             @ 02018F1C 080097e5
    add      r4, r4, r0               @ 02018F20 004084e0
    b        loc_02018F30             @ 02018F24 010000ea
loc_02018F28:
    mov      r0, #0                   @ 02018F28 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02018F2C f880bde8
loc_02018F30:
    mov      r0, r4                   @ 02018F30 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02018F34 f880bde8
    .word    0x0215FA28          @ 02018F38

@ ======================================================================
@ sub_02018F3C  [arm]  addr=0x02018F3C size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_copy8, sub_02018FBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02018F3C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02018F3C f8402de9
    ldr      r7, [pc, #0x70]          @ 02018F40 70709fe5
    mov      r6, r1                   @ 02018F44 0160a0e1
    ldr      r3, [r7, #4]             @ 02018F48 043097e5
    cmp      r3, #0                   @ 02018F4C 000053e3
    moveq    r0, #0                   @ 02018F50 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02018F54 f880bd08
    ldrb     r5, [r0, #2]             @ 02018F58 0250d0e5
    ldr      r1, [r7, #0xc]           @ 02018F5C 0c1097e5
    cmp      r5, r1                   @ 02018F60 010055e1
    movgt    r0, #0                   @ 02018F64 0000a0c3
    popgt    {r3, r4, r5, r6, r7, pc} @ 02018F68 f880bdc8
    sub      r4, r6, #1               @ 02018F6C 014046e2
    ldr      r2, [r7, #8]             @ 02018F70 082097e5
    add      r1, r3, r4, lsl #5       @ 02018F74 841283e0
    mla      r1, r5, r2, r1           @ 02018F78 951221e0
    add      r0, r0, #3               @ 02018F7C 030080e2
    bl       mi_cpu_copy8             @ 02018F80 5ebcffeb
    ldr      r0, [r7, #4]             @ 02018F84 040097e5
    mov      r1, #1                   @ 02018F88 0110a0e3
    add      r3, r0, #0x1e0           @ 02018F8C 1e3e80e2
    ldr      r2, [r3, r4, lsl #2]     @ 02018F90 042193e7
    mov      r0, r6                   @ 02018F94 0600a0e1
    orr      r1, r2, r1, lsl r5       @ 02018F98 111582e1
    str      r1, [r3, r4, lsl #2]     @ 02018F9C 041183e7
    bl       sub_02018FBC             @ 02018FA0 050000eb
    cmp      r0, #0                   @ 02018FA4 000050e3
    ldrne    r0, [r7, #4]             @ 02018FA8 04009715
    addne    r0, r0, r4, lsl #5       @ 02018FAC 84028010
    moveq    r0, #0                   @ 02018FB0 0000a003
    pop      {r3, r4, r5, r6, r7, pc} @ 02018FB4 f880bde8
    .word    0x0215FA28          @ 02018FB8

@ ======================================================================
@ sub_02018FBC  [arm]  addr=0x02018FBC size=0x48  category=unknown
@   - Contains a loop
@   - Calls: thunk_02019004
@   - Called from 2 known site(s)
@ ======================================================================
sub_02018FBC:
    .arm
    ldr      r1, [pc, #0x48]          @ 02018FBC 48109fe5
    mov      r2, #0                   @ 02018FC0 0020a0e3
    ldr      ip, [r1, #0xc]           @ 02018FC4 0cc091e5
    cmp      ip, #0                   @ 02018FC8 00005ce3
    ble      thunk_02019004           @ 02018FCC 0c0000da
    ldr      r1, [r1, #4]             @ 02018FD0 041091e5
    sub      r0, r0, #1               @ 02018FD4 010040e2
    add      r0, r1, r0, lsl #2       @ 02018FD8 000181e0
    ldr      r3, [r0, #0x1e0]         @ 02018FDC e03190e5
    mov      r1, #1                   @ 02018FE0 0110a0e3
loc_02018FE4:
    tst      r3, r1, lsl r2           @ 02018FE4 110213e1
    moveq    r0, #0                   @ 02018FE8 0000a003
    bxeq     lr                       @ 02018FEC 1eff2f01
    add      r0, r2, #1               @ 02018FF0 010082e2
    lsl      r0, r0, #0x10            @ 02018FF4 0008a0e1
    cmp      ip, r0, lsr #16          @ 02018FF8 20085ce1
    lsr      r2, r0, #0x10            @ 02018FFC 2028a0e1
    bgt      loc_02018FE4             @ 02019000 f7ffffca

@ ======================================================================
@ thunk_02019004  [arm]  addr=0x02019004 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02019004:
    .arm
    mov      r0, #1                   @ 02019004 0100a0e3
    bx       lr                       @ 02019008 1eff2fe1
    .word    0x0215FA28          @ 0201900C

@ ======================================================================
@ sub_02019010  [arm]  addr=0x02019010 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02019010:
    .arm
    ldr      r1, [pc, #0x14]          @ 02019010 14109fe5
    ldr      r0, [pc, #0x14]          @ 02019014 14009fe5
    ldrh     r1, [r1]                 @ 02019018 b010d1e1
    cmp      r1, r0                   @ 0201901C 000051e1
    movne    r0, #1                   @ 02019020 0100a013
    moveq    r0, #0                   @ 02019024 0000a003
    bx       lr                       @ 02019028 1eff2fe1
    .word    0x02FFFC30          @ 0201902C
    .word    0x0000FFFF          @ 02019030

@ ======================================================================
@ gfx_mem_02019034  [arm]  addr=0x02019034 size=0x38  category=gfx_mem
@   - Accesses hardware: Palette RAM
@   - Calls: bios_cpuset_02000220, sub_02004EC4
@   - Called from 1 known site(s)
@ ======================================================================
gfx_mem_02019034:
    .arm
    push     {r3, lr}                 @ 02019034 08402de9
    ldr      r1, [pc, #0x20]          @ 02019038 20109fe5
    mov      r3, #0                   @ 0201903C 0030a0e3
    ldr      r2, [pc, #0x1c]          @ 02019040 1c209fe5 | HW: Palette RAM
    add      r0, sp, #0               @ 02019044 00008de2
    str      r3, [sp]                 @ 02019048 00308de5
    blx      bios_cpuset_02000220     @ 0201904C 739cfffa
    bl       sub_02004EC4             @ 02019050 9bafffeb
    ldr      r1, [pc, #0xc]           @ 02019054 0c109fe5
    strh     r0, [r1, #6]             @ 02019058 b600c1e1
    pop      {r3, pc}                 @ 0201905C 0880bde8
    .word    0x0215FA40          @ 02019060
    .word    0x05000001          @ 02019064 | HW: Palette RAM
    .word    0x0215FA3C          @ 02019068

@ ======================================================================
@ sub_0201906C  [arm]  addr=0x0201906C size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019010, sub_020191EC, memctrl_02019170, memctrl_020191B8, sub_02019248
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201906C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201906C 38402de9
    sub      sp, sp, #0x10            @ 02019070 10d04de2
    mov      r4, #1                   @ 02019074 0140a0e3
    bl       sub_02019010             @ 02019078 e4ffffeb
    cmp      r0, #0                   @ 0201907C 000050e3
    addeq    sp, sp, #0x10            @ 02019080 10d08d02
    moveq    r0, #0                   @ 02019084 0000a003
    popeq    {r3, r4, r5, pc}         @ 02019088 3880bd08
    ldr      r5, [pc, #0xd0]          @ 0201908C d0509fe5
    ldrb     r0, [r5, #5]             @ 02019090 0500d5e5
    lsl      r0, r0, #0x1e            @ 02019094 000fa0e1
    lsr      r0, r0, #0x1f            @ 02019098 a00fa0e1
    cmp      r0, #1                   @ 0201909C 010050e3
    addeq    sp, sp, #0x10            @ 020190A0 10d08d02
    moveq    r0, #0                   @ 020190A4 0000a003
    popeq    {r3, r4, r5, pc}         @ 020190A8 3880bd08
    ldr      r0, [pc, #0xb4]          @ 020190AC b4009fe5
    add      r1, sp, #8               @ 020190B0 08108de2
    ldrh     r0, [r0, #6]             @ 020190B4 b600d0e1
    bl       sub_020191EC             @ 020190B8 4b0000eb
    add      r0, sp, #0               @ 020190BC 00008de2
    bl       memctrl_02019170         @ 020190C0 2a0000eb
    mov      r0, #0x8000000           @ 020190C4 0203a0e3
    ldrb     r2, [r0, #0xb2]          @ 020190C8 b220d0e5
    cmp      r2, #0x96                @ 020190CC 960052e3
    bne      loc_020190E4             @ 020190D0 0300001a
    ldrh     r1, [r5]                 @ 020190D4 b010d5e1
    ldrh     r0, [r0, #0xbe]          @ 020190D8 be0bd0e1
    cmp      r1, r0                   @ 020190DC 000051e1
    bne      loc_0201912C             @ 020190E0 1100001a
loc_020190E4:
    cmp      r2, #0x96                @ 020190E4 960052e3
    beq      loc_02019104             @ 020190E8 0500000a
    ldr      r1, [pc, #0x70]          @ 020190EC 70109fe5
    ldr      r0, [pc, #0x74]          @ 020190F0 74009fe5
    ldrh     r1, [r1]                 @ 020190F4 b010d1e1
    ldrh     r0, [r0]                 @ 020190F8 b000d0e1
    cmp      r1, r0                   @ 020190FC 000051e1
    bne      loc_0201912C             @ 02019100 0900001a
loc_02019104:
    ldr      r2, [pc, #0x58]          @ 02019104 58209fe5
    mov      r0, #0x8000000           @ 02019108 0203a0e3
    ldr      r1, [r2, #8]             @ 0201910C 081092e5
    ldr      r0, [r0, #0xac]          @ 02019110 ac0090e5
    cmp      r1, r0                   @ 02019114 000051e1
    beq      loc_02019140             @ 02019118 0800000a
    ldrb     r0, [r2, #5]             @ 0201911C 0500d2e5
    lsl      r0, r0, #0x1f            @ 02019120 800fa0e1
    lsrs     r0, r0, #0x1f            @ 02019124 a00fb0e1
    beq      loc_02019140             @ 02019128 0400000a
loc_0201912C:
    ldr      r1, [pc, #0x30]          @ 0201912C 30109fe5
    mov      r4, #0                   @ 02019130 0040a0e3
    ldrb     r0, [r1, #5]             @ 02019134 0500d1e5
    orr      r0, r0, #2               @ 02019138 020080e3
    strb     r0, [r1, #5]             @ 0201913C 0500c1e5
loc_02019140:
    add      r0, sp, #0               @ 02019140 00008de2
    bl       memctrl_020191B8         @ 02019144 1b0000eb
    ldr      r0, [pc, #0x18]          @ 02019148 18009fe5
    add      r1, sp, #8               @ 0201914C 08108de2
    ldrh     r0, [r0, #6]             @ 02019150 b600d0e1
    bl       sub_02019248             @ 02019154 3b0000eb
    mov      r0, r4                   @ 02019158 0400a0e1
    add      sp, sp, #0x10            @ 0201915C 10d08de2
    pop      {r3, r4, r5, pc}         @ 02019160 3880bde8
    .word    0x02FFFC30          @ 02019164
    .word    0x0215FA3C          @ 02019168
    .word    0x0801FFFE          @ 0201916C

@ ======================================================================
@ memctrl_02019170  [arm]  addr=0x02019170 size=0x48  category=memctrl
@   - Accesses hardware: EXMEMCNT
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
memctrl_02019170:
    .arm
    ldr      r2, [pc, #0x3c]          @ 02019170 3c209fe5 | HW: EXMEMCNT
    ldrh     r1, [r2]                 @ 02019174 b010d2e1 | HW: EXMEMCNT
    and      r1, r1, #0xc             @ 02019178 0c1001e2
    asr      r1, r1, #2               @ 0201917C 4111a0e1
    str      r1, [r0]                 @ 02019180 001080e5
    ldrh     r1, [r2]                 @ 02019184 b010d2e1 | HW: EXMEMCNT
    and      r1, r1, #0x10            @ 02019188 101001e2
    asr      r1, r1, #4               @ 0201918C 4112a0e1
    str      r1, [r0, #4]             @ 02019190 041080e5
    ldrh     r0, [r2]                 @ 02019194 b000d2e1 | HW: EXMEMCNT
    bic      r0, r0, #0xc             @ 02019198 0c00c0e3
    orr      r0, r0, #0xc             @ 0201919C 0c0080e3
    strh     r0, [r2]                 @ 020191A0 b000c2e1 | HW: EXMEMCNT
    ldrh     r0, [r2]                 @ 020191A4 b000d2e1 | HW: EXMEMCNT
    bic      r0, r0, #0x10            @ 020191A8 1000c0e3
    strh     r0, [r2]                 @ 020191AC b000c2e1 | HW: EXMEMCNT
    bx       lr                       @ 020191B0 1eff2fe1
    .word    0x04000204          @ 020191B4 | HW: EXMEMCNT

@ ======================================================================
@ memctrl_020191B8  [arm]  addr=0x020191B8 size=0x34  category=memctrl
@   - Accesses hardware: EXMEMCNT
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
memctrl_020191B8:
    .arm
    ldr      r3, [pc, #0x28]          @ 020191B8 28309fe5 | HW: EXMEMCNT
    ldr      r2, [r0]                 @ 020191BC 002090e5
    ldrh     r1, [r3]                 @ 020191C0 b010d3e1 | HW: EXMEMCNT
    bic      r1, r1, #0xc             @ 020191C4 0c10c1e3
    orr      r1, r1, r2, lsl #2       @ 020191C8 021181e1
    strh     r1, [r3]                 @ 020191CC b010c3e1 | HW: EXMEMCNT
    ldrh     r1, [r3]                 @ 020191D0 b010d3e1 | HW: EXMEMCNT
    ldr      r2, [r0, #4]             @ 020191D4 042090e5
    bic      r0, r1, #0x10            @ 020191D8 1000c1e3
    orr      r0, r0, r2, lsl #4       @ 020191DC 020280e1
    strh     r0, [r3]                 @ 020191E0 b000c3e1 | HW: EXMEMCNT
    bx       lr                       @ 020191E4 1eff2fe1
    .word    0x04000204          @ 020191E8 | HW: EXMEMCNT

@ ======================================================================
@ sub_020191EC  [arm]  addr=0x020191EC size=0x5C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, thunk_02004EBC, sub_02004E04, os_restore_irq, bios_waitbyloop_0200068A
@   - Called from 2 known site(s)
@ ======================================================================
sub_020191EC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020191EC f8402de9
    ldr      r5, [pc, #0x4c]          @ 020191F0 4c509fe5
    mov      r7, r0                   @ 020191F4 0070a0e1
    mov      r6, r1                   @ 020191F8 0160a0e1
    mov      r4, #1                   @ 020191FC 0140a0e3
loc_02019200:
    bl       os_disable_irq           @ 02019200 3bb8ffeb
    str      r0, [r6, #4]             @ 02019204 040086e5
    mov      r0, r5                   @ 02019208 0500a0e1
    bl       thunk_02004EBC           @ 0201920C 2aafffeb
    ands     r0, r0, #0x40            @ 02019210 400010e2
    str      r0, [r6]                 @ 02019214 000086e5
    popne    {r3, r4, r5, r6, r7, pc} @ 02019218 f880bd18
    mov      r0, r7                   @ 0201921C 0700a0e1
    bl       sub_02004E04             @ 02019220 f7aeffeb
    cmp      r0, #0                   @ 02019224 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02019228 f880bd08
    ldr      r0, [r6, #4]             @ 0201922C 040096e5
    bl       os_restore_irq           @ 02019230 34b8ffeb
    mov      r0, r4                   @ 02019234 0400a0e1
    blx      bios_waitbyloop_0200068A @ 02019238 129dfffb
    b        loc_02019200             @ 0201923C efffffea
    .word    0xE8BD80F8          @ 02019240
    .word    0x02FFFFE8          @ 02019244

@ ======================================================================
@ sub_02019248  [arm]  addr=0x02019248 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02004DF8, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_02019248:
    .arm
    push     {r4, lr}                 @ 02019248 10402de9
    mov      r4, r1                   @ 0201924C 0140a0e1
    ldr      r1, [r4]                 @ 02019250 001094e5
    cmp      r1, #0                   @ 02019254 000051e3
    bne      loc_02019260             @ 02019258 0000001a
    bl       thunk_02004DF8           @ 0201925C e5aeffeb
loc_02019260:
    ldr      r0, [r4, #4]             @ 02019260 040094e5
    bl       os_restore_irq           @ 02019264 27b8ffeb
    pop      {r4, pc}                 @ 02019268 1080bde8

@ ======================================================================
@ sub_0201926C  [arm]  addr=0x0201926C size=0x50  category=unknown
@   - Contains a loop
@   - Calls: ipc_02009E58, bios_waitbyloop_0200068A
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201926C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0201926C f8402de9
    mov      r7, r0                   @ 02019270 0070a0e1
    mov      r1, r7                   @ 02019274 0710a0e1
    mov      r0, #0xd                 @ 02019278 0d00a0e3
    mov      r2, #0                   @ 0201927C 0020a0e3
    bl       ipc_02009E58             @ 02019280 f4c2ffeb
    cmp      r0, #0                   @ 02019284 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02019288 f880bd08
    mov      r6, #1                   @ 0201928C 0160a0e3
    mov      r5, #0xd                 @ 02019290 0d50a0e3
    mov      r4, #0                   @ 02019294 0040a0e3
loc_02019298:
    mov      r0, r6                   @ 02019298 0600a0e1
    blx      bios_waitbyloop_0200068A @ 0201929C f99cfffb
    mov      r0, r5                   @ 020192A0 0500a0e1
    mov      r1, r7                   @ 020192A4 0710a0e1
    mov      r2, r4                   @ 020192A8 0420a0e1
    bl       ipc_02009E58             @ 020192AC e9c2ffeb
    cmp      r0, #0                   @ 020192B0 000050e3
    bne      loc_02019298             @ 020192B4 f7ffff1a
    pop      {r3, r4, r5, r6, r7, pc} @ 020192B8 f880bde8

@ ======================================================================
@ sub_020192BC  [arm]  addr=0x020192BC size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02019010, cache_mpu_0200665C, sub_020060E8, thunk_02006178, cache_mpu_0200662C, cache_mpu_0200664C, cache_mpu_02006680 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020192BC:
    .arm
    push     {r3, r4, r5, lr}         @ 020192BC 38402de9
    mov      r4, r0                   @ 020192C0 0040a0e1
    bl       os_disable_irq           @ 020192C4 0ab8ffeb
    ldr      r1, [pc, #0x78]          @ 020192C8 78109fe5
    mov      r5, r0                   @ 020192CC 0050a0e1
    str      r4, [r1]                 @ 020192D0 004081e5
    bl       sub_02019010             @ 020192D4 4dffffeb
    cmp      r0, #0                   @ 020192D8 000050e3
    beq      loc_0201933C             @ 020192DC 1600000a
    mov      r1, #0x1000              @ 020192E0 011aa0e3
    cmp      r4, #0                   @ 020192E4 000054e3
    moveq    r1, #0x5000              @ 020192E8 051aa003
    mov      r0, #0xf000              @ 020192EC 0f0aa0e3
    bl       cache_mpu_0200665C       @ 020192F0 d9b4ffeb
    cmp      r4, #0                   @ 020192F4 000054e3
    mov      r4, #8                   @ 020192F8 0840a0e3
    beq      loc_02019324             @ 020192FC 0800000a
    bl       sub_020060E8             @ 02019300 78b3ffeb
    bl       thunk_02006178           @ 02019304 9bb3ffeb
    mov      r0, r4                   @ 02019308 0400a0e1
    bl       cache_mpu_0200662C       @ 0201930C c6b4ffeb
    mov      r0, r4                   @ 02019310 0400a0e1
    bl       cache_mpu_0200664C       @ 02019314 ccb4ffeb
    mov      r0, r4                   @ 02019318 0400a0e1
    bl       cache_mpu_02006680       @ 0201931C d7b4ffeb
    b        loc_0201933C             @ 02019320 050000ea
loc_02019324:
    mov      r0, r4                   @ 02019324 0400a0e1
    bl       cache_mpu_0200661C       @ 02019328 bbb4ffeb
    mov      r0, r4                   @ 0201932C 0400a0e1
    bl       cache_mpu_0200663C       @ 02019330 c1b4ffeb
    mov      r0, r4                   @ 02019334 0400a0e1
    bl       cache_mpu_02006670       @ 02019338 ccb4ffeb
loc_0201933C:
    mov      r0, r5                   @ 0201933C 0500a0e1
    bl       os_restore_irq           @ 02019340 f0b7ffeb
    pop      {r3, r4, r5, pc}         @ 02019344 3880bde8
    .word    0x0215FA3C          @ 02019348

@ ======================================================================
@ sub_0201934C  [arm]  addr=0x0201934C size=0xB0  category=unknown
@   - Contains a loop
@   - Calls: gfx_mem_02019034, thunk_02009CE0, sub_02009E34, sub_02009DE8, power_020193FC, sub_0201968C, sub_020192BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201934C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201934C 38402de9
    ldr      r4, [pc, #0x90]          @ 02019350 90409fe5
    ldr      r0, [r4, #8]             @ 02019354 080094e5
    cmp      r0, #0                   @ 02019358 000050e3
    popne    {r3, r4, r5, pc}         @ 0201935C 3880bd18
    mov      r0, #1                   @ 02019360 0100a0e3
    str      r0, [r4, #8]             @ 02019364 080084e5
    bl       gfx_mem_02019034         @ 02019368 31ffffeb
    mov      r0, #0                   @ 0201936C 0000a0e3
    str      r0, [r4, #0xc]           @ 02019370 0c0084e5
    bl       thunk_02009CE0           @ 02019374 59c2ffeb
    mov      r5, #0xd                 @ 02019378 0d50a0e3
    mov      r4, #1                   @ 0201937C 0140a0e3
loc_02019380:
    mov      r0, r5                   @ 02019380 0500a0e1
    mov      r1, r4                   @ 02019384 0410a0e1
    bl       sub_02009E34             @ 02019388 a9c2ffeb
    cmp      r0, #0                   @ 0201938C 000050e3
    beq      loc_02019380             @ 02019390 faffff0a
    ldr      r1, [pc, #0x50]          @ 02019394 50109fe5 | func pointer
    mov      r0, r5                   @ 02019398 0500a0e1
    bl       sub_02009DE8             @ 0201939C 91c2ffeb
    bl       power_020193FC           @ 020193A0 150000eb
    mov      r4, #0                   @ 020193A4 0040a0e3
    mov      r0, r5                   @ 020193A8 0500a0e1
    mov      r1, r4                   @ 020193AC 0410a0e1
    bl       sub_02009DE8             @ 020193B0 8cc2ffeb
    ldr      r1, [pc, #0x34]          @ 020193B4 34109fe5 | func pointer
    mov      r0, r5                   @ 020193B8 0500a0e1
    bl       sub_02009DE8             @ 020193BC 89c2ffeb
    ldr      r1, [pc, #0x20]          @ 020193C0 20109fe5
    ldr      r0, [pc, #0x28]          @ 020193C4 28009fe5
    str      r4, [r1, #0x18]          @ 020193C8 184081e5
    bl       sub_0201968C             @ 020193CC ae0000eb
    ldr      r1, [pc, #0x20]          @ 020193D0 20109fe5 | ptr 0x02019678
    mov      r0, #0x11                @ 020193D4 1100a0e3
    bl       sub_02009DE8             @ 020193D8 82c2ffeb
    mov      r0, r4                   @ 020193DC 0400a0e1
    bl       sub_020192BC             @ 020193E0 b5ffffeb
    pop      {r3, r4, r5, pc}         @ 020193E4 3880bde8
    .word    0x0215FA44          @ 020193E8
    .word    0x020195E0          @ 020193EC | func pointer -> cache_mpu_020195E0
    .word    0x02019608          @ 020193F0 | func pointer -> cache_mpu_02019608
    .word    0x0215FB20          @ 020193F4
    .word    0x02019678          @ 020193F8

@ ======================================================================
@ power_020193FC  [arm]  addr=0x020193FC size=0x108  category=power
@   - Accesses hardware: POSTFLG/POWCNT
@   - Calls: irq_02004A54, sub_020191EC, memctrl_02019170, cache_mpu_0200611C, cache_mpu_020079A4, memctrl_020191B8, sub_02019248
@   - Called from 1 known site(s)
@ ======================================================================
power_020193FC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020193FC f04f2de9
    sub      sp, sp, #0x14            @ 02019400 14d04de2
    ldr      r0, [pc, #0x1ac]         @ 02019404 ac019fe5
    ldr      r1, [r0]                 @ 02019408 001090e5
    cmp      r1, #0                   @ 0201940C 000051e3
    addne    sp, sp, #0x14            @ 02019410 14d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02019414 f08fbd18
    ldr      r5, [pc, #0x19c]         @ 02019418 9c519fe5 | HW: POSTFLG/POWCNT
    mov      r7, #1                   @ 0201941C 0170a0e3
    ldrh     r1, [r5]                 @ 02019420 b010d5e1 | HW: POSTFLG/POWCNT
    str      r7, [r0]                 @ 02019424 007080e5
    tst      r1, #1                   @ 02019428 010011e3
    addeq    sp, sp, #0x14            @ 0201942C 14d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02019430 f08fbd08
    mov      r0, #0x40000             @ 02019434 0107a0e3
    bl       irq_02004A54             @ 02019438 85adffeb
    sub      r1, r5, #0xf8            @ 0201943C f81045e2
    ldrh     sb, [r1]                 @ 02019440 b090d1e1
    ldr      r4, [pc, #0x174]         @ 02019444 74419fe5
    mov      r8, r0                   @ 02019448 0080a0e1
    strh     r7, [r1]                 @ 0201944C b070c1e1
    add      fp, sp, #0xc             @ 02019450 0cb08de2
    ldrh     r0, [r4, #2]             @ 02019454 b200d4e1
    mov      r1, fp                   @ 02019458 0b10a0e1
    bl       sub_020191EC             @ 0201945C 62ffffeb
    sub      r6, r5, #0xfc            @ 02019460 fc6045e2
    ldrh     r0, [r6]                 @ 02019464 b000d6e1
    and      r0, r0, #0x8000          @ 02019468 020900e2
    asr      sl, r0, #0xf             @ 0201946C c0a7a0e1
    add      r0, sp, #4               @ 02019470 04008de2
    bl       memctrl_02019170         @ 02019474 3dffffeb
    ldrh     r0, [r6]                 @ 02019478 b000d6e1
    ldr      r5, [pc, #0x140]         @ 0201947C 40519fe5
    mov      r1, #0x40                @ 02019480 4010a0e3
    bic      r0, r0, #0x8000          @ 02019484 0209c0e3
    strh     r0, [r6]                 @ 02019488 b000c6e1
    add      r0, r5, #0x80            @ 0201948C 800085e2
    bl       cache_mpu_0200611C       @ 02019490 21b3ffeb
    ldr      r1, [pc, #0x12c]         @ 02019494 2c119fe5
    add      r2, r5, #0x80            @ 02019498 802085e2
    mov      r3, #0x40                @ 0201949C 4030a0e3
    str      r7, [sp]                 @ 020194A0 00708de5
    mov      r0, r7                   @ 020194A4 0700a0e1
    bl       cache_mpu_020079A4       @ 020194A8 3db9ffeb
    ldrh     r1, [r6]                 @ 020194AC b010d6e1
    add      r0, sp, #4               @ 020194B0 04008de2
    bic      r1, r1, #0x8000          @ 020194B4 0219c1e3
    orr      r1, r1, sl, lsl #15      @ 020194B8 8a1781e1
    strh     r1, [r6]                 @ 020194BC b010c6e1
    bl       memctrl_020191B8         @ 020194C0 3cffffeb
    ldrh     r0, [r4, #2]             @ 020194C4 b200d4e1
    mov      r1, fp                   @ 020194C8 0b10a0e1
    bl       sub_02019248             @ 020194CC 5dffffeb
    ldr      r1, [pc, #0xf4]          @ 020194D0 f4109fe5
    ldrb     r0, [r1]                 @ 020194D4 0000d1e5
    cmp      r0, #0                   @ 020194D8 000050e3
    bne      loc_020194EC             @ 020194DC 0200001a
    ldrb     r0, [r1, #-1]            @ 020194E0 010051e5
    cmp      r0, #0                   @ 020194E4 000050e3
    bne      loc_02019550             @ 020194E8 1800001a
loc_020194EC:
    ldr      r3, [pc, #0xd0]          @ 020194EC d0309fe5
    ldr      r4, [pc, #0xd8]          @ 020194F0 d8409fe5
    ldrh     r0, [r3, #0xbe]          @ 020194F4 be0bd3e1
    mov      r2, #0                   @ 020194F8 0020a0e3
    strh     r0, [r4]                 @ 020194FC b000c4e1
    b        loc_02019518             @ 02019500 040000ea

@ ======================================================================
@ irq_02019504  [arm]  addr=0x02019504 size=0xDC  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Contains a loop
@   - Calls: irq_02019504, sub_0201906C, sub_02007ED8, sub_020060E8, sub_0201926C, bios_waitbyloop_0200068A, irq_02004A54
@   - Called from 1 known site(s)
@ ======================================================================
irq_02019504:
    .arm
    add      r0, r3, r2               @ 02019504 020083e0
    ldrb     r1, [r0, #0xb5]          @ 02019508 b510d0e5
    add      r0, r4, r2               @ 0201950C 020084e0
    add      r2, r2, #1               @ 02019510 012082e2
    strb     r1, [r0, #2]             @ 02019514 0210c0e5
loc_02019518:
    cmp      r2, #3                   @ 02019518 030052e3
    blt      irq_02019504             @ 0201951C f8ffffba
    ldrh     r0, [r3, #0xb0]          @ 02019520 b00bd3e1
    strh     r0, [r4, #6]             @ 02019524 b600c4e1
    ldr      r0, [r3, #0xac]          @ 02019528 ac0093e5
    str      r0, [r4, #8]             @ 0201952C 080084e5
    bl       sub_0201906C             @ 02019530 cdfeffeb
    cmp      r0, #0                   @ 02019534 000050e3
    mov      r2, #1                   @ 02019538 0120a0e3
    ldr      r1, [pc, #0x88]          @ 0201953C 88109fe5
    moveq    r2, #0                   @ 02019540 0020a003
    mov      r0, #1                   @ 02019544 0100a0e3
    strb     r2, [r1]                 @ 02019548 0020c1e5
    strb     r0, [r1, #-1]            @ 0201954C 010041e5
loc_02019550:
    ldr      r0, [pc, #0x7c]          @ 02019550 7c009fe5
    ldr      r1, [pc, #0x7c]          @ 02019554 7c109fe5
    mov      r2, #0x9c                @ 02019558 9c20a0e3
    bl       sub_02007ED8             @ 0201955C 5dbaffeb
    bl       sub_020060E8             @ 02019560 e0b2ffeb
    ldr      r0, [pc, #0x58]          @ 02019564 58009fe5
    add      r0, r0, #0xfe000000      @ 02019568 fe0480e2
    lsr      r0, r0, #5               @ 0201956C a002a0e1
    lsl      r0, r0, #6               @ 02019570 0003a0e1
    orr      r0, r0, #1               @ 02019574 010080e3
    bl       sub_0201926C             @ 02019578 3bffffeb
    mov      r5, #1                   @ 0201957C 0150a0e3
    ldr      r4, [pc, #0x38]          @ 02019580 38409fe5
    b        loc_02019590             @ 02019584 010000ea
loc_02019588:
    mov      r0, r5                   @ 02019588 0500a0e1
    blx      bios_waitbyloop_0200068A @ 0201958C 3d9cfffb
loc_02019590:
    ldrh     r0, [r4]                 @ 02019590 b000d4e1
    cmp      r0, #1                   @ 02019594 010050e3
    bne      loc_02019588             @ 02019598 faffff1a
    ldr      r2, [pc, #0x38]          @ 0201959C 38209fe5 | HW: IME/IE/IF interrupt regs
    mov      r0, r8                   @ 020195A0 0800a0e1
    ldrh     r1, [r2]                 @ 020195A4 b010d2e1 | HW: IME/IE/IF interrupt regs
    strh     sb, [r2]                 @ 020195A8 b090c2e1 | HW: IME/IE/IF interrupt regs
    bl       irq_02004A54             @ 020195AC 28adffeb
    add      sp, sp, #0x14            @ 020195B0 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020195B4 f08fbde8
    .word    0x0215FA44          @ 020195B8
    .word    0x04000300          @ 020195BC | HW: POSTFLG/POWCNT
    .word    0x0215FA40          @ 020195C0
    .word    0x0215FA60          @ 020195C4
    .word    0x08000080          @ 020195C8
    .word    0x02FFFF9B          @ 020195CC
    .word    0x02FFFC30          @ 020195D0
    .word    0xFFFF0020          @ 020195D4
    .word    0x0215FA64          @ 020195D8
    .word    0x04000208          @ 020195DC | HW: IME/IE/IF interrupt regs

