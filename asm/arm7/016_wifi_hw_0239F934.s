@ FILE 016_wifi_hw_0239F934.s  addr=0x0239F934-0x0239FDF0  category=wifi_hw
@ Mostly: WiFi hardware access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_hw_0239F934  [arm]  addr=0x0239F934 size=0x1BC  category=wifi_hw (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_hw_0239B3FC
@   - Called from 0 known site(s)
@ ======================================================================
wifi_hw_0239F934:
    .arm
    push     {r4, lr}                 @ 0239F934 10402de9
    mov      r4, r1                   @ 0239F938 0140a0e1
    mov      r1, #4                   @ 0239F93C 0410a0e3
    mov      r0, #0x13                @ 0239F940 1300a0e3
    strh     r1, [r4, #2]             @ 0239F944 b210c4e1
    bl       wifi_hw_0239B3FC         @ 0239F948 abeeffeb
    strh     r0, [r4, #6]             @ 0239F94C b600c4e1
    mov      r0, #0x35                @ 0239F950 3500a0e3
    bl       wifi_hw_0239B3FC         @ 0239F954 a8eeffeb
    strh     r0, [r4, #8]             @ 0239F958 b800c4e1
    mov      r0, #0x2e                @ 0239F95C 2e00a0e3
    bl       wifi_hw_0239B3FC         @ 0239F960 a5eeffeb
    strh     r0, [r4, #0xa]           @ 0239F964 ba00c4e1
    mov      r0, #0                   @ 0239F968 0000a0e3
    pop      {r4, lr}                 @ 0239F96C 1040bde8
    bx       lr                       @ 0239F970 1eff2fe1
    .word    0xE59F0020          @ 0239F974
    .word    0xE3A02002          @ 0239F978
    .word    0xE1C120B2          @ 0239F97C
    .word    0xE5902000          @ 0239F980
    .word    0xE3A00000          @ 0239F984
    .word    0xE2822C03          @ 0239F988
    .word    0xE1D222B2          @ 0239F98C
    .word    0xE2422001          @ 0239F990
    .word    0xE1C120B6          @ 0239F994
    .word    0xE12FFF1E          @ 0239F998
    .word    0x0380FFF4          @ 0239F99C
    .word    0xE59F0030          @ 0239F9A0
    .word    0xE3A02002          @ 0239F9A4
    .word    0xE1C120B2          @ 0239F9A8
    .word    0xE5900000          @ 0239F9AC
    .word    0xE2800C03          @ 0239F9B0
    .word    0xE1D024BC          @ 0239F9B4
    .word    0xE3520010          @ 0239F9B8
    .word    0x33A00001          @ 0239F9BC
    .word    0x21D023BA          @ 0239F9C0
    .word    0x23A00000          @ 0239F9C4
    .word    0x21A02E02          @ 0239F9C8
    .word    0x21A02FA2          @ 0239F9CC
    .word    0x21C120B6          @ 0239F9D0
    .word    0xE12FFF1E          @ 0239F9D4
    .word    0x0380FFF4          @ 0239F9D8
    .word    0xE59F3054          @ 0239F9DC
    .word    0xE3A00003          @ 0239F9E0
    .word    0xE1C100B2          @ 0239F9E4
    .word    0xE5930000          @ 0239F9E8
    .word    0xE2800C03          @ 0239F9EC
    .word    0xE1D024BC          @ 0239F9F0
    .word    0xE3520010          @ 0239F9F4
    .word    0x33A00001          @ 0239F9F8
    .word    0x312FFF1E          @ 0239F9FC
    .word    0xE1D023BA          @ 0239FA00
    .word    0xE3A00000          @ 0239FA04
    .word    0xE1A02D82          @ 0239FA08
    .word    0xE1A02FA2          @ 0239FA0C
    .word    0xE1C120B6          @ 0239FA10
    .word    0xE5932000          @ 0239FA14
    .word    0xE2822C03          @ 0239FA18
    .word    0xE1D233BA          @ 0239FA1C
    .word    0xE1A02E03          @ 0239FA20
    .word    0xE1A03D03          @ 0239FA24
    .word    0xE1A02FA2          @ 0239FA28
    .word    0xE0222FA3          @ 0239FA2C
    .word    0xE1C120B8          @ 0239FA30
    .word    0xE12FFF1E          @ 0239FA34
    .word    0x0380FFF4          @ 0239FA38
    .word    0xE59F0030          @ 0239FA3C
    .word    0xE3A02002          @ 0239FA40
    .word    0xE1C120B2          @ 0239FA44
    .word    0xE5900000          @ 0239FA48
    .word    0xE2800C03          @ 0239FA4C
    .word    0xE1D024BC          @ 0239FA50
    .word    0xE3520010          @ 0239FA54
    .word    0x33A00001          @ 0239FA58
    .word    0x21D023BA          @ 0239FA5C
    .word    0x23A00000          @ 0239FA60
    .word    0x21A02C82          @ 0239FA64
    .word    0x21A02FA2          @ 0239FA68
    .word    0x21C120B6          @ 0239FA6C
    .word    0xE12FFF1E          @ 0239FA70
    .word    0x0380FFF4          @ 0239FA74
    .word    0xE59F0030          @ 0239FA78
    .word    0xE3A02002          @ 0239FA7C
    .word    0xE1C120B2          @ 0239FA80
    .word    0xE5900000          @ 0239FA84
    .word    0xE2800C03          @ 0239FA88
    .word    0xE1D024BC          @ 0239FA8C
    .word    0xE3520010          @ 0239FA90
    .word    0x33A00001          @ 0239FA94
    .word    0x21D023BA          @ 0239FA98
    .word    0x23A00000          @ 0239FA9C
    .word    0x21A02C02          @ 0239FAA0
    .word    0x21A02FA2          @ 0239FAA4
    .word    0x21C120B6          @ 0239FAA8
    .word    0xE12FFF1E          @ 0239FAAC
    .word    0x0380FFF4          @ 0239FAB0
    .word    0xE59F0030          @ 0239FAB4
    .word    0xE3A02002          @ 0239FAB8
    .word    0xE1C120B2          @ 0239FABC
    .word    0xE5900000          @ 0239FAC0
    .word    0xE2800C03          @ 0239FAC4
    .word    0xE1D024BC          @ 0239FAC8
    .word    0xE3520010          @ 0239FACC
    .word    0x33A00001          @ 0239FAD0
    .word    0x21D023BA          @ 0239FAD4
    .word    0x23A00000          @ 0239FAD8
    .word    0x21A02B82          @ 0239FADC
    .word    0x21A02FA2          @ 0239FAE0
    .word    0x21C120B6          @ 0239FAE4
    .word    0xE12FFF1E          @ 0239FAE8
    .word    0x0380FFF4          @ 0239FAEC

@ ======================================================================
@ sub_0239FAF0  [arm]  addr=0x0239FAF0 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239AF1C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239FAF0:
    .arm
    push     {r3, lr}                 @ 0239FAF0 08402de9
    ldr      r0, [pc, #0x20]          @ 0239FAF4 20009fe5
    mov      r2, #4                   @ 0239FAF8 0420a0e3
    strh     r2, [r1, #2]             @ 0239FAFC b220c1e1
    ldr      r2, [r0]                 @ 0239FB00 002090e5
    add      r0, r1, #6               @ 0239FB04 060081e2
    add      r1, r2, #0x3a8           @ 0239FB08 ea1f82e2
    bl       sub_0239AF1C             @ 0239FB0C 02edffeb
    mov      r0, #0                   @ 0239FB10 0000a0e3
    pop      {r3, lr}                 @ 0239FB14 0840bde8
    bx       lr                       @ 0239FB18 1eff2fe1
    .word    0x0380FFF4          @ 0239FB1C
    .word    0xE59F2040          @ 0239FB20
    .word    0xE3A00012          @ 0239FB24
    .word    0xE1C100B2          @ 0239FB28
    .word    0xE5920000          @ 0239FB2C
    .word    0xE281C008          @ 0239FB30
    .word    0xE2800C03          @ 0239FB34
    .word    0xE1D006B2          @ 0239FB38
    .word    0xE3A03000          @ 0239FB3C
    .word    0xE1C100B6          @ 0239FB40
    .word    0xE5920000          @ 0239FB44
    .word    0xE2801FD9          @ 0239FB48
    .word    0xE0D100B2          @ 0239FB4C
    .word    0xE2833002          @ 0239FB50
    .word    0xE3530020          @ 0239FB54
    .word    0xE0CC00B2          @ 0239FB58
    .word    0x3AFFFFFA          @ 0239FB5C
    .word    0xE3A00000          @ 0239FB60
    .word    0xE12FFF1E          @ 0239FB64
    .word    0x0380FFF4          @ 0239FB68
    .word    0xE59F001C          @ 0239FB6C
    .word    0xE3A02002          @ 0239FB70
    .word    0xE1C120B2          @ 0239FB74
    .word    0xE5902000          @ 0239FB78
    .word    0xE3A00000          @ 0239FB7C
    .word    0xE2822C03          @ 0239FB80
    .word    0xE1D22BB2          @ 0239FB84
    .word    0xE1C120B6          @ 0239FB88
    .word    0xE12FFF1E          @ 0239FB8C
    .word    0x0380FFF4          @ 0239FB90
    .word    0xE59F001C          @ 0239FB94
    .word    0xE3A02002          @ 0239FB98
    .word    0xE1C120B2          @ 0239FB9C
    .word    0xE5902000          @ 0239FBA0
    .word    0xE3A00000          @ 0239FBA4
    .word    0xE2822C03          @ 0239FBA8
    .word    0xE1D22BB8          @ 0239FBAC
    .word    0xE1C120B6          @ 0239FBB0
    .word    0xE12FFF1E          @ 0239FBB4
    .word    0x0380FFF4          @ 0239FBB8
    .word    0xE59F001C          @ 0239FBBC
    .word    0xE3A02002          @ 0239FBC0
    .word    0xE1C120B2          @ 0239FBC4
    .word    0xE5902000          @ 0239FBC8
    .word    0xE3A00000          @ 0239FBCC
    .word    0xE2822C03          @ 0239FBD0
    .word    0xE1D22BB4          @ 0239FBD4
    .word    0xE1C120B6          @ 0239FBD8
    .word    0xE12FFF1E          @ 0239FBDC
    .word    0x0380FFF4          @ 0239FBE0

@ ======================================================================
@ sub_0239FBE4  [arm]  addr=0x0239FBE4 size=0x74  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239FBE4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0239FBE4 f8402de9
    mov      r4, r1                   @ 0239FBE8 0140a0e1
    ldrh     r0, [r4, #2]             @ 0239FBEC b200d4e1
    ldr      r1, [pc, #0xc0]          @ 0239FBF0 c0109fe5
    cmp      r0, #1                   @ 0239FBF4 010050e3
    ldrhi    r0, [pc, #0xb8]          @ 0239FBF8 b8009f85
    ldrhi    r0, [r0]                 @ 0239FBFC 00009085
    addhi    r0, r0, #0x300           @ 0239FC00 030c8082
    ldrhhi   r0, [r0, #0xe4]          @ 0239FC04 b40ed081
    strhhi   r0, [r4, #6]             @ 0239FC08 b600c481
    ldrh     r0, [r4, #2]             @ 0239FC0C b200d4e1
    ldr      r3, [r1]                 @ 0239FC10 003091e5
    sub      r1, r0, #2               @ 0239FC14 021040e2
    add      r0, r3, #0x300           @ 0239FC18 030c83e2
    ldrh     r2, [r0, #0xe4]          @ 0239FC1C b42ed0e1
    cmp      r2, r1, lsl #1           @ 0239FC20 810052e1
    movgt    r0, #4                   @ 0239FC24 0400a0c3
    bgt      loc_0239FCB0             @ 0239FC28 200000ca
    ldrh     r2, [r4, #6]             @ 0239FC2C b620d4e1
    cmp      r2, #0                   @ 0239FC30 000052e3
    beq      loc_0239FC94             @ 0239FC34 1600000a
    ldrh     r0, [r0, #0xe6]          @ 0239FC38 b60ed0e1
    tst      r0, #1                   @ 0239FC3C 010010e3
    ldr      r0, [r3, #0x3e0]         @ 0239FC40 e00393e5
    beq      loc_0239FC88             @ 0239FC44 0f00000a
    add      r6, r4, #8               @ 0239FC48 086084e2
    add      r5, r0, #1               @ 0239FC4C 015080e2
    mov      r7, #0                   @ 0239FC50 0070a0e3
    b        loc_0239FC78             @ 0239FC54 070000ea

@ ======================================================================
@ sub_0239FC58  [arm]  addr=0x0239FC58 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_ram_read8, wifi_ram_write8, sub_0239FC58
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239FC58:
    .arm
    mov      r0, r5                   @ 0239FC58 0500a0e1
    bl       wifi_ram_read8           @ 0239FC5C baefffeb
    mov      r1, r0                   @ 0239FC60 0010a0e1
    mov      r0, r6                   @ 0239FC64 0600a0e1
    bl       wifi_ram_write8          @ 0239FC68 acefffeb
    add      r6, r6, #1               @ 0239FC6C 016086e2
    add      r5, r5, #1               @ 0239FC70 015085e2
    add      r7, r7, #1               @ 0239FC74 017087e2
loc_0239FC78:
    ldrh     r0, [r4, #6]             @ 0239FC78 b600d4e1
    cmp      r7, r0                   @ 0239FC7C 000057e1
    blo      sub_0239FC58             @ 0239FC80 f4ffff3a
    b        loc_0239FC94             @ 0239FC84 020000ea
loc_0239FC88:
    add      r1, r4, #8               @ 0239FC88 081084e2
    add      r2, r2, #1               @ 0239FC8C 012082e2
    bl       #0x33ae620               @ 0239FC90 623a40eb
loc_0239FC94:
    ldrh     r1, [r4, #6]             @ 0239FC94 b610d4e1
    mov      r0, #0                   @ 0239FC98 0000a0e3
    add      r1, r1, #1               @ 0239FC9C 011081e2
    add      r1, r1, r1, lsr #31      @ 0239FCA0 a11f81e0
    asr      r1, r1, #1               @ 0239FCA4 c110a0e1
    add      r1, r1, #2               @ 0239FCA8 021081e2
    strh     r1, [r4, #2]             @ 0239FCAC b210c4e1
loc_0239FCB0:
    pop      {r3, r4, r5, r6, r7, lr} @ 0239FCB0 f840bde8
    bx       lr                       @ 0239FCB4 1eff2fe1
    .word    0x0380FFF4          @ 0239FCB8

@ ======================================================================
@ sub_0239FCBC  [arm]  addr=0x0239FCBC size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239FCBC:
    .arm
    push     {r4, lr}                 @ 0239FCBC 10402de9
    ldr      r2, [pc, #0x34]          @ 0239FCC0 34209fe5
    mov      r0, #1                   @ 0239FCC4 0100a0e3
    strh     r0, [r1, #2]             @ 0239FCC8 b200c1e1
    ldr      r1, [r2]                 @ 0239FCCC 001092e5
    add      r1, r1, #0x300           @ 0239FCD0 031c81e2
    ldrh     r1, [r1, #0x4c]          @ 0239FCD4 bc14d1e1
    cmp      r1, #0                   @ 0239FCD8 000051e3
    cmpne    r1, #0x10                @ 0239FCDC 10005113
    bne      loc_0239FCF4             @ 0239FCE0 0300001a
    mov      r4, #0                   @ 0239FCE4 0040a0e3
    mov      r0, r4                   @ 0239FCE8 0400a0e1
    bl       #0x33a9004               @ 0239FCEC c42440eb
    mov      r0, r4                   @ 0239FCF0 0400a0e1
loc_0239FCF4:
    pop      {r4, lr}                 @ 0239FCF4 1040bde8
    bx       lr                       @ 0239FCF8 1eff2fe1
    .word    0x0380FFF4          @ 0239FCFC

@ ======================================================================
@ sub_0239FD00  [arm]  addr=0x0239FD00 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023A59F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239FD00:
    .arm
    push     {r4, lr}                 @ 0239FD00 10402de9
    ldr      r2, [pc, #0x50]          @ 0239FD04 50209fe5
    mov      r0, #1                   @ 0239FD08 0100a0e3
    strh     r0, [r1, #2]             @ 0239FD0C b200c1e1
    ldr      r1, [r2]                 @ 0239FD10 001092e5
    add      r1, r1, #0x300           @ 0239FD14 031c81e2
    ldrh     r2, [r1, #0x4c]          @ 0239FD18 bc24d1e1
    cmp      r2, #0x20                @ 0239FD1C 200052e3
    bhi      loc_0239FD54             @ 0239FD20 0b00008a
    ldrh     r1, [r1, #0x56]          @ 0239FD24 b615d1e1
    cmp      r1, #0                   @ 0239FD28 000051e3
    bne      loc_0239FD54             @ 0239FD2C 0800001a
    mov      r4, #0                   @ 0239FD30 0040a0e3
    mov      r0, r4                   @ 0239FD34 0400a0e1
    bl       sub_023A59F4             @ 0239FD38 2d1700eb
    cmp      r0, #0                   @ 0239FD3C 000050e3
    movne    r0, #0xe                 @ 0239FD40 0e00a013
    bne      loc_0239FD54             @ 0239FD44 0200001a
    mov      r0, #0x10                @ 0239FD48 1000a0e3
    bl       #0x33a9004               @ 0239FD4C ac2440eb
    mov      r0, r4                   @ 0239FD50 0400a0e1
loc_0239FD54:
    pop      {r4, lr}                 @ 0239FD54 1040bde8
    bx       lr                       @ 0239FD58 1eff2fe1
    .word    0x0380FFF4          @ 0239FD5C

@ ======================================================================
@ sub_0239FD60  [arm]  addr=0x0239FD60 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239FD60:
    .arm
    push     {r3, lr}                 @ 0239FD60 08402de9
    ldr      r0, [pc, #0x44]          @ 0239FD64 44009fe5
    mov      r2, #1                   @ 0239FD68 0120a0e3
    strh     r2, [r1, #2]             @ 0239FD6C b220c1e1
    ldr      r0, [r0]                 @ 0239FD70 000090e5
    add      r0, r0, #0x300           @ 0239FD74 030c80e2
    ldrh     r1, [r0, #0x4c]          @ 0239FD78 bc14d0e1
    cmp      r1, #0x10                @ 0239FD7C 100051e3
    beq      loc_0239FD94             @ 0239FD80 0300000a
    cmp      r1, #0x20                @ 0239FD84 200051e3
    ldrheq   r0, [r0, #0x56]          @ 0239FD88 b605d001
    cmpeq    r0, #0                   @ 0239FD8C 00005003
    bne      loc_0239FDA4             @ 0239FD90 0300001a
loc_0239FD94:
    mov      r0, #0x20                @ 0239FD94 2000a0e3
    bl       #0x33a9004               @ 0239FD98 992440eb
    mov      r0, #0                   @ 0239FD9C 0000a0e3
    b        loc_0239FDA8             @ 0239FDA0 000000ea
loc_0239FDA4:
    mov      r0, #1                   @ 0239FDA4 0100a0e3
loc_0239FDA8:
    pop      {r3, lr}                 @ 0239FDA8 0840bde8
    bx       lr                       @ 0239FDAC 1eff2fe1
    .word    0x0380FFF4          @ 0239FDB0

@ ======================================================================
@ sub_0239FDB4  [arm]  addr=0x0239FDB4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0239FDDC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0239FDB4:
    .arm
    push     {r3, lr}                 @ 0239FDB4 08402de9
    ldr      r0, [pc, #0x2c]          @ 0239FDB8 2c009fe5
    mov      r2, #1                   @ 0239FDBC 0120a0e3
    strh     r2, [r1, #2]             @ 0239FDC0 b220c1e1
    ldr      r0, [r0]                 @ 0239FDC4 000090e5
    add      r0, r0, #0x300           @ 0239FDC8 030c80e2
    ldrh     r0, [r0, #0x4c]          @ 0239FDCC bc04d0e1
    cmp      r0, #0x20                @ 0239FDD0 200050e3
    blo      sub_0239FDDC             @ 0239FDD4 0000003a
    bl       #0x33a8f68               @ 0239FDD8 622440eb

@ ======================================================================
@ sub_0239FDDC  [arm]  addr=0x0239FDDC size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023997B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0239FDDC:
    .arm
    bl       sub_023997B8             @ 0239FDDC 75e6ffeb
    mov      r0, #0                   @ 0239FDE0 0000a0e3
    pop      {r3, lr}                 @ 0239FDE4 0840bde8
    bx       lr                       @ 0239FDE8 1eff2fe1
    .word    0x0380FFF4          @ 0239FDEC

