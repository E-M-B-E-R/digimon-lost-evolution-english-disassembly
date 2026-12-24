@ FILE 005_timer_02388E48.s  addr=0x02388E48-0x0238A770  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02388E48  [arm]  addr=0x02388E48 size=0x6C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_023893B0, sub_0238A118
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388E48:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02388E48 f0412de9
    mov      r3, #0x24                @ 02388E4C 2430a0e3
    mul      r4, r0, r3               @ 02388E50 900304e0
    ldr      r5, [pc, #0x54]          @ 02388E54 54509fe5
    mov      r8, r1                   @ 02388E58 0180a0e1
    mov      r7, r2                   @ 02388E5C 0270a0e1
    mov      r6, #0                   @ 02388E60 0060a0e3
    b        loc_02388E98             @ 02388E64 0b0000ea
loc_02388E68:
    tst      r8, #1                   @ 02388E68 010018e3
    beq      loc_02388E90             @ 02388E6C 0700000a
    mov      r1, r6                   @ 02388E70 0610a0e1
    add      r0, r5, r4               @ 02388E74 040085e0
    bl       sub_023893B0             @ 02388E78 4c0100eb
    cmp      r0, #0                   @ 02388E7C 000050e3
    beq      loc_02388E90             @ 02388E80 0200000a
    mov      r2, r7                   @ 02388E84 0720a0e1
    add      r1, r5, r4               @ 02388E88 041085e0
    bl       sub_0238A118             @ 02388E8C a10400eb
loc_02388E90:
    add      r6, r6, #1               @ 02388E90 016086e2
    lsr      r8, r8, #1               @ 02388E94 a880a0e1
loc_02388E98:
    cmp      r6, #0x10                @ 02388E98 100056e3
    bge      loc_02388EA8             @ 02388E9C 010000aa
    cmp      r8, #0                   @ 02388EA0 000058e3
    bne      loc_02388E68             @ 02388EA4 efffff1a
loc_02388EA8:
    pop      {r4, r5, r6, r7, r8, lr} @ 02388EA8 f041bde8
    bx       lr                       @ 02388EAC 1eff2fe1
    .word    0x03808A7C          @ 02388EB0

@ ======================================================================
@ sub_02388EB4  [arm]  addr=0x02388EB4 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_023893B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388EB4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02388EB4 f0412de9
    mov      r3, #0x24                @ 02388EB8 2430a0e3
    mul      r4, r0, r3               @ 02388EBC 900304e0
    lsl      r0, r2, #0x10            @ 02388EC0 0208a0e1
    ldr      r5, [pc, #0x54]          @ 02388EC4 54509fe5
    mov      r7, r1                   @ 02388EC8 0170a0e1
    mov      r6, #0                   @ 02388ECC 0060a0e3
    lsr      r8, r0, #0x10            @ 02388ED0 2088a0e1
    b        loc_02388F08             @ 02388ED4 0b0000ea
loc_02388ED8:
    tst      r7, #1                   @ 02388ED8 010017e3
    beq      loc_02388F00             @ 02388EDC 0700000a
    mov      r1, r6                   @ 02388EE0 0610a0e1
    add      r0, r5, r4               @ 02388EE4 040085e0
    bl       sub_023893B0             @ 02388EE8 300100eb
    cmp      r0, #0                   @ 02388EEC 000050e3
    strhne   r8, [r0, #0x1e]          @ 02388EF0 be81c011
    ldrbne   r1, [r0]                 @ 02388EF4 0010d015
    orrne    r1, r1, #0x80            @ 02388EF8 80108113
    strbne   r1, [r0]                 @ 02388EFC 0010c015
loc_02388F00:
    add      r6, r6, #1               @ 02388F00 016086e2
    lsr      r7, r7, #1               @ 02388F04 a770a0e1
loc_02388F08:
    cmp      r6, #0x10                @ 02388F08 100056e3
    bge      loc_02388F18             @ 02388F0C 010000aa
    cmp      r7, #0                   @ 02388F10 000057e3
    bne      loc_02388ED8             @ 02388F14 efffff1a
loc_02388F18:
    pop      {r4, r5, r6, r7, r8, lr} @ 02388F18 f041bde8
    bx       lr                       @ 02388F1C 1eff2fe1
    .word    0x03808A7C          @ 02388F20

@ ======================================================================
@ sub_02388F24  [arm]  addr=0x02388F24 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388F24:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02388F24 f84f2de9
    ldr      r6, [pc, #0x7c]          @ 02388F28 7c609fe5
    mov      r7, #0                   @ 02388F2C 0070a0e3
    mov      sl, r0                   @ 02388F30 00a0a0e1
    mov      sb, r1                   @ 02388F34 0190a0e1
    mov      fp, r7                   @ 02388F38 07b0a0e1
    mov      r4, #0x24                @ 02388F3C 2440a0e3

@ ======================================================================
@ sub_02388F40  [arm]  addr=0x02388F40 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388F40:
    .arm
    mul      r5, r7, r4               @ 02388F40 970405e0
    ldrb     r0, [r6, r5]             @ 02388F44 0500d6e7
    lsl      r0, r0, #0x1f            @ 02388F48 800fa0e1
    lsrs     r0, r0, #0x1f            @ 02388F4C a00fb0e1
    beq      loc_02388F98             @ 02388F50 1000000a
    mov      r8, fp                   @ 02388F54 0b80a0e1
    b        loc_02388F90             @ 02388F58 0c0000ea

@ ======================================================================
@ sub_02388F5C  [arm]  addr=0x02388F5C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023893B0, sub_02389434, sub_02388F5C, sub_02388F40
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388F5C:
    .arm
    mov      r1, r8                   @ 02388F5C 0810a0e1
    add      r0, r6, r5               @ 02388F60 050086e0
    bl       sub_023893B0             @ 02388F64 110100eb
    cmp      r0, #0                   @ 02388F68 000050e3
    beq      loc_02388F8C             @ 02388F6C 0600000a
    ldr      r0, [r0, #0x28]          @ 02388F70 280090e5
    cmp      sl, r0                   @ 02388F74 00005ae1
    cmpls    r0, sb                   @ 02388F78 09005091
    bhi      loc_02388F8C             @ 02388F7C 0200008a
    add      r0, r6, r5               @ 02388F80 050086e0
    bl       sub_02389434             @ 02388F84 2a0100eb
    b        loc_02388F98             @ 02388F88 020000ea
loc_02388F8C:
    add      r8, r8, #1               @ 02388F8C 018088e2
loc_02388F90:
    cmp      r8, #0x10                @ 02388F90 100058e3
    blt      sub_02388F5C             @ 02388F94 f0ffffba
loc_02388F98:
    add      r7, r7, #1               @ 02388F98 017087e2
    cmp      r7, #0x10                @ 02388F9C 100057e3
    blt      sub_02388F40             @ 02388FA0 e6ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02388FA4 f84fbde8
    bx       lr                       @ 02388FA8 1eff2fe1
    .word    0x03808A7C          @ 02388FAC

@ ======================================================================
@ sub_02388FB0  [arm]  addr=0x02388FB0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388FB0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02388FB0 f0412de9
    ldr      r4, [pc, #0x4c]          @ 02388FB4 4c409fe5
    mov      r7, r0                   @ 02388FB8 0070a0e1
    mov      r6, r1                   @ 02388FBC 0160a0e1
    mov      r5, #0                   @ 02388FC0 0050a0e3
    mov      r8, #0x24                @ 02388FC4 2480a0e3

@ ======================================================================
@ sub_02388FC8  [arm]  addr=0x02388FC8 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02389434, sub_02388FC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388FC8:
    .arm
    mul      r0, r5, r8               @ 02388FC8 950800e0
    ldrb     r1, [r4, r0]             @ 02388FCC 0010d4e7
    add      r0, r4, r0               @ 02388FD0 000084e0
    lsl      r1, r1, #0x1f            @ 02388FD4 811fa0e1
    lsrs     r1, r1, #0x1f            @ 02388FD8 a11fb0e1
    beq      loc_02388FF4             @ 02388FDC 0400000a
    ldr      r1, [r0, #0x20]          @ 02388FE0 201090e5
    cmp      r7, r1                   @ 02388FE4 010057e1
    cmpls    r1, r6                   @ 02388FE8 06005191
    bhi      loc_02388FF4             @ 02388FEC 0000008a
    bl       sub_02389434             @ 02388FF0 0f0100eb
loc_02388FF4:
    add      r5, r5, #1               @ 02388FF4 015085e2
    cmp      r5, #0x10                @ 02388FF8 100055e3
    blt      sub_02388FC8             @ 02388FFC f1ffffba
    pop      {r4, r5, r6, r7, r8, lr} @ 02389000 f041bde8
    bx       lr                       @ 02389004 1eff2fe1
    .word    0x03808A7C          @ 02389008

@ ======================================================================
@ sub_0238900C  [arm]  addr=0x0238900C size=0x44  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238900C:
    .arm
    push     {r3, lr}                 @ 0238900C 08402de9
    ldr      lr, [pc, #0x34]          @ 02389010 34e09fe5
    mov      ip, #0x24                @ 02389014 24c0a0e3
    mla      ip, r0, ip, lr           @ 02389018 90ec2ce0
    cmp      r3, #1                   @ 0238901C 010053e3
    beq      loc_02389038             @ 02389020 0400000a
    cmp      r3, #2                   @ 02389024 020053e3
    beq      loc_02389040             @ 02389028 0400000a
    cmp      r3, #4                   @ 0238902C 040053e3
    streq    r2, [ip, r1]             @ 02389030 01208c07
    b        loc_02389044             @ 02389034 020000ea
loc_02389038:
    strb     r2, [ip, r1]             @ 02389038 0120cce7
    b        loc_02389044             @ 0238903C 000000ea
loc_02389040:
    strh     r2, [ip, r1]             @ 02389040 b1208ce1
loc_02389044:
    pop      {r3, lr}                 @ 02389044 0840bde8
    bx       lr                       @ 02389048 1eff2fe1
    .word    0x03808A7C          @ 0238904C

@ ======================================================================
@ sub_02389050  [arm]  addr=0x02389050 size=0x9C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_023893B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02389050:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02389050 f84f2de9
    mov      r4, #0x24                @ 02389054 2440a0e3
    mul      r5, r0, r4               @ 02389058 900405e0
    mov      r8, r3                   @ 0238905C 0380a0e1
    lsl      r0, r8, #0x10            @ 02389060 0808a0e1
    ldr      r7, [sp, #0x28]          @ 02389064 28709de5
    mov      sl, r1                   @ 02389068 01a0a0e1
    mov      sb, r2                   @ 0238906C 0290a0e1
    mov      r6, #0                   @ 02389070 0060a0e3
    lsr      fp, r0, #0x10            @ 02389074 20b8a0e1
    and      r4, r8, #0xff            @ 02389078 ff4008e2
    b        loc_023890D0             @ 0238907C 130000ea
loc_02389080:
    tst      sl, #1                   @ 02389080 01001ae3
    beq      loc_023890C8             @ 02389084 0f00000a
    ldr      r0, [pc, #0x58]          @ 02389088 58009fe5
    mov      r1, r6                   @ 0238908C 0610a0e1
    add      r0, r0, r5               @ 02389090 050080e0
    bl       sub_023893B0             @ 02389094 c50000eb
    cmp      r0, #0                   @ 02389098 000050e3
    beq      loc_023890C8             @ 0238909C 0900000a
    cmp      r7, #1                   @ 023890A0 010057e3
    beq      loc_023890BC             @ 023890A4 0400000a
    cmp      r7, #2                   @ 023890A8 020057e3
    beq      loc_023890C4             @ 023890AC 0400000a
    cmp      r7, #4                   @ 023890B0 040057e3
    streq    r8, [r0, sb]             @ 023890B4 09808007
    b        loc_023890C8             @ 023890B8 020000ea
loc_023890BC:
    strb     r4, [r0, sb]             @ 023890BC 0940c0e7
    b        loc_023890C8             @ 023890C0 000000ea
loc_023890C4:
    strh     fp, [r0, sb]             @ 023890C4 b9b080e1
loc_023890C8:
    add      r6, r6, #1               @ 023890C8 016086e2
    lsr      sl, sl, #1               @ 023890CC aaa0a0e1
loc_023890D0:
    cmp      r6, #0x10                @ 023890D0 100056e3
    bge      loc_023890E0             @ 023890D4 010000aa
    cmp      sl, #0                   @ 023890D8 00005ae3
    bne      loc_02389080             @ 023890DC e7ffff1a
loc_023890E0:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023890E0 f84fbde8
    bx       lr                       @ 023890E4 1eff2fe1
    .word    0x03808A7C          @ 023890E8

@ ======================================================================
@ sub_023890EC  [arm]  addr=0x023890EC size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_023890EC:
    .arm
    ldr      r1, [pc, #0x30]          @ 023890EC 30109fe5
    bic      r2, r0, #3               @ 023890F0 0320c0e3
    str      r2, [r1, #4]             @ 023890F4 042081e5
    add      r0, r2, #0x10            @ 023890F8 100082e2
    str      r0, [r1, #8]             @ 023890FC 080081e5
    ldr      r0, [r2]                 @ 02389100 000092e5
    str      r0, [r1, #0xc]           @ 02389104 0c0081e5
    ldr      r0, [r2, #4]             @ 02389108 040092e5
    str      r0, [r1, #0x10]          @ 0238910C 100081e5
    ldr      r0, [r2, #8]             @ 02389110 080092e5
    str      r0, [r1, #0x14]          @ 02389114 140081e5
    ldr      r0, [r2, #0xc]           @ 02389118 0c0092e5
    str      r0, [r1, #0x18]          @ 0238911C 180081e5
    bx       lr                       @ 02389120 1eff2fe1
    .word    0x0380851C          @ 02389124

@ ======================================================================
@ sub_02389128  [arm]  addr=0x02389128 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02388BFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02389128:
    .arm
    push     {r3, r4, r5, lr}         @ 02389128 38402de9
    mov      r5, r0                   @ 0238912C 0050a0e1
    bl       sub_02388BFC             @ 02389130 b1feffeb
    mov      r4, r0                   @ 02389134 0040a0e1
    mov      r0, r5                   @ 02389138 0500a0e1
    bl       sub_02388BFC             @ 0238913C aefeffeb
    lsl      r0, r0, #0x18            @ 02389140 000ca0e1
    orr      r0, r4, r0, lsr #16      @ 02389144 200884e1
    pop      {r3, r4, r5, lr}         @ 02389148 3840bde8
    bx       lr                       @ 0238914C 1eff2fe1

@ ======================================================================
@ sub_02389150  [arm]  addr=0x02389150 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02388BFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02389150:
    .arm
    push     {r3, r4, r5, lr}         @ 02389150 38402de9
    mov      r5, r0                   @ 02389154 0050a0e1
    bl       sub_02388BFC             @ 02389158 a7feffeb
    mov      r4, r0                   @ 0238915C 0040a0e1
    mov      r0, r5                   @ 02389160 0500a0e1
    bl       sub_02388BFC             @ 02389164 a4feffeb
    orr      r4, r4, r0, lsl #8       @ 02389168 004484e1
    mov      r0, r5                   @ 0238916C 0500a0e1
    bl       sub_02388BFC             @ 02389170 a1feffeb
    orr      r0, r4, r0, lsl #16      @ 02389174 000884e1
    pop      {r3, r4, r5, lr}         @ 02389178 3840bde8
    bx       lr                       @ 0238917C 1eff2fe1

@ ======================================================================
@ sub_02389180  [arm]  addr=0x02389180 size=0xB8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02389180:
    .arm
    push     {r4, r5, r6, lr}         @ 02389180 70402de9
    mov      r4, r0                   @ 02389184 0040a0e1
    mov      r6, r1                   @ 02389188 0160a0e1
    cmp      r2, #4                   @ 0238918C 040052e3
    bhi      loc_0238922C             @ 02389190 2500008a
    add      r1, pc, r2, lsl #1       @ 02389194 82108fe0
    ldrh     r1, [r1, #4]             @ 02389198 b410d1e1
    add      pc, pc, r1               @ 0238919C 01f08fe0
    .word    0x00140008          @ 023891A0
    .word    0x0058001C          @ 023891A4
    .word    0x003A003C          @ 023891A8
    .word    0xEBFFFE92          @ 023891AC
    .word    0xE1A05000          @ 023891B0
    .word    0xEA00001C          @ 023891B4
    .word    0xEBFFFFDA          @ 023891B8
    .word    0xEAFFFFFB          @ 023891BC
    .word    0xE3A05000          @ 023891C0
    .word    0xE1A00004          @ 023891C4
    .word    0xEBFFFE8B          @ 023891C8
    .word    0xE200107F          @ 023891CC
    .word    0xE3100080          @ 023891D0
    .word    0xE1815385          @ 023891D4
    .word    0x1AFFFFF9          @ 023891D8
    .word    0xEA000012          @ 023891DC
    .word    0xEBFFFE85          @ 023891E0
    .word    0xE1A01000          @ 023891E4
    .word    0xE1A00006          @ 023891E8
    .word    0xEB0003A9          @ 023891EC
    .word    0xE3500000          @ 023891F0
    .word    0x11D050F0          @ 023891F4
    .word    0xEA00000B          @ 023891F8
    .word    0xEBFFFFC9          @ 023891FC
    .word    0xE1A05800          @ 02389200
    .word    0xE1A00004          @ 02389204
    .word    0xEBFFFFC6          @ 02389208
    .word    0xE1A00800          @ 0238920C
    .word    0xE1A04840          @ 02389210
    .word    0xEBFFF9A7          @ 02389214
    .word    0xE0441845          @ 02389218
    .word    0xE2811001          @ 0238921C
    .word    0xE0010190          @ 02389220
    .word    0xE1A00841          @ 02389224
    .word    0xE0805845          @ 02389228
loc_0238922C:
    mov      r0, r5                   @ 0238922C 0500a0e1
    pop      {r4, r5, r6, lr}         @ 02389230 7040bde8
    bx       lr                       @ 02389234 1eff2fe1

@ ======================================================================
@ sub_02389238  [arm]  addr=0x02389238 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02388714
@   - Called from 1 known site(s)
@ ======================================================================
sub_02389238:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02389238 f8402de9
    mov      r5, r0                   @ 0238923C 0050a0e1
    ldrb     r0, [r5]                 @ 02389240 0000d5e5
    mov      r4, #0                   @ 02389244 0040a0e3
    orr      r0, r0, #2               @ 02389248 020080e3
    bic      r0, r0, #4               @ 0238924C 0400c0e3
    and      r0, r0, #0xff            @ 02389250 ff0000e2
    bic      r0, r0, #8               @ 02389254 0800c0e3
    and      r0, r0, #0xff            @ 02389258 ff0000e2
    bic      r0, r0, #0x10            @ 0238925C 1000c0e3
    and      r0, r0, #0xff            @ 02389260 ff0000e2
    bic      r0, r0, #0x20            @ 02389264 2000c0e3
    and      r0, r0, #0xff            @ 02389268 ff0000e2
    mov      ip, #0xff                @ 0238926C ffc0a0e3
    mov      lr, #0x7f                @ 02389270 7fe0a0e3
    orr      r0, r0, #0x40            @ 02389274 400080e3
    bic      r7, r0, #0x80            @ 02389278 8070c0e3
    add      r1, ip, #0xff00          @ 0238927C ff1c8ce2
    mov      r6, #0x40                @ 02389280 4060a0e3
    mov      r3, #2                   @ 02389284 0230a0e3
    mov      r2, #0x3c                @ 02389288 3c20a0e3
    add      r0, r5, #0x18            @ 0238928C 180085e2
    str      r4, [r5, #0x24]          @ 02389290 244085e5
    str      r4, [r5, #0x28]          @ 02389294 284085e5
    strb     r7, [r5]                 @ 02389298 0070c5e5
    strb     r4, [r5, #0x3b]          @ 0238929C 3b40c5e5
    strh     r4, [r5, #2]             @ 023892A0 b240c5e1
    strb     r6, [r5, #0x12]          @ 023892A4 1260c5e5
    strb     lr, [r5, #4]             @ 023892A8 04e0c5e5
    strb     lr, [r5, #5]             @ 023892AC 05e0c5e5
    strh     r4, [r5, #0xa]           @ 023892B0 ba40c5e1
    strb     r4, [r5, #8]             @ 023892B4 0840c5e5
    strb     r4, [r5, #9]             @ 023892B8 0940c5e5
    strb     r4, [r5, #6]             @ 023892BC 0640c5e5
    strh     r4, [r5, #0xc]           @ 023892C0 bc40c5e1
    strb     ip, [r5, #0xe]           @ 023892C4 0ec0c5e5
    strb     ip, [r5, #0xf]           @ 023892C8 0fc0c5e5
    strb     ip, [r5, #0x10]          @ 023892CC 10c0c5e5
    strb     ip, [r5, #0x11]          @ 023892D0 11c0c5e5
    strb     lr, [r5, #1]             @ 023892D4 01e0c5e5
    strb     r3, [r5, #7]             @ 023892D8 0730c5e5
    strb     r2, [r5, #0x14]          @ 023892DC 1420c5e5
    strb     r4, [r5, #0x15]          @ 023892E0 1540c5e5
    strh     r4, [r5, #0x16]          @ 023892E4 b641c5e1
    strb     r4, [r5, #0x13]          @ 023892E8 1340c5e5
    strh     r1, [r5, #0x1e]          @ 023892EC be11c5e1
    bl       sub_02388714             @ 023892F0 07fdffeb
    str      r4, [r5, #0x20]          @ 023892F4 204085e5
    str      r4, [r5, #0x3c]          @ 023892F8 3c4085e5
    pop      {r3, r4, r5, r6, r7, lr} @ 023892FC f840bde8
    bx       lr                       @ 02389300 1eff2fe1

@ ======================================================================
@ sub_02389304  [arm]  addr=0x02389304 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02389304:
    .arm
    add      r2, r1, r2               @ 02389304 022081e0
    str      r1, [r0, #0x24]          @ 02389308 241080e5
    str      r2, [r0, #0x28]          @ 0238930C 282080e5
    bx       lr                       @ 02389310 1eff2fe1

@ ======================================================================
@ sub_02389314  [arm]  addr=0x02389314 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023894CC, sub_023882D4, sub_0238935C, sub_023882AC
@   - Called from 4 known site(s)
@ ======================================================================
sub_02389314:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02389314 f8402de9
    mov      r7, r2                   @ 02389318 0270a0e1
    mov      r4, r0                   @ 0238931C 0040a0e1
    mov      r2, #0                   @ 02389320 0020a0e3
    bl       sub_023894CC             @ 02389324 680000eb
    ldr      r5, [r4, #0x3c]          @ 02389328 3c5094e5
    and      r6, r7, #0xff            @ 0238932C ff6007e2
    mov      r4, #1                   @ 02389330 0140a0e3
    b        loc_0238936C             @ 02389334 0c0000ea
loc_02389338:
    mov      r0, r5                   @ 02389338 0500a0e1
    bl       sub_023882D4             @ 0238933C e4fbffeb
    cmp      r0, #0                   @ 02389340 000050e3
    beq      loc_02389368             @ 02389344 0700000a
    cmp      r7, #0                   @ 02389348 000057e3
    blt      sub_0238935C             @ 0238934C 020000ba
    mov      r0, r5                   @ 02389350 0500a0e1
    mov      r1, r6                   @ 02389354 0610a0e1
    bl       sub_023882AC             @ 02389358 d3fbffeb

@ ======================================================================
@ sub_0238935C  [arm]  addr=0x0238935C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_023882C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238935C:
    .arm
    mov      r0, r5                   @ 0238935C 0500a0e1
    strb     r4, [r5, #0x22]          @ 02389360 2240c5e5
    bl       thunk_023882C8           @ 02389364 d7fbffeb
loc_02389368:
    ldr      r5, [r5, #0x50]          @ 02389368 505095e5
loc_0238936C:
    cmp      r5, #0                   @ 0238936C 000055e3
    bne      loc_02389338             @ 02389370 f0ffff1a
    pop      {r3, r4, r5, r6, r7, lr} @ 02389374 f840bde8
    bx       lr                       @ 02389378 1eff2fe1

@ ======================================================================
@ sub_0238937C  [arm]  addr=0x0238937C size=0x34  category=unknown
@   - Contains a loop
@   - Calls: sub_023884B0
@   - Called from 4 known site(s)
@ ======================================================================
sub_0238937C:
    .arm
    push     {r3, r4, r5, lr}         @ 0238937C 38402de9
    mov      r5, r0                   @ 02389380 0050a0e1
    ldr      r4, [r5, #0x3c]          @ 02389384 3c4095e5
    b        loc_02389398             @ 02389388 020000ea
loc_0238938C:
    mov      r0, r4                   @ 0238938C 0400a0e1
    bl       sub_023884B0             @ 02389390 46fcffeb
    ldr      r4, [r4, #0x50]          @ 02389394 504094e5
loc_02389398:
    cmp      r4, #0                   @ 02389398 000054e3
    bne      loc_0238938C             @ 0238939C faffff1a
    mov      r0, #0                   @ 023893A0 0000a0e3
    str      r0, [r5, #0x3c]          @ 023893A4 3c0085e5
    pop      {r3, r4, r5, lr}         @ 023893A8 3840bde8
    bx       lr                       @ 023893AC 1eff2fe1

@ ======================================================================
@ sub_023893B0  [arm]  addr=0x023893B0 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_023893B0:
    .arm
    cmp      r1, #0xf                 @ 023893B0 0f0051e3
    movgt    r0, #0                   @ 023893B4 0000a0c3
    bxgt     lr                       @ 023893B8 1eff2fc1
    add      r0, r0, r1               @ 023893BC 010080e0
    ldrb     r1, [r0, #8]             @ 023893C0 0810d0e5
    cmp      r1, #0xff                @ 023893C4 ff0051e3
    moveq    r0, #0                   @ 023893C8 0000a003
    ldrne    r0, [pc, #4]             @ 023893CC 04009f15
    addne    r0, r0, r1, lsl #6       @ 023893D0 01038010
    bx       lr                       @ 023893D4 1eff2fe1
    .word    0x03808CBC          @ 023893D8

@ ======================================================================
@ sub_023893DC  [arm]  addr=0x023893DC size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023893B0, sub_02389314, sub_0238937C
@   - Called from 2 known site(s)
@ ======================================================================
sub_023893DC:
    .arm
    push     {r4, r5, r6, lr}         @ 023893DC 70402de9
    mov      r6, r0                   @ 023893E0 0060a0e1
    mov      r4, r1                   @ 023893E4 0140a0e1
    bl       sub_023893B0             @ 023893E8 f0ffffeb
    movs     r5, r0                   @ 023893EC 0050b0e1
    beq      loc_02389428             @ 023893F0 0c00000a
    mov      r1, r6                   @ 023893F4 0610a0e1
    mvn      r2, #0                   @ 023893F8 0020e0e3
    bl       sub_02389314             @ 023893FC c4ffffeb
    mov      r0, r5                   @ 02389400 0500a0e1
    bl       sub_0238937C             @ 02389404 dcffffeb
    add      ip, r6, #8               @ 02389408 08c086e2
    ldrb     r2, [ip, r4]             @ 0238940C 0420dce7
    ldr      r3, [pc, #0x18]          @ 02389410 18309fe5
    mov      r0, #0xff                @ 02389414 ff00a0e3
    ldrb     r1, [r3, r2, lsl #6]     @ 02389418 0213d3e7
    bic      r1, r1, #1               @ 0238941C 0110c1e3
    strb     r1, [r3, r2, lsl #6]     @ 02389420 0213c3e7
    strb     r0, [ip, r4]             @ 02389424 0400cce7
loc_02389428:
    pop      {r4, r5, r6, lr}         @ 02389428 7040bde8
    bx       lr                       @ 0238942C 1eff2fe1
    .word    0x03808CBC          @ 02389430

@ ======================================================================
@ sub_02389434  [arm]  addr=0x02389434 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02389434:
    .arm
    push     {r3, r4, r5, lr}         @ 02389434 38402de9
    mov      r5, r0                   @ 02389438 0050a0e1
    mov      r4, #0                   @ 0238943C 0040a0e3

@ ======================================================================
@ sub_02389440  [arm]  addr=0x02389440 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023893DC, sub_02389440
@   - Called from 1 known site(s)
@ ======================================================================
sub_02389440:
    .arm
    mov      r0, r5                   @ 02389440 0500a0e1
    mov      r1, r4                   @ 02389444 0410a0e1
    bl       sub_023893DC             @ 02389448 e3ffffeb
    add      r4, r4, #1               @ 0238944C 014084e2
    cmp      r4, #0x10                @ 02389450 100054e3
    blt      sub_02389440             @ 02389454 f9ffffba
    ldrb     r0, [r5]                 @ 02389458 0000d5e5
    bic      r0, r0, #1               @ 0238945C 0100c0e3
    strb     r0, [r5]                 @ 02389460 0000c5e5
    pop      {r3, r4, r5, lr}         @ 02389464 3840bde8
    bx       lr                       @ 02389468 1eff2fe1

@ ======================================================================
@ sub_0238946C  [arm]  addr=0x0238946C size=0x60  category=unknown
@   - Contains a loop
@   - Calls: sub_023884B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238946C:
    .arm
    push     {r3, r4, r5, lr}         @ 0238946C 38402de9
    mov      r5, r0                   @ 02389470 0050a0e1
    mov      r4, r2                   @ 02389474 0240a0e1
    cmp      r1, #1                   @ 02389478 010051e3
    bne      loc_0238948C             @ 0238947C 0200001a
    mov      r1, #0                   @ 02389480 0010a0e3
    strb     r1, [r5, #0x22]          @ 02389484 2210c5e5
    bl       sub_023884B0             @ 02389488 08fcffeb
loc_0238948C:
    ldr      r1, [r4, #0x3c]          @ 0238948C 3c1094e5
    cmp      r1, r5                   @ 02389490 050051e1
    bne      loc_023894B8             @ 02389494 0700001a
    ldr      r0, [r5, #0x50]          @ 02389498 500095e5
    str      r0, [r4, #0x3c]          @ 0238949C 3c0084e5
    b        loc_023894C4             @ 023894A0 070000ea
loc_023894A4:
    cmp      r0, r5                   @ 023894A4 050050e1
    ldreq    r0, [r5, #0x50]          @ 023894A8 50009505
    streq    r0, [r1, #0x50]          @ 023894AC 50008105
    beq      loc_023894C4             @ 023894B0 0300000a
    mov      r1, r0                   @ 023894B4 0010a0e1
loc_023894B8:
    ldr      r0, [r1, #0x50]          @ 023894B8 500091e5
    cmp      r0, #0                   @ 023894BC 000050e3
    bne      loc_023894A4             @ 023894C0 f7ffff1a
loc_023894C4:
    pop      {r3, r4, r5, lr}         @ 023894C4 3840bde8
    bx       lr                       @ 023894C8 1eff2fe1

@ ======================================================================
@ sub_023894CC  [arm]  addr=0x023894CC size=0xB8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02389584
@   - Called from 2 known site(s)
@ ======================================================================
sub_023894CC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023894CC f84f2de9
    mov      sl, r0                   @ 023894D0 00a0a0e1
    ldrb     r0, [sl, #7]             @ 023894D4 0700dae5
    ldrb     r6, [sl, #4]             @ 023894D8 0460dae5
    ldrb     r3, [sl, #5]             @ 023894DC 0530dae5
    ldrb     fp, [r1, #5]             @ 023894E0 05b0d1e5
    lsl      r5, r0, #6               @ 023894E4 0053a0e1
    lsl      r8, r3, #1               @ 023894E8 8380a0e1
    ldrb     r4, [sl, #1]             @ 023894EC 0140dae5
    ldrsb    r7, [sl, #6]             @ 023894F0 d670dae1
    lsl      sb, r6, #1               @ 023894F4 8690a0e1
    ldr      r0, [pc, #0x120]         @ 023894F8 20019fe5
    mul      r6, r7, r5               @ 023894FC 970506e0
    lsl      r3, fp, #1               @ 02389500 8b30a0e1
    ldrsh    sb, [r0, sb]             @ 02389504 f99090e1
    ldrsh    r7, [r0, r8]             @ 02389508 f87090e1
    ldrsh    r0, [r0, r3]             @ 0238950C f30090e1
    add      r8, sb, r7               @ 02389510 078089e0
    ldrsb    r3, [sl, #8]             @ 02389514 d830dae1
    cmp      r4, #0x7f                @ 02389518 7f0054e3
    mulne    r4, r3, r4               @ 0238951C 93040410
    addne    r3, r4, #0x40            @ 02389520 40308412
    mov      r4, #0x8000              @ 02389524 0249a0e3
    ldrsh    r5, [sl, #0xc]           @ 02389528 fc50dae1
    mov      sb, r2                   @ 0238952C 0290a0e1
    add      r2, r5, r6, asr #7       @ 02389530 c62385e0
    ldrsh    r7, [sl, #0xa]           @ 02389534 fa70dae1
    ldrsh    r1, [r1, #6]             @ 02389538 f610d1e1
    ldrsb    r5, [sl, #9]             @ 0238953C d950dae1
    asrne    r3, r3, #7               @ 02389540 c333a011
    add      r0, r0, r8               @ 02389544 080080e0
    rsb      r4, r4, #0               @ 02389548 004064e2
    cmp      r0, r4                   @ 0238954C 040050e1
    movlt    r0, r4                   @ 02389550 0400a0b1
    mov      r4, #0x8000              @ 02389554 0249a0e3
    add      r1, r7, r1               @ 02389558 011087e0
    rsb      r4, r4, #0               @ 0238955C 004064e2
    cmp      r1, r4                   @ 02389560 040051e1
    movlt    r1, r4                   @ 02389564 0410a0b1
    add      r3, r3, r5               @ 02389568 053083e0
    mvn      r4, #0x7f                @ 0238956C 7f40e0e3
    cmp      r3, r4                   @ 02389570 040053e1
    movlt    r3, r4                   @ 02389574 0430a0b1
    blt      sub_02389584             @ 02389578 010000ba
    cmp      r3, #0x7f                @ 0238957C 7f0053e3
    movgt    r3, #0x7f                @ 02389580 7f30a0c3

@ ======================================================================
@ sub_02389584  [arm]  addr=0x02389584 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: thunk_023882C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02389584:
    .arm
    lsl      r0, r0, #0x10            @ 02389584 0008a0e1
    lsl      r2, r2, #0x10            @ 02389588 0228a0e1
    lsl      r3, r3, #0x18            @ 0238958C 033ca0e1
    lsl      r1, r1, #0x10            @ 02389590 0118a0e1
    ldr      r8, [sl, #0x3c]          @ 02389594 3c809ae5
    asr      r6, r0, #0x10            @ 02389598 4068a0e1
    asr      r5, r2, #0x10            @ 0238959C 4258a0e1
    asr      r4, r3, #0x18            @ 023895A0 434ca0e1
    asr      r7, r1, #0x10            @ 023895A4 4178a0e1
    mov      fp, #1                   @ 023895A8 01b0a0e3
    b        loc_02389610             @ 023895AC 170000ea
loc_023895B0:
    strh     r7, [r8, #6]             @ 023895B0 b670c8e1
    ldrb     r0, [r8, #2]             @ 023895B4 0200d8e5
    cmp      r0, #3                   @ 023895B8 030050e3
    beq      loc_0238960C             @ 023895BC 1200000a
    strh     r6, [r8, #0xc]           @ 023895C0 bc60c8e1
    strh     r5, [r8, #0xe]           @ 023895C4 be50c8e1
    strb     r4, [r8, #0xb]           @ 023895C8 0b40c8e5
    ldrb     r0, [sl, #1]             @ 023895CC 0100dae5
    strb     r0, [r8, #4]             @ 023895D0 0400c8e5
    ldrh     r0, [sl, #0x18]          @ 023895D4 b801dae1
    strh     r0, [r8, #0x28]          @ 023895D8 b802c8e1
    ldrh     r0, [sl, #0x1a]          @ 023895DC ba01dae1
    strh     r0, [r8, #0x2a]          @ 023895E0 ba02c8e1
    ldrh     r0, [sl, #0x1c]          @ 023895E4 bc01dae1
    strh     r0, [r8, #0x2c]          @ 023895E8 bc02c8e1
    ldr      r0, [r8, #0x34]          @ 023895EC 340098e5
    cmp      r0, #0                   @ 023895F0 000050e3
    bne      loc_0238960C             @ 023895F4 0400001a
    cmp      sb, #0                   @ 023895F8 000059e3
    beq      loc_0238960C             @ 023895FC 0200000a
    mov      r0, r8                   @ 02389600 0800a0e1
    strb     fp, [r8, #0x22]          @ 02389604 22b0c8e5
    bl       thunk_023882C8           @ 02389608 2efbffeb
loc_0238960C:
    ldr      r8, [r8, #0x50]          @ 0238960C 508098e5
loc_02389610:
    cmp      r8, #0                   @ 02389610 000058e3
    bne      loc_023895B0             @ 02389614 e5ffff1a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02389618 f84fbde8
    bx       lr                       @ 0238961C 1eff2fe1
    .word    0x038076CC          @ 02389620

@ ======================================================================
@ sub_02389624  [arm]  addr=0x02389624 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02389624:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02389624 f04f2de9
    sub      sp, sp, #0x24            @ 02389628 24d04de2
    mov      r2, #0                   @ 0238962C 0020a0e3
    str      r2, [sp, #0x10]          @ 02389630 10208de5
    str      r1, [sp, #8]             @ 02389634 08108de5
    mov      r7, r0                   @ 02389638 0070a0e1
    mov      sl, r2                   @ 0238963C 02a0a0e1

@ ======================================================================
@ sub_02389640  [arm]  addr=0x02389640 size=0x17C  category=unknown
@   - Contains a loop
@   - Calls: sub_023893B0, sub_023890EC, sub_02388BFC, sub_02389180, sub_023897BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02389640:
    .arm
    mov      r0, r7                   @ 02389640 0700a0e1
    mov      r1, sl                   @ 02389644 0a10a0e1
    bl       sub_023893B0             @ 02389648 58ffffeb
    movs     r8, r0                   @ 0238964C 0080b0e1
    ldrne    r0, [r8, #0x28]          @ 02389650 28009815
    cmpne    r0, #0                   @ 02389654 00005013
    beq      loc_0238A064             @ 02389658 8102000a
    ldr      r0, [r8, #0x3c]          @ 0238965C 3c0098e5
    b        loc_0238969C             @ 02389660 0d0000ea
loc_02389664:
    ldr      r1, [r0, #0x34]          @ 02389664 341090e5
    cmp      r1, #0                   @ 02389668 000051e3
    subgt    r1, r1, #1               @ 0238966C 011041c2
    strgt    r1, [r0, #0x34]          @ 02389670 341080c5
    ldrb     r1, [r0, #3]             @ 02389674 0310d0e5
    lsl      r1, r1, #0x1d            @ 02389678 811ea0e1
    lsrs     r1, r1, #0x1f            @ 0238967C a11fb0e1
    bne      loc_02389698             @ 02389680 0400001a
    ldr      r2, [r0, #0x14]          @ 02389684 142090e5
    ldr      r1, [r0, #0x18]          @ 02389688 181090e5
    cmp      r2, r1                   @ 0238968C 010052e1
    addlt    r1, r2, #1               @ 02389690 011082b2
    strlt    r1, [r0, #0x14]          @ 02389694 141080b5
    .thumb
loc_02389698:
    lsls     r0, r2, #1               @ 02389698 5000
    b        loc_023891BE             @ 0238969A 90e5
    .arm
loc_0238969C:
    cmp      r0, #0                   @ 0238969C 000050e3
    bne      loc_02389664             @ 023896A0 efffff1a
    ldrb     r1, [r8]                 @ 023896A4 0010d8e5
    lsl      r0, r1, #0x1b            @ 023896A8 810da0e1
    lsrs     r0, r0, #0x1f            @ 023896AC a00fb0e1
    beq      loc_023896CC             @ 023896B0 0500000a
    ldr      r0, [r8, #0x3c]          @ 023896B4 3c0098e5
    cmp      r0, #0                   @ 023896B8 000050e3
    movne    r0, #0                   @ 023896BC 0000a013
    bne      loc_0238A048             @ 023896C0 6002001a
    bic      r0, r1, #0x10            @ 023896C4 1000c1e3
    strb     r0, [r8]                 @ 023896C8 0000c8e5
loc_023896CC:
    ldr      r0, [r8, #0x20]          @ 023896CC 200098e5
    cmp      r0, #0                   @ 023896D0 000050e3
    subgt    r0, r0, #1               @ 023896D4 010040c2
    strgt    r0, [r8, #0x20]          @ 023896D8 200088c5
    cmpgt    r0, #0                   @ 023896DC 000050c3
    movgt    r0, #0                   @ 023896E0 0000a0c3
    bgt      loc_0238A048             @ 023896E4 570200ca
    ldr      r0, [r8, #0x28]          @ 023896E8 280098e5
    bl       sub_023890EC             @ 023896EC 7efeffeb
    ldr      r0, [pc, #0x994]         @ 023896F0 94099fe5
    sub      fp, r0, #0x10000         @ 023896F4 01b840e2
    b        loc_0238A028             @ 023896F8 4a0200ea
loc_023896FC:
    mov      r0, r8                   @ 023896FC 0800a0e1
    mov      sb, #0                   @ 02389700 0090a0e3
    mov      r4, #1                   @ 02389704 0140a0e3
    bl       sub_02388BFC             @ 02389708 3bfdffeb
    mov      r6, r0                   @ 0238970C 0060a0e1
    cmp      r6, #0xa2                @ 02389710 a20056e3
    bne      loc_02389730             @ 02389714 0500001a
    mov      r0, r8                   @ 02389718 0800a0e1
    bl       sub_02388BFC             @ 0238971C 36fdffeb
    mov      r6, r0                   @ 02389720 0060a0e1
    ldrb     r0, [r8]                 @ 02389724 0000d8e5
    lsl      r0, r0, #0x19            @ 02389728 800ca0e1
    lsr      r4, r0, #0x1f            @ 0238972C a04fa0e1
loc_02389730:
    cmp      r6, #0xa0                @ 02389730 a00056e3
    bne      loc_0238974C             @ 02389734 0400001a
    mov      r0, r8                   @ 02389738 0800a0e1
    bl       sub_02388BFC             @ 0238973C 2efdffeb
    mov      r6, r0                   @ 02389740 0060a0e1
    mov      r5, #3                   @ 02389744 0350a0e3
    mov      sb, #1                   @ 02389748 0190a0e3
loc_0238974C:
    cmp      r6, #0xa1                @ 0238974C a10056e3
    bne      loc_02389768             @ 02389750 0400001a
    mov      r0, r8                   @ 02389754 0800a0e1
    bl       sub_02388BFC             @ 02389758 27fdffeb
    mov      r6, r0                   @ 0238975C 0060a0e1
    mov      r5, #4                   @ 02389760 0450a0e3
    mov      sb, #1                   @ 02389764 0190a0e3
loc_02389768:
    tst      r6, #0x80                @ 02389768 800016e3
    bne      loc_023899E8             @ 0238976C 9d00001a
    mov      r0, r8                   @ 02389770 0800a0e1
    bl       sub_02388BFC             @ 02389774 20fdffeb
    str      r0, [sp, #0xc]           @ 02389778 0c008de5
    mov      r2, r5                   @ 0238977C 0520a0e1
    cmp      sb, #0                   @ 02389780 000059e3
    moveq    r2, #2                   @ 02389784 0220a003
    mov      r0, r8                   @ 02389788 0800a0e1
    mov      r1, r7                   @ 0238978C 0710a0e1
    bl       sub_02389180             @ 02389790 7afeffeb
    cmp      r4, #0                   @ 02389794 000054e3
    mov      r4, r0                   @ 02389798 0040a0e1
    ldrsb    r0, [r8, #0x13]          @ 0238979C d301d8e1
    add      sb, r6, r0               @ 023897A0 009086e0
    beq      loc_0238A028             @ 023897A4 1f02000a
    cmp      sb, #0                   @ 023897A8 000059e3
    movlt    sb, #0                   @ 023897AC 0090a0b3
    blt      sub_023897BC             @ 023897B0 010000ba
    cmp      sb, #0x7f                @ 023897B4 7f0059e3
    movgt    sb, #0x7f                @ 023897B8 7f90a0c3

@ ======================================================================
@ sub_023897BC  [arm]  addr=0x023897BC size=0x8DC  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0238A194, sub_02388268, sub_02388288, thunk_023882A4, sub_023882AC, sub_02389180, sub_02388BFC, sub_02389150 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_023897BC:
    .arm
    ldrb     r1, [r8]                 @ 023897BC 0010d8e5
    lsl      r0, r1, #0x1d            @ 023897C0 810ea0e1
    lsrs     r0, r0, #0x1f            @ 023897C4 a00fb0e1
    bne      loc_023899BC             @ 023897C8 7b00001a
    ldr      r0, [sp, #8]             @ 023897CC 08009de5
    cmp      r0, #0                   @ 023897D0 000050e3
    beq      loc_023899BC             @ 023897D4 7800000a
    lsl      r0, r1, #0x1c            @ 023897D8 010ea0e1
    mov      r6, #0                   @ 023897DC 0060a0e3
    lsrs     r0, r0, #0x1f            @ 023897E0 a00fb0e1
    ldrne    r6, [r8, #0x3c]          @ 023897E4 3c609815
    cmpne    r6, #0                   @ 023897E8 00005613
    strbne   sb, [r6, #8]             @ 023897EC 0890c615
    ldrne    r0, [sp, #0xc]           @ 023897F0 0c009d15
    strbne   r0, [r6, #9]             @ 023897F4 0900c615
    cmp      r6, #0                   @ 023897F8 000056e3
    bne      loc_023898F0             @ 023897FC 3b00001a
    ldr      r0, [r7, #0x20]          @ 02389800 200097e5
    ldrh     r1, [r8, #2]             @ 02389804 b210d8e1
    mov      r2, sb                   @ 02389808 0920a0e1
    add      r3, sp, #0x16            @ 0238980C 16308de2
    bl       sub_0238A194             @ 02389810 5f0200eb
    cmp      r0, #0                   @ 02389814 000050e3
    beq      loc_023899BC             @ 02389818 6700000a
    ldrb     r0, [sp, #0x16]          @ 0238981C 1600dde5
    cmp      r0, #4                   @ 02389820 040050e3
    bhi      loc_023899BC             @ 02389824 6400008a
    add      r0, pc, r0, lsl #1       @ 02389828 80008fe0
    ldrh     r0, [r0, #4]             @ 0238982C b400d0e1
    add      pc, pc, r0               @ 02389830 00f08fe0
    .word    0x00080184          @ 02389834
    .word    0x00180010          @ 02389838
    .word    0x00060008          @ 0238983C
    .word    0xE59F1844          @ 02389840
    .word    0xEA000002          @ 02389844
    .word    0xE3A01C3F          @ 02389848
    .word    0xEA000000          @ 0238984C
    .word    0xE3A01903          @ 02389850
    .word    0xE1D801BE          @ 02389854
    .word    0xE59F3830          @ 02389858
    .word    0xE58D8000          @ 0238985C
    .word    0xE5D82000          @ 02389860
    .word    0xE0010000          @ 02389864
    .word    0xE1A02C02          @ 02389868
    .word    0xE5D76004          @ 0238986C
    .word    0xE5D81012          @ 02389870
    .word    0xE1A02FA2          @ 02389874
    .word    0xE0861001          @ 02389878
    .word    0xEBFFFA98          @ 0238987C
    .word    0xE1B06000          @ 02389880
    .word    0x0A00004C          @ 02389884
    .word    0xE5D80000          @ 02389888
    .word    0xE1A00E00          @ 0238988C
    .word    0xE1B00FA0          @ 02389890
    .word    0x11A0300B          @ 02389894
    .word    0x1A000002          @ 02389898
    .word    0xE1A03004          @ 0238989C
    .word    0xE3540000          @ 023898A0
    .word    0xD1A0300B          @ 023898A4
    .word    0xE59D200C          @ 023898A8
    .word    0xE5971020          @ 023898AC
    .word    0xE1A00006          @ 023898B0
    .word    0xE58D1000          @ 023898B4
    .word    0xE28D1016          @ 023898B8
    .word    0xE58D1004          @ 023898BC
    .word    0xE1A01009          @ 023898C0
    .word    0xEB000294          @ 023898C4
    .word    0xE3500000          @ 023898C8
    .word    0x1A000004          @ 023898CC
    .word    0xE3A00000          @ 023898D0
    .word    0xE5C60022          @ 023898D4
    .word    0xE1A00006          @ 023898D8
    .word    0xEBFFFAF3          @ 023898DC
    .word    0xEA000035          @ 023898E0
    .word    0xE598003C          @ 023898E4
    .word    0xE5860050          @ 023898E8
    .word    0xE588603C          @ 023898EC
loc_023898F0:
    ldrb     r1, [r8, #0xe]           @ 023898F0 0e10d8e5
    cmp      r1, #0xff                @ 023898F4 ff0051e3
    beq      loc_02389904             @ 023898F8 0100000a
    mov      r0, r6                   @ 023898FC 0600a0e1
    bl       sub_02388268             @ 02389900 58faffeb
loc_02389904:
    ldrb     r1, [r8, #0xf]           @ 02389904 0f10d8e5
    cmp      r1, #0xff                @ 02389908 ff0051e3
    beq      loc_02389918             @ 0238990C 0100000a
    mov      r0, r6                   @ 02389910 0600a0e1
    bl       sub_02388288             @ 02389914 5bfaffeb
loc_02389918:
    ldrb     r1, [r8, #0x10]          @ 02389918 1010d8e5
    cmp      r1, #0xff                @ 0238991C ff0051e3
    beq      loc_0238992C             @ 02389920 0100000a
    mov      r0, r6                   @ 02389924 0600a0e1
    bl       thunk_023882A4           @ 02389928 5dfaffeb
loc_0238992C:
    ldrb     r1, [r8, #0x11]          @ 0238992C 1110d8e5
    cmp      r1, #0xff                @ 02389930 ff0051e3
    beq      loc_02389940             @ 02389934 0100000a
    mov      r0, r6                   @ 02389938 0600a0e1
    bl       sub_023882AC             @ 0238993C 5afaffeb
loc_02389940:
    ldrsh    r0, [r8, #0x16]          @ 02389940 f601d8e1
    strh     r0, [r6, #0x32]          @ 02389944 b203c6e1
    ldrb     r0, [r8]                 @ 02389948 0000d8e5
    lsl      r0, r0, #0x1a            @ 0238994C 000da0e1
    lsrs     r0, r0, #0x1f            @ 02389950 a00fb0e1
    ldrbne   r0, [r8, #0x14]          @ 02389954 1400d815
    ldrshne  r1, [r6, #0x32]          @ 02389958 f213d611
    subne    r0, r0, sb               @ 0238995C 09004010
    lslne    r0, r0, #0x16            @ 02389960 000ba011
    addne    r0, r1, r0, asr #16      @ 02389964 40088110
    strhne   r0, [r6, #0x32]          @ 02389968 b203c611
    ldrb     r0, [r8, #0x15]          @ 0238996C 1500d8e5
    cmp      r0, #0                   @ 02389970 000050e3
    bne      loc_02389998             @ 02389974 0700001a
    mov      r0, r4                   @ 02389978 0400a0e1
    cmp      r4, #0                   @ 0238997C 000054e3
    movle    r0, fp                   @ 02389980 0b00a0d1
    str      r0, [r6, #0x18]          @ 02389984 180086e5
    ldrb     r0, [r6, #3]             @ 02389988 0300d6e5
    bic      r0, r0, #4               @ 0238998C 0400c0e3
    strb     r0, [r6, #3]             @ 02389990 0300c6e5
    b        loc_023899B4             @ 02389994 060000ea
loc_02389998:
    mul      r1, r0, r0               @ 02389998 900001e0
    ldrsh    r0, [r6, #0x32]          @ 0238999C f203d6e1
    cmp      r0, #0                   @ 023899A0 000050e3
    rsblt    r0, r0, #0               @ 023899A4 000060b2
    mul      r0, r1, r0               @ 023899A8 910000e0
    asr      r0, r0, #0xb             @ 023899AC c005a0e1
    str      r0, [r6, #0x18]          @ 023899B0 180086e5
loc_023899B4:
    mov      r0, #0                   @ 023899B4 0000a0e3
    str      r0, [r6, #0x14]          @ 023899B8 140086e5
loc_023899BC:
    strb     sb, [r8, #0x14]          @ 023899BC 1490c8e5
    ldrb     r0, [r8]                 @ 023899C0 0000d8e5
    lsl      r0, r0, #0x1e            @ 023899C4 000fa0e1
    lsrs     r0, r0, #0x1f            @ 023899C8 a00fb0e1
    beq      loc_0238A028             @ 023899CC 9501000a
    str      r4, [r8, #0x20]          @ 023899D0 204088e5
    cmp      r4, #0                   @ 023899D4 000054e3
    ldrbeq   r0, [r8]                 @ 023899D8 0000d805
    orreq    r0, r0, #0x10            @ 023899DC 10008003
    strbeq   r0, [r8]                 @ 023899E0 0000c805
    b        loc_0238A028             @ 023899E4 8f0100ea
loc_023899E8:
    and      r0, r6, #0xf0            @ 023899E8 f00006e2
    cmp      r0, #0xc0                @ 023899EC c00050e3
    bgt      loc_02389A1C             @ 023899F0 090000ca
    bge      loc_02389B60             @ 023899F4 590000aa
    cmp      r0, #0x90                @ 023899F8 900050e3
    bgt      loc_02389A10             @ 023899FC 030000ca
    bge      loc_02389A88             @ 02389A00 200000aa
    cmp      r0, #0x80                @ 02389A04 800050e3
    beq      loc_02389A40             @ 02389A08 0c00000a
    b        loc_0238A028             @ 02389A0C 850100ea
loc_02389A10:
    cmp      r0, #0xb0                @ 02389A10 b00050e3
    beq      loc_02389DDC             @ 02389A14 f000000a
    b        loc_0238A028             @ 02389A18 820100ea
loc_02389A1C:
    cmp      r0, #0xe0                @ 02389A1C e00050e3
    bgt      loc_02389A34             @ 02389A20 030000ca
    bge      loc_02389D88             @ 02389A24 d70000aa
    cmp      r0, #0xd0                @ 02389A28 d00050e3
    beq      loc_02389B60             @ 02389A2C 4b00000a
    b        loc_0238A028             @ 02389A30 7c0100ea
loc_02389A34:
    cmp      r0, #0xf0                @ 02389A34 f00050e3
    beq      loc_02389F8C             @ 02389A38 5301000a
    b        loc_0238A028             @ 02389A3C 790100ea
loc_02389A40:
    mov      r2, r5                   @ 02389A40 0520a0e1
    cmp      sb, #0                   @ 02389A44 000059e3
    moveq    r2, #2                   @ 02389A48 0220a003
    mov      r0, r8                   @ 02389A4C 0800a0e1
    mov      r1, r7                   @ 02389A50 0710a0e1
    bl       sub_02389180             @ 02389A54 c9fdffeb
    cmp      r4, #0                   @ 02389A58 000054e3
    beq      loc_0238A028             @ 02389A5C 7101000a
    cmp      r6, #0x80                @ 02389A60 800056e3
    beq      loc_02389A74             @ 02389A64 0200000a
    cmp      r6, #0x81                @ 02389A68 810056e3
    beq      loc_02389A7C             @ 02389A6C 0200000a
    b        loc_0238A028             @ 02389A70 6c0100ea
loc_02389A74:
    str      r0, [r8, #0x20]          @ 02389A74 200088e5
    b        loc_0238A028             @ 02389A78 6a0100ea
loc_02389A7C:
    cmp      r0, #0x10000             @ 02389A7C 010850e3
    strhlt   r0, [r8, #2]             @ 02389A80 b200c8b1
    b        loc_0238A028             @ 02389A84 670100ea
loc_02389A88:
    cmp      r6, #0x93                @ 02389A88 930056e3
    beq      loc_02389AA4             @ 02389A8C 0400000a
    cmp      r6, #0x94                @ 02389A90 940056e3
    beq      loc_02389B04             @ 02389A94 1a00000a
    cmp      r6, #0x95                @ 02389A98 950056e3
    beq      loc_02389B1C             @ 02389A9C 1e00000a
    b        loc_0238A028             @ 02389AA0 600100ea
loc_02389AA4:
    mov      r0, r8                   @ 02389AA4 0800a0e1
    bl       sub_02388BFC             @ 02389AA8 53fcffeb
    mov      r6, r0                   @ 02389AAC 0060a0e1
    mov      r0, r8                   @ 02389AB0 0800a0e1
    bl       sub_02389150             @ 02389AB4 a5fdffeb
    cmp      r4, #0                   @ 02389AB8 000054e3
    mov      sb, r0                   @ 02389ABC 0090a0e1
    beq      loc_0238A028             @ 02389AC0 5801000a
    mov      r1, r6                   @ 02389AC4 0610a0e1
    mov      r0, r7                   @ 02389AC8 0700a0e1
    bl       sub_023893B0             @ 02389ACC 37feffeb
    movs     r4, r0                   @ 02389AD0 0040b0e1
    cmpne    r4, r8                   @ 02389AD4 08005411
    beq      loc_0238A028             @ 02389AD8 5201000a
    mov      r1, r7                   @ 02389ADC 0710a0e1
    mov      r2, fp                   @ 02389AE0 0b20a0e1
    bl       sub_02389314             @ 02389AE4 0afeffeb
    mov      r0, r4                   @ 02389AE8 0400a0e1
    bl       sub_0238937C             @ 02389AEC 22feffeb
    mov      r0, r4                   @ 02389AF0 0400a0e1
    mov      r2, sb                   @ 02389AF4 0920a0e1
    ldr      r1, [r8, #0x24]          @ 02389AF8 241098e5
    bl       sub_02389304             @ 02389AFC 00feffeb
    b        loc_0238A028             @ 02389B00 480100ea
loc_02389B04:
    mov      r0, r8                   @ 02389B04 0800a0e1
    bl       sub_02389150             @ 02389B08 90fdffeb
    cmp      r4, #0                   @ 02389B0C 000054e3
    ldrne    r1, [r8, #0x24]          @ 02389B10 24109815
    addne    r0, r1, r0               @ 02389B14 00008110
    b        loc_02389FD0             @ 02389B18 2c0100ea
loc_02389B1C:
    mov      r0, r8                   @ 02389B1C 0800a0e1
    bl       sub_02389150             @ 02389B20 8afdffeb
    cmp      r4, #0                   @ 02389B24 000054e3
    beq      loc_0238A028             @ 02389B28 3e01000a
    ldrb     r1, [r8, #0x3b]          @ 02389B2C 3b10d8e5
    cmp      r1, #3                   @ 02389B30 030051e3
    bhs      loc_0238A028             @ 02389B34 3b01002a
    add      r1, r8, r1, lsl #2       @ 02389B38 011188e0
    ldr      r2, [r8, #0x28]          @ 02389B3C 282098e5
    str      r2, [r1, #0x2c]          @ 02389B40 2c2081e5
    ldrb     r1, [r8, #0x3b]          @ 02389B44 3b10d8e5
    add      r1, r1, #1               @ 02389B48 011081e2
    strb     r1, [r8, #0x3b]          @ 02389B4C 3b10c8e5
    ldr      r1, [r8, #0x24]          @ 02389B50 241098e5
    add      r0, r1, r0               @ 02389B54 000081e0
    str      r0, [r8, #0x28]          @ 02389B58 280088e5
    b        loc_0238A028             @ 02389B5C 310100ea
loc_02389B60:
    mov      r2, r5                   @ 02389B60 0520a0e1
    cmp      sb, #0                   @ 02389B64 000059e3
    moveq    r2, #0                   @ 02389B68 0020a003
    mov      r0, r8                   @ 02389B6C 0800a0e1
    mov      r1, r7                   @ 02389B70 0710a0e1
    bl       sub_02389180             @ 02389B74 81fdffeb
    cmp      r4, #0                   @ 02389B78 000054e3
    strb     r0, [sp, #0x14]          @ 02389B7C 1400cde5
    beq      loc_0238A028             @ 02389B80 2801000a
    sub      r1, r6, #0xc0            @ 02389B84 c01046e2
    cmp      r1, #0x17                @ 02389B88 170051e3
    bhi      loc_0238A028             @ 02389B8C 2501008a
    add      r1, pc, r1, lsl #1       @ 02389B90 81108fe0
    ldrh     r1, [r1, #4]             @ 02389B94 b410d1e1
    add      pc, pc, r1               @ 02389B98 01f08fe0
    .word    0x002C01B8          @ 02389B9C
    .word    0x01A00044          @ 02389BA0
    .word    0x005001AC          @ 02389BA4
    .word    0x0068005C          @ 02389BA8
    .word    0x016C0124          @ 02389BAC
    .word    0x0098008C          @ 02389BB0
    .word    0x00B000A4          @ 02389BB4
    .word    0x00800188          @ 02389BB8
    .word    0x00C800BC          @ 02389BBC
    .word    0x00E000D4          @ 02389BC0
    .word    0x003800EC          @ 02389BC4
    .word    0x015801C8          @ 02389BC8
    .word    0xE20000FF          @ 02389BCC
    .word    0xE5C80004          @ 02389BD0
    .word    0xEA000113          @ 02389BD4
    .word    0xE20000FF          @ 02389BD8
    .word    0xE5C80005          @ 02389BDC
    .word    0xEA000110          @ 02389BE0
    .word    0xE20000FF          @ 02389BE4
    .word    0xE5C70005          @ 02389BE8
    .word    0xEA00010D          @ 02389BEC
    .word    0xE20000FF          @ 02389BF0
    .word    0xE5C80007          @ 02389BF4
    .word    0xEA00010A          @ 02389BF8
    .word    0xE20000FF          @ 02389BFC
    .word    0xE5C80012          @ 02389C00
    .word    0xEA000107          @ 02389C04
    .word    0xE20000FF          @ 02389C08
    .word    0xE1A00F80          @ 02389C0C
    .word    0xE5D81000          @ 02389C10
    .word    0xE3C11002          @ 02389C14
    .word    0xE1810F20          @ 02389C18
    .thumb
loc_02389C1C:
    lsls     r0, r3, #3               @ 02389C1C d800
    and.w    r0, r0, pc, ror #3       @ 02389C1E 00eaff00
    b        loc_0238A026             @ 02389C22 00e2
    .word    0xE5C80015          @ 02389C24
    .word    0xEA0000FE          @ 02389C28
    .word    0xE20000FF          @ 02389C2C
    .word    0xE5C8001A          @ 02389C30
    .word    0xEA0000FB          @ 02389C34
    .word    0xE20000FF          @ 02389C38
    .word    0xE5C80019          @ 02389C3C
    .word    0xEA0000F8          @ 02389C40
    .word    0xE20000FF          @ 02389C44
    .word    0xE5C80018          @ 02389C48
    .word    0xEA0000F5          @ 02389C4C
    .word    0xE20000FF          @ 02389C50
    .word    0xE5C8001B          @ 02389C54
    .word    0xEA0000F2          @ 02389C58
    .word    0xE20000FF          @ 02389C5C
    .word    0xE5C8000E          @ 02389C60
    .word    0xEA0000EF          @ 02389C64
    .word    0xE20000FF          @ 02389C68
    .word    0xE5C8000F          @ 02389C6C
    .word    0xEA0000EC          @ 02389C70
    .word    0xE20000FF          @ 02389C74
    .word    0xE5C80010          @ 02389C78
    .word    0xEA0000E9          @ 02389C7C
    .word    0xE20000FF          @ 02389C80
    .word    0xE5C80011          @ 02389C84
    .word    0xEA0000E6          @ 02389C88
    .word    0xE5D8103B          @ 02389C8C
    .word    0xE3510003          @ 02389C90
    .word    0x2A0000E3          @ 02389C94
    .word    0xE0882101          @ 02389C98
    .word    0xE20010FF          @ 02389C9C
    .word    0xE5980028          @ 02389CA0
    .word    0xE582002C          @ 02389CA4
    .word    0xE5D8003B          @ 02389CA8
    .word    0xE0880000          @ 02389CAC
    .word    0xE5C01038          @ 02389CB0
    .word    0xE5D8003B          @ 02389CB4
    .word    0xE2800001          @ 02389CB8
    .word    0xE5C8003B          @ 02389CBC
    .word    0xEA0000D8          @ 02389CC0
    .word    0xE20000FF          @ 02389CC4
    .word    0xE1A01F80          @ 02389CC8
    .word    0xE5D82000          @ 02389CCC
    .word    0xE1A00008          @ 02389CD0
    .word    0xE3C22008          @ 02389CD4
    .word    0xE1821E21          @ 02389CD8
    .word    0xE5C81000          @ 02389CDC
    .word    0xE1A01007          @ 02389CE0
    .word    0xE1A0200B          @ 02389CE4
    .word    0xEBFFFD89          @ 02389CE8
    .word    0xE1A00008          @ 02389CEC
    .word    0xEBFFFDA1          @ 02389CF0
    .word    0xEA0000CB          @ 02389CF4
    .word    0xE20020FF          @ 02389CF8
    .word    0xE1A00008          @ 02389CFC
    .word    0xE1A01007          @ 02389D00
    .word    0xEB000103          @ 02389D04
    .word    0xEA0000C6          @ 02389D08
    .word    0xE20010FF          @ 02389D0C
    .word    0xE1D801D3          @ 02389D10
    .word    0xE0810000          @ 02389D14
    .word    0xE5C80014          @ 02389D18
    .word    0xE5D80000          @ 02389D1C
    .word    0xE3800020          @ 02389D20
    .word    0xEA000096          @ 02389D24
    .word    0xE20000FF          @ 02389D28
    .word    0xE1A00F80          @ 02389D2C
    .word    0xE5D81000          @ 02389D30
    .word    0xE3C11020          @ 02389D34
    .word    0xE1810D20          @ 02389D38
    .word    0xEA000090          @ 02389D3C
    .word    0xE1DD01D4          @ 02389D40
    .word    0xE5C80013          @ 02389D44
    .word    0xEA0000B6          @ 02389D48
    .word    0xE1DD01D4          @ 02389D4C
    .word    0xE5C80006          @ 02389D50
    .word    0xEA0000B3          @ 02389D54
    .word    0xE20000FF          @ 02389D58
    .word    0xE2400040          @ 02389D5C
    .word    0xE5C80008          @ 02389D60
    .word    0xEA0000AF          @ 02389D64
    .word    0xE59F1324          @ 02389D68
    .word    0xE5911000          @ 02389D6C
    .word    0xE3510000          @ 02389D70
    .word    0x0A0000AB          @ 02389D74
    .word    0xE20010FF          @ 02389D78
    .word    0xE1A00007          @ 02389D7C
    .word    0xEB0000C4          @ 02389D80
    .word    0xEA0000A7          @ 02389D84
    .arm
loc_02389D88:
    mov      r2, r5                   @ 02389D88 0520a0e1
    cmp      sb, #0                   @ 02389D8C 000059e3
    moveq    r2, #1                   @ 02389D90 0120a003
    mov      r0, r8                   @ 02389D94 0800a0e1
    mov      r1, r7                   @ 02389D98 0710a0e1
    bl       sub_02389180             @ 02389D9C f7fcffeb
    lsl      r0, r0, #0x10            @ 02389DA0 0008a0e1
    cmp      r4, #0                   @ 02389DA4 000054e3
    asr      r0, r0, #0x10            @ 02389DA8 4008a0e1
    beq      loc_0238A028             @ 02389DAC 9d00000a
    cmp      r6, #0xe0                @ 02389DB0 e00056e3
    beq      loc_02389DD4             @ 02389DB4 0600000a
    cmp      r6, #0xe1                @ 02389DB8 e10056e3
    beq      loc_02389DCC             @ 02389DBC 0200000a
    cmp      r6, #0xe3                @ 02389DC0 e30056e3
    strheq   r0, [r8, #0x16]          @ 02389DC4 b601c801
    b        loc_0238A028             @ 02389DC8 960000ea
loc_02389DCC:
    strh     r0, [r7, #0x18]          @ 02389DCC b801c7e1
    b        loc_0238A028             @ 02389DD0 940000ea
loc_02389DD4:
    strh     r0, [r8, #0x1c]          @ 02389DD4 bc01c8e1
    b        loc_0238A028             @ 02389DD8 920000ea
loc_02389DDC:
    mov      r0, r8                   @ 02389DDC 0800a0e1
    bl       sub_02388BFC             @ 02389DE0 85fbffeb
    cmp      sb, #0                   @ 02389DE4 000059e3
    mov      r2, r5                   @ 02389DE8 0520a0e1
    mov      sb, r0                   @ 02389DEC 0090a0e1
    moveq    r2, #1                   @ 02389DF0 0120a003
    mov      r0, r8                   @ 02389DF4 0800a0e1
    mov      r1, r7                   @ 02389DF8 0710a0e1
    bl       sub_02389180             @ 02389DFC dffcffeb
    lsl      r0, r0, #0x10            @ 02389E00 0008a0e1
    mov      r1, sb                   @ 02389E04 0910a0e1
    asr      sb, r0, #0x10            @ 02389E08 4098a0e1
    mov      r0, r7                   @ 02389E0C 0700a0e1
    bl       sub_0238A098             @ 02389E10 a00000eb
    cmp      r4, #0                   @ 02389E14 000054e3
    mov      r4, r0                   @ 02389E18 0040a0e1
    cmpne    r4, #0                   @ 02389E1C 00005413
    beq      loc_0238A028             @ 02389E20 8000000a
    sub      r0, r6, #0xb0            @ 02389E24 b00046e2
    cmp      r0, #0xd                 @ 02389E28 0d0050e3
    bhi      loc_0238A028             @ 02389E2C 7d00008a
    add      r0, pc, r0, lsl #1       @ 02389E30 80008fe0
    ldrh     r0, [r0, #4]             @ 02389E34 b400d0e1
    add      pc, pc, r0               @ 02389E38 00f08fe0
    .word    0x00200018          @ 02389E3C
    .word    0x0038002C          @ 02389E40
    .word    0x00600048          @ 02389E44
    .word    0x01E80084          @ 02389E48
    .word    0x00D000BC          @ 02389E4C
    .word    0x00F800E4          @ 02389E50
    .word    0x0120010C          @ 02389E54
    .word    0xE1C490B0          @ 02389E58
    .word    0xEA000071          @ 02389E5C
    .word    0xE1D400F0          @ 02389E60
    .word    0xE0800009          @ 02389E64
    .word    0xEA000021          @ 02389E68
    .word    0xE1D400F0          @ 02389E6C
    .word    0xE0400009          @ 02389E70
    .word    0xEA00001E          @ 02389E74
    .word    0xE1D400F0          @ 02389E78
    .word    0xE0010990          @ 02389E7C
    .word    0xE1C410B0          @ 02389E80
    .word    0xEA000067          @ 02389E84
    .word    0xE3590000          @ 02389E88
    .word    0x0A000065          @ 02389E8C
    .word    0xE1A01009          @ 02389E90
    .word    0xE1D400F0          @ 02389E94
    .word    0xEBFFE668          @ 02389E98
    .word    0xEA000014          @ 02389E9C
    .word    0xE3590000          @ 02389EA0
    .hword   0x00F0              @ 02389EA4
    .thumb
loc_02389EA6:
    adr      r1, #0x350               @ 02389EA6 d4a1
    lsrs     r0, r2, #4               @ 02389EA8 1009
    adr      r1, #0x280               @ 02389EAA a0a1
    lsls     r0, r6, #2               @ 02389EAC b000
    adr      r1, #0x310               @ 02389EAE c4a1
    asrs     r0, r6, #3               @ 02389EB0 f010
    cbz      r4, #0x2389eea           @ 02389EB2 d4b1
    movs     r0, r0                   @ 02389EB4 0000
    sxtb     r1, r5                   @ 02389EB6 69b2
    lsls     r1, r2, #1               @ 02389EB8 5100
    cbz      r0, #0x2389ee6           @ 02389EBA a0b1
    lsls     r0, r6, #2               @ 02389EBC b000
    cbz      r4, #0x2389ef2           @ 02389EBE c4b1
    lsls     r0, r3, #1               @ 02389EC0 5800
    and.w    r0, r0, r0               @ 02389EC2 00ea0000
    b        loc_0238A57C             @ 02389EC6 59e3
    .word    0xB2690000          @ 02389EC8
    .word    0xB1A00800          @ 02389ECC
    .word    0xE3A06000          @ 02389ED0
    .word    0xB1A09840          @ 02389ED4
    .word    0xB3A06001          @ 02389ED8
    .word    0xEBFFF675          @ 02389EDC
    .word    0xE2891001          @ 02389EE0
    .word    0xE0010190          @ 02389EE4
    .word    0xE1A00841          @ 02389EE8
    .word    0xE3560000          @ 02389EEC
    .word    0x12600000          @ 02389EF0
    .word    0xE1C400B0          @ 02389EF4
    .word    0xEA00004A          @ 02389EF8
    .word    0xE1D400F0          @ 02389EFC
    .word    0xE1500009          @ 02389F00
    .word    0x03A00001          @ 02389F04
    .word    0x13A00000          @ 02389F08
    .word    0xEA000017          @ 02389F0C
    .word    0xE1D400F0          @ 02389F10
    .word    0xE1500009          @ 02389F14
    .word    0xA3A00001          @ 02389F18
    .word    0xB3A00000          @ 02389F1C
    .word    0xEA000012          @ 02389F20
    .word    0xE1D400F0          @ 02389F24
    .word    0xE1500009          @ 02389F28
    .word    0xC3A00001          @ 02389F2C
    .word    0xD3A00000          @ 02389F30
    .word    0xEA00000D          @ 02389F34
    .word    0xE1D400F0          @ 02389F38
    .word    0xE1500009          @ 02389F3C
    .word    0xD3A00001          @ 02389F40
    .word    0xC3A00000          @ 02389F44
    .word    0xEA000008          @ 02389F48
    .word    0xE1D400F0          @ 02389F4C
    .word    0xE1500009          @ 02389F50
    .word    0xB3A00001          @ 02389F54
    .word    0xA3A00000          @ 02389F58
    .word    0xEA000003          @ 02389F5C
    .word    0xE1D400F0          @ 02389F60
    .word    0xE1500009          @ 02389F64
    .word    0x13A00001          @ 02389F68
    .word    0x03A00000          @ 02389F6C
    .word    0xE5D81000          @ 02389F70
    .word    0xE20000FF          @ 02389F74
    .word    0xE1A00F80          @ 02389F78
    .word    0xE3C11040          @ 02389F7C
    .word    0xE1810CA0          @ 02389F80
    .word    0xE5C80000          @ 02389F84
    .word    0xEA000026          @ 02389F88
    .arm
loc_02389F8C:
    cmp      r4, #0                   @ 02389F8C 000054e3
    beq      loc_0238A028             @ 02389F90 2400000a
    sub      r0, r6, #0xfc            @ 02389F94 fc0046e2
    cmp      r0, #3                   @ 02389F98 030050e3
    bhi      loc_0238A028             @ 02389F9C 2100008a
    add      r0, pc, r0, lsl #1       @ 02389FA0 80008fe0
    ldrh     r0, [r0, #4]             @ 02389FA4 b400d0e1
    add      pc, pc, r0               @ 02389FA8 00f08fe0
    .word    0x00040028          @ 02389FAC
    .word    0x00700078          @ 02389FB0
    .word    0xE5D8003B          @ 02389FB4
    .word    0xE3500000          @ 02389FB8
    .word    0x12400001          @ 02389FBC
    .word    0x15C8003B          @ 02389FC0
    .word    0x120000FF          @ 02389FC4
    .word    0x10880100          @ 02389FC8
    .word    0x1590002C          @ 02389FCC
loc_02389FD0:
    strne    r0, [r8, #0x28]          @ 02389FD0 28008815
    b        loc_0238A028             @ 02389FD4 130000ea
    .word    0xE5D8003B          @ 02389FD8
    .word    0xE3500000          @ 02389FDC
    .word    0x0A000010          @ 02389FE0
    .word    0xE0881000          @ 02389FE4
    .word    0xE5D10037          @ 02389FE8
    .word    0xE3500000          @ 02389FEC
    .word    0x0A000005          @ 02389FF0
    .word    0xE2400001          @ 02389FF4
    .word    0xE21000FF          @ 02389FF8
    .word    0x05D8003B          @ 02389FFC
    .word    0x02400001          @ 0238A000
    .word    0x05C8003B          @ 0238A004
    .word    0x0A000006          @ 0238A008
    .word    0xE5C10037          @ 0238A00C
    .word    0xE5D8003B          @ 0238A010
    .word    0xE0880100          @ 0238A014
    .word    0xE5900028          @ 0238A018
    .word    0xEAFFFECD          @ 0238A01C
    .word    0xE3E00000          @ 0238A020
    .hword   0x0007              @ 0238A024
    .thumb
loc_0238A026:
    and.w    r0, r0, r0, asr #32      @ 0238A026 00ea2000
    b        loc_02389B5E             @ 0238A02A 98e5
    .arm
    cmp      r0, #0                   @ 0238A02C 000050e3
    bne      loc_0238A044             @ 0238A030 0300001a
    ldrb     r0, [r8]                 @ 0238A034 0000d8e5
    lsl      r0, r0, #0x1b            @ 0238A038 800da0e1
    lsrs     r0, r0, #0x1f            @ 0238A03C a00fb0e1
    beq      loc_023896FC             @ 0238A040 adfdff0a
loc_0238A044:
    mov      r0, #0                   @ 0238A044 0000a0e3
loc_0238A048:
    cmp      r0, #0                   @ 0238A048 000050e3
    moveq    r0, #1                   @ 0238A04C 0100a003
    streq    r0, [sp, #0x10]          @ 0238A050 10008d05
    beq      loc_0238A064             @ 0238A054 0200000a
    mov      r0, r7                   @ 0238A058 0700a0e1
    mov      r1, sl                   @ 0238A05C 0a10a0e1
    bl       sub_023893DC             @ 0238A060 ddfcffeb
loc_0238A064:
    add      sl, sl, #1               @ 0238A064 01a08ae2
    cmp      sl, #0x10                @ 0238A068 10005ae3
    blt      sub_02389640             @ 0238A06C 73fdffba
    ldr      r0, [sp, #0x10]          @ 0238A070 10009de5
    cmp      r0, #0                   @ 0238A074 000050e3
    moveq    r0, #1                   @ 0238A078 0100a003
    movne    r0, #0                   @ 0238A07C 0000a013
    add      sp, sp, #0x24            @ 0238A080 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0238A084 f04fbde8
    bx       lr                       @ 0238A088 1eff2fe1
    .word    0x0000FFFF          @ 0238A08C
    .word    0x03801188          @ 0238A090
    .word    0x0380851C          @ 0238A094

@ ======================================================================
@ sub_0238A098  [arm]  addr=0x0238A098 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A098:
    .arm
    ldr      r2, [pc, #0x34]          @ 0238A098 34209fe5
    ldr      r3, [r2]                 @ 0238A09C 003092e5
    cmp      r3, #0                   @ 0238A0A0 000053e3
    moveq    r0, #0                   @ 0238A0A4 0000a003
    bxeq     lr                       @ 0238A0A8 1eff2f01
    cmp      r1, #0x10                @ 0238A0AC 100051e3
    ldrblt   r2, [r0, #1]             @ 0238A0B0 0120d0b5
    .thumb
    adds     r0, #0x20                @ 0238A0B4 2030
    uxth     r3, r0                   @ 0238A0B6 83b2
    movs     r4, r4                   @ 0238A0B8 2400
    cbz      r0, #0x238a126           @ 0238A0BA a0b3
    adds     r0, #0x92                @ 0238A0BC 9230
    add      sp, #0x80                @ 0238A0BE 20b0
    lsls     r1, r0, #2               @ 0238A0C0 8100
    sub      sp, #0                   @ 0238A0C2 80b0
    cmp      r6, #0x26                @ 0238A0C4 262e
    adr      r2, #0x20c               @ 0238A0C6 83a2
    movs     r0, r2                   @ 0238A0C8 1000
    adr      r2, #0x104               @ 0238A0CA 41a2
    lsls     r0, r0, #2               @ 0238A0CC 8000
    adr      r0, #0x208               @ 0238A0CE 82a0
    vrhadd.u16 d14, d14, d31            @ 0238A0D0 1eff2fe1
    strh     r0, [r7, #0x28]          @ 0238A0D4 3885
    lsls     r0, r0, #0xe             @ 0238A0D6 8003

@ ======================================================================
@ thunk_0238A0D8  [thumb]  addr=0x0238A0D8 size=0x40  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238A0D8:
    .thumb
    adds     r0, #0x34                @ 0238A0D8 3430
    b        loc_02389C1C             @ 0238A0DA 9fe5
    .word    0xE3A00000          @ 0238A0DC
    .word    0xEA000007          @ 0238A0E0
    .word    0xE7D31300          @ 0238A0E4
    .word    0xE1A02F81          @ 0238A0E8
    .word    0xE1B02FA2          @ 0238A0EC
    .word    0x03C11001          @ 0238A0F0
    .word    0x03811001          @ 0238A0F4
    .word    0x07C31300          @ 0238A0F8
    .word    0x012FFF1E          @ 0238A0FC
    .word    0xE2800001          @ 0238A100
    .word    0xE3500020          @ 0238A104
    .word    0xBAFFFFF5          @ 0238A108
    .word    0xE3E00000          @ 0238A10C
    .word    0xE12FFF1E          @ 0238A110
    .word    0x03808CBC          @ 0238A114

@ ======================================================================
@ sub_0238A118  [arm]  addr=0x0238A118 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A118:
    .arm
    push     {r4, lr}                 @ 0238A118 10402de9
    mov      r4, r0                   @ 0238A11C 0040a0e1
    cmp      r2, #3                   @ 0238A120 030052e3
    bhi      loc_0238A18C             @ 0238A124 1800008a
    add      r2, pc, r2, lsl #1       @ 0238A128 82208fe0
    ldrh     r2, [r2, #4]             @ 0238A12C b420d2e1
    add      pc, pc, r2               @ 0238A130 02f08fe0
    .hword   0x0004              @ 0238A134
    .thumb
loc_0238A136:
    movs     r4, r2                   @ 0238A136 1400
    movs     r0, r4                   @ 0238A138 2000
    movs     r0, r7                   @ 0238A13A 3800
    movs     r0, r0                   @ 0238A13C 0000
    b        loc_02389CEA             @ 0238A13E d4e5
    .word    0xE3C00004          @ 0238A140
    .word    0xE5C40000          @ 0238A144
    .word    0xEA00000F          @ 0238A148
    .word    0xE5D40000          @ 0238A14C
    .word    0xE3800004          @ 0238A150
    .word    0xEAFFFFFA          @ 0238A154
    .word    0xE5D43000          @ 0238A158
    .word    0xE3E02000          @ 0238A15C
    .word    0xE3833004          @ 0238A160
    .word    0xE5C43000          @ 0238A164
    .word    0xEBFFFC69          @ 0238A168
    .word    0xEA000006          @ 0238A16C
    .word    0xE5D43000          @ 0238A170
    .word    0xE3A0207F          @ 0238A174
    .word    0xE3833004          @ 0238A178
    .word    0xE5C43000          @ 0238A17C
    .word    0xEBFFFC63          @ 0238A180
    .word    0xE1A00004          @ 0238A184
    .word    0xEBFFFC7B          @ 0238A188
    .arm
loc_0238A18C:
    pop      {r4, lr}                 @ 0238A18C 1040bde8
    bx       lr                       @ 0238A190 1eff2fe1

@ ======================================================================
@ sub_0238A194  [arm]  addr=0x0238A194 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_023879CC, sub_0238A1CC, thunk_023879D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A194:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0238A194 f8402de9
    movs     r7, r1                   @ 0238A198 0170b0e1
    mov      r6, r0                   @ 0238A19C 0060a0e1
    mov      r5, r2                   @ 0238A1A0 0250a0e1
    mov      r4, r3                   @ 0238A1A4 0340a0e1
    movmi    r0, #0                   @ 0238A1A8 0000a043
    bmi      loc_0238A2D4             @ 0238A1AC 4800004a
    bl       thunk_023879CC           @ 0238A1B0 05f6ffeb
    ldr      r0, [r6, #0x38]          @ 0238A1B4 380096e5
    cmp      r7, r0                   @ 0238A1B8 000057e1
    blo      sub_0238A1CC             @ 0238A1BC 0200003a
loc_0238A1C0:
    bl       thunk_023879D0           @ 0238A1C0 02f6ffeb
    mov      r0, #0                   @ 0238A1C4 0000a0e3
    b        loc_0238A2D4             @ 0238A1C8 410000ea

@ ======================================================================
@ sub_0238A1CC  [arm]  addr=0x0238A1CC size=0x110  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A1CC:
    .arm
    add      r0, r6, r7, lsl #2       @ 0238A1CC 070186e0
    ldr      r1, [r0, #0x3c]          @ 0238A1D0 3c1090e5
    and      r0, r1, #0xff            @ 0238A1D4 ff0001e2
    strb     r1, [r4]                 @ 0238A1D8 0010c4e5
    cmp      r0, #0x11                @ 0238A1DC 110050e3
    bhi      loc_0238A2C8             @ 0238A1E0 3800008a
    add      r0, pc, r0, lsl #1       @ 0238A1E4 80008fe0
    ldrh     r0, [r0, #4]             @ 0238A1E8 b400d0e1
    add      pc, pc, r0               @ 0238A1EC 00f08fe0
    .word    0x002000D4          @ 0238A1F0
    .word    0x00200020          @ 0238A1F4
    .word    0x00200020          @ 0238A1F8
    .word    0x00D400D4          @ 0238A1FC
    .word    0x00D400D4          @ 0238A200
    .word    0x00D400D4          @ 0238A204
    .word    0x00D400D4          @ 0238A208
    .word    0x00D400D4          @ 0238A20C
    .word    0x00880040          @ 0238A210
    .word    0xE0863421          @ 0238A214
    .word    0xE2842002          @ 0238A218
    .word    0xE3A01005          @ 0238A21C
    .word    0xE0D300B2          @ 0238A220
    .word    0xE2511001          @ 0238A224
    .word    0xE0C200B2          @ 0238A228
    .word    0x1AFFFFFB          @ 0238A22C
    .word    0xEA000025          @ 0238A230
    .word    0xE7D60421          @ 0238A234
    .word    0xE0862421          @ 0238A238
    .word    0xE5D21001          @ 0238A23C
    .word    0xE1550000          @ 0238A240
    .word    0xBA000001          @ 0238A244
    .word    0xE1550001          @ 0238A248
    .word    0xDA000000          @ 0238A24C
    .word    0xEAFFFFDA          @ 0238A250
    .word    0xE0451000          @ 0238A254
    .word    0xE3A0000C          @ 0238A258
    .word    0xE0202091          @ 0238A25C
    .word    0xE2802002          @ 0238A260
    .word    0xE3A01006          @ 0238A264
    .word    0xE0D200B2          @ 0238A268
    .word    0xE2511001          @ 0238A26C
    .word    0xE0C400B2          @ 0238A270
    .word    0x1AFFFFFB          @ 0238A274
    .word    0xEA000013          @ 0238A278
    .word    0xE0862421          @ 0238A27C
    .word    0xE3A01000          @ 0238A280
    .word    0xEA000003          @ 0238A284
    .word    0xE2811001          @ 0238A288
    .word    0xE3510008          @ 0238A28C
    .word    0xBA000000          @ 0238A290
    .word    0xEAFFFFC9          @ 0238A294
    .word    0xE7D20001          @ 0238A298
    .word    0xE1550000          @ 0238A29C
    .word    0xCAFFFFF8          @ 0238A2A0
    .word    0xE3A0000C          @ 0238A2A4
    .word    0xE0202091          @ 0238A2A8
    .word    0xE2802008          @ 0238A2AC
    .word    0xE3A01006          @ 0238A2B0
    .word    0xE0D200B2          @ 0238A2B4
    .word    0xE2511001          @ 0238A2B8
    .word    0xE0C400B2          @ 0238A2BC
    .word    0x1AFFFFFB          @ 0238A2C0
    .word    0xEA000000          @ 0238A2C4
loc_0238A2C8:
    b        loc_0238A1C0             @ 0238A2C8 bcffffea
    .word    0xEBFFF5BF          @ 0238A2CC
    .word    0xE3A00001          @ 0238A2D0
loc_0238A2D4:
    pop      {r3, r4, r5, r6, r7, lr} @ 0238A2D4 f840bde8
    bx       lr                       @ 0238A2D8 1eff2fe1

@ ======================================================================
@ sub_0238A2DC  [arm]  addr=0x0238A2DC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_023879CC, thunk_023879D0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238A2DC:
    .arm
    push     {r3, r4, r5, lr}         @ 0238A2DC 38402de9
    mov      r5, r0                   @ 0238A2E0 0050a0e1
    mov      r4, r1                   @ 0238A2E4 0140a0e1
    bl       thunk_023879CC           @ 0238A2E8 b7f5ffeb
    add      r0, r5, r4, lsl #2       @ 0238A2EC 040185e0
    ldr      r4, [r0, #0x3c]          @ 0238A2F0 3c4090e5
    cmp      r4, #0                   @ 0238A2F4 000054e3
    beq      loc_0238A308             @ 0238A2F8 0200000a
    cmp      r4, #0x2000000           @ 0238A2FC 020454e3
    addlo    r4, r5, r4               @ 0238A300 04408530
    b        loc_0238A30C             @ 0238A304 000000ea
loc_0238A308:
    mov      r4, #0                   @ 0238A308 0040a0e3
loc_0238A30C:
    bl       thunk_023879D0           @ 0238A30C aff5ffeb
    mov      r0, r4                   @ 0238A310 0400a0e1
    pop      {r3, r4, r5, lr}         @ 0238A314 3840bde8
    bx       lr                       @ 0238A318 1eff2fe1

@ ======================================================================
@ sub_0238A31C  [arm]  addr=0x0238A31C size=0x184  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02388268, sub_02388288, thunk_023882A4, sub_023882AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238A31C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0238A31C f8432de9
    ldr      r5, [sp, #0x24]          @ 0238A320 24509de5
    mov      r8, r1                   @ 0238A324 0180a0e1
    ldrb     r4, [r5, #0xa]           @ 0238A328 0a40d5e5
    ldrb     r1, [r5]                 @ 0238A32C 0010d5e5
    cmp      r4, #0xff                @ 0238A330 ff0054e3
    mov      r6, r3                   @ 0238A334 0360a0e1
    mov      sb, r0                   @ 0238A338 0090a0e1
    mov      r7, r2                   @ 0238A33C 0270a0e1
    mvneq    r6, #0                   @ 0238A340 0060e003
    moveq    r4, #0                   @ 0238A344 0040a003
    cmp      r1, #4                   @ 0238A348 040051e3
    bhi      loc_0238A3FC             @ 0238A34C 2a00008a
    add      r0, pc, r1, lsl #1       @ 0238A350 81008fe0
    ldrh     r0, [r0, #4]             @ 0238A354 b400d0e1
    add      pc, pc, r0               @ 0238A358 00f08fe0
    .word    0x0008009C          @ 0238A35C
    .word    0x008C0078          @ 0238A360
    .word    0x00060008          @ 0238A364
    .word    0xE3510001          @ 0238A368
    .word    0x1A00000E          @ 0238A36C
    .word    0xE59D2020          @ 0238A370
    .word    0xE1D500B4          @ 0238A374
    .word    0xE1D510B2          @ 0238A378
    .word    0xE0820180          @ 0238A37C
    .word    0xE5900018          @ 0238A380
    .word    0xE3500000          @ 0238A384
    .word    0x03A01000          @ 0238A388
    .word    0x0A000009          @ 0238A38C
    .word    0xE5902038          @ 0238A390
    .word    0xE1510002          @ 0238A394
    .word    0x23A01000          @ 0238A398
    .word    0x2A000005          @ 0238A39C
    .word    0xEBFFFFCD          @ 0238A3A0
    .word    0xE1A01000          @ 0238A3A4
    .word    0xEA000002          @ 0238A3A8
    .word    0xE1D510B4          @ 0238A3AC
    .word    0xE1D500B2          @ 0238A3B0
    .word    0xE1801801          @ 0238A3B4
    .word    0xE3510000          @ 0238A3B8
    .word    0x03A00000          @ 0238A3BC
    .word    0x0A00000E          @ 0238A3C0
    .word    0xE1A00009          @ 0238A3C4
    .word    0xE1A03006          @ 0238A3C8
    .word    0xE281200C          @ 0238A3CC
    .word    0xEBFFF747          @ 0238A3D0
    .word    0xEA000009          @ 0238A3D4
    .word    0xE1D510B2          @ 0238A3D8
    .word    0xE1A00009          @ 0238A3DC
    .word    0xE1A02006          @ 0238A3E0
    .word    0xEBFFF751          @ 0238A3E4
    .word    0xEA000004          @ 0238A3E8
    .word    0xE1A00009          @ 0238A3EC
    .word    0xE1A01006          @ 0238A3F0
    .word    0xEBFFF760          @ 0238A3F4
    .word    0xEA000000          @ 0238A3F8
loc_0238A3FC:
    mov      r0, #0                   @ 0238A3FC 0000a0e3
    cmp      r0, #0                   @ 0238A400 000050e3
    moveq    r0, #0                   @ 0238A404 0000a003
    beq      loc_0238A45C             @ 0238A408 1300000a
    strb     r8, [sb, #8]             @ 0238A40C 0880c9e5
    ldrb     r1, [r5, #6]             @ 0238A410 0610d5e5
    mov      r0, sb                   @ 0238A414 0900a0e1
    strb     r1, [sb, #5]             @ 0238A418 0510c9e5
    strb     r7, [sb, #9]             @ 0238A41C 0970c9e5
    ldrb     r1, [r5, #7]             @ 0238A420 0710d5e5
    bl       sub_02388268             @ 0238A424 8ff7ffeb
    ldrb     r1, [r5, #8]             @ 0238A428 0810d5e5
    mov      r0, sb                   @ 0238A42C 0900a0e1
    bl       sub_02388288             @ 0238A430 94f7ffeb
    ldrb     r1, [r5, #9]             @ 0238A434 0910d5e5
    mov      r0, sb                   @ 0238A438 0900a0e1
    bl       thunk_023882A4           @ 0238A43C 98f7ffeb
    mov      r0, sb                   @ 0238A440 0900a0e1
    mov      r1, r4                   @ 0238A444 0410a0e1
    bl       sub_023882AC             @ 0238A448 97f7ffeb
    ldrb     r1, [r5, #0xb]           @ 0238A44C 0b10d5e5
    mov      r0, #1                   @ 0238A450 0100a0e3
    sub      r1, r1, #0x40            @ 0238A454 401041e2
    strb     r1, [sb, #0xa]           @ 0238A458 0a10c9e5
loc_0238A45C:
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 0238A45C f843bde8
    bx       lr                       @ 0238A460 1eff2fe1
    .word    0xE59FC014          @ 0238A464
    .word    0xE3A03024          @ 0238A468
    .word    0xE59CC000          @ 0238A46C
    .word    0xE023C390          @ 0238A470
    .word    0xE0830081          @ 0238A474
    .word    0xE1C022B0          @ 0238A478
    .word    0xE12FFF1E          @ 0238A47C
    .word    0x03808538          @ 0238A480
    .word    0xE59F2010          @ 0238A484
    .word    0xE5922000          @ 0238A488
    .word    0xE0820080          @ 0238A48C
    .word    0xE2800C02          @ 0238A490
    .word    0xE1C016B0          @ 0238A494
    .word    0xE12FFF1E          @ 0238A498
    .word    0x03808538          @ 0238A49C

@ ======================================================================
@ sub_0238A4A0  [arm]  addr=0x0238A4A0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A4A0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0238A4A0 f8402de9
    ldr      r0, [pc, #0x78]          @ 0238A4A4 78009fe5
    mov      r4, #0                   @ 0238A4A8 0040a0e3
    ldr      r0, [r0]                 @ 0238A4AC 000090e5
    mov      r5, r4                   @ 0238A4B0 0450a0e1
    cmp      r0, #0                   @ 0238A4B4 000050e3
    beq      loc_0238A51C             @ 0238A4B8 1700000a
    mov      r7, r4                   @ 0238A4BC 0470a0e1
    mov      r6, #1                   @ 0238A4C0 0160a0e3

@ ======================================================================
@ sub_0238A4C4  [arm]  addr=0x0238A4C4 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02387560, sub_0238A4C4, sub_02387B24
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A4C4:
    .arm
    mov      r0, r7                   @ 0238A4C4 0700a0e1
    bl       sub_02387560             @ 0238A4C8 24f4ffeb
    cmp      r0, #0                   @ 0238A4CC 000050e3
    lslne    r0, r6, r7               @ 0238A4D0 1607a011
    lslne    r0, r0, #0x10            @ 0238A4D4 0008a011
    add      r7, r7, #1               @ 0238A4D8 017087e2
    orrne    r4, r4, r0, lsr #16      @ 0238A4DC 20488411
    cmp      r7, #0x10                @ 0238A4E0 100057e3
    blt      sub_0238A4C4             @ 0238A4E4 f6ffffba
    mov      r0, #0                   @ 0238A4E8 0000a0e3
    bl       sub_02387B24             @ 0238A4EC 8cf5ffeb
    cmp      r0, #0                   @ 0238A4F0 000050e3
    mov      r0, #1                   @ 0238A4F4 0100a0e3
    orrne    r5, r5, #1               @ 0238A4F8 01508513
    bl       sub_02387B24             @ 0238A4FC 88f5ffeb
    cmp      r0, #0                   @ 0238A500 000050e3
    ldr      r0, [pc, #0x18]          @ 0238A504 18009fe5
    orrne    r5, r5, #2               @ 0238A508 02508513
    ldr      r1, [r0]                 @ 0238A50C 001090e5
    strh     r4, [r1, #8]             @ 0238A510 b840c1e1
    ldr      r0, [r0]                 @ 0238A514 000090e5
    strh     r5, [r0, #0xa]           @ 0238A518 ba50c0e1
loc_0238A51C:
    pop      {r3, r4, r5, r6, r7, lr} @ 0238A51C f840bde8
    bx       lr                       @ 0238A520 1eff2fe1
    .word    0x03808538          @ 0238A524

@ ======================================================================
@ sub_0238A528  [arm]  addr=0x0238A528 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A528:
    .arm
    ldr      r1, [pc, #0x20]          @ 0238A528 20109fe5
    mov      r3, #0                   @ 0238A52C 0030a0e3
    mov      r2, r3                   @ 0238A530 0320a0e1

@ ======================================================================
@ sub_0238A534  [arm]  addr=0x0238A534 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0238A534
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A534:
    .arm
    add      r0, r1, r3, lsl #6       @ 0238A534 030381e0
    strb     r2, [r0, #0xf80]         @ 0238A538 802fc0e5
    add      r3, r3, #1               @ 0238A53C 013083e2
    strb     r2, [r0, #0xf81]         @ 0238A540 812fc0e5
    cmp      r3, #8                   @ 0238A544 080053e3
    blt      sub_0238A534             @ 0238A548 f9ffffba
    bx       lr                       @ 0238A54C 1eff2fe1
    .word    0x0380853C          @ 0238A550

@ ======================================================================
@ sub_0238A554  [arm]  addr=0x0238A554 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238A554:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0238A554 f0412de9
    ldr      ip, [pc, #0x54]          @ 0238A558 54c09fe5
    ldr      r5, [sp, #0x18]          @ 0238A55C 18509de5
    ldrb     r4, [ip, r0, lsl #6]     @ 0238A560 0043dce7
    mov      r8, r1                   @ 0238A564 0180a0e1
    mov      r7, r2                   @ 0238A568 0270a0e1
    mov      r6, r3                   @ 0238A56C 0360a0e1
    cmp      r4, #0                   @ 0238A570 000054e3
    add      r4, ip, r0, lsl #6       @ 0238A574 00438ce0
    beq      loc_0238A58C             @ 0238A578 0300000a
    .thumb
loc_0238A57C:
    movs     r4, r2                   @ 0238A57C 1400
    b        loc_0238AA8A             @ 0238A57E 84e2
    .word    0xEBFFEED5          @ 0238A580
    .word    0xE3A00000          @ 0238A584
    .word    0xE5C40000          @ 0238A588
    .arm
loc_0238A58C:
    str      r8, [r4, #4]             @ 0238A58C 048084e5
    str      r7, [r4, #8]             @ 0238A590 087084e5
    str      r6, [r4, #0xc]           @ 0238A594 0c6084e5
    ldr      r0, [sp, #0x1c]          @ 0238A598 1c009de5
    str      r5, [r4, #0x10]          @ 0238A59C 105084e5
    strb     r0, [r4, #1]             @ 0238A5A0 0100c4e5
    mov      r0, #0                   @ 0238A5A4 0000a0e3
    .thumb
loc_0238A5A8:
    movs     r2, r0                   @ 0238A5A8 0200
    b        loc_0238A136             @ 0238A5AA c4e5
    .word    0xE8BD41F0          @ 0238A5AC
    .word    0xE12FFF1E          @ 0238A5B0
    .word    0x038094BC          @ 0238A5B4

@ ======================================================================
@ sub_0238A5B8  [arm]  addr=0x0238A5B8 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: timer_023860DC, sub_02385EC8, timer_02385FF8, timer_02385D38, timer_02386068
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238A5B8:
    .arm
    push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} @ 0238A5B8 fe432de9
    ldr      r1, [pc, #0xa0]          @ 0238A5BC a0109fe5
    mov      sb, r0                   @ 0238A5C0 0090a0e1
    ldrb     r0, [r1, sb, lsl #6]     @ 0238A5C4 0903d1e7
    add      r8, r1, sb, lsl #6       @ 0238A5C8 098381e0
    cmp      r0, #0                   @ 0238A5CC 000050e3
    beq      loc_0238A5E4             @ 0238A5D0 0300000a
    add      r0, r8, #0x14            @ 0238A5D4 140088e2
    bl       timer_023860DC           @ 0238A5D8 bfeeffeb
    mov      r0, #0                   @ 0238A5DC 0000a0e3
    strb     r0, [r8]                 @ 0238A5E0 0000c8e5
loc_0238A5E4:
    ldrb     r1, [r8, #1]             @ 0238A5E4 0110d8e5
    ldr      r7, [r8, #0xc]           @ 0238A5E8 0c7098e5
    ldr      r6, [r8, #0x10]          @ 0238A5EC 106098e5
    add      r0, r8, #0x14            @ 0238A5F0 140088e2
    ldr      r5, [r8, #4]             @ 0238A5F4 045098e5
    ldr      r4, [r8, #8]             @ 0238A5F8 084098e5
    orr      sb, sb, r1, lsl #8       @ 0238A5FC 019489e1
    bl       sub_02385EC8             @ 0238A600 30eeffeb
    cmp      r6, #0                   @ 0238A604 000056e3
    cmpeq    r7, #0                   @ 0238A608 00005703
    bne      loc_0238A62C             @ 0238A60C 0600001a
    ldr      r3, [pc, #0x50]          @ 0238A610 50309fe5
    mov      r1, r5                   @ 0238A614 0510a0e1
    mov      r2, r4                   @ 0238A618 0420a0e1
    add      r0, r8, #0x14            @ 0238A61C 140088e2
    str      sb, [sp]                 @ 0238A620 00908de5
    bl       timer_02385FF8           @ 0238A624 73eeffeb
    b        loc_0238A654             @ 0238A628 090000ea
loc_0238A62C:
    bl       timer_02385D38           @ 0238A62C c1edffeb
    ldr      r2, [pc, #0x30]          @ 0238A630 30209fe5
    adds     r0, r5, r0               @ 0238A634 000095e0
    stmib    sp, {r2, sb}             @ 0238A638 04028de9
    adc      r2, r4, r1               @ 0238A63C 0120a4e0
    mov      r1, r0                   @ 0238A640 0010a0e1
    mov      r3, r7                   @ 0238A644 0730a0e1
    add      r0, r8, #0x14            @ 0238A648 140088e2
    str      r6, [sp]                 @ 0238A64C 00608de5
    bl       timer_02386068           @ 0238A650 84eeffeb
loc_0238A654:
    mov      r0, #1                   @ 0238A654 0100a0e3
    strb     r0, [r8]                 @ 0238A658 0000c8e5
    pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} @ 0238A65C fe43bde8
    bx       lr                       @ 0238A660 1eff2fe1
    .word    0x038094BC          @ 0238A664
    .word    0x038023C8          @ 0238A668

@ ======================================================================
@ timer_0238A66C  [arm]  addr=0x0238A66C size=0x40  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_023860DC
@   - Called from 0 known site(s)
@ ======================================================================
timer_0238A66C:
    .arm
    push     {r4, lr}                 @ 0238A66C 10402de9
    ldr      r2, [pc, #0x30]          @ 0238A670 30209fe5
    ldrb     r1, [r2, r0, lsl #6]     @ 0238A674 0013d2e7
    add      r4, r2, r0, lsl #6       @ 0238A678 004382e0
    cmp      r1, #0                   @ 0238A67C 000051e3
    beq      loc_0238A6A0             @ 0238A680 0600000a
    add      r0, r4, #0x14            @ 0238A684 140084e2
    bl       timer_023860DC           @ 0238A688 93eeffeb
    ldrb     r1, [r4, #1]             @ 0238A68C 0110d4e5
    mov      r0, #0                   @ 0238A690 0000a0e3
    add      r1, r1, #1               @ 0238A694 011081e2
    strb     r1, [r4, #1]             @ 0238A698 0110c4e5
    strb     r0, [r4]                 @ 0238A69C 0000c4e5
loc_0238A6A0:
    pop      {r4, lr}                 @ 0238A6A0 1040bde8
    bx       lr                       @ 0238A6A4 1eff2fe1
    .word    0x038094BC          @ 0238A6A8

@ ======================================================================
@ ipc_0238A6AC  [arm]  addr=0x0238A6AC size=0x74  category=ipc (inferred)
@   - Contains a loop
@   - Calls: ipc_02386EC8, thunk_0238A720
@   - Called from 0 known site(s)
@ ======================================================================
ipc_0238A6AC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0238A6AC f8402de9
    ldr      r1, [pc, #0x70]          @ 0238A6B0 70109fe5
    mov      r5, r0                   @ 0238A6B4 0050a0e1
    lsl      r0, r5, #0x18            @ 0238A6B8 050ca0e1
    add      r4, r1, r0, lsr #18      @ 0238A6BC 204981e0
    ldrb     r0, [r4, #1]             @ 0238A6C0 0100d4e5
    lsr      r1, r5, #8               @ 0238A6C4 2514a0e1
    and      r1, r1, #0xff            @ 0238A6C8 ff1001e2
    cmp      r1, r0                   @ 0238A6CC 000051e1
    bne      thunk_0238A720           @ 0238A6D0 1200001a
    ldrb     r0, [r4, #2]             @ 0238A6D4 0200d4e5
    mov      r7, #7                   @ 0238A6D8 0770a0e3
    cmp      r0, #0xff                @ 0238A6DC ff0050e3
    addlo    r0, r0, #1               @ 0238A6E0 01008032
    strblo   r0, [r4, #2]             @ 0238A6E4 0200c435
    mov      r6, #0                   @ 0238A6E8 0060a0e3
    b        loc_0238A714             @ 0238A6EC 080000ea
loc_0238A6F0:
    mov      r0, r7                   @ 0238A6F0 0700a0e1
    mov      r1, r5                   @ 0238A6F4 0510a0e1
    mov      r2, r6                   @ 0238A6F8 0620a0e1
    bl       ipc_02386EC8             @ 0238A6FC f1f1ffeb
    cmp      r0, #0                   @ 0238A700 000050e3
    blt      thunk_0238A720           @ 0238A704 050000ba
    ldrb     r0, [r4, #2]             @ 0238A708 0200d4e5
    sub      r0, r0, #1               @ 0238A70C 010040e2
    strb     r0, [r4, #2]             @ 0238A710 0200c4e5
loc_0238A714:
    ldrb     r0, [r4, #2]             @ 0238A714 0200d4e5
    cmp      r0, #0                   @ 0238A718 000050e3
    bne      loc_0238A6F0             @ 0238A71C f3ffff1a

@ ======================================================================
@ thunk_0238A720  [arm]  addr=0x0238A720 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238A720:
    .arm
    pop      {r3, r4, r5, r6, r7, lr} @ 0238A720 f840bde8
    bx       lr                       @ 0238A724 1eff2fe1
    .word    0x038094BC          @ 0238A728

@ ======================================================================
@ sub_0238A72C  [arm]  addr=0x0238A72C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02384EEC, sub_02386E58
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238A72C:
    .arm
    push     {r3, lr}                 @ 0238A72C 08402de9
    ldr      r0, [pc, #0x28]          @ 0238A730 28009fe5
    ldr      r1, [pc, #0x28]          @ 0238A734 28109fe5
    mov      r2, #8                   @ 0238A738 0820a0e3
    bl       sub_02384EEC             @ 0238A73C eae9ffeb
    ldr      r1, [pc, #0x20]          @ 0238A740 20109fe5
    mov      r0, #7                   @ 0238A744 0700a0e3
    bl       sub_02386E58             @ 0238A748 c2f1ffeb
    ldr      r0, [pc, #0x18]          @ 0238A74C 18009fe5
    mov      r1, #0                   @ 0238A750 0010a0e3
    str      r1, [r0]                 @ 0238A754 001080e5
    pop      {r3, lr}                 @ 0238A758 0840bde8
    bx       lr                       @ 0238A75C 1eff2fe1
    .word    0x038096BC          @ 0238A760
    .word    0x038096DC          @ 0238A764
    .word    0x03802AF8          @ 0238A768
    .word    0x03808538          @ 0238A76C

