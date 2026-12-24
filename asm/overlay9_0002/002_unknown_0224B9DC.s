@ FILE 002_unknown_0224B9DC.s  addr=0x0224B9DC-0x0224F760  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0224B9DC  [arm]  addr=0x0224B9DC size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224B9DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224B9DC:
    .arm
    cmp      r3, #5                   @ 0224B9DC 050053e3
    beq      sub_0224BDC4             @ 0224B9E0 f700000a
    sub      r0, r3, #1               @ 0224B9E4 010043e2
    lsl      r0, r0, #0x18            @ 0224B9E8 000ca0e1
    asr      r3, r0, #0x18            @ 0224B9EC 403ca0e1
    ldrsb    r0, [r4, r3]             @ 0224B9F0 d30094e1
    cmp      r0, #0                   @ 0224B9F4 000050e3
    blt      sub_0224B9DC             @ 0224B9F8 f7ffffba
    b        loc_0224B9C0             @ 0224B9FC efffffea
loc_0224BA00:
    bl       thunk_0207A3E0           @ 0224BA00 76baf8eb
    tst      r0, #0x10                @ 0224BA04 100010e3
    beq      loc_0224BA8C             @ 0224BA08 1f00000a
    .thumb
    asrs     r0, r0, #0x20            @ 0224BA0C 0010
    b        loc_0224B542             @ 0224BA0E 98e5
    .word    0xE5D10519          @ 0224BA10
    .word    0xE3500005          @ 0224BA14
    .word    0x32811C05          @ 0224BA18
    .word    0x33A00000          @ 0224BA1C
    .word    0x31C102B4          @ 0224BA20
loc_0224BA24:
    lsrs     r5, r0, #0x10            @ 0224BA24 050c
    movs     r2, #0x81                @ 0224BA26 8122
    strh     r4, [r6, r2]             @ 0224BA28 b452
    movs     r1, #0xc0                @ 0224BA2A c021
    movs     r0, #0                   @ 0224BA2C 0020
    b        loc_0224B562             @ 0224BA2E 98e5
    .word    0xE2820C05          @ 0224BA30
    .word    0xE1D012F4          @ 0224BA34
    .word    0xE1D031D9          @ 0224BA38
    .word    0xE3510000          @ 0224BA3C
    .word    0x1A000008          @ 0224BA40
    .word    0xE2830001          @ 0224BA44
    .word    0xE1A00C00          @ 0224BA48
    .word    0xE1A03C40          @ 0224BA4C
    .word    0xE3530004          @ 0224BA50
    .word    0xCA0000DA          @ 0224BA54
    .word    0xE19400D3          @ 0224BA58
    .word    0xE3500000          @ 0224BA5C
    .word    0xBAFFFFF7          @ 0224BA60
    .word    0xEAFFFFD5          @ 0224BA64
    .word    0xE2830001          @ 0224BA68
    .word    0xE1A00C00          @ 0224BA6C
    .word    0xE1A03C40          @ 0224BA70
    .word    0xE3530008          @ 0224BA74
    .word    0xAA0000D1          @ 0224BA78
    .word    0xE19400D3          @ 0224BA7C
    .word    0xE3500000          @ 0224BA80
    .word    0xBAFFFFF7          @ 0224BA84
    .word    0xEAFFFFCC          @ 0224BA88
    .arm
loc_0224BA8C:
    bl       thunk_0207A3E0           @ 0224BA8C 53baf8eb
    tst      r0, #0x40                @ 0224BA90 400010e3
    beq      loc_0224BB48             @ 0224BA94 2b00000a
    ldr      r1, [r8]                 @ 0224BA98 001098e5
    add      r0, r1, #0x500           @ 0224BA9C 050c81e2
    ldrsh    r0, [r0, #0x24]          @ 0224BAA0 f402d0e1
    cmp      r0, #0                   @ 0224BAA4 000050e3
    beq      sub_0224BDC4             @ 0224BAA8 c500000a
    mov      r3, #0                   @ 0224BAAC 0030a0e3
    mov      r2, r3                   @ 0224BAB0 0320a0e1

@ ======================================================================
@ sub_0224BAB4  [arm]  addr=0x0224BAB4 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224BAB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224BAB4:
    .arm
    ldrsb    r0, [r4, r2]             @ 0224BAB4 d20094e1
    add      r2, r2, #1               @ 0224BAB8 012082e2
    cmp      r0, #0                   @ 0224BABC 000050e3
    addge    r0, r3, #1               @ 0224BAC0 010083a2
    lslge    r0, r0, #0x18            @ 0224BAC4 000ca0a1
    asrge    r3, r0, #0x18            @ 0224BAC8 403ca0a1
    cmp      r2, #5                   @ 0224BACC 050052e3
    blt      sub_0224BAB4             @ 0224BAD0 f7ffffba
    cmp      r3, #0                   @ 0224BAD4 000053e3
    beq      sub_0224BDC4             @ 0224BAD8 b900000a
    add      r1, r1, #0x500           @ 0224BADC 051c81e2
    mov      r0, #0                   @ 0224BAE0 0000a0e3
    strh     r0, [r1, #0x24]          @ 0224BAE4 b402c1e1
    ldr      r1, [r8]                 @ 0224BAE8 001098e5
    mov      r3, #0                   @ 0224BAEC 0030a0e3
    add      r0, r1, #0x500           @ 0224BAF0 050c81e2
    ldrsb    r0, [r0, #0x19]          @ 0224BAF4 d901d0e1
    cmp      r0, #5                   @ 0224BAF8 050050e3
    moveq    r0, #2                   @ 0224BAFC 0200a003
    cmp      r0, #6                   @ 0224BB00 060050e3
    moveq    r0, #3                   @ 0224BB04 0300a003
    cmp      r0, #7                   @ 0224BB08 070050e3
    moveq    r0, #4                   @ 0224BB0C 0400a003
    strb     r0, [r1, #0x519]         @ 0224BB10 1905c1e5

@ ======================================================================
@ sub_0224BB14  [arm]  addr=0x0224BB14 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224BB14, sub_0224BDC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224BB14:
    .arm
    ldr      r2, [r8]                 @ 0224BB14 002098e5
    ldrb     r1, [r2, #0x519]         @ 0224BB18 1915d2e5
    ldrsb    r0, [r4, r1]             @ 0224BB1C d10094e1
    cmp      r0, #0                   @ 0224BB20 000050e3
    bge      loc_0224BB44             @ 0224BB24 060000aa
    cmp      r1, #0                   @ 0224BB28 000051e3
    subne    r0, r1, #1               @ 0224BB2C 01004112
    strbne   r0, [r2, #0x519]         @ 0224BB30 1905c215
    add      r3, r3, #1               @ 0224BB34 013083e2
    strbeq   sl, [r2, #0x519]         @ 0224BB38 19a5c205
    cmp      r3, #5                   @ 0224BB3C 050053e3
    blt      sub_0224BB14             @ 0224BB40 f3ffffba
loc_0224BB44:
    b        loc_0224B9C4             @ 0224BB44 9effffea
loc_0224BB48:
    mov      sl, #7                   @ 0224BB48 07a0a0e3
    bl       thunk_0207A3E0           @ 0224BB4C 23baf8eb
    tst      r0, #0x80                @ 0224BB50 800010e3
    beq      loc_0224BC0C             @ 0224BB54 2c00000a
    ldrsb    r0, [sp, #0x67]          @ 0224BB58 d706dde1
    cmp      r0, #0                   @ 0224BB5C 000050e3
    ldrsblt  r0, [sp, #0x68]          @ 0224BB60 d806ddb1
    cmplt    r0, #0                   @ 0224BB64 000050b3
    bge      loc_0224BB78             @ 0224BB68 020000aa
    ldrsb    r0, [sp, #0x69]          @ 0224BB6C d906dde1
    cmp      r0, #0                   @ 0224BB70 000050e3
    blt      sub_0224BDC4             @ 0224BB74 920000ba
loc_0224BB78:
    ldr      r0, [r8]                 @ 0224BB78 000098e5
    add      r0, r0, #0x500           @ 0224BB7C 050c80e2
    ldrsh    r1, [r0, #0x24]          @ 0224BB80 f412d0e1
    cmp      r1, #0                   @ 0224BB84 000051e3
    bne      sub_0224BDC4             @ 0224BB88 8d00001a
    strh     r5, [r0, #0x24]          @ 0224BB8C b452c0e1
    ldr      r1, [r8]                 @ 0224BB90 001098e5
    add      r0, r1, #0x500           @ 0224BB94 050c81e2
    ldrsb    r0, [r0, #0x19]          @ 0224BB98 d901d0e1
    cmp      r0, #2                   @ 0224BB9C 020050e3
    movle    r0, #5                   @ 0224BBA0 0500a0d3
    cmp      r0, #3                   @ 0224BBA4 030050e3
    moveq    r0, #6                   @ 0224BBA8 0600a003
    cmp      r0, #4                   @ 0224BBAC 040050e3
    moveq    r0, #7                   @ 0224BBB0 0700a003
    strb     r0, [r1, #0x519]         @ 0224BBB4 1905c1e5
    ldr      r2, [r8]                 @ 0224BBB8 002098e5
    mov      r0, #0                   @ 0224BBBC 0000a0e3
    ldrb     r1, [r2, #0x518]         @ 0224BBC0 1815d2e5
    add      r1, r1, #1               @ 0224BBC4 011081e2
    strb     r1, [r2, #0x518]         @ 0224BBC8 1815c2e5

@ ======================================================================
@ sub_0224BBCC  [arm]  addr=0x0224BBCC size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224BBCC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224BBCC:
    .arm
    ldr      r3, [r8]                 @ 0224BBCC 003098e5
    ldrb     r2, [r3, #0x519]         @ 0224BBD0 1925d3e5
    ldrsb    r1, [r4, r2]             @ 0224BBD4 d21094e1
    cmp      r1, #0                   @ 0224BBD8 000051e3
    bge      loc_0224BC04             @ 0224BBDC 080000aa
    sub      r1, r2, #1               @ 0224BBE0 011042e2
    strb     r1, [r3, #0x519]         @ 0224BBE4 1915c3e5
    ldr      r2, [r8]                 @ 0224BBE8 002098e5
    add      r0, r0, #1               @ 0224BBEC 010080e2
    ldrb     r1, [r2, #0x519]         @ 0224BBF0 1915d2e5
    cmp      r1, #5                   @ 0224BBF4 050051e3
    strblo   sl, [r2, #0x519]         @ 0224BBF8 19a5c235
    cmp      r0, #3                   @ 0224BBFC 030050e3
    blt      sub_0224BBCC             @ 0224BC00 f1ffffba
loc_0224BC04:
    mov      r0, #0                   @ 0224BC04 0000a0e3
    b        loc_0224B9D8             @ 0224BC08 72ffffea
loc_0224BC0C:
    bl       thunk_0207A3C0           @ 0224BC0C ebb9f8eb
    tst      r0, #1                   @ 0224BC10 010010e3
    bne      loc_0224BC20             @ 0224BC14 0100001a
    cmp      r7, #0                   @ 0224BC18 000057e3
    beq      loc_0224BD40             @ 0224BC1C 4700000a
loc_0224BC20:
    ldr      r1, [r8]                 @ 0224BC20 001098e5
    add      r0, r1, #0x500           @ 0224BC24 050c81e2
    ldrsb    r0, [r0, #0x1f]          @ 0224BC28 df01d0e1
    cmp      r0, #0                   @ 0224BC2C 000050e3
    bne      loc_0224BCB0             @ 0224BC30 1e00001a
    mov      r3, #0                   @ 0224BC34 0030a0e3
    mov      r2, r3                   @ 0224BC38 0320a0e1

@ ======================================================================
@ sub_0224BC3C  [arm]  addr=0x0224BC3C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224BC3C, sub_0224BC74
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224BC3C:
    .arm
    ldrsb    r0, [r4, r2]             @ 0224BC3C d20094e1
    add      r2, r2, #1               @ 0224BC40 012082e2
    cmp      r0, #0                   @ 0224BC44 000050e3
    addlt    r0, r3, #1               @ 0224BC48 010083b2
    lsllt    r0, r0, #0x18            @ 0224BC4C 000ca0b1
    asrlt    r3, r0, #0x18            @ 0224BC50 403ca0b1
    cmp      r2, #5                   @ 0224BC54 050052e3
    blt      sub_0224BC3C             @ 0224BC58 f7ffffba
    cmp      r3, #4                   @ 0224BC5C 040053e3
    blt      sub_0224BC74             @ 0224BC60 030000ba
    ldrb     r0, [r1, #0x519]         @ 0224BC64 1905d1e5
    cmp      r0, #5                   @ 0224BC68 050050e3
    bhs      sub_0224BC74             @ 0224BC6C 0000002a
    b        loc_0224BDBC             @ 0224BC70 510000ea

@ ======================================================================
@ sub_0224BC74  [arm]  addr=0x0224BC74 size=0xE8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224BC74:
    .arm
    mov      r0, #0x4b0               @ 0224BC74 4b0ea0e3
    str      r0, [r1, #0x500]         @ 0224BC78 000581e5
    ldr      r2, [r8]                 @ 0224BC7C 002098e5
    mov      r0, #1                   @ 0224BC80 0100a0e3
    ldrb     r1, [r2, #0x519]         @ 0224BC84 1915d2e5
    strb     r1, [r2, #0x51a]         @ 0224BC88 1a15c2e5
    bl       sub_0208C1D4             @ 0224BC8C 5001f9eb
    ldr      r1, [r8]                 @ 0224BC90 001098e5
    ldrb     r0, [r1, #0x51a]         @ 0224BC94 1a05d1e5
    cmp      r0, #5                   @ 0224BC98 050050e3
    lsl      r0, r0, #0x18            @ 0224BC9C 000ca0e1
    asr      r0, r0, #0x18            @ 0224BCA0 400ca0e1
    bhs      loc_0224BCAC             @ 0224BCA4 0000002a
    b        loc_0224BCE4             @ 0224BCA8 0d0000ea
loc_0224BCAC:
    b        loc_0224BD10             @ 0224BCAC 170000ea
loc_0224BCB0:
    mov      r0, #0x4b0               @ 0224BCB0 4b0ea0e3
    str      r0, [r1, #0x500]         @ 0224BCB4 000581e5
    ldr      r2, [r8]                 @ 0224BCB8 002098e5
    mov      r0, #1                   @ 0224BCBC 0100a0e3
    ldrb     r1, [r2, #0x519]         @ 0224BCC0 1915d2e5
    strb     r1, [r2, #0x51a]         @ 0224BCC4 1a15c2e5
    bl       sub_0208C1D4             @ 0224BCC8 4101f9eb
    ldr      r1, [r8]                 @ 0224BCCC 001098e5
    ldrb     r0, [r1, #0x51a]         @ 0224BCD0 1a05d1e5
    cmp      r0, #5                   @ 0224BCD4 050050e3
    lsl      r0, r0, #0x18            @ 0224BCD8 000ca0e1
    asr      r0, r0, #0x18            @ 0224BCDC 400ca0e1
    bhs      loc_0224BD10             @ 0224BCE0 0a00002a
loc_0224BCE4:
    cmp      r0, #2                   @ 0224BCE4 020050e3
    movle    r0, #5                   @ 0224BCE8 0500a0d3
    cmp      r0, #3                   @ 0224BCEC 030050e3
    moveq    r0, #6                   @ 0224BCF0 0600a003
    cmp      r0, #4                   @ 0224BCF4 040050e3
    moveq    r0, #7                   @ 0224BCF8 0700a003
    strb     r0, [r1, #0x51a]         @ 0224BCFC 1a05c1e5
    ldr      r0, [r8]                 @ 0224BD00 000098e5
    add      r0, r0, #0x500           @ 0224BD04 050c80e2
    strh     r5, [r0, #0x24]          @ 0224BD08 b452c0e1
    b        sub_0224BDC4             @ 0224BD0C 2c0000ea
loc_0224BD10:
    cmp      r0, #5                   @ 0224BD10 050050e3
    moveq    r0, #2                   @ 0224BD14 0200a003
    cmp      r0, #6                   @ 0224BD18 060050e3
    moveq    r0, #3                   @ 0224BD1C 0300a003
    cmp      r0, #7                   @ 0224BD20 070050e3
    moveq    r0, #4                   @ 0224BD24 0400a003
    strb     r0, [r1, #0x51a]         @ 0224BD28 1a05c1e5
    ldr      r0, [r8]                 @ 0224BD2C 000098e5
    add      r1, r0, #0x500           @ 0224BD30 051c80e2
    mov      r0, #0                   @ 0224BD34 0000a0e3
    strh     r0, [r1, #0x24]          @ 0224BD38 b402c1e1
    b        sub_0224BDC4             @ 0224BD3C 200000ea
loc_0224BD40:
    bl       thunk_0207A3C0           @ 0224BD40 9eb9f8eb
    tst      r0, #2                   @ 0224BD44 020010e3
    bne      loc_0224BD54             @ 0224BD48 0100001a
    cmp      fp, #0                   @ 0224BD4C 00005be3
    beq      sub_0224BDC4             @ 0224BD50 1b00000a
loc_0224BD54:
    mov      r3, #0                   @ 0224BD54 0030a0e3
    mov      r2, r3                   @ 0224BD58 0320a0e1

@ ======================================================================
@ sub_0224BD5C  [arm]  addr=0x0224BD5C size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224BD5C, sub_0225EAFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224BD5C:
    .arm
    mla      r1, r2, r6, sb           @ 0224BD5C 929621e0
    ldrsb    r0, [r1, #0x6e]          @ 0224BD60 de06d1e1
    cmp      r0, #0x10                @ 0224BD64 100050e3
    bge      loc_0224BD80             @ 0224BD68 040000aa
    ldr      r0, [r1, #0x34]          @ 0224BD6C 340091e5
    cmp      r0, #0                   @ 0224BD70 000050e3
    addne    r0, r3, #1               @ 0224BD74 01008312
    lslne    r0, r0, #0x18            @ 0224BD78 000ca011
    asrne    r3, r0, #0x18            @ 0224BD7C 403ca011
loc_0224BD80:
    add      r2, r2, #1               @ 0224BD80 012082e2
    cmp      r2, #6                   @ 0224BD84 060052e3
    blt      sub_0224BD5C             @ 0224BD88 f3ffffba
    cmp      r3, #0                   @ 0224BD8C 000053e3
    beq      loc_0224BDBC             @ 0224BD90 0900000a
    mov      r0, #2                   @ 0224BD94 0200a0e3
    bl       sub_0208C1D4             @ 0224BD98 0d01f9eb
    ldr      r0, [r8]                 @ 0224BD9C 000098e5
    ldr      r1, [pc, #0x1b8]         @ 0224BDA0 b8119fe5
    str      r1, [r0, #0x500]         @ 0224BDA4 001580e5
    ldr      r1, [r8]                 @ 0224BDA8 001098e5
    mov      r0, #0                   @ 0224BDAC 0000a0e3
    strb     r0, [r1, #0x519]         @ 0224BDB0 1905c1e5
    bl       sub_0225EAFC             @ 0224BDB4 504b00eb
    b        sub_0224BDC4             @ 0224BDB8 010000ea
loc_0224BDBC:
    mov      r0, #3                   @ 0224BDBC 0300a0e3
loc_0224BDC0:
    bl       sub_0208C1D4             @ 0224BDC0 0301f9eb

@ ======================================================================
@ sub_0224BDC4  [arm]  addr=0x0224BDC4 size=0x1A0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02250924, sub_0224BF64
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224BDC4:
    .arm
    ldr      r0, [r8]                 @ 0224BDC4 000098e5
    mov      r6, #6                   @ 0224BDC8 0660a0e3
    ldrb     r1, [r0, #0x518]         @ 0224BDCC 1815d0e5
    mov      r0, #0x18                @ 0224BDD0 1800a0e3
    cmp      r1, #0                   @ 0224BDD4 000051e3
    mov      r1, #0x20                @ 0224BDD8 2010a0e3
    beq      loc_0224BEA4             @ 0224BDDC 3000000a
    str      r1, [sp]                 @ 0224BDE0 00108de5
    str      r0, [sp, #4]             @ 0224BDE4 04008de5
    mov      r0, #0                   @ 0224BDE8 0000a0e3
    mov      r4, r0                   @ 0224BDEC 0040a0e1
    mov      r1, r0                   @ 0224BDF0 0010a0e1
    mov      r2, r0                   @ 0224BDF4 0020a0e1
    mov      r3, r0                   @ 0224BDF8 0030a0e1
    str      r4, [sp, #8]             @ 0224BDFC 08408de5
    bl       gfx_draw_clipped         @ 0224BE00 bbc5f8eb
    ldr      r0, [r8]                 @ 0224BE04 000098e5
    ldrb     r1, [r0, #0x519]         @ 0224BE08 1915d0e5
    cmp      r1, #5                   @ 0224BE0C 050051e3
    bhs      loc_0224BE40             @ 0224BE10 0a00002a
    mov      r2, r6                   @ 0224BE14 0620a0e1
    mul      r0, r1, r2               @ 0224BE18 910200e0
    add      r0, r0, #1               @ 0224BE1C 010080e2
    strh     r0, [sp, #0x38]          @ 0224BE20 b803cde1
    mov      r0, r4                   @ 0224BE24 0400a0e1
    mov      r1, #8                   @ 0224BE28 0810a0e3
    strh     r5, [sp, #0x3a]          @ 0224BE2C ba53cde1
    strh     r0, [sp, #0x30]          @ 0224BE30 b003cde1
    strh     r0, [sp, #0x32]          @ 0224BE34 b203cde1
    strh     r2, [sp, #0x34]          @ 0224BE38 b423cde1
    b        loc_0224BE6C             @ 0224BE3C 0a0000ea
loc_0224BE40:
    sub      r0, r1, #5               @ 0224BE40 050041e2
    mul      r1, r0, r6               @ 0224BE44 900601e0
    add      r2, r1, #0xd             @ 0224BE48 0d2081e2
    mov      r0, #0xd                 @ 0224BE4C 0d00a0e3
    strh     r0, [sp, #0x3a]          @ 0224BE50 ba03cde1
    mov      r0, r4                   @ 0224BE54 0400a0e1
    mov      r1, #8                   @ 0224BE58 0810a0e3
    strh     r2, [sp, #0x38]          @ 0224BE5C b823cde1
    strh     r0, [sp, #0x30]          @ 0224BE60 b003cde1
    strh     r0, [sp, #0x32]          @ 0224BE64 b203cde1
    strh     r6, [sp, #0x34]          @ 0224BE68 b463cde1
loc_0224BE6C:
    strh     r1, [sp, #0x36]          @ 0224BE6C b613cde1
    add      r0, sp, #0x30            @ 0224BE70 30008de2
    str      r5, [sp]                 @ 0224BE74 00508de5
    str      r0, [sp, #4]             @ 0224BE78 04008de5
    mov      r0, #0                   @ 0224BE7C 0000a0e3
    add      r4, sp, #0x38            @ 0224BE80 38408de2
    mov      r1, r0                   @ 0224BE84 0010a0e1
    mov      r3, r0                   @ 0224BE88 0030a0e1
    mov      r2, #0xec                @ 0224BE8C ec20a0e3
    str      r4, [sp, #8]             @ 0224BE90 08408de5
    bl       sub_02087A48             @ 0224BE94 ebeef8eb
    ldr      r1, [r8]                 @ 0224BE98 001098e5
    mov      r0, #0                   @ 0224BE9C 0000a0e3
    strb     r0, [r1, #0x518]         @ 0224BEA0 1805c1e5
loc_0224BEA4:
    mov      r0, #0x46                @ 0224BEA4 4600a0e3
    str      r0, [sp]                 @ 0224BEA8 00008de5
    ldr      r1, [r8]                 @ 0224BEAC 001098e5
    mov      r0, #0                   @ 0224BEB0 0000a0e3
    ldrb     r3, [r1, #0x51b]         @ 0224BEB4 1b35d1e5
    mov      r1, #5                   @ 0224BEB8 0510a0e3
    mov      r2, #0x3a                @ 0224BEBC 3a20a0e3
    bl       sub_0207FEC4             @ 0224BEC0 ffcff8eb
    ldr      r1, [r8]                 @ 0224BEC4 001098e5
    ldr      r0, [r1, #0x500]         @ 0224BEC8 000591e5
    cmp      r0, #0x4b0               @ 0224BECC 4b0e50e3
    b        loc_0224C50C             @ 0224BED0 8d0100ea
loc_0224BED4:
    add      r0, sp, #0x62            @ 0224BED4 62008de2
    bl       sub_02250924             @ 0224BED8 911200eb
    ldr      r0, [r4]                 @ 0224BEDC 000094e5
    mov      r7, r6                   @ 0224BEE0 0670a0e1
    ldrb     r0, [r0, #0x519]         @ 0224BEE4 1905d0e5
    mov      r8, r7                   @ 0224BEE8 0780a0e1
    mvn      r5, #0                   @ 0224BEEC 0050e0e3
    cmp      r0, #5                   @ 0224BEF0 050050e3
    mov      sl, r7                   @ 0224BEF4 07a0a0e1
    blo      sub_0224BF64             @ 0224BEF8 1900003a
    mul      r1, sl, sb               @ 0224BEFC 9a0901e0
    str      r6, [sp]                 @ 0224BF00 00608de5
    .thumb
loc_0224BF04:
    str      r4, [r0]                 @ 0224BF04 0460
    b        loc_0224BA24             @ 0224BF06 8de5
    .word    0xE5940000          @ 0224BF08
    .word    0xE2812020          @ 0224BF0C
    .word    0xE080018A          @ 0224BF10
    .word    0xE5901300          @ 0224BF14
    .word    0xE1A00802          @ 0224BF18
    .word    0xE2411018          @ 0224BF1C
    .word    0xE1A01801          @ 0224BF20
    .word    0xE1A02009          @ 0224BF24
    .word    0xE1A03009          @ 0224BF28
    .word    0xE1A00840          @ 0224BF2C
    .word    0xE1A01841          @ 0224BF30
    .word    0xEBFFCD1A          @ 0224BF34
    .word    0xE3500000          @ 0224BF38
    .word    0x11A0080A          @ 0224BF3C
    .word    0xE28AA001          @ 0224BF40
    .word    0x11A05840          @ 0224BF44
    .word    0xE35A0005          @ 0224BF48
    .word    0xBAFFFFEA          @ 0224BF4C
    .word    0xEA000019          @ 0224BF50
    .word    0x0225F160          @ 0224BF54
    .word    0x0000044C          @ 0224BF58
    .word    0x0225FB7C          @ 0224BF5C
    .word    0x00000514          @ 0224BF60

@ ======================================================================
@ sub_0224BF64  [arm]  addr=0x0224BF64 size=0x254  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0223F3A4, sub_0224BF64
@   - Called from 2 known site(s)
@ ======================================================================
sub_0224BF64:
    .arm
    mul      r1, sl, sb               @ 0224BF64 9a0901e0
    str      r6, [sp]                 @ 0224BF68 00608de5
    str      r6, [sp, #4]             @ 0224BF6C 04608de5
    ldr      r0, [r4]                 @ 0224BF70 000094e5
    add      r2, r1, #0x80            @ 0224BF74 802081e2
    add      r0, r0, sl, lsl #3       @ 0224BF78 8a0180e0
    ldr      r1, [r0, #0x328]         @ 0224BF7C 281390e5
    lsl      r0, r2, #0x10            @ 0224BF80 0208a0e1
    sub      r1, r1, #0x18            @ 0224BF84 181041e2
    lsl      r1, r1, #0x10            @ 0224BF88 0118a0e1
    mov      r2, sb                   @ 0224BF8C 0920a0e1
    mov      r3, sb                   @ 0224BF90 0930a0e1
    asr      r0, r0, #0x10            @ 0224BF94 4008a0e1
    asr      r1, r1, #0x10            @ 0224BF98 4118a0e1
    bl       sub_0223F3A4             @ 0224BF9C 00cdffeb
    cmp      r0, #0                   @ 0224BFA0 000050e3
    addne    r0, sl, #5               @ 0224BFA4 05008a12
    lslne    r0, r0, #0x10            @ 0224BFA8 0008a011
    add      sl, sl, #1               @ 0224BFAC 01a08ae2
    asrne    r5, r0, #0x10            @ 0224BFB0 4058a011
    cmp      sl, #3                   @ 0224BFB4 03005ae3
    blt      sub_0224BF64             @ 0224BFB8 e9ffffba
    cmn      r5, #1                   @ 0224BFBC 010075e3
    mov      r6, #0x114               @ 0224BFC0 456fa0e3
    mov      r4, #1                   @ 0224BFC4 0140a0e3
    ldr      sb, [pc, #0x908]         @ 0224BFC8 08999fe5
    mov      fp, #0                   @ 0224BFCC 00b0a0e3
    beq      loc_0224C054             @ 0224BFD0 1f00000a
    ldr      r1, [sb]                 @ 0224BFD4 001099e5
    ldrb     r0, [r1, #0x519]         @ 0224BFD8 1905d1e5
    cmp      r5, r0                   @ 0224BFDC 000055e1
    beq      loc_0224C048             @ 0224BFE0 1800000a
    cmp      r5, #5                   @ 0224BFE4 050055e3
    ldrb     r0, [r1, #0x51a]         @ 0224BFE8 1a05d1e5
    bge      loc_0224C028             @ 0224BFEC 0d0000aa
    cmp      r0, r5                   @ 0224BFF0 050050e1
    addeq    r0, r8, #1               @ 0224BFF4 01008802
    lsleq    r0, r0, #0x10            @ 0224BFF8 0008a001
    asreq    r8, r0, #0x10            @ 0224BFFC 4088a001
    beq      loc_0224C00C             @ 0224C000 0100000a
    mov      r0, fp                   @ 0224C004 0b00a0e1
    bl       sub_0208C1D4             @ 0224C008 7100f9eb
loc_0224C00C:
    ldr      r0, [sb]                 @ 0224C00C 000099e5
    strb     r5, [r0, #0x51a]         @ 0224C010 1a55c0e5
    ldr      r1, [sb]                 @ 0224C014 001099e5
    ldrb     r0, [r1, #0x518]         @ 0224C018 1805d1e5
    add      r0, r0, #1               @ 0224C01C 010080e2
    strb     r0, [r1, #0x518]         @ 0224C020 1805c1e5
    b        loc_0224C054             @ 0224C024 0a0000ea
loc_0224C028:
    cmp      r0, r5                   @ 0224C028 050050e1
    addeq    r0, r8, #1               @ 0224C02C 01008802
    lsleq    r0, r0, #0x10            @ 0224C030 0008a001
    asreq    r8, r0, #0x10            @ 0224C034 4088a001
    beq      loc_0224C044             @ 0224C038 0100000a
    mov      r0, fp                   @ 0224C03C 0b00a0e1
    bl       sub_0208C1D4             @ 0224C040 6300f9eb
loc_0224C044:
    b        loc_0224C00C             @ 0224C044 f0ffffea
loc_0224C048:
    add      r0, r8, #1               @ 0224C048 010088e2
    lsl      r0, r0, #0x10            @ 0224C04C 0008a0e1
    asr      r8, r0, #0x10            @ 0224C050 4088a0e1
loc_0224C054:
    mov      r0, #0xc0                @ 0224C054 c000a0e3
    mov      r1, #0xa8                @ 0224C058 a810a0e3
    mov      r2, #0x38                @ 0224C05C 3820a0e3
    mov      r3, #0x10                @ 0224C060 1030a0e3
    stm      sp, {r4, fp}             @ 0224C064 10088de8
    bl       sub_0223F3A4             @ 0224C068 cdccffeb
    cmp      r0, #0                   @ 0224C06C 000050e3
    addne    r0, r7, #1               @ 0224C070 01008712
    lslne    r0, r0, #0x10            @ 0224C074 0008a011
    asrne    r7, r0, #0x10            @ 0224C078 4078a011
    ldr      r5, [pc, #-0x12c]        @ 0224C07C 2c511fe5
    add      sl, sp, #0x62            @ 0224C080 62a08de2
    bl       thunk_0207A3E0           @ 0224C084 d5b8f8eb
    tst      r0, #0x20                @ 0224C088 200010e3
    beq      loc_0224C10C             @ 0224C08C 1e00000a
    ldr      r2, [sb]                 @ 0224C090 002099e5
    add      r0, r2, #0x500           @ 0224C094 050c82e2
    ldrsh    r1, [r0, #0x24]          @ 0224C098 f412d0e1
    ldrsb    r0, [r0, #0x1a]          @ 0224C09C da01d0e1
    cmp      r1, #0                   @ 0224C0A0 000051e3
    bne      loc_0224C0E8             @ 0224C0A4 0f00001a
loc_0224C0A8:
    cmp      r0, #0                   @ 0224C0A8 000050e3
    beq      loc_0224C394             @ 0224C0AC b800000a
    sub      r0, r0, #1               @ 0224C0B0 010040e2
    lsl      r0, r0, #0x18            @ 0224C0B4 000ca0e1
    ldrb     r1, [r2, #0x519]         @ 0224C0B8 1915d2e5
    asr      r0, r0, #0x18            @ 0224C0BC 400ca0e1
    cmp      r0, r1                   @ 0224C0C0 010050e1
    beq      loc_0224C0A8             @ 0224C0C4 f7ffff0a
loc_0224C0C8:
    strb     r0, [r2, #0x51a]         @ 0224C0C8 1a05c2e5
loc_0224C0CC:
    ldr      r2, [sb]                 @ 0224C0CC 002099e5
    mov      r0, #0                   @ 0224C0D0 0000a0e3
    ldrb     r1, [r2, #0x518]         @ 0224C0D4 1815d2e5
    add      r1, r1, #1               @ 0224C0D8 011081e2
    strb     r1, [r2, #0x518]         @ 0224C0DC 1815c2e5
loc_0224C0E0:
    bl       sub_0208C1D4             @ 0224C0E0 3b00f9eb
    b        loc_0224C394             @ 0224C0E4 aa0000ea
loc_0224C0E8:
    cmp      r0, #5                   @ 0224C0E8 050050e3
    beq      loc_0224C394             @ 0224C0EC a800000a
    sub      r0, r0, #1               @ 0224C0F0 010040e2
    lsl      r0, r0, #0x18            @ 0224C0F4 000ca0e1
    ldrb     r1, [r2, #0x519]         @ 0224C0F8 1915d2e5
    asr      r0, r0, #0x18            @ 0224C0FC 400ca0e1
    cmp      r0, r1                   @ 0224C100 010050e1
    beq      loc_0224C0E8             @ 0224C104 f7ffff0a
    b        loc_0224C0C8             @ 0224C108 eeffffea
loc_0224C10C:
    bl       thunk_0207A3E0           @ 0224C10C b3b8f8eb
    tst      r0, #0x10                @ 0224C110 100010e3
    beq      loc_0224C17C             @ 0224C114 1800000a
    ldr      r2, [sb]                 @ 0224C118 002099e5
    add      r0, r2, #0x500           @ 0224C11C 050c82e2
    ldrsh    r1, [r0, #0x24]          @ 0224C120 f412d0e1
    ldrsb    r3, [r0, #0x1a]          @ 0224C124 da31d0e1
    cmp      r1, #0                   @ 0224C128 000051e3
    bne      loc_0224C154             @ 0224C12C 0800001a
loc_0224C130:
    add      r0, r3, #1               @ 0224C130 010083e2
    lsl      r0, r0, #0x18            @ 0224C134 000ca0e1
    asr      r3, r0, #0x18            @ 0224C138 403ca0e1
    cmp      r3, #4                   @ 0224C13C 040053e3
    bgt      loc_0224C394             @ 0224C140 930000ca
    ldrb     r0, [r2, #0x519]         @ 0224C144 1905d2e5
    cmp      r3, r0                   @ 0224C148 000053e1
    beq      loc_0224C130             @ 0224C14C f7ffff0a
    b        loc_0224C174             @ 0224C150 070000ea
loc_0224C154:
    add      r0, r3, #1               @ 0224C154 010083e2
    lsl      r0, r0, #0x18            @ 0224C158 000ca0e1
    asr      r3, r0, #0x18            @ 0224C15C 403ca0e1
    cmp      r3, #8                   @ 0224C160 080053e3
    bge      loc_0224C394             @ 0224C164 8a0000aa
    ldrb     r0, [r2, #0x519]         @ 0224C168 1905d2e5
    cmp      r3, r0                   @ 0224C16C 000053e1
    beq      loc_0224C154             @ 0224C170 f7ffff0a
loc_0224C174:
    strb     r3, [r2, #0x51a]         @ 0224C174 1a35c2e5
    b        loc_0224C0CC             @ 0224C178 d3ffffea
loc_0224C17C:
    bl       thunk_0207A3C0           @ 0224C17C 8fb8f8eb
    tst      r0, #1                   @ 0224C180 010010e3
    bne      loc_0224C190             @ 0224C184 0100001a
    cmp      r8, #0                   @ 0224C188 000058e3
    beq      loc_0224C350             @ 0224C18C 6f00000a
loc_0224C190:
    ldr      r0, [sb]                 @ 0224C190 000099e5
    add      r1, r0, #0x500           @ 0224C194 051c80e2
    ldrsb    r3, [r1, #0x1f]          @ 0224C198 df31d1e1
    cmp      r3, #0                   @ 0224C19C 000053e3
    bne      loc_0224C1E8             @ 0224C1A0 1000001a
    ldrb     r2, [r0, #0x519]         @ 0224C1A4 1925d0e5
    mov      r1, #0                   @ 0224C1A8 0010a0e3
    cmp      r2, #5                   @ 0224C1AC 050052e3
    bhs      loc_0224C1E4             @ 0224C1B0 0b00002a
    mov      r4, r1                   @ 0224C1B4 0140a0e1

@ ======================================================================
@ sub_0224C1B8  [arm]  addr=0x0224C1B8 size=0xA8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224C1B8, sub_0224C260
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224C1B8:
    .arm
    ldrsb    r2, [sl, r4]             @ 0224C1B8 d4209ae1
    add      r4, r4, #1               @ 0224C1BC 014084e2
    cmp      r2, #0                   @ 0224C1C0 000052e3
    addge    r1, r1, #1               @ 0224C1C4 011081a2
    lslge    r1, r1, #0x18            @ 0224C1C8 011ca0a1
    asrge    r1, r1, #0x18            @ 0224C1CC 411ca0a1
    cmp      r4, #5                   @ 0224C1D0 050054e3
    blt      sub_0224C1B8             @ 0224C1D4 f7ffffba
    cmp      r1, #1                   @ 0224C1D8 010051e3
    movle    r1, #0                   @ 0224C1DC 0010a0d3
    b        loc_0224C1EC             @ 0224C1E0 010000ea
loc_0224C1E4:
    b        loc_0224C1E8             @ 0224C1E4 ffffffea
loc_0224C1E8:
    mov      r1, #1                   @ 0224C1E8 0110a0e3
loc_0224C1EC:
    cmp      r3, #0                   @ 0224C1EC 000053e3
    ldr      r4, [pc, #-0x29c]        @ 0224C1F0 9c421fe5
    ldrb     r2, [r0, #0x519]         @ 0224C1F4 1925d0e5
    bne      loc_0224C240             @ 0224C1F8 1000001a
    ldrsb    r3, [sl, r2]             @ 0224C1FC d2309ae1
    cmp      r3, #0                   @ 0224C200 000053e3
    ldrbge   r2, [r0, #0x51a]         @ 0224C204 1a25d0a5
    ldrsbge  r5, [sl, r2]             @ 0224C208 d2509aa1
    cmpge    r5, #0                   @ 0224C20C 000055a3
    blt      sub_0224C260             @ 0224C210 120000ba
    mul      r2, r3, r6               @ 0224C214 930602e0
    ldr      r3, [pc, #0x6bc]         @ 0224C218 bc369fe5
    ldr      r2, [r3, r2]             @ 0224C21C 022093e7
    cmp      r2, #0                   @ 0224C220 000052e3
    mulne    r2, r5, r6               @ 0224C224 95060210
    ldrne    r2, [r3, r2]             @ 0224C228 02209317
    .thumb
loc_0224C22C:
    movs     r0, r0                   @ 0224C22C 0000
    asrs     r2, r2, #0xd             @ 0224C22E 5213
    asrs     r1, r0, #0x20            @ 0224C230 0110
    asrs     r1, r0, #0xa             @ 0224C232 8112
    adds     r1, r0, #0               @ 0224C234 011c
    asrs     r0, r4, #6               @ 0224C236 a011
    adds     r1, r0, #1               @ 0224C238 411c
    asrs     r0, r4, #6               @ 0224C23A a011
    movs     r7, r0                   @ 0224C23C 0700
    and.w    r0, r0, r2, lsr #11      @ 0224C23E 00ead220
    b        loc_0224C57A             @ 0224C242 9ae1
    .arm
    cmp      r2, #0                   @ 0224C244 000052e3
    ldrbge   r2, [r0, #0x51a]         @ 0224C248 1a25d0a5
    ldrsbge  r2, [sl, r2]             @ 0224C24C d2209aa1
    cmpge    r2, #0                   @ 0224C250 000052a3
    addge    r1, r1, #1               @ 0224C254 011081a2
    lslge    r1, r1, #0x18            @ 0224C258 011ca0a1
    asrge    r1, r1, #0x18            @ 0224C25C 411ca0a1

@ ======================================================================
@ sub_0224C260  [arm]  addr=0x0224C260 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224C260:
    .arm
    mov      r5, #0                   @ 0224C260 0050a0e3
    mov      r7, r5                   @ 0224C264 0570a0e1

@ ======================================================================
@ sub_0224C268  [arm]  addr=0x0224C268 size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224C268, sub_0224C2C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224C268:
    .arm
    mla      r3, r5, r6, r4           @ 0224C268 954623e0
    ldrb     r2, [r3, #0x70]          @ 0224C26C 7020d3e5
    add      r5, r5, #1               @ 0224C270 015085e2
    cmp      r2, #0                   @ 0224C274 000052e3
    ldrsbne  r2, [r3, #0x6e]          @ 0224C278 de26d311
    add      r3, sp, #0x62            @ 0224C27C 62308de2
    cmpne    r2, #0x10                @ 0224C280 10005213
    addlt    r7, r7, #1               @ 0224C284 017087b2
    cmp      r5, #6                   @ 0224C288 060055e3
    blt      sub_0224C268             @ 0224C28C f5ffffba
    cmp      r7, #3                   @ 0224C290 030057e3
    bne      loc_0224C2B0             @ 0224C294 0500001a
    ldrb     r2, [r0, #0x51a]         @ 0224C298 1a25d0e5
    cmp      r2, #5                   @ 0224C29C 050052e3
    bhs      loc_0224C2B0             @ 0224C2A0 0200002a
    ldrsb    r2, [r3, r2]             @ 0224C2A4 d22093e1
    cmp      r2, #0                   @ 0224C2A8 000052e3
    movlt    r1, #0                   @ 0224C2AC 0010a0b3
loc_0224C2B0:
    ldrb     r0, [r0, #0x51a]         @ 0224C2B0 1a05d0e5
    cmp      r0, #5                   @ 0224C2B4 050050e3
    blo      sub_0224C2C8             @ 0224C2B8 0200003a
    ldrsb    r0, [r3, r0]             @ 0224C2BC d00093e1
    cmp      r0, #0                   @ 0224C2C0 000050e3
    movlt    r1, #0                   @ 0224C2C4 0010a0b3

@ ======================================================================
@ sub_0224C2C8  [arm]  addr=0x0224C2C8 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225EAFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224C2C8:
    .arm
    cmp      r1, #0                   @ 0224C2C8 000051e3
    bne      loc_0224C2D8             @ 0224C2CC 0100001a
    mov      r0, #3                   @ 0224C2D0 0300a0e3
    b        loc_0224C0E0             @ 0224C2D4 81ffffea
loc_0224C2D8:
    mov      r0, #1                   @ 0224C2D8 0100a0e3
    bl       sub_0208C1D4             @ 0224C2DC bcfff8eb
    ldr      r0, [sb]                 @ 0224C2E0 000099e5
    ldr      r1, [pc, #0x5f4]         @ 0224C2E4 f4159fe5
    str      r1, [r0, #0x500]         @ 0224C2E8 001580e5
    ldr      r0, [sb]                 @ 0224C2EC 000099e5
    add      r0, r0, #0x500           @ 0224C2F0 050c80e2
    strh     fp, [r0, #0x20]          @ 0224C2F4 b0b2c0e1
    ldr      r1, [sb]                 @ 0224C2F8 001099e5
    ldrb     r0, [r1, #0x51a]         @ 0224C2FC 1a05d1e5
    add      r0, r1, r0, lsl #3       @ 0224C300 800181e0
    ldr      r0, [r0, #0x2fc]         @ 0224C304 fc0290e5
    str      r0, [r1, #0x508]         @ 0224C308 080581e5
    ldr      r1, [sb]                 @ 0224C30C 001099e5
    ldrb     r0, [r1, #0x51a]         @ 0224C310 1a05d1e5
    add      r0, r1, r0, lsl #3       @ 0224C314 800181e0
    ldr      r0, [r0, #0x300]         @ 0224C318 000390e5
    str      r0, [r1, #0x50c]         @ 0224C31C 0c0581e5
    ldr      r1, [sb]                 @ 0224C320 001099e5
    ldrb     r0, [r1, #0x519]         @ 0224C324 1905d1e5
    add      r0, r1, r0, lsl #3       @ 0224C328 800181e0
    ldr      r0, [r0, #0x2fc]         @ 0224C32C fc0290e5
    str      r0, [r1, #0x510]         @ 0224C330 100581e5
    ldr      r1, [sb]                 @ 0224C334 001099e5
    ldrb     r0, [r1, #0x519]         @ 0224C338 1905d1e5
    add      r0, r1, r0, lsl #3       @ 0224C33C 800181e0
    ldr      r0, [r0, #0x300]         @ 0224C340 000390e5
    str      r0, [r1, #0x514]         @ 0224C344 140581e5
    bl       sub_0225EAFC             @ 0224C348 eb4900eb
    b        loc_0224C394             @ 0224C34C 100000ea
loc_0224C350:
    bl       thunk_0207A3C0           @ 0224C350 1ab8f8eb
    tst      r0, #2                   @ 0224C354 020010e3
    bne      loc_0224C364             @ 0224C358 0100001a
    cmp      r7, #0                   @ 0224C35C 000057e3
    beq      loc_0224C394             @ 0224C360 0b00000a
loc_0224C364:
    mov      r0, #2                   @ 0224C364 0200a0e3
    bl       sub_0208C1D4             @ 0224C368 99fff8eb
    ldr      r0, [sb]                 @ 0224C36C 000099e5
    str      r5, [r0, #0x500]         @ 0224C370 005580e5
    ldr      r0, [sb]                 @ 0224C374 000099e5

@ ======================================================================
@ sub_0224C378  [thumb]  addr=0x0224C378 size=0x164  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224C378:
    .thumb
    push     {r1, r3, r4, lr}         @ 0224C378 1ab5
    b        loc_0224BEFE             @ 0224C37A c0e5
    .word    0xE5991000          @ 0224C37C
    .word    0xE5D10519          @ 0224C380
    .word    0xE3500005          @ 0224C384
    .word    0xE2810C05          @ 0224C388
    .word    0x31C0B2B4          @ 0224C38C
    .word    0x21C042B4          @ 0224C390
    .arm
loc_0224C394:
    ldr      r7, [pc, #0x53c]         @ 0224C394 3c759fe5
    ldr      r6, [pc, #-0x448]        @ 0224C398 48641fe5
    ldr      r0, [r7]                 @ 0224C39C 000097e5
    mov      r1, #0x20                @ 0224C3A0 2010a0e3
    ldrb     r2, [r0, #0x518]         @ 0224C3A4 1825d0e5
    mov      r0, #0x18                @ 0224C3A8 1800a0e3
    mov      r4, #6                   @ 0224C3AC 0640a0e3
    cmp      r2, #0                   @ 0224C3B0 000052e3
    mov      r5, #1                   @ 0224C3B4 0150a0e3
    beq      loc_0224C4E0             @ 0224C3B8 4800000a
    str      r1, [sp]                 @ 0224C3BC 00108de5
    str      r0, [sp, #4]             @ 0224C3C0 04008de5
    mov      r0, fp                   @ 0224C3C4 0b00a0e1
    mov      r1, fp                   @ 0224C3C8 0b10a0e1
    mov      r2, fp                   @ 0224C3CC 0b20a0e1
    mov      r3, fp                   @ 0224C3D0 0b30a0e1
    str      fp, [sp, #8]             @ 0224C3D4 08b08de5
    bl       gfx_draw_clipped         @ 0224C3D8 45c4f8eb
    ldr      r0, [r7]                 @ 0224C3DC 000097e5
    mov      r1, r4                   @ 0224C3E0 0410a0e1
    ldrb     r2, [r0, #0x519]         @ 0224C3E4 1925d0e5
    add      r8, sp, #0x2c            @ 0224C3E8 2c808de2
    cmp      r2, #5                   @ 0224C3EC 050052e3
    bhs      loc_0224C40C             @ 0224C3F0 0500002a
    mul      r0, r2, r1               @ 0224C3F4 920100e0
    add      r2, r0, #1               @ 0224C3F8 012080e2
    mov      r0, #8                   @ 0224C3FC 0800a0e3
    strh     r2, [sp, #0x2c]          @ 0224C400 bc22cde1
    strh     r5, [sp, #0x2e]          @ 0224C404 be52cde1
    b        loc_0224C428             @ 0224C408 060000ea
loc_0224C40C:
    sub      r0, r2, #5               @ 0224C40C 050042e2
    mul      r2, r0, r1               @ 0224C410 900102e0
    add      r3, r2, #0xd             @ 0224C414 0d3082e2
    mov      r2, #0xd                 @ 0224C418 0d20a0e3
    mov      r0, #8                   @ 0224C41C 0800a0e3
    strh     r3, [sp, #0x2c]          @ 0224C420 bc32cde1
    strh     r2, [sp, #0x2e]          @ 0224C424 be22cde1
loc_0224C428:
    strh     r1, [sp, #0x28]          @ 0224C428 b812cde1
    strh     r0, [sp, #0x2a]          @ 0224C42C ba02cde1
    strh     fp, [sp, #0x24]          @ 0224C430 b4b2cde1
    strh     fp, [sp, #0x26]          @ 0224C434 b6b2cde1
    add      r0, sp, #0x24            @ 0224C438 24008de2
    str      r5, [sp]                 @ 0224C43C 00508de5
    str      r0, [sp, #4]             @ 0224C440 04008de5
    mov      r0, fp                   @ 0224C444 0b00a0e1
    mov      r1, fp                   @ 0224C448 0b10a0e1
    mov      r3, fp                   @ 0224C44C 0b30a0e1
    mov      r2, #0xec                @ 0224C450 ec20a0e3
    str      r8, [sp, #8]             @ 0224C454 08808de5
    bl       sub_02087A48             @ 0224C458 7aedf8eb
    ldr      r0, [r7]                 @ 0224C45C 000097e5
    .thumb
loc_0224C460:
    asrs     r5, r1, #0x20            @ 0224C460 0d10
    b        loc_0224CBA6             @ 0224C462 a0e3
    .word    0xE5D0051A          @ 0224C464
    .word    0xE3A03008          @ 0224C468
    .word    0xE3500005          @ 0224C46C
    .word    0x2A000005          @ 0224C470
    .word    0xE0010490          @ 0224C474
    .word    0xE2811001          @ 0224C478
    .word    0xE3A00000          @ 0224C47C
    .word    0xE1CD12BC          @ 0224C480
    .word    0xE1CD52BE          @ 0224C484
    .word    0xEA000005          @ 0224C488
    .word    0xE2400005          @ 0224C48C
    .word    0xE0020490          @ 0224C490
    .word    0xE282200D          @ 0224C494
    .word    0xE3A00000          @ 0224C498
    .word    0xE1CD22BC          @ 0224C49C
    .word    0xE1CD12BE          @ 0224C4A0
    .word    0xE1CD42B8          @ 0224C4A4
    .word    0xE1CD32BA          @ 0224C4A8
    .word    0xE1CD02B4          @ 0224C4AC
    .word    0xE1CD02B6          @ 0224C4B0
    .word    0xE28D1024          @ 0224C4B4
    .word    0xE58D5000          @ 0224C4B8
    .word    0xE58D1004          @ 0224C4BC
    .word    0xE28D402C          @ 0224C4C0
    .word    0xE1A01000          @ 0224C4C4
    .word    0xE1A03000          @ 0224C4C8
    .word    0xE3A020EC          @ 0224C4CC
    .word    0xE58D4008          @ 0224C4D0
    .word    0xEBF8ED5B          @ 0224C4D4
    .word    0xE5970000          @ 0224C4D8

@ ======================================================================
@ sub_0224C4DC  [thumb]  addr=0x0224C4DC size=0x37A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224C4DC:
    .thumb
    push     {r3, r4, lr}             @ 0224C4DC 18b5
    b        loc_0224C062             @ 0224C4DE c0e5
    .arm
loc_0224C4E0:
    mov      r0, #0x46                @ 0224C4E0 4600a0e3
    str      r0, [sp]                 @ 0224C4E4 00008de5
    ldr      r1, [r7]                 @ 0224C4E8 001097e5
    mov      r0, #0                   @ 0224C4EC 0000a0e3
    ldrb     r3, [r1, #0x51b]         @ 0224C4F0 1b35d1e5
    mov      r1, #5                   @ 0224C4F4 0510a0e3
    mov      r2, #0x3a                @ 0224C4F8 3a20a0e3
    bl       sub_0207FEC4             @ 0224C4FC 70cef8eb
    ldr      r1, [r7]                 @ 0224C500 001097e5
    ldr      r0, [r1, #0x500]         @ 0224C504 000591e5
    cmp      r0, r6                   @ 0224C508 060050e1
loc_0224C50C:
    ldrbeq   r0, [r1, #0x518]         @ 0224C50C 1805d105
    addeq    r0, r0, #1               @ 0224C510 01008002
    strbeq   r0, [r1, #0x518]         @ 0224C514 1805c105
    b        sub_0224C870             @ 0224C518 d40000ea
    .word    0xE1A0000A          @ 0224C51C
    .word    0xEB0010FF          @ 0224C520
    .word    0xE5943000          @ 0224C524
    .word    0xE5D30519          @ 0224C528
    .word    0xE19A00D0          @ 0224C52C
    .word    0xE3500000          @ 0224C530
    .word    0xBA00000D          @ 0224C534
    .word    0xE280100A          @ 0224C538
    .word    0xE0831181          @ 0224C53C
    .word    0xE5912300          @ 0224C540
    .word    0xE593150C          @ 0224C544
    .word    0xE1520001          @ 0224C548
    .word    0xAA000002          @ 0224C54C
    .word    0xE1A01006          @ 0224C550
    .word    0xE1A0200B          @ 0224C554
    .word    0xEA000002          @ 0224C558
    .word    0xDA000003          @ 0224C55C
    .word    0xE1A01006          @ 0224C560
    .word    0xE2412004          @ 0224C564
    .word    0xE3A03002          @ 0224C568
    .word    0xEBFFEF61          @ 0224C56C
    .word    0xE5943000          @ 0224C570
    .word    0xE5D3051A          @ 0224C574
    .hword   0x00D0              @ 0224C578
    .thumb
loc_0224C57A:
    b        loc_0224C8B2             @ 0224C57A 9ae1
    .word    0xE3500000          @ 0224C57C
    .word    0xBA00000D          @ 0224C580
    .word    0xE280100A          @ 0224C584
    .word    0xE0831181          @ 0224C588
    .word    0xE5912300          @ 0224C58C
    .word    0xE5931514          @ 0224C590
    .word    0xE1520001          @ 0224C594
    .word    0xAA000002          @ 0224C598
    .word    0xE3A01000          @ 0224C59C
    .word    0xE3A02004          @ 0224C5A0
    .word    0xEA000002          @ 0224C5A4
    .word    0xDA000003          @ 0224C5A8
    .word    0xE3A01000          @ 0224C5AC
    .word    0xE2412004          @ 0224C5B0
    .word    0xE3A03002          @ 0224C5B4
    .word    0xEBFFEF4E          @ 0224C5B8
    .word    0xE5940000          @ 0224C5BC
    .word    0xE2800C05          @ 0224C5C0
    .word    0xE1D012F0          @ 0224C5C4
    .word    0xE2811001          @ 0224C5C8
    .word    0xE1C012B0          @ 0224C5CC
    .word    0xE5941000          @ 0224C5D0
    .word    0xE2810C05          @ 0224C5D4
    .word    0xE1D002F0          @ 0224C5D8
    .word    0xE350000C          @ 0224C5DC
    .word    0xA5910500          @ 0224C5E0
    .word    0xA2800001          @ 0224C5E4
    .word    0xA5810500          @ 0224C5E8
    .word    0xEA00009F          @ 0224C5EC
    .word    0xE1A0000A          @ 0224C5F0
    .word    0xEB0010CA          @ 0224C5F4
    .word    0xE5943000          @ 0224C5F8
    .word    0xE5D30519          @ 0224C5FC
    .word    0xE19A00D0          @ 0224C600
    .word    0xE3500000          @ 0224C604
    .word    0xBA00000C          @ 0224C608
    .word    0xE280100A          @ 0224C60C
    .word    0xE0831181          @ 0224C610
    .word    0xE59122FC          @ 0224C614
    .word    0xE5931508          @ 0224C618
    .word    0xE1520001          @ 0224C61C
    .word    0xAA000001          @ 0224C620
    .word    0xE1A0100B          @ 0224C624
    .word    0xEA000001          @ 0224C628
    .word    0xDA000003          @ 0224C62C
    .word    0xE2691E51          @ 0224C630
    .word    0xE1A02006          @ 0224C634
    .word    0xE3A03002          @ 0224C638
    .word    0xEBFFEF2D          @ 0224C63C
    .word    0xE5943000          @ 0224C640
    .word    0xE5D3051A          @ 0224C644
    .word    0xE19A00D0          @ 0224C648
    .word    0xE3500000          @ 0224C64C
    .word    0xBA00000C          @ 0224C650
    .word    0xE280100A          @ 0224C654
    .word    0xE0831181          @ 0224C658
    .word    0xE59122FC          @ 0224C65C
    .word    0xE5931510          @ 0224C660
    .word    0xE1520001          @ 0224C664
    .word    0xAA000001          @ 0224C668
    .word    0xE3A01004          @ 0224C66C
    .word    0xEA000001          @ 0224C670
    .word    0xDA000003          @ 0224C674
    .word    0xE3E01003          @ 0224C678
    .word    0xE3A02000          @ 0224C67C
    .word    0xE3A03002          @ 0224C680
    .word    0xEBFFEF1B          @ 0224C684
    .word    0xE5942000          @ 0224C688
    .word    0xE5D20519          @ 0224C68C
    .word    0xE5921508          @ 0224C690
    .word    0xE19A00D0          @ 0224C694
    .word    0xE280000A          @ 0224C698
    .word    0xE0820180          @ 0224C69C
    .word    0xE59002FC          @ 0224C6A0
    .word    0xEA00002E          @ 0224C6A4
    .word    0xE1A0000A          @ 0224C6A8
    .word    0xEB00109C          @ 0224C6AC
    .word    0xE5943000          @ 0224C6B0
    .word    0xE5D30519          @ 0224C6B4
    .word    0xE19A00D0          @ 0224C6B8
    .word    0xE3500000          @ 0224C6BC
    .word    0xBA00000D          @ 0224C6C0
    .word    0xE280100A          @ 0224C6C4
    .word    0xE0831181          @ 0224C6C8
    .word    0xE5912300          @ 0224C6CC
    .word    0xE593150C          @ 0224C6D0
    .word    0xE1520001          @ 0224C6D4
    .word    0xAA000002          @ 0224C6D8
    .word    0xE1A01006          @ 0224C6DC
    .word    0xE1A0200B          @ 0224C6E0
    .word    0xEA000002          @ 0224C6E4
    .word    0xDA000003          @ 0224C6E8
    .word    0xE1A01006          @ 0224C6EC
    .word    0xE2412004          @ 0224C6F0
    .word    0xE3A03002          @ 0224C6F4
    .word    0xEBFFEEFE          @ 0224C6F8
    .word    0xE5943000          @ 0224C6FC
    .word    0xE5D3051A          @ 0224C700
    .word    0xE19A00D0          @ 0224C704
    .word    0xE3500000          @ 0224C708
    .word    0xBA00000D          @ 0224C70C
    .word    0xE280100A          @ 0224C710
    .word    0xE0831181          @ 0224C714
    .word    0xE5912300          @ 0224C718
    .word    0xE5931514          @ 0224C71C
    .word    0xE1520001          @ 0224C720
    .word    0xAA000002          @ 0224C724
    .word    0xE3A01000          @ 0224C728
    .word    0xE3A02004          @ 0224C72C
    .word    0xEA000002          @ 0224C730
    .word    0xDA000003          @ 0224C734
    .word    0xE3A01000          @ 0224C738
    .word    0xE2412004          @ 0224C73C
    .word    0xE3A03002          @ 0224C740
    .word    0xEBFFEEEB          @ 0224C744
    .word    0xE5942000          @ 0224C748
    .word    0xE5D20519          @ 0224C74C
    .word    0xE592150C          @ 0224C750
    .word    0xE19A00D0          @ 0224C754
    .word    0xE280000A          @ 0224C758
    .word    0xE0820180          @ 0224C75C
    .word    0xE5900300          @ 0224C760
    .word    0xE1510000          @ 0224C764
    .word    0x05920500          @ 0224C768
    .word    0x02800001          @ 0224C76C
    .word    0x05820500          @ 0224C770
    .word    0xEA00003D          @ 0224C774
    .word    0xE1A0000A          @ 0224C778
    .word    0xEB001068          @ 0224C77C
    .word    0xE5942000          @ 0224C780
    .word    0xE5D20519          @ 0224C784
    .word    0xE19A10D0          @ 0224C788
    .word    0xE3510000          @ 0224C78C
    .word    0xA5D2851A          @ 0224C790
    .word    0xA19A30D8          @ 0224C794
    .word    0xA3530000          @ 0224C798
    .word    0xBA00000B          @ 0224C79C
    .word    0xE0000591          @ 0224C7A0
    .hword   0x305A              @ 0224C7A4
loc_0224C7A6:
    b        loc_0224CCC4             @ 0224C7A6 8de2
    .word    0xE19310D8          @ 0224C7A8
    .word    0xE59F7130          @ 0224C7AC
    .word    0xE7C71000          @ 0224C7B0
    .word    0xE5D2051A          @ 0224C7B4
    .word    0xE5D21519          @ 0224C7B8
    .word    0xE19A00D0          @ 0224C7BC
    .word    0xE19330D1          @ 0224C7C0
    .word    0xE0010590          @ 0224C7C4
    .word    0xE7C73001          @ 0224C7C8
    .word    0xEA000012          @ 0224C7CC
    .word    0xE3510000          @ 0224C7D0
    .word    0xBA000007          @ 0224C7D4
    .word    0xE5D2851A          @ 0224C7D8
    .word    0xE19A30D8          @ 0224C7DC
    .word    0xE3530000          @ 0224C7E0
    .word    0xB0000591          @ 0224C7E4
    .word    0xB28D105A          @ 0224C7E8
    .word    0xB19110D8          @ 0224C7EC
    .word    0xB7C71000          @ 0224C7F0
    .word    0xBA000008          @ 0224C7F4
    .word    0xE3510000          @ 0224C7F8
    .word    0xAA000006          @ 0224C7FC
    .word    0xE5D2151A          @ 0224C800
    .word    0xE19A30D1          @ 0224C804
    .word    0xE3530000          @ 0224C808
    .word    0xA0010593          @ 0224C80C
    .word    0xA28D305A          @ 0224C810
    .word    0xA19300D0          @ 0224C814
    .word    0xA7C70001          @ 0224C818
    .word    0xE51F08CC          @ 0224C81C
    .word    0xE5820500          @ 0224C820
loc_0224C824:
    movs     r0, #0                   @ 0224C824 0020
    b        loc_0224C352             @ 0224C826 94e5
    .word    0xE1A0000A          @ 0224C828
    .word    0xE5D2151A          @ 0224C82C
    .word    0xE5C21519          @ 0224C830
    .word    0xE5941000          @ 0224C834
    .word    0xE5C1651A          @ 0224C838
    .word    0xEB001038          @ 0224C83C
    .word    0xE5942000          @ 0224C840
    .word    0xE5D21519          @ 0224C844
    .word    0xE19A00D1          @ 0224C848
    .word    0xE3500000          @ 0224C84C
    .word    0xB2410001          @ 0224C850
    .hword   0x0519              @ 0224C854

@ ======================================================================
@ sub_0224C856  [thumb]  addr=0x0224C856 size=0x1A  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225EAA0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224C856:
    .thumb
    push     {r1, r6, r7, lr}         @ 0224C856 c2b5
    .word    0xBAFFFFF8          @ 0224C858
    .word    0xE5D21518          @ 0224C85C
    .word    0xE3A00001          @ 0224C860
    .arm
loc_0224C864:
    add      r1, r1, #1               @ 0224C864 011081e2
    strb     r1, [r2, #0x518]         @ 0224C868 1815c2e5
loc_0224C86C:
    bl       sub_0225EAA0             @ 0224C86C 8b4800eb

@ ======================================================================
@ sub_0224C870  [arm]  addr=0x0224C870 size=0x78  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0224C870:
    .arm
    ldr      r0, [pc, #0x60]          @ 0224C870 60009fe5
    mov      r1, #0                   @ 0224C874 0010a0e3
    ldr      r3, [r0]                 @ 0224C878 003090e5
    ldrb     r2, [r3, #0x51c]         @ 0224C87C 1c25d3e5
    cmp      r2, #0                   @ 0224C880 000052e3
    bne      loc_0224C8B4             @ 0224C884 0a00001a
    ldrb     r1, [r3, #0x51b]         @ 0224C888 1b15d3e5
    add      sp, sp, #0x90            @ 0224C88C 90d08de2
    add      r1, r1, #1               @ 0224C890 011081e2
    strb     r1, [r3, #0x51b]         @ 0224C894 1b15c3e5
    ldr      r1, [r0]                 @ 0224C898 001090e5
    ldrb     r0, [r1, #0x51b]         @ 0224C89C 1b05d1e5
    cmp      r0, #0x64                @ 0224C8A0 640050e3
    ldrbhs   r0, [r1, #0x51c]         @ 0224C8A4 1c05d125
    addhs    r0, r0, #1               @ 0224C8A8 01008022
    strbhs   r0, [r1, #0x51c]         @ 0224C8AC 1c05c125
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224C8B0 f88fbde8
loc_0224C8B4:
    ldrb     r2, [r3, #0x51b]         @ 0224C8B4 1b25d3e5
    sub      r2, r2, #1               @ 0224C8B8 012042e2
    strb     r2, [r3, #0x51b]         @ 0224C8BC 1b25c3e5
    ldr      r2, [r0]                 @ 0224C8C0 002090e5
    ldrb     r0, [r2, #0x51b]         @ 0224C8C4 1b05d2e5
    cmp      r0, #0x28                @ 0224C8C8 280050e3
    strbls   r1, [r2, #0x51c]         @ 0224C8CC 1c15c295
    add      sp, sp, #0x90            @ 0224C8D0 90d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224C8D4 f88fbde8
    .word    0x0225F900          @ 0224C8D8
    .word    0x0225FBB0          @ 0224C8DC
    .word    0x00000578          @ 0224C8E0
    .word    0x0225FBEA          @ 0224C8E4

@ ======================================================================
@ sub_0224C8E8  [arm]  addr=0x0224C8E8 size=0xD4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0224C8E8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0224C8E8 f84f2de9
    sub      sp, sp, #0x20            @ 0224C8EC 20d04de2
    ldr      r0, [pc, #0x258]         @ 0224C8F0 58029fe5
    ldr      r0, [r0]                 @ 0224C8F4 000090e5
    add      r0, r0, #0x500           @ 0224C8F8 050c80e2
    ldrsh    r1, [r0, #0x2e]          @ 0224C8FC fe12d0e1
    cmp      r1, #0                   @ 0224C900 000051e3
    bne      loc_0224C934             @ 0224C904 0a00001a
    add      r2, r1, #1               @ 0224C908 012081e2
    mov      r4, #0x60                @ 0224C90C 6040a0e3
    strh     r2, [r0, #0x2e]          @ 0224C910 be22c0e1
    mov      r1, r4                   @ 0224C914 0410a0e1
    mov      r0, #0                   @ 0224C918 0000a0e3
    bl       sub_0207F640             @ 0224C91C 47cbf8eb
    ldr      r1, [pc, #0x228]         @ 0224C920 28129fe5
    mov      r2, r4                   @ 0224C924 0420a0e1
    ldr      r1, [r1]                 @ 0224C928 001091e5
    ldr      r1, [r1, #0x53c]         @ 0224C92C 3c1591e5
    bl       mi_cpu_copy8             @ 0224C930 f2edf6eb
loc_0224C934:
    ldr      r0, [pc, #0x214]         @ 0224C934 14029fe5
    ldr      r0, [r0]                 @ 0224C938 000090e5
    add      r0, r0, #0x500           @ 0224C93C 050c80e2
    ldrsh    r1, [r0, #0x30]          @ 0224C940 f013d0e1
    cmp      r1, #0                   @ 0224C944 000051e3
    bne      loc_0224C978             @ 0224C948 0a00001a
    add      r1, r1, #1               @ 0224C94C 011081e2
    strh     r1, [r0, #0x30]          @ 0224C950 b013c0e1
    mov      r0, #0                   @ 0224C954 0000a0e3
    mov      r1, #0x90                @ 0224C958 9010a0e3
    bl       sub_0207F640             @ 0224C95C 37cbf8eb
    ldr      r1, [pc, #0x1e8]         @ 0224C960 e8119fe5
    mov      r2, #0xa0                @ 0224C964 a020a0e3
    ldr      r1, [r1]                 @ 0224C968 001091e5
    ldr      r1, [r1, #0x53c]         @ 0224C96C 3c1591e5
    add      r1, r1, #0x60            @ 0224C970 601081e2
    bl       mi_cpu_copy8             @ 0224C974 e1edf6eb
loc_0224C978:
    ldr      r0, [pc, #0x1d0]         @ 0224C978 d0019fe5
    ldr      r0, [r0]                 @ 0224C97C 000090e5
    add      r0, r0, #0x500           @ 0224C980 050c80e2
    ldrsh    r1, [r0, #0x32]          @ 0224C984 f213d0e1
    cmp      r1, #0                   @ 0224C988 000051e3
    bne      loc_0224C9B8             @ 0224C98C 0900001a
    add      r1, r1, #1               @ 0224C990 011081e2
    strh     r1, [r0, #0x32]          @ 0224C994 b213c0e1
    mov      r0, #0                   @ 0224C998 0000a0e3
    mov      r1, #0x60                @ 0224C99C 6010a0e3
    bl       sub_0207F640             @ 0224C9A0 26cbf8eb
    ldr      r1, [pc, #0x1a4]         @ 0224C9A4 a4119fe5
    mov      r2, #0xc0                @ 0224C9A8 c020a0e3
    ldr      r1, [r1]                 @ 0224C9AC 001091e5
    ldr      r1, [r1, #0x53c]         @ 0224C9B0 3c1591e5
    bl       mi_cpu_copy8             @ 0224C9B4 d1edf6eb
loc_0224C9B8:
    mov      r4, #0                   @ 0224C9B8 0040a0e3

@ ======================================================================
@ sub_0224C9BC  [arm]  addr=0x0224C9BC size=0x60  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224C9BC:
    .arm
    ldr      r0, [pc, #0x18c]         @ 0224C9BC 8c019fe5
    ldr      ip, [r0]                 @ 0224C9C0 00c090e5
    add      r1, ip, r4               @ 0224C9C4 04108ce0
    add      r0, r1, #0x500           @ 0224C9C8 050c81e2
    ldrsb    r0, [r0, #0x26]          @ 0224C9CC d602d0e1
    cmp      r0, #0                   @ 0224C9D0 000050e3
    bne      loc_0224CB34             @ 0224C9D4 5600001a
    add      r0, ip, r4, lsl #2       @ 0224C9D8 04018ce0
    ldr      r0, [r0, #0x290]         @ 0224C9DC 900290e5
    cmn      r0, #1                   @ 0224C9E0 010070e3
    beq      loc_0224CB20             @ 0224C9E4 4d00000a
    ldrb     r2, [r1, #0x4f4]         @ 0224C9E8 f424d1e5
    ldr      r1, [pc, #0x160]         @ 0224C9EC 60119fe5
    mov      r0, #0x114               @ 0224C9F0 450fa0e3
    mla      r0, r2, r0, r1           @ 0224C9F4 921020e0
    ldr      r0, [r0, #0x34]          @ 0224C9F8 340090e5
    lsl      r2, r4, #4               @ 0224C9FC 0422a0e1
    cmp      r0, #0                   @ 0224CA00 000050e3
    mov      r3, #0                   @ 0224CA04 0030a0e3
    bne      loc_0224CAB0             @ 0224CA08 2800001a
    mov      fp, #0x32                @ 0224CA0C 32b0a0e3
    ldr      r7, [pc, #0x140]         @ 0224CA10 40719fe5
    add      r8, sp, #0               @ 0224CA14 00808de2
    mov      r6, fp                   @ 0224CA18 0b60a0e1

@ ======================================================================
@ sub_0224CA1C  [arm]  addr=0x0224CA1C size=0x98  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224CA1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CA1C:
    .arm
    ldr      r5, [ip, #0x53c]         @ 0224CA1C 3c559ce5
    add      r0, r3, #1               @ 0224CA20 010083e2
    lsl      r1, r3, #1               @ 0224CA24 8310a0e1
    add      r3, r5, r2, lsl #1       @ 0224CA28 823085e0
    ldrh     sb, [r1, r3]             @ 0224CA2C b39091e1
    lsl      r0, r0, #0x10            @ 0224CA30 0008a0e1
    asr      r3, r0, #0x10            @ 0224CA34 4038a0e1
    and      sl, sb, #0x1f            @ 0224CA38 1fa009e2
    mov      r0, #0x32                @ 0224CA3C 3200a0e3
    smulbb   r5, sl, r0               @ 0224CA40 8a0065e1
    and      r0, sb, #0x3e0           @ 0224CA44 3e0e09e2
    and      sb, sb, #0x7c00          @ 0224CA48 1f9b09e2
    lsl      r0, r0, #0xb             @ 0224CA4C 8005a0e1
    lsl      sb, sb, #6               @ 0224CA50 0993a0e1
    lsr      r0, r0, #0x10            @ 0224CA54 2008a0e1
    lsr      sl, sb, #0x10            @ 0224CA58 29a8a0e1
    mul      sb, r0, fp               @ 0224CA5C 900b09e0
    mul      r0, sl, r6               @ 0224CA60 9a0600e0
    smull    lr, sl, r7, r5           @ 0224CA64 97e5cae0
    lsr      r5, r5, #0x1f            @ 0224CA68 a55fa0e1
    add      sl, r5, sl, asr #5       @ 0224CA6C caa285e0
    lsl      lr, sl, #0x10            @ 0224CA70 0ae8a0e1
    smull    r5, sl, r7, sb           @ 0224CA74 9759cae0
    lsr      r5, sb, #0x1f            @ 0224CA78 a95fa0e1
    add      sl, r5, sl, asr #5       @ 0224CA7C caa285e0
    lsl      r5, sl, #0x10            @ 0224CA80 0a58a0e1
    lsr      sb, r5, #0xb             @ 0224CA84 a595a0e1
    smull    r5, sl, r7, r0           @ 0224CA88 9750cae0
    lsr      r0, r0, #0x1f            @ 0224CA8C a00fa0e1
    add      sl, r0, sl, asr #5       @ 0224CA90 caa280e0
    lsl      r0, sl, #0x10            @ 0224CA94 0a08a0e1
    orr      r0, sb, r0, lsr #6       @ 0224CA98 200389e1
    orr      r0, r0, lr, lsr #16      @ 0224CA9C 2e0880e1
    cmp      r3, #0x10                @ 0224CAA0 100053e3
    strh     r0, [r8, r1]             @ 0224CAA4 b10088e1
    blt      sub_0224CA1C             @ 0224CAA8 dbffffba
    b        loc_0224CB08             @ 0224CAAC 150000ea
loc_0224CAB0:
    add      r7, sp, #0               @ 0224CAB0 00708de2

@ ======================================================================
@ sub_0224CAB4  [arm]  addr=0x0224CAB4 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224CAB4, sub_0224C9BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CAB4:
    .arm
    ldr      r0, [ip, #0x53c]         @ 0224CAB4 3c059ce5
    add      r5, r3, #1               @ 0224CAB8 015083e2
    lsl      r1, r3, #1               @ 0224CABC 8310a0e1
    add      r0, r0, r2, lsl #1       @ 0224CAC0 820080e0
    ldrh     r0, [r1, r0]             @ 0224CAC4 b00091e1
    lsl      r3, r5, #0x10            @ 0224CAC8 0538a0e1
    asr      r3, r3, #0x10            @ 0224CACC 4338a0e1
    and      r5, r0, #0x3e0           @ 0224CAD0 3e5e00e2
    and      r6, r0, #0x7c00          @ 0224CAD4 1f6b00e2
    asr      r5, r5, #5               @ 0224CAD8 c552a0e1
    asr      r8, r6, #0xa             @ 0224CADC 4685a0e1
    lsl      r6, r5, #0x10            @ 0224CAE0 0568a0e1
    and      r0, r0, #0x1f            @ 0224CAE4 1f0000e2
    lsl      r5, r8, #0x10            @ 0224CAE8 0858a0e1
    lsr      r6, r6, #0xb             @ 0224CAEC a665a0e1
    lsl      r0, r0, #0x10            @ 0224CAF0 0008a0e1
    orr      r5, r6, r5, lsr #6       @ 0224CAF4 255386e1
    orr      r0, r5, r0, lsr #16      @ 0224CAF8 200885e1
    strh     r0, [r7, r1]             @ 0224CAFC b10087e1
    cmp      r3, #0x10                @ 0224CB00 100053e3
    blt      sub_0224CAB4             @ 0224CB04 eaffffba
loc_0224CB08:
    add      r0, r4, #6               @ 0224CB08 060084e2
    lsl      r1, r0, #4               @ 0224CB0C 0012a0e1
    add      r3, sp, #0               @ 0224CB10 00308de2
    mov      r0, #0                   @ 0224CB14 0000a0e3
    mov      r2, #0x10                @ 0224CB18 1020a0e3
    bl       sub_0207F60C             @ 0224CB1C bacaf8eb
loc_0224CB20:
    ldr      r0, [pc, #0x28]          @ 0224CB20 28009fe5
    mov      r1, #1                   @ 0224CB24 0110a0e3
    ldr      r0, [r0]                 @ 0224CB28 000090e5
    add      r0, r0, r4               @ 0224CB2C 040080e0
    strb     r1, [r0, #0x526]         @ 0224CB30 2615c0e5
loc_0224CB34:
    add      r0, r4, #1               @ 0224CB34 010084e2
    lsl      r0, r0, #0x10            @ 0224CB38 0008a0e1
    asr      r4, r0, #0x10            @ 0224CB3C 4048a0e1
    cmp      r4, #8                   @ 0224CB40 080054e3
    blt      sub_0224C9BC             @ 0224CB44 9cffffba
    add      sp, sp, #0x20            @ 0224CB48 20d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224CB4C f88fbde8
    .word    0x0225F900          @ 0224CB50
    .word    0x0225FB7C          @ 0224CB54
    .word    0x51EB851F          @ 0224CB58

@ ======================================================================
@ sub_0224CB5C  [arm]  addr=0x0224CB5C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CB5C:
    .arm
    push     {r4, lr}                 @ 0224CB5C 10402de9
    mov      r4, r0                   @ 0224CB60 0040a0e1
    add      r0, r4, #6               @ 0224CB64 060084e2
    lsl      r1, r0, #4               @ 0224CB68 0012a0e1
    mov      r0, #0                   @ 0224CB6C 0000a0e3
    bl       sub_0207F640             @ 0224CB70 b2caf8eb
    ldr      r1, [pc, #0x14]          @ 0224CB74 14109fe5
    mov      r2, #0x20                @ 0224CB78 2020a0e3
    ldr      r1, [r1]                 @ 0224CB7C 001091e5
    ldr      r1, [r1, #0x53c]         @ 0224CB80 3c1591e5
    add      r1, r1, r4, lsl #5       @ 0224CB84 841281e0
    bl       mi_cpu_copy8             @ 0224CB88 5cedf6eb
    pop      {r4, pc}                 @ 0224CB8C 1080bde8
    .word    0x0225F900          @ 0224CB90

@ ======================================================================
@ sub_0224CB94  [arm]  addr=0x0224CB94 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022503F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CB94:
    .arm
    push     {r4, lr}                 @ 0224CB94 10402de9
    ldr      r4, [pc, #0x5c]          @ 0224CB98 5c409fe5
    mov      lr, #1                   @ 0224CB9C 01e0a0e3
    ldr      r2, [r4]                 @ 0224CBA0 002094e5
    mov      ip, #0                   @ 0224CBA4 00c0a0e3
    add      r2, r2, #0x900           @ 0224CBA8 092c82e2
    strh     lr, [r2, #0xea]          @ 0224CBAC baeec2e1
    ldr      r2, [r4]                 @ 0224CBB0 002094e5
    mov      r3, #0x20                @ 0224CBB4 2030a0e3
    add      r2, r2, #0x900           @ 0224CBB8 092c82e2
    strh     ip, [r2, #0xf2]          @ 0224CBBC b2cfc2e1
    ldr      r2, [r4]                 @ 0224CBC0 002094e5
    strb     r0, [r2, #0x9f0]         @ 0224CBC4 f009c2e5
    ldr      r2, [r4]                 @ 0224CBC8 002094e5
    mov      r0, lr                   @ 0224CBCC 0e00a0e1
    strb     r1, [r2, #0x9ef]         @ 0224CBD0 ef19c2e5
    ldr      r2, [r4]                 @ 0224CBD4 002094e5
    mov      r1, ip                   @ 0224CBD8 0c10a0e1
    strb     ip, [r2, #0x9ee]         @ 0224CBDC eec9c2e5
    ldr      r2, [r4]                 @ 0224CBE0 002094e5
    add      r2, r2, #0x900           @ 0224CBE4 092c82e2
    strh     r3, [r2, #0xec]          @ 0224CBE8 bc3ec2e1
    bl       sub_022503F4             @ 0224CBEC 000e00eb
    ldr      r1, [r4]                 @ 0224CBF0 001094e5
    strb     r0, [r1, #0x9f1]         @ 0224CBF4 f109c1e5
    pop      {r4, pc}                 @ 0224CBF8 1080bde8
    .word    0x0225F900          @ 0224CBFC
    .word    0xE59F0008          @ 0224CC00
    .word    0xE5900000          @ 0224CC04
    .word    0xE5D009F0          @ 0224CC08
    .word    0xE12FFF1E          @ 0224CC0C
    .word    0x0225F900          @ 0224CC10
    .word    0xE59F0018          @ 0224CC14
    .word    0xE5900000          @ 0224CC18
    .word    0xE2800C09          @ 0224CC1C
    .word    0xE1D00EFA          @ 0224CC20
    .word    0xE3500000          @ 0224CC24
    .word    0x03A00001          @ 0224CC28
    .word    0x13A00000          @ 0224CC2C
    .word    0xE12FFF1E          @ 0224CC30
    .word    0x0225F900          @ 0224CC34
    .word    0xE59F0018          @ 0224CC38
    .word    0xE5900000          @ 0224CC3C
    .word    0xE2800C09          @ 0224CC40
    .word    0xE1D01EFA          @ 0224CC44
    .word    0xE3510000          @ 0224CC48
    .word    0x13A01001          @ 0224CC4C
    .word    0x11C01FB2          @ 0224CC50
    .word    0xE12FFF1E          @ 0224CC54
    .word    0x0225F900          @ 0224CC58

@ ======================================================================
@ sub_0224CC5C  [arm]  addr=0x0224CC5C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CC5C:
    .arm
    push     {r4, r5, lr}             @ 0224CC5C 30402de9
    sub      sp, sp, #0xc             @ 0224CC60 0cd04de2
    ldr      r5, [pc, #0xa4]          @ 0224CC64 a4509fe5
    mov      r4, #0                   @ 0224CC68 0040a0e3
    ldr      r1, [r5]                 @ 0224CC6C 001095e5
    mov      r0, r4                   @ 0224CC70 0400a0e1
    add      r1, r1, #0x1a4           @ 0224CC74 691f81e2
    add      r2, r1, #0x800           @ 0224CC78 022b81e2
    mov      r1, #0xb                 @ 0224CC7C 0b10a0e3
    bl       sub_020CA784             @ 0224CC80 bff6f9eb
    mvn      r2, #0                   @ 0224CC84 0020e0e3

@ ======================================================================
@ sub_0224CC88  [arm]  addr=0x0224CC88 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224CC88
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CC88:
    .arm
    ldr      r1, [r5]                 @ 0224CC88 001095e5
    add      r0, r4, #1               @ 0224CC8C 010084e2
    add      r1, r1, r4, lsl #2       @ 0224CC90 041181e0
    str      r2, [r1, #0x990]         @ 0224CC94 902981e5
    ldr      r1, [r5]                 @ 0224CC98 001095e5
    lsl      r0, r0, #0x10            @ 0224CC9C 0008a0e1
    add      r1, r1, r4, lsl #2       @ 0224CCA0 041181e0
    str      r2, [r1, #0x968]         @ 0224CCA4 682981e5
    ldr      r1, [r5]                 @ 0224CCA8 001095e5
    add      r1, r1, r4, lsl #2       @ 0224CCAC 041181e0
    asr      r4, r0, #0x10            @ 0224CCB0 4048a0e1
    str      r2, [r1, #0x97c]         @ 0224CCB4 7c2981e5
    cmp      r4, #5                   @ 0224CCB8 050054e3
    blt      sub_0224CC88             @ 0224CCBC f1ffffba
    mov      r0, #0x40                @ 0224CCC0 4000a0e3
    .thumb
loc_0224CCC4:
    ands     r0, r0                   @ 0224CCC4 0040
    b        loc_0224D40A             @ 0224CCC6 a0e3
    .word    0xE58D0000          @ 0224CCC8
    .word    0xE3A00020          @ 0224CCCC
    .word    0xE58D0004          @ 0224CCD0
    .word    0xE1A00004          @ 0224CCD4
    .word    0xE1A02004          @ 0224CCD8
    .word    0xE1A03004          @ 0224CCDC
    .word    0xE3A01001          @ 0224CCE0
    .word    0xE58D4008          @ 0224CCE4
    .word    0xEBF8C201          @ 0224CCE8
    .word    0xE59F101C          @ 0224CCEC
    .word    0xE5910000          @ 0224CCF0
    .word    0xE2800C09          @ 0224CCF4
    .word    0xE1C04EBA          @ 0224CCF8
loc_0224CCFC:
    movs     r0, r0                   @ 0224CCFC 0000
    b        loc_0224C824             @ 0224CCFE 91e5
    .word    0xE2800C09          @ 0224CD00
    .word    0xE1C04EB8          @ 0224CD04
    .word    0xE28DD00C          @ 0224CD08
    .word    0xE8BD8030          @ 0224CD0C
    .word    0x0225F900          @ 0224CD10

@ ======================================================================
@ sub_0224CD14  [arm]  addr=0x0224CD14 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224CD88, sub_022423B8, sub_022422E8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0224CD14:
    .arm
    push     {r4, r5, lr}             @ 0224CD14 30402de9
    sub      sp, sp, #0xc             @ 0224CD18 0cd04de2
    bl       sub_0224CD88             @ 0224CD1C 190000eb
    mov      r5, #0                   @ 0224CD20 0050a0e3
    mov      r0, #0x40                @ 0224CD24 4000a0e3
    mov      r4, #1                   @ 0224CD28 0140a0e3
    str      r0, [sp]                 @ 0224CD2C 00008de5
    mov      r0, #0x20                @ 0224CD30 2000a0e3
    str      r0, [sp, #4]             @ 0224CD34 04008de5
    mov      r0, r5                   @ 0224CD38 0500a0e1
    mov      r1, r4                   @ 0224CD3C 0410a0e1
    mov      r2, r5                   @ 0224CD40 0520a0e1
    mov      r3, r5                   @ 0224CD44 0530a0e1
    str      r5, [sp, #8]             @ 0224CD48 08508de5
    bl       gfx_draw_clipped         @ 0224CD4C e8c1f8eb
    mov      r3, #0x64                @ 0224CD50 6430a0e3
    mov      r0, r5                   @ 0224CD54 0500a0e1
    mov      r1, #2                   @ 0224CD58 0210a0e3
    mov      r2, #0x38                @ 0224CD5C 3820a0e3
    str      r3, [sp]                 @ 0224CD60 00308de5
    bl       sub_0207FEC4             @ 0224CD64 56ccf8eb
    mov      r0, r5                   @ 0224CD68 0500a0e1
    bl       sub_022423B8             @ 0224CD6C 91d5ffeb
    mov      r2, r4                   @ 0224CD70 0420a0e1
    mov      r0, r5                   @ 0224CD74 0500a0e1
    mov      r1, r5                   @ 0224CD78 0510a0e1
    bl       sub_022422E8             @ 0224CD7C 59d5ffeb
    add      sp, sp, #0xc             @ 0224CD80 0cd08de2
    pop      {r4, r5, pc}             @ 0224CD84 3080bde8

@ ======================================================================
@ sub_0224CD88  [arm]  addr=0x0224CD88 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0224CD88:
    .arm
    push     {r3, r4, r5, lr}         @ 0224CD88 38402de9
    ldr      r5, [pc, #0x6c]          @ 0224CD8C 6c509fe5
    mov      r4, #0                   @ 0224CD90 0040a0e3

@ ======================================================================
@ sub_0224CD94  [arm]  addr=0x0224CD94 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224CD94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CD94:
    .arm
    ldr      r0, [r5]                 @ 0224CD94 000095e5
    add      r0, r0, #0x990           @ 0224CD98 990e80e2
    add      r0, r0, r4, lsl #2       @ 0224CD9C 040180e0
    bl       sub_020CA9B0             @ 0224CDA0 02f7f9eb
    ldr      r0, [r5]                 @ 0224CDA4 000095e5
    add      r0, r0, #0x168           @ 0224CDA8 5a0f80e2
    add      r0, r0, #0x800           @ 0224CDAC 020b80e2
    add      r0, r0, r4, lsl #2       @ 0224CDB0 040180e0
    bl       sub_020CA9D4             @ 0224CDB4 06f7f9eb
    ldr      r0, [r5]                 @ 0224CDB8 000095e5
    add      r0, r0, #0x17c           @ 0224CDBC 5f0f80e2
    add      r0, r0, #0x800           @ 0224CDC0 020b80e2
    add      r0, r0, r4, lsl #2       @ 0224CDC4 040180e0
    bl       sub_020CA9D4             @ 0224CDC8 01f7f9eb
    add      r0, r4, #1               @ 0224CDCC 010084e2
    lsl      r0, r0, #0x10            @ 0224CDD0 0008a0e1
    asr      r4, r0, #0x10            @ 0224CDD4 4048a0e1
    cmp      r4, #5                   @ 0224CDD8 050054e3
    blt      sub_0224CD94             @ 0224CDDC ecffffba
    ldr      r1, [pc, #0x18]          @ 0224CDE0 18109fe5
    mov      r0, #0                   @ 0224CDE4 0000a0e3
    ldr      r2, [r1]                 @ 0224CDE8 002091e5
    mov      r1, #0xb                 @ 0224CDEC 0b10a0e3
    add      r2, r2, #0x1a4           @ 0224CDF0 692f82e2
    add      r2, r2, #0x800           @ 0224CDF4 022b82e2
    bl       sub_020CA888             @ 0224CDF8 a2f6f9eb
    pop      {r3, r4, r5, pc}         @ 0224CDFC 3880bde8
    .word    0x0225F900          @ 0224CE00

@ ======================================================================
@ sub_0224CE04  [arm]  addr=0x0224CE04 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CE04:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0224CE04 f8432de9
    ldr      r0, [pc, #0x154]         @ 0224CE08 54019fe5
    mov      r2, #0                   @ 0224CE0C 0020a0e3
    ldr      ip, [r0]                 @ 0224CE10 00c090e5
    mov      r6, r2                   @ 0224CE14 0260a0e1
    ldrb     r4, [ip, #0x9f0]         @ 0224CE18 f049dce5
    mov      r1, r2                   @ 0224CE1C 0210a0e1
    mov      r5, #1                   @ 0224CE20 0150a0e3
    mov      r0, r4                   @ 0224CE24 0400a0e1

@ ======================================================================
@ sub_0224CE28  [arm]  addr=0x0224CE28 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224CE28
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CE28:
    .arm
    tst      r4, r5, lsl r6           @ 0224CE28 150614e1
    beq      loc_0224CE44             @ 0224CE2C 0400000a
    ldrb     r3, [ip, #0x9f1]         @ 0224CE30 f139dce5
    tst      r3, r5, lsl r6           @ 0224CE34 150613e1
    addne    r2, r2, #1               @ 0224CE38 01208212
    lslne    r2, r2, #0x10            @ 0224CE3C 0228a011
    asrne    r2, r2, #0x10            @ 0224CE40 4228a011
loc_0224CE44:
    add      r3, r6, #1               @ 0224CE44 013086e2
    lsl      r3, r3, #0x10            @ 0224CE48 0338a0e1
    asr      r6, r3, #0x10            @ 0224CE4C 4368a0e1
    cmp      r6, #5                   @ 0224CE50 050056e3
    blt      sub_0224CE28             @ 0224CE54 f3ffffba
    mov      r3, r4                   @ 0224CE58 0430a0e1
    tst      r4, #1                   @ 0224CE5C 010014e3
    bne      loc_0224CEDC             @ 0224CE60 1d00001a
    ldrb     lr, [ip, #0x9f1]         @ 0224CE64 f1e9dce5
    mov      r7, #0                   @ 0224CE68 0070a0e3
    mov      r6, #1                   @ 0224CE6C 0160a0e3

@ ======================================================================
@ sub_0224CE70  [arm]  addr=0x0224CE70 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CE70:
    .arm
    asr      r3, r3, #1               @ 0224CE70 c330a0e1
    and      r3, r3, #0xff            @ 0224CE74 ff3003e2
    tst      lr, r3                   @ 0224CE78 03001ee1
    beq      loc_0224CEC0             @ 0224CE7C 0f00000a
    mov      r8, r1                   @ 0224CE80 0180a0e1
    mov      sb, r1                   @ 0224CE84 0190a0e1

@ ======================================================================
@ sub_0224CE88  [arm]  addr=0x0224CE88 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224CE88, sub_0224CE70
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CE88:
    .arm
    tst      r3, r6, lsl sb           @ 0224CE88 160913e1
    beq      loc_0224CEA0             @ 0224CE8C 0300000a
    tst      lr, r6, lsl sb           @ 0224CE90 16091ee1
    addne    r5, r8, #1               @ 0224CE94 01508812
    lslne    r5, r5, #0x10            @ 0224CE98 0558a011
    asrne    r8, r5, #0x10            @ 0224CE9C 4588a011
loc_0224CEA0:
    add      r5, sb, #1               @ 0224CEA0 015089e2
    lsl      r5, r5, #0x10            @ 0224CEA4 0558a0e1
    asr      sb, r5, #0x10            @ 0224CEA8 4598a0e1
    cmp      sb, #5                   @ 0224CEAC 050059e3
    blt      sub_0224CE88             @ 0224CEB0 f4ffffba
    cmp      r2, r8                   @ 0224CEB4 080052e1
    movlt    r2, r8                   @ 0224CEB8 0820a0b1
    movlt    r0, r3                   @ 0224CEBC 0300a0b1
loc_0224CEC0:
    tst      r3, #1                   @ 0224CEC0 010013e3
    bne      loc_0224CEDC             @ 0224CEC4 0400001a
    add      r5, r7, #1               @ 0224CEC8 015087e2
    lsl      r5, r5, #0x10            @ 0224CECC 0558a0e1
    asr      r7, r5, #0x10            @ 0224CED0 4578a0e1
    cmp      r7, #4                   @ 0224CED4 040057e3
    blt      sub_0224CE70             @ 0224CED8 e4ffffba
loc_0224CEDC:
    mov      r5, #0                   @ 0224CEDC 0050a0e3
    tst      r4, #0x10                @ 0224CEE0 100014e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0224CEE4 f883bd18
    ldrb     r6, [ip, #0x9f1]         @ 0224CEE8 f169dce5
    mov      sb, r5                   @ 0224CEEC 0590a0e1
    mov      r3, #1                   @ 0224CEF0 0130a0e3

@ ======================================================================
@ sub_0224CEF4  [arm]  addr=0x0224CEF4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CEF4:
    .arm
    lsl      r1, r4, #1               @ 0224CEF4 8410a0e1
    and      r4, r1, #0xff            @ 0224CEF8 ff4001e2
    tst      r6, r4                   @ 0224CEFC 040016e1
    beq      loc_0224CF44             @ 0224CF00 0f00000a
    mov      r7, r5                   @ 0224CF04 0570a0e1
    mov      r8, r5                   @ 0224CF08 0580a0e1

@ ======================================================================
@ sub_0224CF0C  [arm]  addr=0x0224CF0C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224CF0C, sub_0224CEF4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CF0C:
    .arm
    tst      r4, r3, lsl r8           @ 0224CF0C 130814e1
    beq      loc_0224CF24             @ 0224CF10 0300000a
    tst      r6, r3, lsl r8           @ 0224CF14 130816e1
    addne    r1, r7, #1               @ 0224CF18 01108712
    lslne    r1, r1, #0x10            @ 0224CF1C 0118a011
    asrne    r7, r1, #0x10            @ 0224CF20 4178a011
loc_0224CF24:
    add      r1, r8, #1               @ 0224CF24 011088e2
    lsl      r1, r1, #0x10            @ 0224CF28 0118a0e1
    asr      r8, r1, #0x10            @ 0224CF2C 4188a0e1
    cmp      r8, #5                   @ 0224CF30 050058e3
    blt      sub_0224CF0C             @ 0224CF34 f4ffffba
    cmp      r2, r7                   @ 0224CF38 070052e1
    movlt    r2, r7                   @ 0224CF3C 0720a0b1
    movlt    r0, r4                   @ 0224CF40 0400a0b1
loc_0224CF44:
    tst      r4, #0x10                @ 0224CF44 100014e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0224CF48 f883bd18
    add      r1, sb, #1               @ 0224CF4C 011089e2
    lsl      r1, r1, #0x10            @ 0224CF50 0118a0e1
    asr      sb, r1, #0x10            @ 0224CF54 4198a0e1
    cmp      sb, #4                   @ 0224CF58 040059e3
    blt      sub_0224CEF4             @ 0224CF5C e4ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0224CF60 f883bde8
    .word    0x0225F900          @ 0224CF64

@ ======================================================================
@ sub_0224CF68  [arm]  addr=0x0224CF68 size=0xCC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224CF68:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0224CF68 f04f2de9
    sub      sp, sp, #0x7c            @ 0224CF6C 7cd04de2
    ldr      r5, [pc, #0xcac]         @ 0224CF70 ac5c9fe5
    mov      r8, #2                   @ 0224CF74 0280a0e3
    ldr      r0, [r5]                 @ 0224CF78 000095e5
    add      r0, r0, #0x900           @ 0224CF7C 090c80e2
    ldrsh    r0, [r0, #0xea]          @ 0224CF80 fa0ed0e1
    cmp      r0, #0                   @ 0224CF84 000050e3
    addeq    sp, sp, #0x7c            @ 0224CF88 7cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224CF8C f08fbd08
    mov      fp, #0                   @ 0224CF90 00b0a0e3
    mov      r4, #0x26                @ 0224CF94 2640a0e3
    mov      r7, #0x38                @ 0224CF98 3870a0e3
    mov      r6, #0x50                @ 0224CF9C 5060a0e3
    mov      r0, fp                   @ 0224CFA0 0b00a0e1
    mov      r1, r8                   @ 0224CFA4 0810a0e1
    mov      r2, r7                   @ 0224CFA8 0720a0e1
    mov      r3, r6                   @ 0224CFAC 0630a0e1
    str      r4, [sp]                 @ 0224CFB0 00408de5
    bl       sub_0207FEC4             @ 0224CFB4 c2cbf8eb
    ldr      r0, [r5]                 @ 0224CFB8 000095e5
    add      r1, r0, #0x900           @ 0224CFBC 091c80e2
    ldrsh    r3, [r1, #0xea]          @ 0224CFC0 fa3ed1e1
    cmp      r3, #1                   @ 0224CFC4 010053e3
    bne      loc_0224D384             @ 0224CFC8 ed00001a
    mov      r0, #0x140               @ 0224CFCC 050da0e3
    mov      r4, #1                   @ 0224CFD0 0140a0e3
    add      r7, sp, #0x58            @ 0224CFD4 58708de2
    str      r0, [sp]                 @ 0224CFD8 00008de5
    mov      r1, #0xa8                @ 0224CFDC a810a0e3
    str      r1, [sp, #4]             @ 0224CFE0 04108de5
    mov      r0, r7                   @ 0224CFE4 0700a0e1
    mov      r2, r4                   @ 0224CFE8 0420a0e1
    mov      r3, fp                   @ 0224CFEC 0b30a0e1
    mov      r1, #0xe                 @ 0224CFF0 0e10a0e3
    bl       sub_020CA7AC             @ 0224CFF4 ecf5f9eb
    str      fp, [sp]                 @ 0224CFF8 00b08de5
    str      r7, [sp, #4]             @ 0224CFFC 04708de5
    ldr      r0, [r5]                 @ 0224D000 000095e5
    mov      r2, fp                   @ 0224D004 0b20a0e1
    add      r0, r0, #0x1a4           @ 0224D008 690f80e2
    add      r0, r0, #0x800           @ 0224D00C 020b80e2
    rsb      r1, r4, #0x710           @ 0224D010 711e64e2
    mov      r3, #0xb                 @ 0224D014 0b30a0e3
    bl       sub_020CA7D4             @ 0224D018 edf5f9eb
    ldr      r0, [r5]                 @ 0224D01C 000095e5
    mov      sl, fp                   @ 0224D020 0ba0a0e1
    add      r0, r0, #0x900           @ 0224D024 090c80e2
    strh     r6, [r0, #0xe8]          @ 0224D028 b86ec0e1
    mov      r6, fp                   @ 0224D02C 0b60a0e1
    mvn      r4, #0                   @ 0224D030 0040e0e3

@ ======================================================================
@ sub_0224D034  [arm]  addr=0x0224D034 size=0x5F0  category=unknown
@   - Uses multiply instructions
@   - Calls: battle_find_unit_index, sub_0224542C, sub_0224D034, sub_0224CE04, sub_022423B8, sub_0223F3A4, sub_0223F4BC, sub_0224D624 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224D034:
    .arm
    and      r0, sl, #0xff            @ 0224D034 ff000ae2
    mov      r1, #2                   @ 0224D038 0210a0e3
    bl       battle_find_unit_index   @ 0224D03C 860d00eb
    movs     r8, r0                   @ 0224D040 0080b0e1
    bmi      loc_0224D2D0             @ 0224D044 a100004a
    add      r1, sp, #0xe             @ 0224D048 0e108de2
    add      r2, sp, #0xc             @ 0224D04C 0c208de2
    bl       sub_0224542C             @ 0224D050 f5e0ffeb
    ldrsh    r2, [sp, #0xe]           @ 0224D054 fe20dde1
    mov      r0, r7                   @ 0224D058 0700a0e1
    mov      r1, #0x32                @ 0224D05C 3210a0e3
    str      r2, [sp]                 @ 0224D060 00208de5
    ldrsh    sb, [sp, #0xc]           @ 0224D064 fc90dde1
    mov      r2, #1                   @ 0224D068 0120a0e3
    mov      r3, r6                   @ 0224D06C 0630a0e1
    str      sb, [sp, #4]             @ 0224D070 04908de5
    bl       sub_020CA7AC             @ 0224D074 ccf5f9eb
    stm      sp, {r6, r7}             @ 0224D078 c0008de8
    ldr      r0, [r5]                 @ 0224D07C 000095e5
    add      r1, sl, #2               @ 0224D080 02108ae2
    add      r0, r0, #0x1a4           @ 0224D084 690f80e2
    add      r0, r0, #0x800           @ 0224D088 020b80e2
    add      r0, r0, r1, lsl #2       @ 0224D08C 010180e0
    ldr      r1, [pc, #0xb90]         @ 0224D090 901b9fe5
    mov      r2, r6                   @ 0224D094 0620a0e1
    mov      r3, #6                   @ 0224D098 0630a0e3
    bl       sub_020CA7D4             @ 0224D09C ccf5f9eb
    ldrsh    r2, [sp, #0xe]           @ 0224D0A0 fe20dde1
    mov      r0, r7                   @ 0224D0A4 0700a0e1
    mov      r1, #0x32                @ 0224D0A8 3210a0e3
    sub      r2, r2, #0x10            @ 0224D0AC 102042e2
    str      r2, [sp]                 @ 0224D0B0 00208de5
    ldrsh    sb, [sp, #0xc]           @ 0224D0B4 fc90dde1
    mov      r2, #1                   @ 0224D0B8 0120a0e3
    mov      r3, r6                   @ 0224D0BC 0630a0e1
    str      sb, [sp, #4]             @ 0224D0C0 04908de5
    bl       sub_020CA7AC             @ 0224D0C4 b8f5f9eb
    stm      sp, {r6, r7}             @ 0224D0C8 c0008de8
    ldr      r0, [r5]                 @ 0224D0CC 000095e5
    add      r1, sl, #7               @ 0224D0D0 07108ae2
    add      r0, r0, #0x1a4           @ 0224D0D4 690f80e2
    add      r0, r0, #0x800           @ 0224D0D8 020b80e2
    add      r0, r0, r1, lsl #2       @ 0224D0DC 010180e0
    mov      r1, #0x2d                @ 0224D0E0 2d10a0e3
    mov      r2, r6                   @ 0224D0E4 0620a0e1
    mov      r3, #7                   @ 0224D0E8 0730a0e3
    bl       sub_020CA7D4             @ 0224D0EC b8f5f9eb
    mov      r0, #2                   @ 0224D0F0 0200a0e3
    strb     r0, [sp, #0x3c]          @ 0224D0F4 3c00cde5
    mov      r0, #4                   @ 0224D0F8 0400a0e3
    str      r0, [sp, #0x40]          @ 0224D0FC 40008de5
    ldrsh    r2, [sp, #0xe]           @ 0224D100 fe20dde1
    ldr      r0, [pc, #0xb20]         @ 0224D104 200b9fe5
    mov      r1, #0x114               @ 0224D108 451fa0e3
    mla      sb, r8, r1, r0           @ 0224D10C 980129e0
    ldrsb    r1, [sb, #0x6f]          @ 0224D110 df16d9e1
    str      r6, [sp, #0x34]          @ 0224D114 34608de5
    str      r6, [sp, #0x38]          @ 0224D118 38608de5
    cmp      r1, #2                   @ 0224D11C 020051e3
    moveq    r0, #0xa                 @ 0224D120 0a00a003
    streq    r0, [sp, #0x40]          @ 0224D124 40008d05
    cmp      r1, #3                   @ 0224D128 030051e3
    moveq    r0, #0x10                @ 0224D12C 1000a003
    streq    r0, [sp, #0x40]          @ 0224D130 40008d05
    cmp      r1, #4                   @ 0224D134 040051e3
    moveq    r0, #0x16                @ 0224D138 1600a003
    streq    r0, [sp, #0x40]          @ 0224D13C 40008d05
    cmp      r1, #5                   @ 0224D140 050051e3
    moveq    r0, #0x1c                @ 0224D144 1c00a003
    streq    r0, [sp, #0x40]          @ 0224D148 40008d05
    mov      r0, #0x31                @ 0224D14C 3100a0e3
    ldrsh    r1, [sp, #0xc]           @ 0224D150 fc10dde1
    strb     r0, [sp, #0x4c]          @ 0224D154 4c00cde5
    mov      r0, #1                   @ 0224D158 0100a0e3
    .thumb
loc_0224D15C:
    lsls     r5, r1, #1               @ 0224D15C 4d00
    b        loc_0224CCFC             @ 0224D15E cde5
    .word    0xE5990034          @ 0224D160
    .word    0xE58D1048          @ 0224D164
    .word    0xE5991038          @ 0224D168
    .word    0xE58D0050          @ 0224D16C
    .word    0xE28D0034          @ 0224D170
    .word    0xE58D2044          @ 0224D174
    .word    0xE58D1054          @ 0224D178
    .word    0xEBF936AA          @ 0224D17C
    .word    0xE5951000          @ 0224D180
    .word    0xE081110A          @ 0224D184
    .word    0xE5810990          @ 0224D188
    .word    0xE5950000          @ 0224D18C
    .word    0xE080010A          @ 0224D190
    .word    0xE5900968          @ 0224D194
    .word    0xE1500004          @ 0224D198
    .word    0x1A000017          @ 0224D19C
    .word    0xE3A00000          @ 0224D1A0
    .word    0xE58D0010          @ 0224D1A4
    .word    0xE58D0014          @ 0224D1A8
    .word    0xE3A00002          @ 0224D1AC
    .word    0xE58D0018          @ 0224D1B0
    .word    0xE3A00004          @ 0224D1B4
    .word    0xE58D001C          @ 0224D1B8
    .word    0xE3A00031          @ 0224D1BC
    .word    0xE1DD20FE          @ 0224D1C0
    .word    0xE1DD10FC          @ 0224D1C4
    .word    0xE58D0028          @ 0224D1C8
    .word    0xE3A00001          @ 0224D1CC
    .word    0xE58D002C          @ 0224D1D0
    .word    0xE3A00003          @ 0224D1D4
    .word    0xE58D0030          @ 0224D1D8
    .word    0xE2422018          @ 0224D1DC
    .word    0xE2811008          @ 0224D1E0
    .word    0xE28D0010          @ 0224D1E4
    .word    0xE58D2020          @ 0224D1E8
    .word    0xE58D1024          @ 0224D1EC
    .word    0xEBF90162          @ 0224D1F0
    .word    0xE5951000          @ 0224D1F4
    .word    0xE081110A          @ 0224D1F8
    .word    0xE5810968          @ 0224D1FC
    .word    0xE1A00008          @ 0224D200
    .word    0xEBFFC7A4          @ 0224D204
    .word    0xE1A01000          @ 0224D208
    .word    0xE5950000          @ 0224D20C
    .word    0xE080010A          @ 0224D210
    .word    0xE5900968          @ 0224D214
    .word    0xEBF901CC          @ 0224D218
    .word    0xE1A00008          @ 0224D21C
    .word    0xEBFFC79D          @ 0224D220
    .word    0xEBF736DB          @ 0224D224
    .word    0xE5951000          @ 0224D228
    .word    0xE081108A          @ 0224D22C
    .word    0xE2811C09          @ 0224D230
    .word    0xE1C10DB4          @ 0224D234
    .word    0xE1D906DF          @ 0224D238
    .word    0xE5951000          @ 0224D23C
    .word    0xE2402001          @ 0224D240
    .word    0xE3A00018          @ 0224D244
    .word    0xE0030092          @ 0224D248
    .word    0xE081008A          @ 0224D24C
    .word    0xE2800C09          @ 0224D250
    .word    0xE1C03DBE          @ 0224D254
    .word    0xE5950000          @ 0224D258
    .word    0xE080010A          @ 0224D25C
    .word    0xE590097C          @ 0224D260
    .word    0xE1500004          @ 0224D264
    .word    0x1A000012          @ 0224D268
    .word    0xE3A00000          @ 0224D26C
    .word    0xE1DD20FE          @ 0224D270
    .word    0xE1DD10FC          @ 0224D274
    .word    0xE58D0010          @ 0224D278
    .word    0xE3A00001          @ 0224D27C
    .word    0xE2422028          @ 0224D280
    .word    0xE281100C          @ 0224D284
    .word    0xE58D0014          @ 0224D288
    .word    0xE58D0018          @ 0224D28C
    .word    0xE3A00003          @ 0224D290
    .word    0xE58D001C          @ 0224D294
    .word    0xE58D0030          @ 0224D298
    .word    0xE28D0010          @ 0224D29C
    .word    0xE58D2020          @ 0224D2A0
    .word    0xE58D1024          @ 0224D2A4
    .word    0xEBF90134          @ 0224D2A8
    .word    0xE5951000          @ 0224D2AC
    .word    0xE081110A          @ 0224D2B0
    .word    0xE581097C          @ 0224D2B4
    .word    0xE5950000          @ 0224D2B8
    .word    0xE5D92070          @ 0224D2BC
    .word    0xE080010A          @ 0224D2C0
    .word    0xE59F1964          @ 0224D2C4
    .word    0xE590097C          @ 0224D2C8
    .word    0xEBF90183          @ 0224D2CC
    .arm
loc_0224D2D0:
    add      r0, sl, #1               @ 0224D2D0 01008ae2
    lsl      r0, r0, #0x10            @ 0224D2D4 0008a0e1
    lsr      sl, r0, #0x10            @ 0224D2D8 20a8a0e1
    cmp      sl, #5                   @ 0224D2DC 05005ae3
    blo      sub_0224D034             @ 0224D2E0 53ffff3a
    mov      r4, #0xeb                @ 0224D2E4 eb40a0e3
    mov      r0, r4                   @ 0224D2E8 0400a0e1
    bl       thunk_02088128           @ 0224D2EC 8debf8eb
    mov      r1, #2                   @ 0224D2F0 0210a0e3
    mov      r0, #0                   @ 0224D2F4 0000a0e3
    str      r1, [sp]                 @ 0224D2F8 00108de5
    str      r0, [sp, #4]             @ 0224D2FC 04008de5
    mov      r2, r4                   @ 0224D300 0420a0e1
    mov      r3, r0                   @ 0224D304 0030a0e1
    mov      r1, #1                   @ 0224D308 0110a0e3
    str      r0, [sp, #8]             @ 0224D30C 08008de5
    bl       sub_02087A48             @ 0224D310 cce9f8eb
    mov      r0, r4                   @ 0224D314 0400a0e1
    bl       sub_020881FC             @ 0224D318 b7ebf8eb
    ldr      r4, [pc, #0x900]         @ 0224D31C 00499fe5
    ldr      r1, [r4]                 @ 0224D320 001094e5
    ldrb     r0, [r1, #0x9ef]         @ 0224D324 ef09d1e5
    cmp      r0, #0                   @ 0224D328 000050e3
    add      r0, r1, #0x900           @ 0224D32C 090c81e2
    beq      loc_0224D340             @ 0224D330 0200000a
    mov      r1, #0x64                @ 0224D334 6410a0e3
    strh     r1, [r0, #0xea]          @ 0224D338 ba1ec0e1
    b        loc_0224D354             @ 0224D33C 040000ea
loc_0224D340:
    mov      r1, #0xc8                @ 0224D340 c810a0e3
    strh     r1, [r0, #0xea]          @ 0224D344 ba1ec0e1
    bl       sub_0224CE04             @ 0224D348 adfeffeb
    ldr      r1, [r4]                 @ 0224D34C 001094e5
    strb     r0, [r1, #0x9f0]         @ 0224D350 f009c1e5
loc_0224D354:
    ldr      r2, [r4]                 @ 0224D354 002094e5
    ldrb     r1, [r2, #0x9f0]         @ 0224D358 f019d2e5
    ldrb     r0, [r2, #0x9f1]         @ 0224D35C f109d2e5
    tst      r1, r0                   @ 0224D360 000011e1
    addeq    r0, r2, #0x900           @ 0224D364 090c8202
    moveq    r1, #0x12c               @ 0224D368 4b1fa003
    strheq   r1, [r0, #0xea]          @ 0224D36C ba1ec001
    mov      r0, #1                   @ 0224D370 0100a0e3
    bl       sub_022423B8             @ 0224D374 0fd4ffeb
    add      r0, fp, #1               @ 0224D378 01008be2
    and      fp, r0, #0xff            @ 0224D37C ffb000e2
    b        loc_0224D8D0             @ 0224D380 520100ea
loc_0224D384:
    cmp      r3, #0x64                @ 0224D384 640053e3
    mov      r4, fp                   @ 0224D388 0b40a0e1
    bne      loc_0224D3B0             @ 0224D38C 0700001a
    mov      r0, #0x65                @ 0224D390 6500a0e3
    strh     r0, [r1, #0xea]          @ 0224D394 ba0ec1e1
    ldr      r4, [r5]                 @ 0224D398 004095e5
    mov      r0, fp                   @ 0224D39C 0b00a0e1
    add      r1, r4, #0x900           @ 0224D3A0 091c84e2
    ldrh     r2, [r1, #0xec]          @ 0224D3A4 bc2ed1e1
    mov      r1, r8                   @ 0224D3A8 0810a0e1
    b        loc_0224D8C0             @ 0224D3AC 430100ea
loc_0224D3B0:
    cmp      r3, #0x65                @ 0224D3B0 650053e3
    mov      r2, #1                   @ 0224D3B4 0120a0e3
    bne      loc_0224D4B8             @ 0224D3B8 3e00001a
    mov      r0, r2                   @ 0224D3BC 0200a0e1
    str      r0, [sp]                 @ 0224D3C0 00008de5
    mov      r2, r7                   @ 0224D3C4 0720a0e1
    mov      r0, #0xc0                @ 0224D3C8 c000a0e3
    mov      r1, #0xa8                @ 0224D3CC a810a0e3
    mov      r3, #0x10                @ 0224D3D0 1030a0e3
    mov      r6, fp                   @ 0224D3D4 0b60a0e1
    mov      r7, fp                   @ 0224D3D8 0b70a0e1
    str      fp, [sp, #4]             @ 0224D3DC 04b08de5
    bl       sub_0223F3A4             @ 0224D3E0 efc7ffeb
    cmp      r0, #0                   @ 0224D3E4 000050e3
    addne    r0, fp, #1               @ 0224D3E8 01008b12
    lslne    r0, r0, #0x10            @ 0224D3EC 0008a011
    asrne    r6, r0, #0x10            @ 0224D3F0 4068a011
    bne      loc_0224D40C             @ 0224D3F4 0400001a
    bl       sub_0223F4BC             @ 0224D3F8 2fc8ffeb
    cmp      r0, #0                   @ 0224D3FC 000050e3
    addge    r0, fp, #1               @ 0224D400 01008ba2
    lslge    r0, r0, #0x10            @ 0224D404 0008a0a1
    asrge    r7, r0, #0x10            @ 0224D408 4078a0a1
    .thumb
loc_0224D40C:
    cbz      r3, #0x224d48a           @ 0224D40C ebb3
    .hword   0xEBF8              @ 0224D40E
    .word    0xE3100001          @ 0224D410
    .word    0x12870001          @ 0224D414
    .word    0x11A00800          @ 0224D418
    .word    0x11A07840          @ 0224D41C
    .word    0x1A000008          @ 0224D420
    .word    0xEBF8B3E5          @ 0224D424
    .word    0xE3100002          @ 0224D428
    .word    0x05950000          @ 0224D42C
    .word    0x02800C09          @ 0224D430
    .word    0x01D00FF2          @ 0224D434
    .word    0x03500000          @ 0224D438
    .word    0x12860001          @ 0224D43C
    .word    0x11A00800          @ 0224D440
    .word    0x11A06840          @ 0224D444
    .word    0xE3570000          @ 0224D448
    .word    0x0A000004          @ 0224D44C
    .word    0xEBFFFE2F          @ 0224D450
    .word    0xE5950000          @ 0224D454
    .word    0xE2801C09          @ 0224D458
    .word    0xE3A00001          @ 0224D45C
    .word    0xEA00000A          @ 0224D460
    .word    0xE3560000          @ 0224D464
    .word    0x0A00000B          @ 0224D468
    .word    0xE5950000          @ 0224D46C
    .word    0xE5C049F0          @ 0224D470
    .word    0xE5950000          @ 0224D474
    .word    0xE2800C09          @ 0224D478
    .word    0xE1C04FB2          @ 0224D47C
    .word    0xEBFFFE23          @ 0224D480
    .word    0xE5951000          @ 0224D484
    .word    0xE3A00002          @ 0224D488
    .word    0xE2811C09          @ 0224D48C
    .word    0xE1C14EBA          @ 0224D490
    .word    0xEBF8FB4E          @ 0224D494
    .word    0xEBFFFE3A          @ 0224D498
    .word    0xE5950000          @ 0224D49C
    .word    0xE2800C09          @ 0224D4A0
    .word    0xE1D01EF8          @ 0224D4A4
    .word    0xE3510000          @ 0224D4A8
    .word    0x12411008          @ 0224D4AC
    .word    0x11C01EB8          @ 0224D4B0
    .word    0xEA0000FC          @ 0224D4B4
    .arm
loc_0224D4B8:
    cmp      r3, #0xc8                @ 0224D4B8 c80053e3
    bne      loc_0224D4FC             @ 0224D4BC 0e00001a
    ldrsh    r0, [r1, #0xe8]          @ 0224D4C0 f80ed1e1
    mov      r2, #0xc9                @ 0224D4C4 c920a0e3
    cmp      r0, #0                   @ 0224D4C8 000050e3
    subne    r0, r0, #8               @ 0224D4CC 08004012
    strhne   r0, [r1, #0xe8]          @ 0224D4D0 b80ec111
    ldr      r1, [r5]                 @ 0224D4D4 001095e5
    mov      r0, #0                   @ 0224D4D8 0000a0e3
    add      r1, r1, #0x900           @ 0224D4DC 091c81e2
    strh     r2, [r1, #0xea]          @ 0224D4E0 ba2ec1e1
    ldr      r4, [r5]                 @ 0224D4E4 004095e5
    mov      r3, r0                   @ 0224D4E8 0030a0e1
    add      r1, r4, #0x900           @ 0224D4EC 091c84e2
    ldrh     r2, [r1, #0xec]          @ 0224D4F0 bc2ed1e1
loc_0224D4F4:
    mov      r1, #2                   @ 0224D4F4 0210a0e3
    b        loc_0224D8C4             @ 0224D4F8 f10000ea
loc_0224D4FC:
    cmp      r3, #0xc9                @ 0224D4FC c90053e3
    bne      loc_0224D7D8             @ 0224D500 b400001a
    ldrb     r6, [r0, #0x9f0]         @ 0224D504 f069d0e5
    mov      r0, r2                   @ 0224D508 0200a0e1
    mov      r2, r7                   @ 0224D50C 0720a0e1
    str      r0, [sp]                 @ 0224D510 00008de5
    mov      r3, #0x10                @ 0224D514 1030a0e3
    mov      r0, #0xc0                @ 0224D518 c000a0e3
    mov      r1, #0xa8                @ 0224D51C a810a0e3
    mov      sl, fp                   @ 0224D520 0ba0a0e1
    mov      r7, fp                   @ 0224D524 0b70a0e1
    mov      r8, fp                   @ 0224D528 0b80a0e1
    str      fp, [sp, #4]             @ 0224D52C 04b08de5
    bl       sub_0223F3A4             @ 0224D530 9bc7ffeb
    cmp      r0, #0                   @ 0224D534 000050e3
    addne    r0, fp, #1               @ 0224D538 01008b12
    lslne    r0, r0, #0x10            @ 0224D53C 0008a011
    asrne    r7, r0, #0x10            @ 0224D540 4078a011
    bne      sub_0224D624             @ 0224D544 3600001a
    bl       sub_0223F4BC             @ 0224D548 dbc7ffeb
    mov      sb, r0                   @ 0224D54C 0090a0e1
    mov      r0, #0x10                @ 0224D550 1000a0e3
    sub      r0, r0, #0x12            @ 0224D554 120040e2
    cmp      sb, r0                   @ 0224D558 000059e1
    addeq    r0, fp, #1               @ 0224D55C 01008b02
    lsleq    r0, r0, #0x10            @ 0224D560 0008a001
    asreq    sl, r0, #0x10            @ 0224D564 40a8a001
    beq      sub_0224D624             @ 0224D568 2d00000a
    mov      r0, #0x10                @ 0224D56C 1000a0e3
    sub      r0, r0, #0x13            @ 0224D570 130040e2
    cmp      sb, r0                   @ 0224D574 000059e1
    addeq    r0, fp, #1               @ 0224D578 01008b02
    lsleq    r0, r0, #0x10            @ 0224D57C 0008a001
    asreq    r4, r0, #0x10            @ 0224D580 4048a001
    beq      sub_0224D624             @ 0224D584 2600000a
    cmp      sb, #0                   @ 0224D588 000059e3
    blt      sub_0224D624             @ 0224D58C 240000ba
    ldr      r1, [r5]                 @ 0224D590 001095e5
    ldrb     r0, [r1, #0x9f0]         @ 0224D594 f009d1e5
    ldrb     r1, [r1, #0x9f1]         @ 0224D598 f119d1e5
    tst      r1, r0                   @ 0224D59C 000011e1
    beq      loc_0224D5BC             @ 0224D5A0 0500000a
    mov      r1, #1                   @ 0224D5A4 0110a0e3
    tst      r0, r1, lsl sb           @ 0224D5A8 110910e1
    addne    r0, fp, #1               @ 0224D5AC 01008b12
    lslne    r0, r0, #0x10            @ 0224D5B0 0008a011
    asrne    r8, r0, #0x10            @ 0224D5B4 4088a011
    bne      sub_0224D624             @ 0224D5B8 1900001a
loc_0224D5BC:
    mov      r5, #0                   @ 0224D5BC 0050a0e3
    mov      r1, r5                   @ 0224D5C0 0510a0e1
    bl       sub_022508A8             @ 0224D5C4 b70c00eb
    cmp      sb, r0                   @ 0224D5C8 000059e1
    bge      loc_0224D5D8             @ 0224D5CC 010000aa
    mov      r0, #1                   @ 0224D5D0 0100a0e3
    b        loc_0224D5F0             @ 0224D5D4 050000ea
loc_0224D5D8:
    ldr      r0, [pc, #0x644]         @ 0224D5D8 44069fe5
    mov      r1, #1                   @ 0224D5DC 0110a0e3
    ldr      r0, [r0]                 @ 0224D5E0 000090e5
    ldrb     r0, [r0, #0x9f0]         @ 0224D5E4 f009d0e5
    bl       sub_022508A8             @ 0224D5E8 ae0c00eb
    mov      r0, r5                   @ 0224D5EC 0500a0e1
loc_0224D5F0:
    bl       sub_0224DC38             @ 0224D5F0 900100eb
    ldr      r0, [pc, #0x628]         @ 0224D5F4 28069fe5
    ldr      r0, [r0]                 @ 0224D5F8 000090e5
    ldrb     r0, [r0, #0x9f0]         @ 0224D5FC f009d0e5
    cmp      r0, r6                   @ 0224D600 060050e1
    beq      sub_0224D624             @ 0224D604 0600000a
    mov      r5, #8                   @ 0224D608 0850a0e3
    mov      r0, r5                   @ 0224D60C 0500a0e1
    bl       sub_0208C2DC             @ 0224D610 31fbf8eb
    mov      r0, r5                   @ 0224D614 0500a0e1
    bl       sub_0208C1D4             @ 0224D618 edfaf8eb
    add      r0, fp, #1               @ 0224D61C 01008be2
    and      fp, r0, #0xff            @ 0224D620 ffb000e2

@ ======================================================================
@ sub_0224D624  [arm]  addr=0x0224D624 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224D624:
    .arm
    ldr      r5, [pc, #0x5f8]         @ 0224D624 f8559fe5
    mov      sb, #0                   @ 0224D628 0090a0e3
    ldr      r0, [r5]                 @ 0224D62C 000095e5
    add      r0, r0, #0x900           @ 0224D630 090c80e2
    ldrsh    r1, [r0, #0xe8]          @ 0224D634 f81ed0e1
    cmp      r1, #0                   @ 0224D638 000051e3
    subne    r1, r1, #8               @ 0224D63C 08104112
    strhne   r1, [r0, #0xe8]          @ 0224D640 b81ec011
    bl       thunk_0207A3E0           @ 0224D644 65b3f8eb
    tst      r0, #0x20                @ 0224D648 200010e3
    bne      loc_0224D658             @ 0224D64C 0100001a
    cmp      sl, #0                   @ 0224D650 00005ae3
    beq      loc_0224D6BC             @ 0224D654 1800000a
loc_0224D658:
    ldr      r3, [r5]                 @ 0224D658 003095e5
    ldrb     r1, [r3, #0x9f0]         @ 0224D65C f019d3e5
    tst      r1, #1                   @ 0224D660 010011e3
    bne      loc_0224D6A8             @ 0224D664 0f00001a
    ldrb     r2, [r3, #0x9f1]         @ 0224D668 f129d3e5
    mov      r4, #0                   @ 0224D66C 0040a0e3

@ ======================================================================
@ sub_0224D670  [arm]  addr=0x0224D670 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224D670
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224D670:
    .arm
    asr      r0, r1, #1               @ 0224D670 c100a0e1
    and      r1, r0, #0xff            @ 0224D674 ff1000e2
    tst      r2, r1                   @ 0224D678 010012e1
    addne    r0, fp, #1               @ 0224D67C 01008b12
    strbne   r1, [r3, #0x9f0]         @ 0224D680 f019c315
    andne    fp, r0, #0xff            @ 0224D684 ffb00012
    bne      loc_0224D6A8             @ 0224D688 0600001a
    tst      r1, #1                   @ 0224D68C 010011e3
    bne      loc_0224D6A8             @ 0224D690 0400001a
    add      r0, r4, #1               @ 0224D694 010084e2
    lsl      r0, r0, #0x10            @ 0224D698 0008a0e1
    lsr      r4, r0, #0x10            @ 0224D69C 2048a0e1
    cmp      r4, #4                   @ 0224D6A0 040054e3
    blo      sub_0224D670             @ 0224D6A4 f1ffff3a
loc_0224D6A8:
    ldr      r0, [r5]                 @ 0224D6A8 000095e5
    ldrb     r0, [r0, #0x9f0]         @ 0224D6AC f009d0e5
    cmp      r0, r6                   @ 0224D6B0 060050e1
    beq      loc_0224D7C0             @ 0224D6B4 4100000a
    b        loc_0224D730             @ 0224D6B8 1c0000ea
loc_0224D6BC:
    bl       thunk_0207A3E0           @ 0224D6BC 47b3f8eb
    tst      r0, #0x10                @ 0224D6C0 100010e3
    bne      loc_0224D6D0             @ 0224D6C4 0100001a
    cmp      r4, #0                   @ 0224D6C8 000054e3
    beq      loc_0224D744             @ 0224D6CC 1c00000a
loc_0224D6D0:
    ldr      r2, [r5]                 @ 0224D6D0 002095e5
    ldrb     r4, [r2, #0x9f0]         @ 0224D6D4 f049d2e5
    tst      r4, #0x10                @ 0224D6D8 100014e3
    bne      loc_0224D720             @ 0224D6DC 0f00001a
    ldrb     r1, [r2, #0x9f1]         @ 0224D6E0 f119d2e5
    mov      r3, #0                   @ 0224D6E4 0030a0e3

@ ======================================================================
@ sub_0224D6E8  [arm]  addr=0x0224D6E8 size=0x260  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224D6E8, sub_0224CD14, sub_0224CD88, sub_0223F3A4, sub_0223EA14
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224D6E8:
    .arm
    lsl      r0, r4, #1               @ 0224D6E8 8400a0e1
    and      r4, r0, #0xff            @ 0224D6EC ff4000e2
    tst      r1, r4                   @ 0224D6F0 040011e1
    addne    r0, fp, #1               @ 0224D6F4 01008b12
    strbne   r4, [r2, #0x9f0]         @ 0224D6F8 f049c215
    andne    fp, r0, #0xff            @ 0224D6FC ffb00012
    bne      loc_0224D720             @ 0224D700 0600001a
    tst      r4, #0x10                @ 0224D704 100014e3
    bne      loc_0224D720             @ 0224D708 0400001a
    add      r0, r3, #1               @ 0224D70C 010083e2
    lsl      r0, r0, #0x10            @ 0224D710 0008a0e1
    lsr      r3, r0, #0x10            @ 0224D714 2038a0e1
    cmp      r3, #4                   @ 0224D718 040053e3
    blo      sub_0224D6E8             @ 0224D71C f1ffff3a
loc_0224D720:
    ldr      r0, [r5]                 @ 0224D720 000095e5
    ldrb     r0, [r0, #0x9f0]         @ 0224D724 f009d0e5
    cmp      r0, r6                   @ 0224D728 060050e1
    beq      loc_0224D7C0             @ 0224D72C 2300000a
loc_0224D730:
    mov      r4, #8                   @ 0224D730 0840a0e3
    mov      r0, r4                   @ 0224D734 0400a0e1
    bl       sub_0208C2DC             @ 0224D738 e7faf8eb
    mov      r0, r4                   @ 0224D73C 0400a0e1
    b        loc_0224D7BC             @ 0224D740 1d0000ea
loc_0224D744:
    bl       thunk_0207A3C0           @ 0224D744 1db3f8eb
    tst      r0, #1                   @ 0224D748 010010e3
    cmpeq    r8, #0                   @ 0224D74C 00005803
    beq      loc_0224D770             @ 0224D750 0600000a
    bl       sub_0224CD14             @ 0224D754 6efdffeb
    ldr      r0, [r5]                 @ 0224D758 000095e5
    add      r0, r0, #0x900           @ 0224D75C 090c80e2
    strh     sb, [r0, #0xea]          @ 0224D760 ba9ec0e1
    bl       sub_0224CD88             @ 0224D764 87fdffeb
    mov      r0, #1                   @ 0224D768 0100a0e3
    b        loc_0224D7BC             @ 0224D76C 120000ea
loc_0224D770:
    bl       thunk_0207A3C0           @ 0224D770 12b3f8eb
    tst      r0, #2                   @ 0224D774 020010e3
    cmpeq    r7, #0                   @ 0224D778 00005703
    ldreq    r0, [r5]                 @ 0224D77C 00009505
    addeq    r0, r0, #0x900           @ 0224D780 090c8002
    ldrsheq  r0, [r0, #0xf2]          @ 0224D784 f20fd001
    cmpeq    r0, #0                   @ 0224D788 00005003
    beq      loc_0224D7C0             @ 0224D78C 0b00000a
    ldr      r0, [r5]                 @ 0224D790 000095e5
    strb     sb, [r0, #0x9f0]         @ 0224D794 f099c0e5
    ldr      r0, [r5]                 @ 0224D798 000095e5
    add      r0, r0, #0x900           @ 0224D79C 090c80e2
    strh     sb, [r0, #0xf2]          @ 0224D7A0 b29fc0e1
    bl       sub_0224CD14             @ 0224D7A4 5afdffeb
    ldr      r0, [r5]                 @ 0224D7A8 000095e5
    add      r0, r0, #0x900           @ 0224D7AC 090c80e2
    strh     sb, [r0, #0xea]          @ 0224D7B0 ba9ec0e1
    bl       sub_0224CD88             @ 0224D7B4 73fdffeb
    mov      r0, #2                   @ 0224D7B8 0200a0e3
loc_0224D7BC:
    bl       sub_0208C1D4             @ 0224D7BC 84faf8eb
loc_0224D7C0:
    ldr      r4, [r5]                 @ 0224D7C0 004095e5
    mov      r0, #0                   @ 0224D7C4 0000a0e3
    add      r1, r4, #0x900           @ 0224D7C8 091c84e2
    ldrh     r2, [r1, #0xec]          @ 0224D7CC bc2ed1e1
    mov      r3, r0                   @ 0224D7D0 0030a0e1
    b        loc_0224D4F4             @ 0224D7D4 46ffffea
loc_0224D7D8:
    cmp      r3, #0x12c               @ 0224D7D8 4b0f53e3
    bne      loc_0224D804             @ 0224D7DC 0800001a
    ldrsh    r0, [r1, #0xe8]          @ 0224D7E0 f80ed1e1
    cmp      r0, #0                   @ 0224D7E4 000050e3
    subne    r0, r0, #8               @ 0224D7E8 08004012
    strhne   r0, [r1, #0xe8]          @ 0224D7EC b80ec111
    ldr      r0, [r5]                 @ 0224D7F0 000095e5
    ldr      r1, [pc, #0x438]         @ 0224D7F4 38149fe5
    add      r0, r0, #0x900           @ 0224D7F8 090c80e2
    strh     r1, [r0, #0xea]          @ 0224D7FC ba1ec0e1
    b        loc_0224D8D0             @ 0224D800 320000ea
loc_0224D804:
    add      r0, r6, #0xdd            @ 0224D804 dd0086e2
    cmp      r3, r0                   @ 0224D808 000053e1
    bne      loc_0224D8D0             @ 0224D80C 2f00001a
    ldrsh    r0, [r1, #0xe8]          @ 0224D810 f80ed1e1
    mov      r6, fp                   @ 0224D814 0b60a0e1
    mov      r3, #0x10                @ 0224D818 1030a0e3
    cmp      r0, #0                   @ 0224D81C 000050e3
    subne    r0, r0, #8               @ 0224D820 08004012
    strhne   r0, [r1, #0xe8]          @ 0224D824 b80ec111
    str      r2, [sp]                 @ 0224D828 00208de5
    mov      r0, #0xc0                @ 0224D82C c000a0e3
    mov      r1, #0xa8                @ 0224D830 a810a0e3
    mov      r2, #0x38                @ 0224D834 3820a0e3
    str      r4, [sp, #4]             @ 0224D838 04408de5
    bl       sub_0223F3A4             @ 0224D83C d8c6ffeb
    cmp      r0, #0                   @ 0224D840 000050e3
    addne    r0, r6, #1               @ 0224D844 01008612
    lslne    r0, r0, #0x10            @ 0224D848 0008a011
    asrne    r6, r0, #0x10            @ 0224D84C 4068a011
    bl       thunk_0207A3C0           @ 0224D850 dab2f8eb
    tst      r0, #2                   @ 0224D854 020010e3
    ldreq    r0, [r5]                 @ 0224D858 00009505
    addeq    r0, r0, #0x900           @ 0224D85C 090c8002
    ldrsheq  r0, [r0, #0xf2]          @ 0224D860 f20fd001
    cmpeq    r0, #0                   @ 0224D864 00005003
    addne    r0, r6, #1               @ 0224D868 01008612
    lslne    r0, r0, #0x10            @ 0224D86C 0008a011
    asrne    r6, r0, #0x10            @ 0224D870 4068a011
    cmp      r6, #0                   @ 0224D874 000056e3
    beq      loc_0224D8AC             @ 0224D878 0b00000a
    ldr      r0, [r5]                 @ 0224D87C 000095e5
    strb     r4, [r0, #0x9f0]         @ 0224D880 f049c0e5
    ldr      r0, [r5]                 @ 0224D884 000095e5
    add      r0, r0, #0x900           @ 0224D888 090c80e2
    strh     r4, [r0, #0xf2]          @ 0224D88C b24fc0e1
    bl       sub_0224CD14             @ 0224D890 1ffdffeb
    ldr      r1, [r5]                 @ 0224D894 001095e5
    mov      r0, #2                   @ 0224D898 0200a0e3
    add      r1, r1, #0x900           @ 0224D89C 091c81e2
    strh     r4, [r1, #0xea]          @ 0224D8A0 ba4ec1e1
    bl       sub_0208C1D4             @ 0224D8A4 4afaf8eb
    bl       sub_0224CD88             @ 0224D8A8 36fdffeb
loc_0224D8AC:
    ldr      r4, [r5]                 @ 0224D8AC 004095e5
    mov      r0, #0                   @ 0224D8B0 0000a0e3
    add      r1, r4, #0x900           @ 0224D8B4 091c84e2
    ldrh     r2, [r1, #0xec]          @ 0224D8B8 bc2ed1e1
    mov      r1, #2                   @ 0224D8BC 0210a0e3
loc_0224D8C0:
    mov      r3, #1                   @ 0224D8C0 0130a0e3
loc_0224D8C4:
    str      r2, [sp]                 @ 0224D8C4 00208de5
    ldrb     r2, [r4, #0x9f0]         @ 0224D8C8 f029d4e5
    bl       sub_0223EA14             @ 0224D8CC 50c4ffeb
loc_0224D8D0:
    ldr      r6, [pc, #0x34c]         @ 0224D8D0 4c639fe5
    mov      r1, #0                   @ 0224D8D4 0010a0e3
    ldr      r2, [r6]                 @ 0224D8D8 002096e5
    ldrb     r0, [r2, #0x9ee]         @ 0224D8DC ee09d2e5
    cmp      r0, #0                   @ 0224D8E0 000050e3
    add      r0, r2, #0x900           @ 0224D8E4 090c82e2
    bne      loc_0224D918             @ 0224D8E8 0a00001a
    ldrh     r1, [r0, #0xec]          @ 0224D8EC bc1ed0e1
    add      r1, r1, #4               @ 0224D8F0 041081e2
    strh     r1, [r0, #0xec]          @ 0224D8F4 bc1ec0e1
    ldr      r1, [r6]                 @ 0224D8F8 001096e5
    add      r0, r1, #0x900           @ 0224D8FC 090c81e2
    ldrh     r0, [r0, #0xec]          @ 0224D900 bc0ed0e1
    cmp      r0, #0x64                @ 0224D904 640050e3
    ldrbhs   r0, [r1, #0x9ee]         @ 0224D908 ee09d125
    addhs    r0, r0, #1               @ 0224D90C 01008022
    strbhs   r0, [r1, #0x9ee]         @ 0224D910 ee09c125
    b        loc_0224D938             @ 0224D914 070000ea
loc_0224D918:
    ldrh     r2, [r0, #0xec]          @ 0224D918 bc2ed0e1
    sub      r2, r2, #4               @ 0224D91C 042042e2
    strh     r2, [r0, #0xec]          @ 0224D920 bc2ec0e1
    ldr      r2, [r6]                 @ 0224D924 002096e5
    add      r0, r2, #0x900           @ 0224D928 090c82e2
    ldrh     r0, [r0, #0xec]          @ 0224D92C bc0ed0e1
    cmp      r0, #0x20                @ 0224D930 200050e3
    strbls   r1, [r2, #0x9ee]         @ 0224D934 ee19c295
loc_0224D938:
    cmp      fp, #0                   @ 0224D938 00005be3
    beq      loc_0224D9CC             @ 0224D93C 2200000a
    mov      r4, #0                   @ 0224D940 0040a0e3
    mov      r7, r4                   @ 0224D944 0470a0e1

@ ======================================================================
@ sub_0224D948  [arm]  addr=0x0224D948 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022422E8, sub_0224D948
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224D948:
    .arm
    add      r0, r4, #6               @ 0224D948 060084e2
    lsl      r0, r0, #0x10            @ 0224D94C 0008a0e1
    mov      r1, r7                   @ 0224D950 0710a0e1
    mov      r2, r7                   @ 0224D954 0720a0e1
    lsr      r0, r0, #0x10            @ 0224D958 2008a0e1
    bl       sub_022422E8             @ 0224D95C 61d2ffeb
    add      r0, r4, #1               @ 0224D960 010084e2
    lsl      r0, r0, #0x10            @ 0224D964 0008a0e1
    lsr      r4, r0, #0x10            @ 0224D968 2048a0e1
    cmp      r4, #5                   @ 0224D96C 050054e3
    blo      sub_0224D948             @ 0224D970 f4ffff3a
    ldr      r8, [pc, #0x2a8]         @ 0224D974 a8829fe5
    mov      r4, #0                   @ 0224D978 0040a0e3
    mov      r5, #1                   @ 0224D97C 0150a0e3

@ ======================================================================
@ sub_0224D980  [arm]  addr=0x0224D980 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: battle_find_unit_index, sub_0224D9B8, sub_022422E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224D980:
    .arm
    mov      r1, r5                   @ 0224D980 0510a0e1
    and      r0, r7, #0xff            @ 0224D984 ff0007e2
    bl       battle_find_unit_index   @ 0224D988 330b00eb
    cmp      r0, #0                   @ 0224D98C 000050e3
    blt      sub_0224D9B8             @ 0224D990 080000ba
    ldr      r1, [r8]                 @ 0224D994 001098e5
    ldrb     r1, [r1, #0x9f0]         @ 0224D998 f019d1e5
    tst      r1, r5, lsl r7           @ 0224D99C 150711e1
    beq      sub_0224D9B8             @ 0224D9A0 0400000a
    lsl      r0, r0, #0x10            @ 0224D9A4 0008a0e1
    mov      r1, r5                   @ 0224D9A8 0510a0e1
    mov      r2, r4                   @ 0224D9AC 0420a0e1
    lsr      r0, r0, #0x10            @ 0224D9B0 2008a0e1
    bl       sub_022422E8             @ 0224D9B4 4bd2ffeb

@ ======================================================================
@ sub_0224D9B8  [arm]  addr=0x0224D9B8 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224D980
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224D9B8:
    .arm
    add      r0, r7, #1               @ 0224D9B8 010087e2
    lsl      r0, r0, #0x10            @ 0224D9BC 0008a0e1
    lsr      r7, r0, #0x10            @ 0224D9C0 2078a0e1
    cmp      r7, #5                   @ 0224D9C4 050057e3
    blo      sub_0224D980             @ 0224D9C8 ecffff3a
loc_0224D9CC:
    ldr      r3, [r6]                 @ 0224D9CC 003096e5
    mov      r2, #0xa8                @ 0224D9D0 a820a0e3
    add      r0, r3, #0x900           @ 0224D9D4 090c83e2
    ldrsh    r1, [r0, #0xe8]          @ 0224D9D8 f81ed0e1
    add      r0, r3, #0x1a4           @ 0224D9DC 690f83e2
    add      r0, r0, #0x800           @ 0224D9E0 020b80e2
    add      r1, r1, #0xc0            @ 0224D9E4 c01081e2
    bl       sub_020CA8EC             @ 0224D9E8 bff3f9eb
    ldr      r8, [pc, #0x238]         @ 0224D9EC 38829fe5
    mov      sl, #0                   @ 0224D9F0 00a0a0e3
    add      fp, sp, #0xe             @ 0224D9F4 0eb08de2
    mov      r7, #0x100               @ 0224D9F8 017ca0e3
    mvn      r4, #0                   @ 0224D9FC 0040e0e3
    mov      r5, #0x114               @ 0224DA00 455fa0e3

@ ======================================================================
@ sub_0224DA04  [arm]  addr=0x0224DA04 size=0x164  category=unknown
@   - Uses multiply instructions
@   - Calls: battle_find_unit_index, sub_0224DC08, sub_0224DB68, sub_0224542C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DA04:
    .arm
    mov      r1, #2                   @ 0224DA04 0210a0e3
    and      r0, sl, #0xff            @ 0224DA08 ff000ae2
    bl       battle_find_unit_index   @ 0224DA0C 120b00eb
    cmp      r0, #0                   @ 0224DA10 000050e3
    blt      sub_0224DC08             @ 0224DA14 7b0000ba
    smlabb   sb, r0, r5, r8           @ 0224DA18 808509e1
    ldr      r1, [sb, #0x34]          @ 0224DA1C 341099e5
    cmp      r1, #0                   @ 0224DA20 000051e3
    ble      sub_0224DB68             @ 0224DA24 4f0000da
    mov      r1, fp                   @ 0224DA28 0b10a0e1
    add      r2, sp, #0xc             @ 0224DA2C 0c208de2
    bl       sub_0224542C             @ 0224DA30 7ddeffeb
    ldrsb    r0, [sb, #0x6f]          @ 0224DA34 df06d9e1
    ldrsh    r2, [sp, #0xc]           @ 0224DA38 fc20dde1
    cmp      r0, #1                   @ 0224DA3C 010050e3
    ldrsheq  r1, [sp, #0xe]           @ 0224DA40 fe10dd01
    sub      r2, r2, #3               @ 0224DA44 032042e2
    subeq    r1, r1, #0x10            @ 0224DA48 10104102
    strheq   r1, [sp, #0xe]           @ 0224DA4C be10cd01
    cmp      r0, #2                   @ 0224DA50 020050e3
    ldrsheq  r1, [sp, #0xe]           @ 0224DA54 fe10dd01
    subeq    r1, r1, #0x28            @ 0224DA58 28104102
    strheq   r1, [sp, #0xe]           @ 0224DA5C be10cd01
    cmp      r0, #3                   @ 0224DA60 030050e3
    ldrsheq  r1, [sp, #0xe]           @ 0224DA64 fe10dd01
    subeq    r1, r1, #0x40            @ 0224DA68 40104102
    strheq   r1, [sp, #0xe]           @ 0224DA6C be10cd01
    cmp      r0, #4                   @ 0224DA70 040050e3
    ldrsheq  r1, [sp, #0xe]           @ 0224DA74 fe10dd01
    subeq    r1, r1, #0x58            @ 0224DA78 58104102
    strheq   r1, [sp, #0xe]           @ 0224DA7C be10cd01
    cmp      r0, #5                   @ 0224DA80 050050e3
    ldrsheq  r0, [sp, #0xe]           @ 0224DA84 fe00dd01
    subeq    r0, r0, #0x70            @ 0224DA88 70004002
    strheq   r0, [sp, #0xe]           @ 0224DA8C be00cd01
    ldr      r0, [r6]                 @ 0224DA90 000096e5
    ldrsh    r1, [sp, #0xe]           @ 0224DA94 fe10dde1
    add      r0, r0, #0x1a4           @ 0224DA98 690f80e2
    add      r3, r0, #0x800           @ 0224DA9C 023b80e2
    add      r0, sl, #2               @ 0224DAA0 02008ae2
    add      r1, r1, #0xc             @ 0224DAA4 0c1081e2
    add      r0, r3, r0, lsl #2       @ 0224DAA8 000183e0
    bl       sub_020CA8EC             @ 0224DAAC 8ef3f9eb
    ldr      r0, [r6]                 @ 0224DAB0 000096e5
    ldrsh    r2, [sp, #0xc]           @ 0224DAB4 fc20dde1
    add      r0, r0, #0x1a4           @ 0224DAB8 690f80e2
    add      r1, sl, #7               @ 0224DABC 07108ae2
    add      r0, r0, #0x800           @ 0224DAC0 020b80e2
    add      r0, r0, r1, lsl #2       @ 0224DAC4 010180e0
    ldrsh    r1, [sp, #0xe]           @ 0224DAC8 fe10dde1
    add      r2, r2, #5               @ 0224DACC 052082e2
    sub      r1, r1, #0x28            @ 0224DAD0 281041e2
    bl       sub_020CA8EC             @ 0224DAD4 84f3f9eb
    ldr      r0, [r6]                 @ 0224DAD8 000096e5
    add      r0, r0, sl, lsl #2       @ 0224DADC 0a0180e0
    ldr      r0, [r0, #0x990]         @ 0224DAE0 900990e5
    cmp      r0, r4                   @ 0224DAE4 040050e1
    beq      loc_0224DB00             @ 0224DAE8 0400000a
    ldrsh    r1, [sp, #0xe]           @ 0224DAEC fe10dde1
    ldrsh    r2, [sp, #0xc]           @ 0224DAF0 fc20dde1
    add      r1, r1, #0xc             @ 0224DAF4 0c1081e2
    sub      r2, r2, #3               @ 0224DAF8 032042e2
    bl       sub_0209ADD4             @ 0224DAFC b434f9eb
loc_0224DB00:
    ldr      r1, [r6]                 @ 0224DB00 001096e5
    add      r0, r1, sl, lsl #2       @ 0224DB04 0a0181e0
    ldr      r0, [r0, #0x968]         @ 0224DB08 680990e5
    cmp      r0, r4                   @ 0224DB0C 040050e1
    beq      loc_0224DB40             @ 0224DB10 0a00000a
    add      r1, r1, sl, lsl #1       @ 0224DB14 8a1081e0
    add      r2, r1, #0x900           @ 0224DB18 092c81e2
    ldrsh    sb, [sp, #0xe]           @ 0224DB1C fe90dde1
    ldrsh    r1, [r2, #0xde]          @ 0224DB20 fe1dd2e1
    ldrsh    r3, [r2, #0xd4]          @ 0224DB24 f43dd2e1
    add      sb, sb, #0xe             @ 0224DB28 0e9089e2
    ldrsh    r2, [sp, #0xc]           @ 0224DB2C fc20dde1
    sub      r3, sb, r3, lsl #1       @ 0224DB30 833049e0
    add      r1, r1, r3               @ 0224DB34 031081e0
    add      r2, r2, #5               @ 0224DB38 052082e2
    bl       sub_0208D814             @ 0224DB3C 34fff8eb
loc_0224DB40:
    ldr      r0, [r6]                 @ 0224DB40 000096e5
    add      r0, r0, sl, lsl #2       @ 0224DB44 0a0180e0
    ldr      r0, [r0, #0x97c]         @ 0224DB48 7c0990e5
    cmp      r0, r4                   @ 0224DB4C 040050e1
    beq      sub_0224DC08             @ 0224DB50 2c00000a
    ldrsh    r1, [sp, #0xe]           @ 0224DB54 fe10dde1
    ldrsh    r2, [sp, #0xc]           @ 0224DB58 fc20dde1
    sub      r1, r1, #0x24            @ 0224DB5C 241041e2
    sub      r2, r2, #3               @ 0224DB60 032042e2
    b        loc_0224DC04             @ 0224DB64 260000ea

@ ======================================================================
@ sub_0224DB68  [arm]  addr=0x0224DB68 size=0xA0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DB68:
    .arm
    ldr      r0, [r6]                 @ 0224DB68 000096e5
    ldrsh    r1, [sp, #0xe]           @ 0224DB6C fe10dde1
    add      r0, r0, #0x1a4           @ 0224DB70 690f80e2
    add      r2, r0, #0x800           @ 0224DB74 022b80e2
    add      r0, sl, #2               @ 0224DB78 02008ae2
    add      r0, r2, r0, lsl #2       @ 0224DB7C 000182e0
    mov      r2, r7                   @ 0224DB80 0720a0e1
    bl       sub_020CA8EC             @ 0224DB84 58f3f9eb
    ldr      r0, [r6]                 @ 0224DB88 000096e5
    add      r1, sl, #7               @ 0224DB8C 07108ae2
    add      r0, r0, #0x1a4           @ 0224DB90 690f80e2
    add      r0, r0, #0x800           @ 0224DB94 020b80e2
    add      r0, r0, r1, lsl #2       @ 0224DB98 010180e0
    ldrsh    r1, [sp, #0xe]           @ 0224DB9C fe10dde1
    mov      r2, r7                   @ 0224DBA0 0720a0e1
    bl       sub_020CA8EC             @ 0224DBA4 50f3f9eb
    ldr      r0, [r6]                 @ 0224DBA8 000096e5
    add      r0, r0, sl, lsl #2       @ 0224DBAC 0a0180e0
    ldr      r0, [r0, #0x990]         @ 0224DBB0 900990e5
    cmp      r0, r4                   @ 0224DBB4 040050e1
    beq      loc_0224DBC8             @ 0224DBB8 0200000a
    ldrsh    r1, [sp, #0xe]           @ 0224DBBC fe10dde1
    mov      r2, r7                   @ 0224DBC0 0720a0e1
    bl       sub_0209ADD4             @ 0224DBC4 8234f9eb
loc_0224DBC8:
    ldr      r0, [r6]                 @ 0224DBC8 000096e5
    add      r0, r0, sl, lsl #2       @ 0224DBCC 0a0180e0
    ldr      r0, [r0, #0x968]         @ 0224DBD0 680990e5
    cmp      r0, r4                   @ 0224DBD4 040050e1
    beq      loc_0224DBE8             @ 0224DBD8 0200000a
    ldrsh    r1, [sp, #0xe]           @ 0224DBDC fe10dde1
    mov      r2, #0x100               @ 0224DBE0 012ca0e3
    bl       sub_0208D814             @ 0224DBE4 0afff8eb
loc_0224DBE8:
    ldr      r0, [r6]                 @ 0224DBE8 000096e5
    add      r0, r0, sl, lsl #2       @ 0224DBEC 0a0180e0
    ldr      r0, [r0, #0x97c]         @ 0224DBF0 7c0990e5
    cmp      r0, r4                   @ 0224DBF4 040050e1
    beq      sub_0224DC08             @ 0224DBF8 0200000a
    ldrsh    r1, [sp, #0xe]           @ 0224DBFC fe10dde1
    mov      r2, #0x100               @ 0224DC00 012ca0e3
loc_0224DC04:
    bl       sub_0208D814             @ 0224DC04 02fff8eb

@ ======================================================================
@ sub_0224DC08  [arm]  addr=0x0224DC08 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224DA04
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DC08:
    .arm
    add      r0, sl, #1               @ 0224DC08 01008ae2
    lsl      r0, r0, #0x10            @ 0224DC0C 0008a0e1
    lsr      sl, r0, #0x10            @ 0224DC10 20a8a0e1
    cmp      sl, #5                   @ 0224DC14 05005ae3
    blo      sub_0224DA04             @ 0224DC18 79ffff3a
    add      sp, sp, #0x7c            @ 0224DC1C 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224DC20 f08fbde8
    .word    0x0225F900          @ 0224DC24
    .word    0x000006CE          @ 0224DC28
    .word    0x0225FB7C          @ 0224DC2C
    .word    0x0225F438          @ 0224DC30
    .word    0x0000012D          @ 0224DC34

@ ======================================================================
@ sub_0224DC38  [arm]  addr=0x0224DC38 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DC38:
    .arm
    cmp      r0, #0                   @ 0224DC38 000050e3
    beq      loc_0224DC90             @ 0224DC3C 1300000a
    ldr      r0, [pc, #0x98]          @ 0224DC40 98009fe5
    ldr      ip, [r0]                 @ 0224DC44 00c090e5
    ldrb     r2, [ip, #0x9f0]         @ 0224DC48 f029dce5
    tst      r2, #1                   @ 0224DC4C 010012e3
    bxne     lr                       @ 0224DC50 1eff2f11
    ldrb     r3, [ip, #0x9f1]         @ 0224DC54 f139dce5
    mov      r1, #0                   @ 0224DC58 0010a0e3

@ ======================================================================
@ sub_0224DC5C  [arm]  addr=0x0224DC5C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224DC5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DC5C:
    .arm
    asr      r0, r2, #1               @ 0224DC5C c200a0e1
    and      r2, r0, #0xff            @ 0224DC60 ff2000e2
    tst      r3, r2                   @ 0224DC64 020013e1
    strbne   r2, [ip, #0x9f0]         @ 0224DC68 f029cc15
    bxne     lr                       @ 0224DC6C 1eff2f11
    tst      r2, #1                   @ 0224DC70 010012e3
    bxne     lr                       @ 0224DC74 1eff2f11
    add      r0, r1, #1               @ 0224DC78 010081e2
    lsl      r0, r0, #0x10            @ 0224DC7C 0008a0e1
    asr      r1, r0, #0x10            @ 0224DC80 4018a0e1
    cmp      r1, #4                   @ 0224DC84 040051e3
    blt      sub_0224DC5C             @ 0224DC88 f3ffffba
    bx       lr                       @ 0224DC8C 1eff2fe1
loc_0224DC90:
    ldr      r0, [pc, #0x48]          @ 0224DC90 48009fe5
    ldr      r2, [r0]                 @ 0224DC94 002090e5
    ldrb     r3, [r2, #0x9f0]         @ 0224DC98 f039d2e5
    tst      r3, #0x10                @ 0224DC9C 100013e3
    bxne     lr                       @ 0224DCA0 1eff2f11
    ldrb     r1, [r2, #0x9f1]         @ 0224DCA4 f119d2e5
    mov      ip, #0                   @ 0224DCA8 00c0a0e3

@ ======================================================================
@ sub_0224DCAC  [arm]  addr=0x0224DCAC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224DCAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DCAC:
    .arm
    lsl      r0, r3, #1               @ 0224DCAC 8300a0e1
    and      r3, r0, #0xff            @ 0224DCB0 ff3000e2
    tst      r1, r3                   @ 0224DCB4 030011e1
    strbne   r3, [r2, #0x9f0]         @ 0224DCB8 f039c215
    bxne     lr                       @ 0224DCBC 1eff2f11
    tst      r3, #0x10                @ 0224DCC0 100013e3
    bxne     lr                       @ 0224DCC4 1eff2f11
    add      r0, ip, #1               @ 0224DCC8 01008ce2
    lsl      r0, r0, #0x10            @ 0224DCCC 0008a0e1
    asr      ip, r0, #0x10            @ 0224DCD0 40c8a0e1
    cmp      ip, #4                   @ 0224DCD4 04005ce3
    blt      sub_0224DCAC             @ 0224DCD8 f3ffffba
    bx       lr                       @ 0224DCDC 1eff2fe1
    .word    0x0225F900          @ 0224DCE0

@ ======================================================================
@ sub_0224DCE4  [arm]  addr=0x0224DCE4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DCE4:
    .arm
    push     {r4, lr}                 @ 0224DCE4 10402de9
    ldr      r2, [pc, #0x88]          @ 0224DCE8 88209fe5
    mov      r4, #0                   @ 0224DCEC 0040a0e3
    ldr      r1, [r2]                 @ 0224DCF0 001092e5
    ldr      r3, [pc, #0x80]          @ 0224DCF4 80309fe5
    strb     r0, [r1, #0xbba]         @ 0224DCF8 ba0bc1e5
    ldr      r0, [r2]                 @ 0224DCFC 000092e5
    mov      r1, #0x114               @ 0224DD00 451fa0e3
    strb     r4, [r0, #0xbbb]         @ 0224DD04 bb4bc0e5

@ ======================================================================
@ sub_0224DD08  [arm]  addr=0x0224DD08 size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224DD08
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DD08:
    .arm
    ldr      lr, [r2]                 @ 0224DD08 00e092e5
    ldrb     ip, [lr, #0xbba]         @ 0224DD0C bacbdee5
    mla      r0, ip, r1, r3           @ 0224DD10 9c3120e0
    add      r0, r0, r4, lsl #1       @ 0224DD14 840080e0
    ldrsh    r0, [r0, #0x40]          @ 0224DD18 f004d0e1
    cmp      r0, #0                   @ 0224DD1C 000050e3
    ldrbge   r0, [lr, #0xbbb]         @ 0224DD20 bb0bdea5
    addge    r0, r0, #1               @ 0224DD24 010080a2
    strbge   r0, [lr, #0xbbb]         @ 0224DD28 bb0bcea5
    add      r0, r4, #1               @ 0224DD2C 010084e2
    lsl      r0, r0, #0x10            @ 0224DD30 0008a0e1
    asr      r4, r0, #0x10            @ 0224DD34 4048a0e1
    cmp      r4, #4                   @ 0224DD38 040054e3
    blt      sub_0224DD08             @ 0224DD3C f1ffffba
    ldr      r2, [pc, #0x30]          @ 0224DD40 30209fe5
    mov      r3, #1                   @ 0224DD44 0130a0e3
    ldr      r0, [r2]                 @ 0224DD48 000092e5
    mov      r1, #0x114               @ 0224DD4C 451fa0e3
    add      r0, r0, #0xb00           @ 0224DD50 0b0c80e2
    strh     r3, [r0, #0xb4]          @ 0224DD54 b43bc0e1
    ldr      r0, [r2]                 @ 0224DD58 000092e5
    ldr      r2, [pc, #0x1c]          @ 0224DD5C 1c209fe5
    ldrb     r3, [r0, #0xbba]         @ 0224DD60 ba3bd0e5
    add      r0, r0, #0xb00           @ 0224DD64 0b0c80e2
    mul      r1, r3, r1               @ 0224DD68 930101e0
    ldrsb    r1, [r2, r1]             @ 0224DD6C d11092e1
    strh     r1, [r0, #0xb8]          @ 0224DD70 b81bc0e1
    pop      {r4, pc}                 @ 0224DD74 1080bde8
    .word    0x0225F900          @ 0224DD78
    .word    0x0225FB7C          @ 0224DD7C
    .word    0x0225FBF6          @ 0224DD80
    .word    0xE59F0018          @ 0224DD84
    .word    0xE5900000          @ 0224DD88
    .word    0xE2800C0B          @ 0224DD8C
    .word    0xE1D00BF4          @ 0224DD90
    .word    0xE3500000          @ 0224DD94
    .word    0x13A00001          @ 0224DD98
    .word    0x03A00000          @ 0224DD9C
    .word    0xE12FFF1E          @ 0224DDA0
    .word    0x0225F900          @ 0224DDA4

@ ======================================================================
@ sub_0224DDA8  [arm]  addr=0x0224DDA8 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DDA8:
    .arm
    ldr      r0, [pc, #0x24]          @ 0224DDA8 24009fe5
    ldr      r0, [r0]                 @ 0224DDAC 000090e5
    add      r0, r0, #0xb00           @ 0224DDB0 0b0c80e2
    ldrsh    r1, [r0, #0xb4]          @ 0224DDB4 f41bd0e1
    cmp      r1, #0                   @ 0224DDB8 000051e3
    mvnne    r0, #1                   @ 0224DDBC 0100e013
    bxne     lr                       @ 0224DDC0 1eff2f11
    ldrsh    r0, [r0, #0xb8]          @ 0224DDC4 f80bd0e1
    cmp      r0, #0                   @ 0224DDC8 000050e3
    mvnlt    r0, #0                   @ 0224DDCC 0000e0b3
    bx       lr                       @ 0224DDD0 1eff2fe1
    .word    0x0225F900          @ 0224DDD4

@ ======================================================================
@ sub_0224DDD8  [arm]  addr=0x0224DDD8 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223BFE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DDD8:
    .arm
    push     {r3, r4, lr}             @ 0224DDD8 18402de9
    sub      sp, sp, #0xc             @ 0224DDDC 0cd04de2
    ldr      r4, [pc, #0xb8]          @ 0224DDE0 b8409fe5
    ldr      r0, [r4]                 @ 0224DDE4 000094e5
    add      r0, r0, #0xb00           @ 0224DDE8 0b0c80e2
    ldrsh    r1, [r0, #0xb4]          @ 0224DDEC f41bd0e1
    cmp      r1, #3                   @ 0224DDF0 030051e3
    bne      loc_0224DE8C             @ 0224DDF4 2400001a
    mvn      r1, #0                   @ 0224DDF8 0010e0e3
    strh     r1, [r0, #0xb8]          @ 0224DDFC b81bc0e1
    ldr      r1, [r4]                 @ 0224DE00 001094e5
    ldrb     r0, [r1, #0xbbc]         @ 0224DE04 bc0bd1e5
    cmp      r0, #0                   @ 0224DE08 000050e3
    beq      loc_0224DE30             @ 0224DE0C 0700000a
    add      r0, r1, #0xb20           @ 0224DE10 b20e81e2
    bl       sub_020892D0             @ 0224DE14 2dedf8eb
    ldr      r0, [r4]                 @ 0224DE18 000094e5
    add      r0, r0, #0xb20           @ 0224DE1C b20e80e2
    bl       sub_02089218             @ 0224DE20 fcecf8eb
    ldr      r0, [r4]                 @ 0224DE24 000094e5
    mov      r1, #0                   @ 0224DE28 0010a0e3
    strb     r1, [r0, #0xbbc]         @ 0224DE2C bc1bc0e5
loc_0224DE30:
    ldr      r4, [pc, #0x68]          @ 0224DE30 68409fe5
    mov      r0, #0                   @ 0224DE34 0000a0e3
    ldr      r1, [r4]                 @ 0224DE38 001094e5
    mov      ip, #0x20                @ 0224DE3C 20c0a0e3
    add      r3, r1, #0xb00           @ 0224DE40 0b3c81e2
    ldrsh    lr, [r3, #0xb4]          @ 0224DE44 f4ebd3e1
    mov      r1, r0                   @ 0224DE48 0010a0e1
    mov      r2, r0                   @ 0224DE4C 0020a0e1
    add      lr, lr, #1               @ 0224DE50 01e08ee2
    strh     lr, [r3, #0xb4]          @ 0224DE54 b4ebc3e1
    str      ip, [sp]                 @ 0224DE58 00c08de5
    str      ip, [sp, #4]             @ 0224DE5C 04c08de5
    mov      r3, r0                   @ 0224DE60 0030a0e1
    str      r0, [sp, #8]             @ 0224DE64 08008de5
    bl       gfx_draw_clipped         @ 0224DE68 a1bdf8eb
    bl       sub_0223BFE0             @ 0224DE6C 5bb8ffeb
    ldr      r0, [r4]                 @ 0224DE70 000094e5
    mov      r1, #4                   @ 0224DE74 0410a0e3
    add      r0, r0, #0xb00           @ 0224DE78 0b0c80e2
    strh     r1, [r0, #0xb4]          @ 0224DE7C b41bc0e1
    add      sp, sp, #0xc             @ 0224DE80 0cd08de2
    mov      r0, #1                   @ 0224DE84 0100a0e3
    pop      {r3, r4, pc}             @ 0224DE88 1880bde8
loc_0224DE8C:
    mov      r0, #1                   @ 0224DE8C 0100a0e3
    cmp      r1, #4                   @ 0224DE90 040051e3
    movne    r0, #0                   @ 0224DE94 0000a013
    add      sp, sp, #0xc             @ 0224DE98 0cd08de2
    pop      {r3, r4, pc}             @ 0224DE9C 1880bde8
    .word    0x0225F900          @ 0224DEA0

@ ======================================================================
@ sub_0224DEA4  [arm]  addr=0x0224DEA4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DEA4:
    .arm
    push     {r3, r4, r5, lr}         @ 0224DEA4 38402de9
    ldr      r5, [pc, #0x88]          @ 0224DEA8 88509fe5
    mov      r4, #0                   @ 0224DEAC 0040a0e3
    ldr      r1, [r5]                 @ 0224DEB0 001095e5
    mov      r0, r4                   @ 0224DEB4 0400a0e1
    add      r2, r1, #0xb70           @ 0224DEB8 b72e81e2
    mov      r1, #0x10                @ 0224DEBC 1010a0e3
    bl       sub_020CA784             @ 0224DEC0 2ff2f9eb
    mvn      r2, #0                   @ 0224DEC4 0020e0e3

@ ======================================================================
@ sub_0224DEC8  [arm]  addr=0x0224DEC8 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224DEC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DEC8:
    .arm
    add      r0, r4, #1               @ 0224DEC8 010084e2
    ldr      r1, [r5]                 @ 0224DECC 001095e5
    lsl      r0, r0, #0x10            @ 0224DED0 0008a0e1
    add      r1, r1, r4, lsl #2       @ 0224DED4 041181e0
    asr      r4, r0, #0x10            @ 0224DED8 4048a0e1
    str      r2, [r1, #0xb00]         @ 0224DEDC 002b81e5
    cmp      r4, #8                   @ 0224DEE0 080054e3
    blt      sub_0224DEC8             @ 0224DEE4 f7ffffba
    ldr      r1, [pc, #0x48]          @ 0224DEE8 48109fe5
    mov      r2, #1                   @ 0224DEEC 0120a0e3
    ldr      r0, [r1]                 @ 0224DEF0 000091e5
    mov      r3, #0                   @ 0224DEF4 0030a0e3
    strb     r2, [r0, #0xbbb]         @ 0224DEF8 bb2bc0e5
    ldr      r0, [r1]                 @ 0224DEFC 000091e5
    mov      r2, #0x100               @ 0224DF00 012ca0e3
    add      r0, r0, #0xb00           @ 0224DF04 0b0c80e2
    strh     r3, [r0, #0xb4]          @ 0224DF08 b43bc0e1
    ldr      r0, [r1]                 @ 0224DF0C 000091e5
    strb     r3, [r0, #0xbbc]         @ 0224DF10 bc3bc0e5
    ldr      r0, [r1]                 @ 0224DF14 000091e5
    add      r0, r0, #0xb00           @ 0224DF18 0b0c80e2
    strh     r2, [r0, #0xb6]          @ 0224DF1C b62bc0e1
    ldr      r0, [r1]                 @ 0224DF20 000091e5
    strb     r3, [r0, #0xbba]         @ 0224DF24 ba3bc0e5
    ldr      r0, [r1]                 @ 0224DF28 000091e5
    add      r0, r0, #0xb00           @ 0224DF2C 0b0c80e2
    strh     r3, [r0, #0xb8]          @ 0224DF30 b83bc0e1
    pop      {r3, r4, r5, pc}         @ 0224DF34 3880bde8
    .word    0x0225F900          @ 0224DF38

@ ======================================================================
@ sub_0224DF3C  [arm]  addr=0x0224DF3C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0223BFE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DF3C:
    .arm
    push     {r3, r4, r5, lr}         @ 0224DF3C 38402de9
    bl       sub_0223BFE0             @ 0224DF40 26b8ffeb
    ldr      r4, [pc, #0x70]          @ 0224DF44 70409fe5
    mov      r5, #0                   @ 0224DF48 0050a0e3
    ldr      r1, [r4]                 @ 0224DF4C 001094e5
    mov      r0, r5                   @ 0224DF50 0500a0e1
    add      r2, r1, #0xb70           @ 0224DF54 b72e81e2
    mov      r1, #0x10                @ 0224DF58 1010a0e3
    bl       sub_020CA888             @ 0224DF5C 49f2f9eb
    ldr      r1, [r4]                 @ 0224DF60 001094e5
    ldrb     r0, [r1, #0xbbc]         @ 0224DF64 bc0bd1e5
    cmp      r0, #0                   @ 0224DF68 000050e3
    beq      loc_0224DF8C             @ 0224DF6C 0600000a
    add      r0, r1, #0xb20           @ 0224DF70 b20e81e2
    bl       sub_020892D0             @ 0224DF74 d5ecf8eb
    ldr      r0, [r4]                 @ 0224DF78 000094e5
    add      r0, r0, #0xb20           @ 0224DF7C b20e80e2
    bl       sub_02089218             @ 0224DF80 a4ecf8eb
    ldr      r0, [r4]                 @ 0224DF84 000094e5
    strb     r5, [r0, #0xbbc]         @ 0224DF88 bc5bc0e5
loc_0224DF8C:
    ldr      r4, [pc, #0x28]          @ 0224DF8C 28409fe5
    mov      r5, #0                   @ 0224DF90 0050a0e3

@ ======================================================================
@ sub_0224DF94  [arm]  addr=0x0224DF94 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224DF94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DF94:
    .arm
    ldr      r0, [r4]                 @ 0224DF94 000094e5
    add      r0, r0, #0xb00           @ 0224DF98 0b0c80e2
    add      r0, r0, r5, lsl #2       @ 0224DF9C 050180e0
    bl       sub_020CA9D4             @ 0224DFA0 8bf2f9eb
    add      r0, r5, #1               @ 0224DFA4 010085e2
    lsl      r0, r0, #0x10            @ 0224DFA8 0008a0e1
    asr      r5, r0, #0x10            @ 0224DFAC 4058a0e1
    cmp      r5, #8                   @ 0224DFB0 080055e3
    blt      sub_0224DF94             @ 0224DFB4 f6ffffba
    pop      {r3, r4, r5, pc}         @ 0224DFB8 3880bde8
    .word    0x0225F900          @ 0224DFBC

@ ======================================================================
@ sub_0224DFC0  [arm]  addr=0x0224DFC0 size=0xCC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DFC0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0224DFC0 f8402de9
    ldr      r7, [pc, #0xbc]          @ 0224DFC4 bc709fe5
    mov      r6, r0                   @ 0224DFC8 0060a0e1
    ldr      r0, [r7]                 @ 0224DFCC 000097e5
    mov      r5, r1                   @ 0224DFD0 0150a0e1
    add      r0, r0, #0xb70           @ 0224DFD4 b70e80e2
    add      r0, r0, r6, lsl #2       @ 0224DFD8 060180e0
    mov      r4, r2                   @ 0224DFDC 0240a0e1
    bl       sub_020CA8EC             @ 0224DFE0 41f2f9eb
    ldr      r1, [r7]                 @ 0224DFE4 001097e5
    add      r0, r6, #4               @ 0224DFE8 040086e2
    add      r1, r1, #0xb70           @ 0224DFEC b71e81e2
    add      r0, r1, r0, lsl #2       @ 0224DFF0 000181e0
    sub      r1, r5, #0x30            @ 0224DFF4 301045e2
    sub      r2, r4, #2               @ 0224DFF8 022044e2
    bl       sub_020CA8EC             @ 0224DFFC 3af2f9eb
    ldr      r1, [r7]                 @ 0224E000 001097e5
    add      r0, r6, #8               @ 0224E004 080086e2
    add      r1, r1, #0xb70           @ 0224E008 b71e81e2
    add      r0, r1, r0, lsl #2       @ 0224E00C 000181e0
    add      r1, r5, #0x2a            @ 0224E010 2a1085e2
    sub      r2, r4, #0xe             @ 0224E014 0e2044e2
    bl       sub_020CA8EC             @ 0224E018 33f2f9eb
    ldr      r1, [r7]                 @ 0224E01C 001097e5
    add      r0, r6, #0xc             @ 0224E020 0c0086e2
    add      r1, r1, #0xb70           @ 0224E024 b71e81e2
    add      r0, r1, r0, lsl #2       @ 0224E028 000181e0
    mov      r1, r5                   @ 0224E02C 0510a0e1
    mov      r2, r4                   @ 0224E030 0420a0e1
    bl       sub_020CA8EC             @ 0224E034 2cf2f9eb
    lsl      r6, r6, #1               @ 0224E038 8660a0e1
    ldr      r0, [r7]                 @ 0224E03C 000097e5
    add      r0, r0, r6, lsl #2       @ 0224E040 060180e0
    ldr      r0, [r0, #0xb00]         @ 0224E044 000b90e5
    cmn      r0, #1                   @ 0224E048 010070e3
    beq      loc_0224E05C             @ 0224E04C 0200000a
    add      r1, r5, #1               @ 0224E050 011085e2
    add      r2, r4, #4               @ 0224E054 042084e2
    bl       sub_0208D814             @ 0224E058 edfdf8eb
loc_0224E05C:
    ldr      r0, [pc, #0x24]          @ 0224E05C 24009fe5
    add      r1, r6, #1               @ 0224E060 011086e2
    ldr      r0, [r0]                 @ 0224E064 000090e5
    add      r0, r0, r1, lsl #2       @ 0224E068 010180e0
    ldr      r0, [r0, #0xb00]         @ 0224E06C 000b90e5
    cmn      r0, #1                   @ 0224E070 010070e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0224E074 f880bd08
    add      r1, r5, #0x22            @ 0224E078 221085e2
    add      r2, r4, #4               @ 0224E07C 042084e2
    bl       sub_0208D814             @ 0224E080 e3fdf8eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0224E084 f880bde8
    .word    0x0225F900          @ 0224E088

@ ======================================================================
@ sub_0224E08C  [arm]  addr=0x0224E08C size=0x240  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E08C:
    .arm
    push     {r3, r4, r5, lr}         @ 0224E08C 38402de9
    ldr      r4, [pc, #0x22c]         @ 0224E090 2c429fe5
    ldr      r1, [r4]                 @ 0224E094 001094e5
    ldrb     r0, [r1, #0xbbb]         @ 0224E098 bb0bd1e5
    cmp      r0, #4                   @ 0224E09C 040050e3
    addls    pc, pc, r0, lsl #2       @ 0224E0A0 00f18f90
    b        loc_0224E2A0             @ 0224E0A4 7d0000ea
    .word    0xEA00007C          @ 0224E0A8
    .word    0xEA000002          @ 0224E0AC
    .word    0xEA00000C          @ 0224E0B0
    .word    0xEA000022          @ 0224E0B4
    .word    0xEA000046          @ 0224E0B8
    .word    0xE2400001          @ 0224E0BC
    .word    0xE1A04180          @ 0224E0C0
    .word    0xE2810C0B          @ 0224E0C4
    .word    0xE59F31F8          @ 0224E0C8
    .word    0xE2841001          @ 0224E0CC
    .word    0xE1D00BF6          @ 0224E0D0
    .word    0xE7932101          @ 0224E0D4
    .word    0xE7931104          @ 0224E0D8
    .word    0xE0422000          @ 0224E0DC
    .word    0xE3A00000          @ 0224E0E0
    .word    0xEA00006C          @ 0224E0E4
    .word    0xE2400001          @ 0224E0E8
    .word    0xE1A03180          @ 0224E0EC
    .word    0xE2810C0B          @ 0224E0F0
    .word    0xE59F51CC          @ 0224E0F4
    .word    0xE2831001          @ 0224E0F8
    .word    0xE1D00BF6          @ 0224E0FC
    .word    0xE7952101          @ 0224E100
    .word    0xE7951103          @ 0224E104
    .word    0xE0422000          @ 0224E108
    .word    0xE3A00000          @ 0224E10C
    .word    0xEBFFFFAA          @ 0224E110
    .word    0xE5941000          @ 0224E114
    .word    0xE3A00001          @ 0224E118
    .word    0xE5D13BBB          @ 0224E11C
    .word    0xE2811C0B          @ 0224E120
    .word    0xE1D12BF6          @ 0224E124
    .word    0xE2431001          @ 0224E128
    .word    0xE1A03181          @ 0224E12C
    .word    0xE2831003          @ 0224E130
    .word    0xE2834002          @ 0224E134
    .word    0xE7953101          @ 0224E138
    .word    0xE7951104          @ 0224E13C
    .word    0xEA000054          @ 0224E140
    .word    0xE2400001          @ 0224E144
    .word    0xE1A03180          @ 0224E148
    .word    0xE2810C0B          @ 0224E14C
    .word    0xE59F5170          @ 0224E150
    .word    0xE2831001          @ 0224E154
    .word    0xE1D00BF6          @ 0224E158
    .word    0xE7952101          @ 0224E15C
    .word    0xE7951103          @ 0224E160
    .word    0xE0422000          @ 0224E164
    .word    0xE3A00000          @ 0224E168
    .word    0xEBFFFF93          @ 0224E16C
    .word    0xE5941000          @ 0224E170
    .word    0xE3A00001          @ 0224E174
    .word    0xE5D12BBB          @ 0224E178
    .word    0xE2811C0B          @ 0224E17C
    .word    0xE1D11BF6          @ 0224E180
    .word    0xE2422001          @ 0224E184
    .word    0xE1A02182          @ 0224E188
    .word    0xE2823002          @ 0224E18C
    .word    0xE2822003          @ 0224E190
    .word    0xE7953103          @ 0224E194
    .word    0xE7952102          @ 0224E198
    .word    0xE0431001          @ 0224E19C
    .word    0xEBFFFF86          @ 0224E1A0
    .word    0xE5941000          @ 0224E1A4
    .word    0xE3A00002          @ 0224E1A8
    .word    0xE5D12BBB          @ 0224E1AC
    .word    0xE2811C0B          @ 0224E1B0
    .word    0xE1D13BF6          @ 0224E1B4
    .word    0xE2421001          @ 0224E1B8
    .word    0xE1A01181          @ 0224E1BC
    .word    0xE2812004          @ 0224E1C0
    .word    0xE2811005          @ 0224E1C4
    .word    0xE7954102          @ 0224E1C8
    .word    0xE7952101          @ 0224E1CC
    .word    0xE0841003          @ 0224E1D0
    .word    0xEAFFFFC2          @ 0224E1D4
    .word    0xE2400001          @ 0224E1D8
    .word    0xE1A03180          @ 0224E1DC
    .word    0xE2810C0B          @ 0224E1E0
    .word    0xE59F50DC          @ 0224E1E4
    .word    0xE2831001          @ 0224E1E8
    .word    0xE1D00BF6          @ 0224E1EC
    .word    0xE7952101          @ 0224E1F0
    .word    0xE7951103          @ 0224E1F4
    .word    0xE0422000          @ 0224E1F8
    .word    0xE3A00000          @ 0224E1FC
    .word    0xEBFFFF6E          @ 0224E200
    .word    0xE5941000          @ 0224E204
    .word    0xE3A00001          @ 0224E208
    .word    0xE5D12BBB          @ 0224E20C
    .word    0xE2811C0B          @ 0224E210
    .word    0xE1D11BF6          @ 0224E214
    .word    0xE2422001          @ 0224E218
    .word    0xE1A02182          @ 0224E21C
    .word    0xE2823002          @ 0224E220
    .word    0xE2822003          @ 0224E224
    .word    0xE7953103          @ 0224E228
    .word    0xE7952102          @ 0224E22C
    .word    0xE0431001          @ 0224E230
    .word    0xEBFFFF61          @ 0224E234
    .word    0xE5941000          @ 0224E238
    .word    0xE3A00002          @ 0224E23C
    .word    0xE5D12BBB          @ 0224E240
    .word    0xE2811C0B          @ 0224E244
    .word    0xE1D11BF6          @ 0224E248
    .word    0xE2422001          @ 0224E24C
    .word    0xE1A02182          @ 0224E250
    .word    0xE2823004          @ 0224E254
    .word    0xE2822005          @ 0224E258
    .word    0xE7953103          @ 0224E25C
    .word    0xE7952102          @ 0224E260
    .word    0xE0831001          @ 0224E264
    .word    0xEBFFFF54          @ 0224E268
    .word    0xE5941000          @ 0224E26C
    .word    0xE3A00003          @ 0224E270
    .word    0xE5D13BBB          @ 0224E274
    .word    0xE2811C0B          @ 0224E278
    .word    0xE1D12BF6          @ 0224E27C
    .word    0xE2431001          @ 0224E280
    .word    0xE1A01181          @ 0224E284
    .word    0xE2813007          @ 0224E288
    .word    0xE2811006          @ 0224E28C
    .word    0xE7951101          @ 0224E290
    .word    0xE7953103          @ 0224E294
    .word    0xE0832002          @ 0224E298
    .word    0xEBFFFF47          @ 0224E29C
loc_0224E2A0:
    ldr      r0, [pc, #0x1c]          @ 0224E2A0 1c009fe5
    mov      r2, #0xa8                @ 0224E2A4 a820a0e3
    ldr      r3, [r0]                 @ 0224E2A8 003090e5
    add      r0, r3, #0xb00           @ 0224E2AC 0b0c83e2
    ldrsh    r1, [r0, #0xb6]          @ 0224E2B0 f61bd0e1
    add      r0, r3, #0xbb0           @ 0224E2B4 bb0e83e2
    add      r1, r1, #0xc0            @ 0224E2B8 c01081e2
    bl       sub_020CA8EC             @ 0224E2BC 8af1f9eb
    pop      {r3, r4, r5, pc}         @ 0224E2C0 3880bde8
    .word    0x0225F900          @ 0224E2C4
    .word    0x0225F43C          @ 0224E2C8

@ ======================================================================
@ sub_0224E2CC  [arm]  addr=0x0224E2CC size=0x71C  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224E2CC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0224E2CC f04f2de9
    sub      sp, sp, #0x14c           @ 0224E2D0 53df4de2
    ldr      r5, [pc, #0xed4]         @ 0224E2D4 d45e9fe5 | ptr 0x0225F1B0
    add      r4, sp, #0xbc            @ 0224E2D8 bc408de2
    ldm      r5!, {r0, r1, r2, r3}    @ 0224E2DC 0f00b5e8
    stm      r4!, {r0, r1, r2, r3}    @ 0224E2E0 0f00a4e8
    ldm      r5, {r0, r1}             @ 0224E2E4 030095e8
    stm      r4, {r0, r1}             @ 0224E2E8 030084e8
    ldr      r5, [pc, #0xec0]         @ 0224E2EC c05e9fe5 | ptr 0x0225F1C8
    add      r4, sp, #0xa4            @ 0224E2F0 a4408de2
    ldm      r5!, {r0, r1, r2, r3}    @ 0224E2F4 0f00b5e8
    stm      r4!, {r0, r1, r2, r3}    @ 0224E2F8 0f00a4e8
    ldm      r5, {r0, r1}             @ 0224E2FC 030095e8
    stm      r4, {r0, r1}             @ 0224E300 030084e8
    ldr      r5, [pc, #0xeac]         @ 0224E304 ac5e9fe5
    ldr      r4, [pc, #0xeac]         @ 0224E308 ac4e9fe5 | ptr 0x0225F1E0
    add      r3, sp, #0x8c            @ 0224E30C 8c308de2
    mov      r2, #6                   @ 0224E310 0620a0e3
loc_0224E314:
    ldrh     r0, [r4, #2]             @ 0224E314 b200d4e1
    ldrh     r1, [r4], #4             @ 0224E318 b410d4e0
    subs     r2, r2, #1               @ 0224E31C 012052e2
    strh     r0, [r3, #2]             @ 0224E320 b200c3e1
    strh     r1, [r3], #4             @ 0224E324 b410c3e0
    bne      loc_0224E314             @ 0224E328 f9ffff1a
    ldr      r4, [pc, #0xe8c]         @ 0224E32C 8c4e9fe5 | ptr 0x0225F1F8
    add      r3, sp, #0x6c            @ 0224E330 6c308de2
    mov      r2, #8                   @ 0224E334 0820a0e3
loc_0224E338:
    ldrh     r0, [r4, #2]             @ 0224E338 b200d4e1
    ldrh     r1, [r4], #4             @ 0224E33C b410d4e0
    subs     r2, r2, #1               @ 0224E340 012052e2
    strh     r0, [r3, #2]             @ 0224E344 b200c3e1
    strh     r1, [r3], #4             @ 0224E348 b410c3e0
    bne      loc_0224E338             @ 0224E34C f9ffff1a
    ldr      r4, [pc, #0xe6c]         @ 0224E350 6c4e9fe5 | ptr 0x0225F218
    add      r3, sp, #0x44            @ 0224E354 44308de2
    mov      r2, #0xa                 @ 0224E358 0a20a0e3
loc_0224E35C:
    ldrh     r0, [r4, #2]             @ 0224E35C b200d4e1
    ldrh     r1, [r4], #4             @ 0224E360 b410d4e0
    subs     r2, r2, #1               @ 0224E364 012052e2
    strh     r0, [r3, #2]             @ 0224E368 b200c3e1
    strh     r1, [r3], #4             @ 0224E36C b410c3e0
    bne      loc_0224E35C             @ 0224E370 f9ffff1a
    ldr      r4, [pc, #0xe4c]         @ 0224E374 4c4e9fe5 | ptr 0x0225F240
    add      r3, sp, #0x14            @ 0224E378 14308de2
    mov      r2, #0xc                 @ 0224E37C 0c20a0e3
loc_0224E380:
    ldrh     r0, [r4, #2]             @ 0224E380 b200d4e1
    ldrh     r1, [r4], #4             @ 0224E384 b410d4e0
    subs     r2, r2, #1               @ 0224E388 012052e2
    strh     r0, [r3, #2]             @ 0224E38C b200c3e1
    strh     r1, [r3], #4             @ 0224E390 b410c3e0
    bne      loc_0224E380             @ 0224E394 f9ffff1a
    ldr      r2, [r5]                 @ 0224E398 002095e5
    add      r0, r2, #0xb00           @ 0224E39C 0b0c82e2
    ldrsh    r1, [r0, #0xb4]          @ 0224E3A0 f41bd0e1
    cmp      r1, #0                   @ 0224E3A4 000051e3
    addeq    sp, sp, #0x14c           @ 0224E3A8 53df8d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224E3AC f08fbd08
    mov      r4, #0                   @ 0224E3B0 0040a0e3
    mov      sb, r4                   @ 0224E3B4 0490a0e1
    mov      sl, r4                   @ 0224E3B8 04a0a0e1
    mov      r8, r4                   @ 0224E3BC 0480a0e1
    cmp      r1, #4                   @ 0224E3C0 040051e3
    addls    pc, pc, r1, lsl #2       @ 0224E3C4 01f18f90
    b        loc_0224F5D4             @ 0224E3C8 810400ea
    .word    0xEA000480          @ 0224E3CC
    .word    0xEA000002          @ 0224E3D0
    .word    0xEA000142          @ 0224E3D4
    .word    0xEA000185          @ 0224E3D8
    .word    0xEA00045D          @ 0224E3DC
    .word    0xE2820C01          @ 0224E3E0
    .word    0xE1C04AB8          @ 0224E3E4
    .word    0xE5951000          @ 0224E3E8
    .word    0xE3A0BD06          @ 0224E3EC
    .word    0xE5D10BBB          @ 0224E3F0
    .word    0xE59FADD0          @ 0224E3F4
    .word    0xE3A06F45          @ 0224E3F8
    .word    0xE3500000          @ 0224E3FC
    .word    0xDA00002A          @ 0224E400
    .word    0xE1A07004          @ 0224E404
    .word    0xE28D8F4A          @ 0224E408
    .word    0xE5D10BBA          @ 0224E40C
    .word    0xE021A690          @ 0224E410
    .word    0xE0811084          @ 0224E414
    .word    0xE1D114F0          @ 0224E418
    .word    0xEBFFC21E          @ 0224E41C
    .word    0xE5951000          @ 0224E420
    .word    0xE1A03009          @ 0224E424
    .word    0xE5D12BBA          @ 0224E428
    .word    0xE021A692          @ 0224E42C
    .word    0xE1D113FC          @ 0224E430
    .word    0xE3A02001          @ 0224E434
    .word    0xE1500001          @ 0224E438
    .word    0xE58DB000          @ 0224E43C
    .word    0xE3A00D05          @ 0224E440
    .word    0xE58D0004          @ 0224E444
    .word    0xC3A03002          @ 0224E448
    .word    0xE1A00008          @ 0224E44C
    .word    0xE3A0100E          @ 0224E450
    .word    0xEBF9F0D4          @ 0224E454
    .word    0xE5950000          @ 0224E458
    .word    0xE5D01BBA          @ 0224E45C
    .word    0xE020A691          @ 0224E460
    .word    0xE0800084          @ 0224E464
    .word    0xE1D004F0          @ 0224E468
    .word    0xEBFFC226          @ 0224E46C
    .word    0xE88D0180          @ 0224E470
    .word    0xE28D10BC          @ 0224E474
    .word    0xE7911100          @ 0224E478
    .word    0xE5950000          @ 0224E47C
    .word    0xE1A02007          @ 0224E480
    .word    0xE2800EB7          @ 0224E484
    .word    0xE0800104          @ 0224E488
    .word    0xE3A03008          @ 0224E48C
    .word    0xEBF9F0CF          @ 0224E490
    .word    0xE2840001          @ 0224E494
    .word    0xE1A02800          @ 0224E498
    .word    0xE5951000          @ 0224E49C
    .word    0xE1A04842          @ 0224E4A0
    .word    0xE5D10BBB          @ 0224E4A4
    .word    0xE1500842          @ 0224E4A8
    .word    0xCAFFFFD6          @ 0224E4AC
    .word    0xE3500000          @ 0224E4B0
    .word    0xE28D6F4A          @ 0224E4B4
    .word    0xE3A09D05          @ 0224E4B8
    .word    0xE3A07D06          @ 0224E4BC
    .word    0xE3A0B001          @ 0224E4C0
    .word    0xE3A08000          @ 0224E4C4
    .word    0xE59F4CE8          @ 0224E4C8
    .word    0xDA000018          @ 0224E4CC
    .word    0xE1A05008          @ 0224E4D0
    .word    0xE3A0A00D          @ 0224E4D4
    .word    0xE88D0280          @ 0224E4D8
    .word    0xE1A00006          @ 0224E4DC
    .word    0xE1A0100A          @ 0224E4E0
    .word    0xE1A0200B          @ 0224E4E4
    .word    0xE1A03005          @ 0224E4E8
    .word    0xEBF9F0AE          @ 0224E4EC
    .word    0xE88D0060          @ 0224E4F0
    .word    0xE5941000          @ 0224E4F4
    .word    0xE288300B          @ 0224E4F8
    .word    0xE2880004          @ 0224E4FC
    .word    0xE2811EB7          @ 0224E500
    .word    0xE0810100          @ 0224E504
    .word    0xE59F1CC0          @ 0224E508
    .word    0xE1A02005          @ 0224E50C
    .word    0xE20330FF          @ 0224E510
    .word    0xEBF9F0AE          @ 0224E514
    .word    0xE2880001          @ 0224E518
    .word    0xE1A02800          @ 0224E51C
    .word    0xE5941000          @ 0224E520
    .word    0xE1A08842          @ 0224E524
    .word    0xE5D10BBB          @ 0224E528
    .word    0xE1500842          @ 0224E52C
    .word    0xCAFFFFE8          @ 0224E530
    .word    0xE3500000          @ 0224E534
    .word    0xE59F4C8C          @ 0224E538
    .word    0xE3A06F45          @ 0224E53C
    .word    0xE3A05000          @ 0224E540
    .word    0xE59F7C6C          @ 0224E544
    .word    0xDA000018          @ 0224E548
    .word    0xE1A08005          @ 0224E54C
    .word    0xE5D11BBA          @ 0224E550
    .word    0xE0204691          @ 0224E554
    .word    0xE0800085          @ 0224E558
    .word    0xE1D004F0          @ 0224E55C
    .word    0xEBFFC186          @ 0224E560
    .word    0xE5971000          @ 0224E564
    .word    0xE1A09000          @ 0224E568
    .word    0xE5D11BBA          @ 0224E56C
    .word    0xE0204691          @ 0224E570
    .word    0xE0800085          @ 0224E574
    .word    0xE1D004F0          @ 0224E578
    .word    0xEBFFC19B          @ 0224E57C
    .word    0xE1A02009          @ 0224E580
    .word    0xE1A03000          @ 0224E584
    .word    0xE1A00008          @ 0224E588
    .word    0xE285100B          @ 0224E58C
    .word    0xEBFFC0F8          @ 0224E590
    .word    0xE2850001          @ 0224E594
    .word    0xE1A02800          @ 0224E598
    .word    0xE1A05842          @ 0224E59C
    .word    0xE5971000          @ 0224E5A0
    .word    0xE5D10BBB          @ 0224E5A4
    .word    0xE1500842          @ 0224E5A8
    .word    0xCAFFFFE7          @ 0224E5AC
    .word    0xE3500000          @ 0224E5B0
    .word    0xE28D6F4A          @ 0224E5B4
    .word    0xE3A07D05          @ 0224E5B8
    .word    0xE3A08D06          @ 0224E5BC
    .word    0xE59FAC04          @ 0224E5C0
    .word    0xE3A09000          @ 0224E5C4
    .word    0xE59F4BE8          @ 0224E5C8
    .word    0xDA00001F          @ 0224E5CC
    .word    0xE1A05009          @ 0224E5D0
    .word    0xE28DB0A4          @ 0224E5D4
    .word    0xE58D8000          @ 0224E5D8
    .word    0xE1A00006          @ 0224E5DC
    .word    0xE3A0100D          @ 0224E5E0
    .word    0xE58D7004          @ 0224E5E4
    .word    0xE3A02001          @ 0224E5E8
    .word    0xE1A03005          @ 0224E5EC
    .word    0xEBF9F06D          @ 0224E5F0
    .word    0xE5940000          @ 0224E5F4
    .word    0xE5D01BBA          @ 0224E5F8
    .word    0xE3A00F45          @ 0224E5FC
    .word    0xE020A091          @ 0224E600
    .word    0xE0800089          @ 0224E604
    .word    0xE1D004F0          @ 0224E608
    .word    0xEBFFC1BE          @ 0224E60C
    .word    0xE88D0060          @ 0224E610
    .word    0xE5942000          @ 0224E614
    .word    0xE79B1100          @ 0224E618
    .word    0xE2890008          @ 0224E61C
    .word    0xE2822EB7          @ 0224E620
    .word    0xE0820100          @ 0224E624
    .word    0xE1A02005          @ 0224E628
    .word    0xE3A03009          @ 0224E62C
    .word    0xEBF9F067          @ 0224E630
    .word    0xE2890001          @ 0224E634
    .word    0xE1A01800          @ 0224E638
    .word    0xE5940000          @ 0224E63C
    .word    0xE1A09841          @ 0224E640
    .word    0xE5D00BBB          @ 0224E644
    .word    0xE1500841          @ 0224E648
    .word    0xCAFFFFE1          @ 0224E64C
    .word    0xE3500000          @ 0224E650
    .word    0xE28D7F4A          @ 0224E654
    .word    0xE3A08D05          @ 0224E658
    .word    0xE3A09D06          @ 0224E65C
    .word    0xE3A0B001          @ 0224E660
    .word    0xE3A0A000          @ 0224E664
    .word    0xE59F4B48          @ 0224E668
    .word    0xDA000018          @ 0224E66C
    .word    0xE1A0500A          @ 0224E670
    .word    0xE3A0600D          @ 0224E674
    .word    0xE58D9000          @ 0224E678
    .word    0xE1A00007          @ 0224E67C
    .word    0xE1A01006          @ 0224E680
    .word    0xE1A0200B          @ 0224E684
    .word    0xE1A03005          @ 0224E688
    .word    0xE58D8004          @ 0224E68C
    .word    0xEBF9F045          @ 0224E690
    .word    0xE88D00A0          @ 0224E694
    .word    0xE5941000          @ 0224E698
    .word    0xE28A000C          @ 0224E69C
    .word    0xE2811EB7          @ 0224E6A0
    .word    0xE0810100          @ 0224E6A4
    .word    0xE59F1B24          @ 0224E6A8
    .word    0xE1A02005          @ 0224E6AC
    .word    0xE3A0300F          @ 0224E6B0
    .word    0xEBF9F046          @ 0224E6B4
    .word    0xE5941000          @ 0224E6B8
    .word    0xE28A0001          @ 0224E6BC
    .word    0xE1A00800          @ 0224E6C0
    .word    0xE5D11BBB          @ 0224E6C4
    .word    0xE1A0A840          @ 0224E6C8
    .word    0xE1510840          @ 0224E6CC
    .word    0xCAFFFFE8          @ 0224E6D0
    .word    0xE3A08D06          @ 0224E6D4
    .word    0xE28D9F4A          @ 0224E6D8
    .word    0xE3A0500D          @ 0224E6DC
    .word    0xE3A04001          @ 0224E6E0
    .word    0xE3A0A000          @ 0224E6E4
    .word    0xE58D8000          @ 0224E6E8
    .word    0xE3A07D05          @ 0224E6EC
    .word    0xE1A00009          @ 0224E6F0
    .word    0xE1A01005          @ 0224E6F4
    .word    0xE1A02004          @ 0224E6F8
    .word    0xE1A0300A          @ 0224E6FC
    .word    0xE58D7004          @ 0224E700
    .word    0xEBF9F028          @ 0224E704
    .word    0xE58DA000          @ 0224E708
    .word    0xE59F6AA4          @ 0224E70C
    .word    0xE58D9004          @ 0224E710
    .word    0xE5960000          @ 0224E714
    .word    0xE1A0200A          @ 0224E718
    .word    0xE2800EBB          @ 0224E71C
    .word    0xE2641E71          @ 0224E720
    .word    0xE3A0300A          @ 0224E724
    .word    0xEBF9F029          @ 0224E728
    .word    0xE3A00003          @ 0224E72C
    .word    0xE5963000          @ 0224E730
    .word    0xE58DA0D4          @ 0224E734
    .word    0xE58DA0D8          @ 0224E738
    .word    0xE58DA0DC          @ 0224E73C
    .word    0xE58D40E0          @ 0224E740
    .word    0xE58D80E4          @ 0224E744
    .word    0xE58D70E8          @ 0224E748
    .word    0xE58D50EC          @ 0224E74C
    .word    0xE58D40F0          @ 0224E750
    .word    0xE58D00F4          @ 0224E754
    .word    0xE5D30BBB          @ 0224E758
    .word    0xE3500000          @ 0224E75C
    .word    0xDA000032          @ 0224E760
    .word    0xE3A04F45          @ 0224E764
    .word    0xE59F7A5C          @ 0224E768
    .word    0xE28D80D4          @ 0224E76C
    .word    0xE1A0B00A          @ 0224E770
    .word    0xE1A05004          @ 0224E774
    .word    0xE1A00008          @ 0224E778
    .word    0xE1A0908A          @ 0224E77C
    .word    0xEBF8FBFE          @ 0224E780
    .word    0xE5961000          @ 0224E784
    .word    0xE0811109          @ 0224E788
    .word    0xE5810B00          @ 0224E78C
    .word    0xE1A00008          @ 0224E790
    .word    0xEBF8FBF9          @ 0224E794
    .word    0xE5962000          @ 0224E798
    .word    0xE1A0100B          @ 0224E79C
    .word    0xE0822109          @ 0224E7A0
    .word    0xE5820B04          @ 0224E7A4
    .word    0xE5960000          @ 0224E7A8
    .word    0xE5D02BBA          @ 0224E7AC
    .word    0xE0207592          @ 0224E7B0
    .word    0xE080008A          @ 0224E7B4
    .word    0xE1D004F0          @ 0224E7B8
    .word    0xEBFFC12B          @ 0224E7BC
    .word    0xE1B02000          @ 0224E7C0
    .word    0x42620000          @ 0224E7C4
    .word    0x41A00800          @ 0224E7C8
    .word    0x41A02840          @ 0224E7CC
    .word    0xE5960000          @ 0224E7D0
    .word    0xE59F19FC          @ 0224E7D4
    .word    0xE0800109          @ 0224E7D8
    .word    0xE5900B00          @ 0224E7DC
    .word    0xEBF8FC3E          @ 0224E7E0
    .word    0xE5960000          @ 0224E7E4
    .word    0xE5D00BBA          @ 0224E7E8
    .word    0xE0217490          @ 0224E7EC
    .word    0xE081108A          @ 0224E7F0
    .word    0xE1D114F0          @ 0224E7F4
    .word    0xEBFFC127          @ 0224E7F8
    .word    0xE1A02000          @ 0224E7FC
    .word    0xE5960000          @ 0224E800
    .word    0xE59F19D0          @ 0224E804
    .word    0xE0800109          @ 0224E808
    .word    0xE5900B04          @ 0224E80C
    .word    0xEBF8FC32          @ 0224E810
    .word    0xE5963000          @ 0224E814
    .word    0xE28A0001          @ 0224E818
    .word    0xE1A00800          @ 0224E81C
    .word    0xE5D31BBB          @ 0224E820
    .word    0xE1A0A840          @ 0224E824
    .word    0xE1510840          @ 0224E828
    .word    0xCAFFFFD1          @ 0224E82C
    .word    0xE28D50F8          @ 0224E830
    .word    0xE3A04000          @ 0224E834
    .word    0xE3A06001          @ 0224E838
    .word    0xE1A00005          @ 0224E83C
    .word    0xE1A01004          @ 0224E840
    .word    0xE3A02030          @ 0224E844
    .word    0xE5C36BBC          @ 0224E848
    .word    0xEBF6E5CD          @ 0224E84C
    .word    0xE3A02003          @ 0224E850
    .word    0xE59F795C          @ 0224E854
    .word    0xE58D210C          @ 0224E858
    .word    0xE5970000          @ 0224E85C
    .word    0xE3A08020          @ 0224E860
    .word    0xE58D40F8          @ 0224E864
    .word    0xE58D40FC          @ 0224E868
    .word    0xE58D4100          @ 0224E86C
    .word    0xE58D6104          @ 0224E870
    .word    0xE58D4108          @ 0224E874
    .word    0xE58D4110          @ 0224E878
    .word    0xE58D6114          @ 0224E87C
    .word    0xE28D2F45          @ 0224E880
    .word    0xE3A03016          @ 0224E884
    .word    0xE1C280B4          @ 0224E888
    .word    0xE1C230B6          @ 0224E88C
    .word    0xE1C240B8          @ 0224E890
    .word    0xE1C240BA          @ 0224E894
    .word    0xE1A01005          @ 0224E898
    .word    0xE2800EB2          @ 0224E89C
    .word    0xE1C240BC          @ 0224E8A0
    .word    0xEBF8E96C          @ 0224E8A4
    .word    0xE5970000          @ 0224E8A8
    .word    0xE3A01C01          @ 0224E8AC
    .word    0xE2800C0B          @ 0224E8B0
    .word    0xE1C01BB6          @ 0224E8B4
    .word    0xE5970000          @ 0224E8B8
    .word    0xE26110FF          @ 0224E8BC
    .word    0xE2800C0B          @ 0224E8C0
    .word    0xE1D02BF4          @ 0224E8C4
    .word    0xE28DDF53          @ 0224E8C8
    .word    0xE2822001          @ 0224E8CC
    .word    0xE1C02BB4          @ 0224E8D0
    .word    0xE5970000          @ 0224E8D4
    .word    0xE2800C0B          @ 0224E8D8
    .word    0xE1C01FBA          @ 0224E8DC
    .word    0xE8BD8FF0          @ 0224E8E0
    .word    0xE1D01BF6          @ 0224E8E4
    .word    0xE3E06000          @ 0224E8E8
    .word    0xE2411010          @ 0224E8EC
    .word    0xE1C01BB6          @ 0224E8F0
    .word    0xEBFFFDE4          @ 0224E8F4
    .word    0xE5952000          @ 0224E8F8
    .word    0xE2820C0B          @ 0224E8FC
    .word    0xE1D00BF6          @ 0224E900
    .word    0xE3500000          @ 0224E904
    .word    0x128DDF53          @ 0224E908
    .word    0x18BD8FF0          @ 0224E90C
    .word    0xE5D20BBB          @ 0224E910
    .word    0xE3500000          @ 0224E914
    .word    0xDA000023          @ 0224E918
    .word    0xE59F88BC          @ 0224E91C
    .word    0xE1A0B004          @ 0224E920
    .word    0xE5950000          @ 0224E924
    .word    0xE3A01F45          @ 0224E928
    .word    0xE5D02BBA          @ 0224E92C
    .word    0xE5D03BBB          @ 0224E930
    .word    0xE59F0890          @ 0224E934
    .word    0xE0200192          @ 0224E938
    .word    0xE2431001          @ 0224E93C
    .word    0xE1A01181          @ 0224E940
    .word    0xE0812084          @ 0224E944
    .word    0xE0800084          @ 0224E948
    .word    0xE0881102          @ 0224E94C
    .word    0xE5912000          @ 0224E950
    .word    0xE5911004          @ 0224E954
    .word    0xE1D004F0          @ 0224E958
    .word    0xE2429030          @ 0224E95C
    .word    0xE241A00E          @ 0224E960
    .word    0xEBFFC07B          @ 0224E964
    .word    0xE5957000          @ 0224E968
    .word    0xE1A01009          @ 0224E96C
    .word    0xE58D6000          @ 0224E970
    .word    0xE58D0004          @ 0224E974
    .word    0xE1A0200A          @ 0224E978
    .word    0xE2870EB2          @ 0224E97C
    .word    0xE1A0300B          @ 0224E980
    .word    0xEBF8EA3C          @ 0224E984
    .word    0xE2870EB2          @ 0224E988
    .word    0xEBF8EA44          @ 0224E98C
    .word    0xE5952000          @ 0224E990
    .word    0xE2840001          @ 0224E994
    .word    0xE1A00800          @ 0224E998
    .word    0xE5D21BBB          @ 0224E99C
    .word    0xE1A04840          @ 0224E9A0
    .word    0xE1510840          @ 0224E9A4
    .word    0xCAFFFFDD          @ 0224E9A8
    .word    0xE2820C0B          @ 0224E9AC
    .word    0xE1D03BF4          @ 0224E9B0
    .word    0xE59F17FC          @ 0224E9B4
    .word    0xE59F2824          @ 0224E9B8
    .word    0xE2833001          @ 0224E9BC
    .word    0xE1C03BB4          @ 0224E9C0
    .word    0xE5911000          @ 0224E9C4
    .word    0xE3A00F45          @ 0224E9C8
    .word    0xE5D13BBA          @ 0224E9CC
    .word    0xE2811C0B          @ 0224E9D0
    .word    0xE1D11BF8          @ 0224E9D4
    .word    0xE0202093          @ 0224E9D8
    .word    0xE1A01081          @ 0224E9DC
    .word    0xE19100F0          @ 0224E9E0
    .word    0xEBFFC185          @ 0224E9E4

@ ======================================================================
@ sub_0224E9E8  [thumb]  addr=0x0224E9E8 size=0xBF4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E9E8:
    .thumb
    push     {r1, r3, lr}             @ 0224E9E8 0ab5
    .hword   0xEBFF              @ 0224E9EA
    .word    0xE28DDF53          @ 0224E9EC
    .word    0xE8BD8FF0          @ 0224E9F0
    .word    0xE5D21BBB          @ 0224E9F4
    .word    0xE1D00BF8          @ 0224E9F8
    .word    0xE59F67B4          @ 0224E9FC
    .word    0xE1A07004          @ 0224EA00
    .word    0xE58D000C          @ 0224EA04
    .word    0xE3510004          @ 0224EA08
    .word    0x908FF101          @ 0224EA0C
    .word    0xEA000260          @ 0224EA10
    .word    0xEA00025F          @ 0224EA14
    .word    0xEA000002          @ 0224EA18
    .word    0xEA00006D          @ 0224EA1C
    .word    0xEA0000FA          @ 0224EA20
    .word    0xEA000196          @ 0224EA24
    .word    0xE28D008C          @ 0224EA28
    .word    0xE1A01004          @ 0224EA2C
    .word    0xEBF9EEA1          @ 0224EA30
    .word    0xE3500000          @ 0224EA34
    .word    0x02840001          @ 0224EA38
    .word    0x01A00800          @ 0224EA3C
    .word    0x01A09840          @ 0224EA40
    .word    0x0A00000A          @ 0224EA44
    .word    0xE3500001          @ 0224EA48
    .word    0x05950000          @ 0224EA4C
    .word    0x02800C0B          @ 0224EA50
    .word    0x01D01BF8          @ 0224EA54
    .word    0x03510000          @ 0224EA58
    .word    0x01D01FFA          @ 0224EA5C
    .word    0x02440001          @ 0224EA60
    .word    0x01510000          @ 0224EA64
    .word    0x02840001          @ 0224EA68
    .word    0x01A00800          @ 0224EA6C
    .word    0x01A0A840          @ 0224EA70
    .word    0xE28D008C          @ 0224EA74
    .word    0xE3A01002          @ 0224EA78
    .word    0xE58D4010          @ 0224EA7C
    .word    0xE3A0BF45          @ 0224EA80
    .word    0xEBF9EE8C          @ 0224EA84
    .word    0xE3500001          @ 0224EA88
    .word    0x1A000008          @ 0224EA8C
    .word    0xE5960000          @ 0224EA90
    .word    0xE2841001          @ 0224EA94
    .word    0xE2800C0B          @ 0224EA98
    .word    0xE1C04BB8          @ 0224EA9C
    .word    0xE5960000          @ 0224EAA0
    .word    0xE1A01801          @ 0224EAA4
    .word    0xE2800C0B          @ 0224EAA8
    .word    0xE1C04FBA          @ 0224EAAC
    .word    0xE1A04841          @ 0224EAB0
    .word    0xE5960000          @ 0224EAB4
    .word    0xE2800C0B          @ 0224EAB8
    .word    0xE1D00FFA          @ 0224EABC
    .word    0xE3500000          @ 0224EAC0
    .word    0xBA000005          @ 0224EAC4
    .word    0xE3E05000          @ 0224EAC8
    .word    0xEBF8B223          @ 0224EACC
    .word    0xE3500000          @ 0224EAD0
    .word    0x05960000          @ 0224EAD4
    .word    0x02800C0B          @ 0224EAD8
    .word    0x01C05FBA          @ 0224EADC
    .word    0xEBF8AE36          @ 0224EAE0
    .word    0xE3100001          @ 0224EAE4
    .word    0x1A000002          @ 0224EAE8
    .word    0xE35A0000          @ 0224EAEC
    .word    0xE3E05000          @ 0224EAF0
    .word    0x0A000031          @ 0224EAF4
    .word    0xE5960000          @ 0224EAF8
    .word    0xE5D02BBA          @ 0224EAFC
    .word    0xE2801C0B          @ 0224EB00
    .word    0xE59F06D8          @ 0224EB04
    .word    0xE0200B92          @ 0224EB08
    .word    0xE1D12BF8          @ 0224EB0C
    .word    0xE59D1010          @ 0224EB10
    .word    0xE1A02082          @ 0224EB14
    .word    0xE19200F0          @ 0224EB18
    .word    0xEBFFC03D          @ 0224EB1C
    .word    0xE350000F          @ 0224EB20
    .word    0x1A000007          @ 0224EB24
    .word    0xE59D0010          @ 0224EB28
    .word    0xE3A01001          @ 0224EB2C
    .word    0xEB00062F          @ 0224EB30
    .word    0xE3500000          @ 0224EB34
    .word    0x1A000002          @ 0224EB38
    .word    0xE3A00003          @ 0224EB3C
    .word    0xEBF8F5A3          @ 0224EB40
    .word    0xEA000213          @ 0224EB44
    .word    0xE5961000          @ 0224EB48
    .word    0xE5D10BBA          @ 0224EB4C
    .word    0xE2812C0B          @ 0224EB50
    .word    0xE59F1688          @ 0224EB54
    .word    0xE1D22BF8          @ 0224EB58
    .word    0xE0211B90          @ 0224EB5C
    .word    0xE1A02082          @ 0224EB60
    .word    0xE19210F1          @ 0224EB64
    .word    0xEBFFC04B          @ 0224EB68
    .word    0xE5962000          @ 0224EB6C
    .word    0xE59F1670          @ 0224EB70
    .word    0xE5D22BBA          @ 0224EB74
    .word    0xE0030B92          @ 0224EB78
    .word    0xE19110F3          @ 0224EB7C
    .word    0xE1500001          @ 0224EB80
    .word    0xDA000000          @ 0224EB84
    .word    0xEAFFFFEB          @ 0224EB88
    .word    0xE3A00001          @ 0224EB8C
    .word    0xEBF8F58F          @ 0224EB90
    .word    0xE5960000          @ 0224EB94
    .word    0xE2883001          @ 0224EB98
    .word    0xE5D02BBA          @ 0224EB9C
    .word    0xE2801C0B          @ 0224EBA0
    .word    0xE1A00803          @ 0224EBA4
    .word    0xE0030B92          @ 0224EBA8
    .word    0xE1D12BF8          @ 0224EBAC
    .word    0xE59F1634          @ 0224EBB0
    .word    0xE1A08840          @ 0224EBB4
    .word    0xE7C12003          @ 0224EBB8
    .word    0xEA0001F5          @ 0224EBBC
    .word    0xEBF8ADFE          @ 0224EBC0
    .word    0xE3100002          @ 0224EBC4
    .word    0x1A000001          @ 0224EBC8
    .word    0xE3590000          @ 0224EBCC
    .word    0x0A0001F0          @ 0224EBD0
    .word    0xEA0001E7          @ 0224EBD4
    .word    0xE28D006C          @ 0224EBD8
    .word    0xE1A01004          @ 0224EBDC
    .word    0xE1A0B004          @ 0224EBE0
    .word    0xEBF9EE34          @ 0224EBE4
    .word    0xE3500000          @ 0224EBE8
    .word    0x02840001          @ 0224EBEC
    .word    0x01A00800          @ 0224EBF0
    .word    0x01A09840          @ 0224EBF4
    .word    0x0A000012          @ 0224EBF8
    .word    0xE3500001          @ 0224EBFC
    .word    0x1A000004          @ 0224EC00
    .word    0xE5950000          @ 0224EC04
    .word    0xE2800C0B          @ 0224EC08
    .word    0xE1D01BF8          @ 0224EC0C
    .word    0xE3510000          @ 0224EC10
    .word    0xEA000004          @ 0224EC14
    .word    0xE3500002          @ 0224EC18
    .word    0x05950000          @ 0224EC1C
    .word    0x02800C0B          @ 0224EC20
    .word    0x01D01BF8          @ 0224EC24
    .word    0x03510001          @ 0224EC28
    .word    0x01D01FFA          @ 0224EC2C
    .word    0x02440001          @ 0224EC30
    .word    0x01510000          @ 0224EC34
    .word    0x02840001          @ 0224EC38
    .word    0x01A00800          @ 0224EC3C
    .word    0x01A0A840          @ 0224EC40
    .word    0x01A0400A          @ 0224EC44
    .word    0xE28D006C          @ 0224EC48
    .word    0xE3A01002          @ 0224EC4C
    .word    0xE3A05001          @ 0224EC50
    .word    0xEBF9EE18          @ 0224EC54
    .word    0xE3500001          @ 0224EC58
    .word    0x1A000008          @ 0224EC5C
    .word    0xE5960000          @ 0224EC60
    .word    0xE2841001          @ 0224EC64
    .word    0xE2800C0B          @ 0224EC68
    .word    0xE1C0BBB8          @ 0224EC6C
    .word    0xE5960000          @ 0224EC70
    .word    0xE1A01801          @ 0224EC74
    .word    0xE2800C0B          @ 0224EC78
    .word    0xE1C0BFBA          @ 0224EC7C
    .word    0xEA000009          @ 0224EC80
    .word    0xE3500002          @ 0224EC84
    .word    0x1A000008          @ 0224EC88
    .word    0xE5960000          @ 0224EC8C
    .word    0xE2841001          @ 0224EC90
    .word    0xE2800C0B          @ 0224EC94
    .word    0xE1C05BB8          @ 0224EC98
    .word    0xE5960000          @ 0224EC9C
    .word    0xE1A01801          @ 0224ECA0
    .word    0xE2800C0B          @ 0224ECA4
    .word    0xE1C05FBA          @ 0224ECA8
    .word    0xE1A04841          @ 0224ECAC
    .word    0xE5960000          @ 0224ECB0
    .word    0xE2800C0B          @ 0224ECB4
    .word    0xE1D00FFA          @ 0224ECB8
    .word    0xE3500000          @ 0224ECBC
    .word    0xBA000005          @ 0224ECC0
    .word    0xE3E05000          @ 0224ECC4
    .word    0xEBF8B1A4          @ 0224ECC8
    .word    0xE3500000          @ 0224ECCC
    .word    0x05960000          @ 0224ECD0
    .word    0x02800C0B          @ 0224ECD4
    .word    0x01C05FBA          @ 0224ECD8
    .word    0xE3A05001          @ 0224ECDC
    .word    0xEBF8ADB6          @ 0224ECE0
    .word    0xE3100040          @ 0224ECE4
    .word    0x15960000          @ 0224ECE8
    .word    0x12800C0B          @ 0224ECEC
    .word    0x11C0BBB8          @ 0224ECF0
    .word    0x1A0001A7          @ 0224ECF4
    .word    0xEBF8ADB0          @ 0224ECF8
    .word    0xE3100080          @ 0224ECFC
    .word    0x15960000          @ 0224ED00
    .word    0x12800C0B          @ 0224ED04
    .word    0x11C05BB8          @ 0224ED08
    .word    0x1A0001A1          @ 0224ED0C
    .word    0xEBF8ADAA          @ 0224ED10
    .word    0xE3100001          @ 0224ED14
    .word    0x1A000002          @ 0224ED18
    .word    0xE35A0000          @ 0224ED1C
    .word    0xE3E05000          @ 0224ED20
    .word    0x0A000033          @ 0224ED24
    .word    0xE5960000          @ 0224ED28
    .word    0xE3A01F45          @ 0224ED2C
    .word    0xE5D03BBA          @ 0224ED30
    .word    0xE2802C0B          @ 0224ED34
    .word    0xE59F04A4          @ 0224ED38
    .word    0xE1D22BF8          @ 0224ED3C
    .word    0xE0200193          @ 0224ED40
    .word    0xE1A02082          @ 0224ED44
    .word    0xE19200F0          @ 0224ED48
    .word    0xE1A0100B          @ 0224ED4C
    .word    0xEBFFBFB0          @ 0224ED50
    .word    0xE350000F          @ 0224ED54
    .word    0x1A000005          @ 0224ED58
    .word    0xE1A0000B          @ 0224ED5C
    .word    0xE3A01001          @ 0224ED60
    .word    0xEB0005A2          @ 0224ED64
    .word    0xE3500000          @ 0224ED68
    .word    0x1A000000          @ 0224ED6C
    .word    0xEAFFFF71          @ 0224ED70
    .word    0xE5961000          @ 0224ED74
    .word    0xE3A02F45          @ 0224ED78
    .word    0xE5D10BBA          @ 0224ED7C
    .word    0xE2813C0B          @ 0224ED80
    .word    0xE59F1458          @ 0224ED84
    .word    0xE0211290          @ 0224ED88
    .word    0xE1D32BF8          @ 0224ED8C
    .word    0xE1A02082          @ 0224ED90
    .word    0xE19210F1          @ 0224ED94
    .word    0xEBFFBFBF          @ 0224ED98
    .word    0xE5961000          @ 0224ED9C
    .word    0xE59F2440          @ 0224EDA0
    .word    0xE5D13BBA          @ 0224EDA4
    .word    0xE3A01F45          @ 0224EDA8
    .word    0xE0010193          @ 0224EDAC
    .word    0xE19210F1          @ 0224EDB0
    .word    0xE1500001          @ 0224EDB4
    .word    0xDA000000          @ 0224EDB8
    .word    0xEAFFFF5E          @ 0224EDBC
    .word    0xE3A00001          @ 0224EDC0
    .word    0xEBF8F502          @ 0224EDC4
    .word    0xE5960000          @ 0224EDC8
    .word    0xE2881001          @ 0224EDCC
    .word    0xE2802C0B          @ 0224EDD0
    .word    0xE5D03BBA          @ 0224EDD4
    .word    0xE3A00F45          @ 0224EDD8
    .word    0xE1D22BF8          @ 0224EDDC
    .word    0xE0050093          @ 0224EDE0
    .word    0xE59F0400          @ 0224EDE4
    .word    0xE1A01801          @ 0224EDE8
    .word    0xE1A08841          @ 0224EDEC
    .word    0xE7C02005          @ 0224EDF0
    .word    0xEA000167          @ 0224EDF4
    .word    0xEBF8AD70          @ 0224EDF8
    .word    0xE3100002          @ 0224EDFC
    .word    0x1A000001          @ 0224EE00
    .word    0xE3590000          @ 0224EE04
    .word    0x0A000162          @ 0224EE08
    .word    0xEA000159          @ 0224EE0C
    .word    0xE28D0044          @ 0224EE10
    .word    0xE1A01004          @ 0224EE14
    .word    0xE1A0B004          @ 0224EE18
    .word    0xEBF9EDA6          @ 0224EE1C
    .word    0xE3500000          @ 0224EE20
    .word    0x02840001          @ 0224EE24
    .word    0x01A00800          @ 0224EE28
    .word    0x01A09840          @ 0224EE2C
    .word    0x0A000019          @ 0224EE30
    .word    0xE3500001          @ 0224EE34
    .word    0x1A000004          @ 0224EE38
    .word    0xE5950000          @ 0224EE3C
    .word    0xE2800C0B          @ 0224EE40
    .word    0xE1D01BF8          @ 0224EE44
    .word    0xE3510000          @ 0224EE48
    .word    0xEA00000B          @ 0224EE4C
    .word    0xE3500002          @ 0224EE50
    .word    0x1A000004          @ 0224EE54
    .word    0xE5950000          @ 0224EE58
    .word    0xE2800C0B          @ 0224EE5C
    .word    0xE1D01BF8          @ 0224EE60
    .word    0xE3510001          @ 0224EE64
    .word    0xEA000004          @ 0224EE68
    .word    0xE3500003          @ 0224EE6C
    .word    0x05950000          @ 0224EE70
    .word    0x02800C0B          @ 0224EE74
    .word    0x01D01BF8          @ 0224EE78
    .word    0x03510002          @ 0224EE7C
    .word    0x01D01FFA          @ 0224EE80
    .word    0x02440001          @ 0224EE84
    .word    0x01510000          @ 0224EE88
    .word    0x02840001          @ 0224EE8C
    .word    0x01A00800          @ 0224EE90
    .word    0x01A0A840          @ 0224EE94
    .word    0x01A0400A          @ 0224EE98
    .word    0xE3A05002          @ 0224EE9C
    .word    0xE28D0044          @ 0224EEA0
    .word    0xE1A01005          @ 0224EEA4
    .word    0xEBF9ED83          @ 0224EEA8
    .word    0xE3500001          @ 0224EEAC
    .word    0x1A000009          @ 0224EEB0
    .word    0xE5960000          @ 0224EEB4
    .word    0xE2841001          @ 0224EEB8
    .word    0xE2800C0B          @ 0224EEBC
    .word    0xE3A02000          @ 0224EEC0
    .word    0xE1C02BB8          @ 0224EEC4
    .word    0xE5960000          @ 0224EEC8
    .word    0xE1A01801          @ 0224EECC
    .word    0xE2800C0B          @ 0224EED0
    .word    0xE1C02FBA          @ 0224EED4
    .word    0xEA000016          @ 0224EED8
    .word    0xE3500002          @ 0224EEDC
    .word    0xE3A01001          @ 0224EEE0
    .word    0x1A000009          @ 0224EEE4
    .word    0xE5960000          @ 0224EEE8
    .word    0xE2842001          @ 0224EEEC
    .word    0xE2800C0B          @ 0224EEF0
    .word    0xE1C01BB8          @ 0224EEF4
    .word    0xE5960000          @ 0224EEF8
    .word    0xE1A02802          @ 0224EEFC
    .word    0xE2800C0B          @ 0224EF00
    .word    0xE1C01FBA          @ 0224EF04
    .word    0xE1A04842          @ 0224EF08
    .word    0xEA00000A          @ 0224EF0C
    .word    0xE3500003          @ 0224EF10
    .word    0x1A000008          @ 0224EF14
    .word    0xE5960000          @ 0224EF18
    .word    0xE2841001          @ 0224EF1C
    .word    0xE2800C0B          @ 0224EF20
    .word    0xE1C05BB8          @ 0224EF24
    .word    0xE5960000          @ 0224EF28
    .word    0xE1A01801          @ 0224EF2C
    .word    0xE2800C0B          @ 0224EF30
    .word    0xE1C05FBA          @ 0224EF34
    .word    0xE1A04841          @ 0224EF38
    .word    0xE5960000          @ 0224EF3C
    .word    0xE2800C0B          @ 0224EF40
    .word    0xE1D00FFA          @ 0224EF44
    .word    0xE3500000          @ 0224EF48
    .word    0xBA000005          @ 0224EF4C
    .word    0xE3E05000          @ 0224EF50
    .word    0xEBF8B101          @ 0224EF54
    .word    0xE3500000          @ 0224EF58
    .word    0x05960000          @ 0224EF5C
    .word    0x02800C0B          @ 0224EF60
    .word    0x01C05FBA          @ 0224EF64
    .word    0xE3A05001          @ 0224EF68
    .word    0xEBF8AD13          @ 0224EF6C
    .word    0xE3100040          @ 0224EF70
    .word    0x15960000          @ 0224EF74
    .word    0x12800C0B          @ 0224EF78
    .word    0x11C0BBB8          @ 0224EF7C
    .word    0x1A000104          @ 0224EF80
    .word    0xEBF8AD0D          @ 0224EF84
    .word    0xE3100020          @ 0224EF88
    .word    0x15960000          @ 0224EF8C
    .word    0x12800C0B          @ 0224EF90
    .word    0x11C05BB8          @ 0224EF94
    .word    0x1A0000FE          @ 0224EF98
    .word    0xE3A05002          @ 0224EF9C
    .word    0xEBF8AD06          @ 0224EFA0
    .word    0xE3100010          @ 0224EFA4
    .word    0x15960000          @ 0224EFA8
    .word    0x12800C0B          @ 0224EFAC
    .word    0x11C05BB8          @ 0224EFB0
    .word    0x1A0000F7          @ 0224EFB4
    .word    0xEBF8AD00          @ 0224EFB8
    .word    0xE3100001          @ 0224EFBC
    .word    0x1A000002          @ 0224EFC0
    .word    0xE35A0000          @ 0224EFC4
    .word    0xE3E05000          @ 0224EFC8
    .word    0x0A000026          @ 0224EFCC
    .word    0xE5960000          @ 0224EFD0
    .word    0xE3A01F45          @ 0224EFD4
    .word    0xE5D03BBA          @ 0224EFD8
    .word    0xE2802C0B          @ 0224EFDC
    .word    0xE59F01FC          @ 0224EFE0
    .word    0xE1D22BF8          @ 0224EFE4
    .word    0xE0200193          @ 0224EFE8
    .word    0xE1A02082          @ 0224EFEC
    .word    0xE19200F0          @ 0224EFF0
    .word    0xE1A0100B          @ 0224EFF4
    .word    0xEBFFBF06          @ 0224EFF8
    .word    0xE350000F          @ 0224EFFC
    .word    0x1A000005          @ 0224F000
    .word    0xE1A0000B          @ 0224F004
    .word    0xE3A01001          @ 0224F008
    .word    0xEB0004F8          @ 0224F00C
    .word    0xE3500000          @ 0224F010
    .word    0x1A000000          @ 0224F014
    .word    0xEAFFFEC7          @ 0224F018
    .word    0xE5961000          @ 0224F01C
    .word    0xE3A02F45          @ 0224F020
    .word    0xE5D10BBA          @ 0224F024
    .word    0xE2813C0B          @ 0224F028
    .word    0xE59F11B0          @ 0224F02C
    .word    0xE0211290          @ 0224F030
    .word    0xE1D32BF8          @ 0224F034
    .word    0xE1A02082          @ 0224F038
    .word    0xE19210F1          @ 0224F03C
    .word    0xEBFFBF15          @ 0224F040
    .word    0xE5961000          @ 0224F044
    .word    0xE59F2198          @ 0224F048
    .word    0xE5D13BBA          @ 0224F04C
    .word    0xE3A01F45          @ 0224F050
    .word    0xE0010193          @ 0224F054
    .word    0xE19210F1          @ 0224F058
    .word    0xE1500001          @ 0224F05C
    .word    0xDA000000          @ 0224F060
    .word    0xEAFFFEB4          @ 0224F064
    .word    0xEAFFFF54          @ 0224F068
    .word    0xEBF8ACD3          @ 0224F06C
    .word    0xE3100002          @ 0224F070
    .word    0x1A000001          @ 0224F074
    .word    0xE3590000          @ 0224F078
    .word    0x0A0000C5          @ 0224F07C
    .word    0xEA0000BC          @ 0224F080
    .word    0xE28D0014          @ 0224F084
    .word    0xE1A01004          @ 0224F088
    .word    0xE1A0B004          @ 0224F08C
    .word    0xEBF9ED09          @ 0224F090
    .word    0xE3500000          @ 0224F094
    .word    0x02840001          @ 0224F098
    .word    0x01A00800          @ 0224F09C
    .word    0x01A09840          @ 0224F0A0
    .word    0x0A000020          @ 0224F0A4
    .word    0xE3500001          @ 0224F0A8
    .word    0x1A000004          @ 0224F0AC
    .word    0xE5950000          @ 0224F0B0
    .word    0xE2800C0B          @ 0224F0B4
    .word    0xE1D01BF8          @ 0224F0B8
    .word    0xE3510000          @ 0224F0BC
    .word    0xEA000012          @ 0224F0C0
    .word    0xE3500002          @ 0224F0C4
    .word    0x1A000004          @ 0224F0C8
    .word    0xE5950000          @ 0224F0CC
    .word    0xE2800C0B          @ 0224F0D0
    .word    0xE1D01BF8          @ 0224F0D4
    .word    0xE3510001          @ 0224F0D8
    .word    0xEA00000B          @ 0224F0DC
    .word    0xE3500003          @ 0224F0E0
    .word    0x1A000004          @ 0224F0E4
    .word    0xE5950000          @ 0224F0E8
    .word    0xE2800C0B          @ 0224F0EC
    .word    0xE1D01BF8          @ 0224F0F0
    .word    0xE3510002          @ 0224F0F4
    .word    0xEA000004          @ 0224F0F8
    .word    0xE3500004          @ 0224F0FC
    .word    0x05950000          @ 0224F100
    .word    0x02800C0B          @ 0224F104
    .word    0x01D01BF8          @ 0224F108
    .word    0x03510003          @ 0224F10C
    .word    0x01D01FFA          @ 0224F110
    .word    0x02440001          @ 0224F114
    .word    0x01510000          @ 0224F118
    .word    0x02840001          @ 0224F11C
    .word    0x01A00800          @ 0224F120
    .word    0x01A0A840          @ 0224F124
    .word    0x01A0400A          @ 0224F128
    .word    0xE3A05002          @ 0224F12C
    .word    0xE28D0014          @ 0224F130
    .word    0xE1A01005          @ 0224F134
    .word    0xEBF9ECDF          @ 0224F138
    .word    0xE3500001          @ 0224F13C
    .word    0x1A00000A          @ 0224F140
    .word    0xE5960000          @ 0224F144
    .word    0xE2841001          @ 0224F148
    .word    0xE2800C0B          @ 0224F14C
    .word    0xE3A02000          @ 0224F150
    .word    0xE1C02BB8          @ 0224F154
    .word    0xE5960000          @ 0224F158
    .word    0xE1A01801          @ 0224F15C
    .word    0xE2800C0B          @ 0224F160
    .word    0xE1C02FBA          @ 0224F164
    .word    0xE1A04841          @ 0224F168
    .word    0xEA00002A          @ 0224F16C
    .word    0xE3500002          @ 0224F170
    .word    0xE3A01001          @ 0224F174
    .word    0x1A000000          @ 0224F178
    .word    0xEA00001D          @ 0224F17C
    .word    0xE3500003          @ 0224F180
    .word    0xE3A01003          @ 0224F184
    .word    0x1A000018          @ 0224F188
    .word    0xE5960000          @ 0224F18C
    .word    0xE2841001          @ 0224F190
    .word    0xE2800C0B          @ 0224F194
    .word    0xE1C05BB8          @ 0224F198
    .word    0xE5960000          @ 0224F19C
    .word    0xE1A01801          @ 0224F1A0
    .word    0xE2800C0B          @ 0224F1A4
    .word    0xE1C05FBA          @ 0224F1A8
    .word    0xEAFFFFED          @ 0224F1AC
    .word    0x0225F1B0          @ 0224F1B0
    .word    0x0225F1C8          @ 0224F1B4
    .word    0x0225F900          @ 0224F1B8
    .word    0x0225F1E0          @ 0224F1BC
    .word    0x0225F1F8          @ 0224F1C0
    .word    0x0225F218          @ 0224F1C4
    .word    0x0225F240          @ 0224F1C8
    .word    0x0225FB7C          @ 0224F1CC
    .word    0x000006E8          @ 0224F1D0
    .word    0x00000708          @ 0224F1D4
    .word    0x0225F4BC          @ 0224F1D8
    .word    0x0225F4C0          @ 0224F1DC
    .word    0x0225F43C          @ 0224F1E0
    .word    0x0225FBBC          @ 0224F1E4
    .word    0x0225FBB8          @ 0224F1E8
    .word    0x0225FBF6          @ 0224F1EC
    .word    0xE3500004          @ 0224F1F0
    .word    0x1A000008          @ 0224F1F4
    .word    0xE5960000          @ 0224F1F8
    .word    0xE2842001          @ 0224F1FC
    .word    0xE2800C0B          @ 0224F200
    .word    0xE1C01BB8          @ 0224F204
    .word    0xE5960000          @ 0224F208
    .word    0xE1A02802          @ 0224F20C
    .word    0xE2800C0B          @ 0224F210
    .word    0xE1C01FBA          @ 0224F214
    .word    0xE1A04842          @ 0224F218
    .word    0xE5960000          @ 0224F21C
    .word    0xE2800C0B          @ 0224F220
    .word    0xE1D00FFA          @ 0224F224
    .word    0xE3500000          @ 0224F228
    .word    0xBA000005          @ 0224F22C
    .word    0xE3E05000          @ 0224F230
    .word    0xEBF8B049          @ 0224F234
    .word    0xE3500000          @ 0224F238
    .word    0x05960000          @ 0224F23C
    .word    0x02800C0B          @ 0224F240
    .word    0x01C05FBA          @ 0224F244
    .word    0xE3A05001          @ 0224F248
    .word    0xEBF8AC5B          @ 0224F24C
    .word    0xE3100040          @ 0224F250
    .word    0x15960000          @ 0224F254
    .word    0x12800C0B          @ 0224F258
    .word    0x11C0BBB8          @ 0224F25C
    .word    0x1A00004C          @ 0224F260
    .word    0xEBF8AC55          @ 0224F264
    .word    0xE3100020          @ 0224F268
    .word    0x15960000          @ 0224F26C
    .word    0x12800C0B          @ 0224F270
    .word    0x11C05BB8          @ 0224F274
    .word    0x1A000046          @ 0224F278
    .word    0xE3A05003          @ 0224F27C
    .word    0xEBF8AC4E          @ 0224F280
    .word    0xE3100010          @ 0224F284
    .word    0x15960000          @ 0224F288
    .word    0x13A01002          @ 0224F28C
    .word    0x12800C0B          @ 0224F290
    .word    0x11C01BB8          @ 0224F294
    .word    0x1A00003E          @ 0224F298
    .word    0xEBF8AC47          @ 0224F29C
    .word    0xE3100080          @ 0224F2A0
    .word    0x15960000          @ 0224F2A4
    .word    0x12800C0B          @ 0224F2A8
    .word    0x11C05BB8          @ 0224F2AC
    .word    0x1A000038          @ 0224F2B0
    .word    0xEBF8AC41          @ 0224F2B4
    .word    0xE3100001          @ 0224F2B8
    .word    0x1A000002          @ 0224F2BC
    .word    0xE35A0000          @ 0224F2C0
    .word    0xE3E05000          @ 0224F2C4
    .word    0x0A000026          @ 0224F2C8
    .word    0xE5960000          @ 0224F2CC
    .word    0xE3A01F45          @ 0224F2D0
    .word    0xE5D03BBA          @ 0224F2D4
    .word    0xE2802C0B          @ 0224F2D8
    .word    0xE51F0100          @ 0224F2DC
    .word    0xE1D22BF8          @ 0224F2E0
    .word    0xE0200193          @ 0224F2E4
    .word    0xE1A02082          @ 0224F2E8
    .word    0xE19200F0          @ 0224F2EC
    .word    0xE1A0100B          @ 0224F2F0
    .word    0xEBFFBE47          @ 0224F2F4
    .word    0xE350000F          @ 0224F2F8
    .word    0x1A000005          @ 0224F2FC
    .word    0xE1A0000B          @ 0224F300
    .word    0xE3A01001          @ 0224F304
    .word    0xEB000439          @ 0224F308
    .word    0xE3500000          @ 0224F30C
    .word    0x1A000000          @ 0224F310
    .word    0xEAFFFE08          @ 0224F314
    .word    0xE5961000          @ 0224F318
    .word    0xE3A02F45          @ 0224F31C
    .word    0xE5D10BBA          @ 0224F320
    .word    0xE2813C0B          @ 0224F324
    .word    0xE51F114C          @ 0224F328
    .word    0xE0211290          @ 0224F32C
    .word    0xE1D32BF8          @ 0224F330
    .word    0xE1A02082          @ 0224F334
    .word    0xE19210F1          @ 0224F338
    .word    0xEBFFBE56          @ 0224F33C
    .word    0xE5961000          @ 0224F340
    .word    0xE51F2164          @ 0224F344
    .word    0xE5D13BBA          @ 0224F348
    .word    0xE3A01F45          @ 0224F34C
    .word    0xE0010193          @ 0224F350
    .word    0xE19210F1          @ 0224F354
    .word    0xE1500001          @ 0224F358
    .word    0xDA000000          @ 0224F35C
    .word    0xEAFFFDF5          @ 0224F360
    .word    0xEAFFFE95          @ 0224F364
    .word    0xEBF8AC14          @ 0224F368
    .word    0xE3100002          @ 0224F36C
    .word    0x03590000          @ 0224F370
    .word    0x0A000007          @ 0224F374
    .word    0xE5960000          @ 0224F378
    .word    0xE2801C0B          @ 0224F37C
    .word    0xE3A00002          @ 0224F380
    .word    0xE1C15BB8          @ 0224F384
    .word    0xEBF8F391          @ 0224F388
    .word    0xE2880001          @ 0224F38C
    .word    0xE1A00800          @ 0224F390
    .word    0xE1A08840          @ 0224F394
    .word    0xE5960000          @ 0224F398
    .word    0xE3A0B003          @ 0224F39C
    .word    0xE2800C0B          @ 0224F3A0
    .word    0xE1D01BF8          @ 0224F3A4
    .word    0xE59D000C          @ 0224F3A8
    .word    0xE3A09001          @ 0224F3AC
    .word    0xE1510000          @ 0224F3B0
    .word    0xE3A05F45          @ 0224F3B4
    .word    0x13710001          @ 0224F3B8
    .word    0x0A000001          @ 0224F3BC
    .word    0xE3A00000          @ 0224F3C0
    .word    0xEBF8F382          @ 0224F3C4
    .word    0xE51FA1EC          @ 0224F3C8
    .word    0xEBF8ABFB          @ 0224F3CC
    .word    0xE3100040          @ 0224F3D0
    .word    0x1A000009          @ 0224F3D4
    .word    0xEBF8ABF8          @ 0224F3D8
    .word    0xE3100020          @ 0224F3DC
    .word    0x1A000006          @ 0224F3E0
    .word    0xEBF8ABF5          @ 0224F3E4
    .word    0xE3100010          @ 0224F3E8
    .word    0x1A000003          @ 0224F3EC
    .word    0xEBF8ABF2          @ 0224F3F0
    .word    0xE3100080          @ 0224F3F4
    .word    0x03540000          @ 0224F3F8
    .word    0x0A000008          @ 0224F3FC
    .word    0xE5960000          @ 0224F400
    .word    0xE5D02BBA          @ 0224F404
    .word    0xE2800C0B          @ 0224F408
    .word    0xE1D00BF8          @ 0224F40C
    .word    0xE021A592          @ 0224F410
    .word    0xE1A00080          @ 0224F414
    .word    0xE19000F1          @ 0224F418
    .word    0xEBFFBEF7          @ 0224F41C
    .word    0xEBFFB27C          @ 0224F420
    .word    0xE3580000          @ 0224F424
    .word    0xE51F8264          @ 0224F428
    .word    0x0A000019          @ 0224F42C
    .word    0xE5961000          @ 0224F430
    .word    0xE5D10BBC          @ 0224F434
    .word    0xE3500000          @ 0224F438
    .word    0x0A000006          @ 0224F43C
    .word    0xE2810EB2          @ 0224F440
    .word    0xEBF8E7A1          @ 0224F444
    .word    0xE5960000          @ 0224F448
    .word    0xE2800EB2          @ 0224F44C
    .word    0xEBF8E770          @ 0224F450
    .word    0xE5960000          @ 0224F454
    .word    0xE5C07BBC          @ 0224F458
    .word    0xE5961000          @ 0224F45C
    .word    0xE3A03020          @ 0224F460
    .word    0xE2812C0B          @ 0224F464
    .word    0xE1D24BF4          @ 0224F468
    .word    0xE3A00000          @ 0224F46C
    .word    0xE1A01000          @ 0224F470
    .word    0xE2844001          @ 0224F474
    .word    0xE1C24BB4          @ 0224F478
    .word    0xE58D3000          @ 0224F47C
    .word    0xE58D3004          @ 0224F480
    .word    0xE1A02000          @ 0224F484
    .word    0xE1A03000          @ 0224F488
    .word    0xE58D0008          @ 0224F48C
    .word    0xEBF8B817          @ 0224F490
    .word    0xEBFFB2D1          @ 0224F494
    .word    0xE5962000          @ 0224F498
    .word    0xE3A04000          @ 0224F49C
    .word    0xE5D20BBB          @ 0224F4A0
    .word    0xE3500000          @ 0224F4A4
    .word    0xD28DDF53          @ 0224F4A8
    .word    0xD8BD8FF0          @ 0224F4AC
    .word    0xE2820C0B          @ 0224F4B0
    .word    0xE1D00BF8          @ 0224F4B4
    .word    0xE596A000          @ 0224F4B8
    .word    0xE1500004          @ 0224F4BC
    .word    0xE5DA0BBA          @ 0224F4C0
    .word    0xE0218590          @ 0224F4C4
    .word    0xE0811084          @ 0224F4C8
    .word    0x1A00000B          @ 0224F4CC
    .word    0xE1D114F0          @ 0224F4D0
    .word    0xEBFFBDF0          @ 0224F4D4
    .word    0xE5DA2BBA          @ 0224F4D8
    .word    0xE0218592          @ 0224F4DC
    .word    0xE1D113FC          @ 0224F4E0
    .word    0xE1500001          @ 0224F4E4
    .word    0xE28A0EB7          @ 0224F4E8
    .word    0xCA000001          @ 0224F4EC
    .word    0xE1A01009          @ 0224F4F0
    .word    0xEA00000C          @ 0224F4F4
    .word    0xE1A0100B          @ 0224F4F8
    .word    0xEA00000A          @ 0224F4FC
    .word    0xE1D114F0          @ 0224F500
    .word    0xEBFFBDE4          @ 0224F504
    .word    0xE5DA2BBA          @ 0224F508
    .word    0xE0218592          @ 0224F50C
    .word    0xE1D113FC          @ 0224F510
    .word    0xE1500001          @ 0224F514
    .word    0xE28A0EB7          @ 0224F518
    .word    0xCA000001          @ 0224F51C
    .word    0xE1A01007          @ 0224F520
    .word    0xEA000000          @ 0224F524
    .word    0xE3A01002          @ 0224F528
    .word    0xE0800104          @ 0224F52C
    .word    0xEBF9ECFE          @ 0224F530
    .word    0xE5962000          @ 0224F534
    .word    0xE2840001          @ 0224F538
    .word    0xE5D21BBB          @ 0224F53C
    .word    0xE1A00800          @ 0224F540
    .word    0xE1A04840          @ 0224F544
    .word    0xE1510840          @ 0224F548
    .word    0xCAFFFFD7          @ 0224F54C
    .word    0xE28DDF53          @ 0224F550
    .word    0xE8BD8FF0          @ 0224F554
    .word    0xE1D01BF6          @ 0224F558
    .word    0xE3A06001          @ 0224F55C
    .word    0xE2811010          @ 0224F560
    .word    0xE1C01BB6          @ 0224F564
    .word    0xEBFFFAC7          @ 0224F568
    .word    0xE5951000          @ 0224F56C
    .word    0xE2810C0B          @ 0224F570
    .word    0xE1D00BF6          @ 0224F574
    .word    0xE3500C01          @ 0224F578
    .word    0x128DDF53          @ 0224F57C
    .word    0x18BD8FF0          @ 0224F580
    .word    0xE2812EB7          @ 0224F584
    .word    0xE1A00004          @ 0224F588
    .word    0xE3A01010          @ 0224F58C
    .word    0xEBF9ECBC          @ 0224F590
    .word    0xE1A07004          @ 0224F594
    .word    0xE5950000          @ 0224F598
    .word    0xE2800C0B          @ 0224F59C
    .word    0xE0800104          @ 0224F5A0
    .word    0xEBF9ED0A          @ 0224F5A4
    .word    0xE2840001          @ 0224F5A8
    .word    0xE1A00800          @ 0224F5AC
    .word    0xE1A04840          @ 0224F5B0
    .word    0xE3540008          @ 0224F5B4
    .word    0xBAFFFFF6          @ 0224F5B8
    .word    0xE5950000          @ 0224F5BC
    .word    0xE2800C0B          @ 0224F5C0
    .word    0xE1C07BB4          @ 0224F5C4
    .word    0xE5950000          @ 0224F5C8
    .word    0xE2800C01          @ 0224F5CC
    .word    0xE1C06AB8          @ 0224F5D0
    .arm
loc_0224F5D4:
    add      sp, sp, #0x14c           @ 0224F5D4 53df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0224F5D8 f08fbde8

@ ======================================================================
@ sub_0224F5DC  [arm]  addr=0x0224F5DC size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F5DC:
    .arm
    push     {r4, r5, lr}             @ 0224F5DC 30402de9
    sub      sp, sp, #0xc             @ 0224F5E0 0cd04de2
    mov      r5, #0xcb                @ 0224F5E4 cb50a0e3
    mov      r0, r5                   @ 0224F5E8 0500a0e1
    bl       thunk_02088128           @ 0224F5EC cde2f8eb
    mov      r4, #0                   @ 0224F5F0 0040a0e3
    str      r4, [sp]                 @ 0224F5F4 00408de5
    str      r4, [sp, #4]             @ 0224F5F8 04408de5
    mov      r2, r5                   @ 0224F5FC 0520a0e1
    mov      r3, r4                   @ 0224F600 0430a0e1
    mov      r0, #1                   @ 0224F604 0100a0e3
    mov      r1, #2                   @ 0224F608 0210a0e3
    str      r4, [sp, #8]             @ 0224F60C 08408de5
    bl       sub_02087A48             @ 0224F610 0ce1f8eb
    mov      r0, r5                   @ 0224F614 0500a0e1
    bl       sub_020881FC             @ 0224F618 f7e2f8eb
    ldr      r0, [pc, #0x10]          @ 0224F61C 10009fe5
    ldr      r0, [r0]                 @ 0224F620 000090e5
    add      r0, r0, #0x700           @ 0224F624 070c80e2
    strh     r4, [r0, #0x1e]          @ 0224F628 be41c0e1
    add      sp, sp, #0xc             @ 0224F62C 0cd08de2
    pop      {r4, r5, pc}             @ 0224F630 3080bde8
    .word    0x0225F900          @ 0224F634

@ ======================================================================
@ sub_0224F638  [arm]  addr=0x0224F638 size=0x128  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224F638:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0224F638 f8472de9
    sub      sp, sp, #0x3c            @ 0224F63C 3cd04de2
    mov      sl, #0xcc                @ 0224F640 cca0a0e3
    mov      sb, #0                   @ 0224F644 0090a0e3
    mov      r8, #0x20                @ 0224F648 2080a0e3
    mov      r7, #8                   @ 0224F64C 0870a0e3
    mov      r1, #0x10                @ 0224F650 1010a0e3
    mov      r0, sl                   @ 0224F654 0a00a0e1
    strh     sb, [sp, #0x10]          @ 0224F658 b091cde1
    strh     sb, [sp, #0x12]          @ 0224F65C b291cde1
    strh     r8, [sp, #0x14]          @ 0224F660 b481cde1
    strh     r7, [sp, #0x16]          @ 0224F664 b671cde1
    strh     sb, [sp, #0xc]           @ 0224F668 bc90cde1
    strh     r1, [sp, #0xe]           @ 0224F66C be10cde1
    bl       thunk_02088128           @ 0224F670 ace2f8eb
    mov      r6, #1                   @ 0224F674 0160a0e3
    add      r5, sp, #0x10            @ 0224F678 10508de2
    str      r6, [sp]                 @ 0224F67C 00608de5
    add      r4, sp, #0xc             @ 0224F680 0c408de2
    str      r5, [sp, #4]             @ 0224F684 04508de5
    mov      r0, r6                   @ 0224F688 0600a0e1
    mov      r1, r6                   @ 0224F68C 0610a0e1
    mov      r2, sl                   @ 0224F690 0a20a0e1
    mov      r3, sb                   @ 0224F694 0930a0e1
    str      r4, [sp, #8]             @ 0224F698 08408de5
    bl       sub_02087A48             @ 0224F69C e9e0f8eb
    mov      r0, sl                   @ 0224F6A0 0a00a0e1
    bl       sub_020881FC             @ 0224F6A4 d4e2f8eb
    mov      r0, #0x11                @ 0224F6A8 1100a0e3
    strh     r8, [sp, #0x16]          @ 0224F6AC b681cde1
    strh     r0, [sp, #0x14]          @ 0224F6B0 b401cde1
    mov      r0, #0xe                 @ 0224F6B4 0e00a0e3
    mov      r8, #0xca                @ 0224F6B8 ca80a0e3
    strh     r0, [sp, #0xc]           @ 0224F6BC bc00cde1
    mov      r0, r8                   @ 0224F6C0 0800a0e1
    strh     sb, [sp, #0x10]          @ 0224F6C4 b091cde1
    strh     sb, [sp, #0x12]          @ 0224F6C8 b291cde1
    strh     sb, [sp, #0xe]           @ 0224F6CC be90cde1
    bl       thunk_02088128           @ 0224F6D0 94e2f8eb
    mov      r0, #2                   @ 0224F6D4 0200a0e3
    stm      sp, {r0, r5}             @ 0224F6D8 21008de8
    mov      r0, r6                   @ 0224F6DC 0600a0e1
    mov      r1, sb                   @ 0224F6E0 0910a0e1
    mov      r2, r8                   @ 0224F6E4 0820a0e1
    mov      r3, sb                   @ 0224F6E8 0930a0e1
    str      r4, [sp, #8]             @ 0224F6EC 08408de5
    bl       sub_02087A48             @ 0224F6F0 d4e0f8eb
    mov      r0, r8                   @ 0224F6F4 0800a0e1
    bl       sub_020881FC             @ 0224F6F8 bfe2f8eb
    mov      r0, #0x61                @ 0224F6FC 6100a0e3
    str      r0, [sp, #0x18]          @ 0224F700 18008de5
    mov      r0, #0x80                @ 0224F704 8000a0e3
    str      r0, [sp, #0x20]          @ 0224F708 20008de5
    mov      r0, #0x64                @ 0224F70C 6400a0e3
    strb     r0, [sp, #0x30]          @ 0224F710 3000cde5
    str      r7, [sp, #0x1c]          @ 0224F714 1c708de5
    strb     sb, [sp, #0x31]          @ 0224F718 3190cde5
    ldr      r4, [pc, #0x34]          @ 0224F71C 34409fe5
    str      sb, [sp]                 @ 0224F720 00908de5
    add      r0, sp, #0x18            @ 0224F724 18008de2
    str      r0, [sp, #4]             @ 0224F728 04008de5
    ldr      r0, [r4]                 @ 0224F72C 000094e5
    ldr      r1, [pc, #0x24]          @ 0224F730 24109fe5
    add      r0, r0, #0x720           @ 0224F734 720e80e2
    mov      r2, r6                   @ 0224F738 0620a0e1
    mov      r3, #5                   @ 0224F73C 0530a0e3
    bl       sub_020CA7D4             @ 0224F740 23ecf9eb
    ldr      r0, [r4]                 @ 0224F744 000094e5
    add      r0, r0, #0x700           @ 0224F748 070c80e2
    strh     r6, [r0, #0x1e]          @ 0224F74C be61c0e1
    add      sp, sp, #0x3c            @ 0224F750 3cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0224F754 f887bde8
    .word    0x0225F900          @ 0224F758
    .word    0x000006D5          @ 0224F75C

