@ FILE 005_unknown_02267D6C.s  addr=0x02267D6C-0x0226C914  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02267D6C  [arm]  addr=0x02267D6C size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02268784, sub_0226838C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02267D6C:
    .arm
    push     {r3, r4, r5, lr}         @ 02267D6C 38402de9
    ldr      r1, [pc, #0x40]          @ 02267D70 40109fe5
    movs     r5, r0                   @ 02267D74 0050b0e1
    ldr      r4, [r1, #4]             @ 02267D78 044091e5
    cmpne    r4, #0                   @ 02267D7C 00005413
    popeq    {r3, r4, r5, pc}         @ 02267D80 3880bd08
    ldr      r0, [r4, #0x41c]         @ 02267D84 1c0494e5
    cmp      r0, #1                   @ 02267D88 010050e3
    ldreq    r0, [r1]                 @ 02267D8C 00009105
    mov      r1, r4                   @ 02267D90 0410a0e1
    cmpeq    r0, #0                   @ 02267D94 00005003
    moveq    r0, #0                   @ 02267D98 0000a003
    streq    r0, [r4, #0x41c]         @ 02267D9C 1c048405
    mov      r0, r5                   @ 02267DA0 0500a0e1
    bl       sub_02268784             @ 02267DA4 760200eb
    mov      r0, r5                   @ 02267DA8 0500a0e1
    mov      r1, r4                   @ 02267DAC 0410a0e1
    bl       sub_0226838C             @ 02267DB0 750100eb
    pop      {r3, r4, r5, pc}         @ 02267DB4 3880bde8
    .word    0x022782C0          @ 02267DB8
    .word    0xE59F2040          @ 02267DBC
    .word    0xE3A00000          @ 02267DC0
    .word    0xE5922004          @ 02267DC4
    .word    0xE3520000          @ 02267DC8
    .word    0x012FFF1E          @ 02267DCC
    .word    0xE3510000          @ 02267DD0
    .word    0x0A000002          @ 02267DD4
    .word    0xE3510001          @ 02267DD8
    .word    0x0A000004          @ 02267DDC
    .word    0xE12FFF1E          @ 02267DE0
    .word    0xE5921418          @ 02267DE4
    .word    0xE3110001          @ 02267DE8
    .word    0x13A00001          @ 02267DEC
    .word    0xE12FFF1E          @ 02267DF0
    .word    0xE5921418          @ 02267DF4
    .word    0xE3110A02          @ 02267DF8
    .word    0x13A00001          @ 02267DFC
    .word    0xE12FFF1E          @ 02267E00
    .word    0x022782C0          @ 02267E04

@ ======================================================================
@ sub_02267E08  [arm]  addr=0x02267E08 size=0x220  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02265628
@   - Called from 0 known site(s)
@ ======================================================================
sub_02267E08:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02267E08 f8432de9
    mov      r8, r0                   @ 02267E0C 0080a0e1
    mov      sb, r1                   @ 02267E10 0190a0e1
    mov      r7, r2                   @ 02267E14 0270a0e1
    mov      r5, #0                   @ 02267E18 0050a0e3
    bl       thunk_02265628           @ 02267E1C 01f6ffeb
    ldr      r4, [pc, #0x1f4]         @ 02267E20 f4419fe5
    cmp      sb, #7                   @ 02267E24 070059e3
    ldr      r6, [r4, #4]             @ 02267E28 046094e5
    addls    pc, pc, sb, lsl #2       @ 02267E2C 09f18f90
    b        loc_02268014             @ 02267E30 770000ea
    .word    0xEA000076          @ 02267E34
    .word    0xEA000005          @ 02267E38
    .word    0xEA000063          @ 02267E3C
    .word    0xEA00001D          @ 02267E40
    .word    0xEA000025          @ 02267E44
    .word    0xEA00002D          @ 02267E48
    .word    0xEA000052          @ 02267E4C
    .word    0xEA00006C          @ 02267E50
    .word    0xEBFFF6E2          @ 02267E54
    .word    0xE3500000          @ 02267E58
    .word    0x01A00005          @ 02267E5C
    .word    0x08BD83F8          @ 02267E60
    .word    0xEB000729          @ 02267E64
    .word    0xEBFFFCE7          @ 02267E68
    .word    0xE59F01AC          @ 02267E6C
    .word    0xEBFFF5E4          @ 02267E70
    .word    0xE59F01A8          @ 02267E74
    .word    0xEBFFF7AF          @ 02267E78
    .word    0xE5980004          @ 02267E7C
    .word    0xE5942004          @ 02267E80
    .word    0xE1A00C00          @ 02267E84
    .word    0xE1A01C40          @ 02267E88
    .word    0xE2820B01          @ 02267E8C
    .word    0xE1C011B2          @ 02267E90
    .word    0xE5941004          @ 02267E94
    .word    0xE5980004          @ 02267E98
    .word    0xE5C1003B          @ 02267E9C
    .word    0xE5981000          @ 02267EA0
    .word    0xE3A00001          @ 02267EA4
    .word    0xE3C11018          @ 02267EA8
    .word    0xE5885024          @ 02267EAC
    .word    0xE5881000          @ 02267EB0
    .word    0xE5880020          @ 02267EB4
    .word    0xEA000055          @ 02267EB8
    .word    0xE5980000          @ 02267EBC
    .word    0xE3100001          @ 02267EC0
    .word    0x01A00005          @ 02267EC4
    .word    0x08BD83F8          @ 02267EC8
    .word    0xE5865418          @ 02267ECC
    .word    0xE5981000          @ 02267ED0
    .word    0xE3A00002          @ 02267ED4
    .word    0xE3811008          @ 02267ED8
    .word    0xEAFFFFF3          @ 02267EDC
    .word    0xE5980000          @ 02267EE0
    .word    0xE3100001          @ 02267EE4
    .word    0x01A00005          @ 02267EE8
    .word    0x08BD83F8          @ 02267EEC
    .word    0xE5865418          @ 02267EF0
    .word    0xE5981000          @ 02267EF4
    .word    0xE3A00006          @ 02267EF8
    .word    0xE3811010          @ 02267EFC
    .word    0xEAFFFFEA          @ 02267F00
    .word    0xE5980000          @ 02267F04
    .word    0xE3100008          @ 02267F08
    .word    0x0A000006          @ 02267F0C
    .word    0xE5980020          @ 02267F10
    .word    0xE3500005          @ 02267F14
    .word    0xE1A00005          @ 02267F18
    .word    0x18BD83F8          @ 02267F1C
    .word    0xEB0001D0          @ 02267F20
    .word    0xE3A00004          @ 02267F24
    .word    0xEAFFFFE1          @ 02267F28
    .word    0xE3100010          @ 02267F2C
    .word    0x0A000037          @ 02267F30
    .word    0xE5980020          @ 02267F34
    .word    0xE3500007          @ 02267F38
    .word    0x11A00005          @ 02267F3C
    .word    0x18BD83F8          @ 02267F40
    .word    0xE3A000C4          @ 02267F44
    .word    0xE0206097          @ 02267F48
    .word    0xE2800C01          @ 02267F4C
    .word    0xE1D004F0          @ 02267F50
    .word    0xE3500000          @ 02267F54
    .word    0xD1A00005          @ 02267F58
    .word    0xD8BD83F8          @ 02267F5C
    .word    0xE2860C03          @ 02267F60
    .word    0xE1D009D0          @ 02267F64
    .word    0xE3500000          @ 02267F68
    .word    0xAA000028          @ 02267F6C
    .word    0xE3570000          @ 02267F70
    .word    0xBA000003          @ 02267F74
    .word    0xE1A00008          @ 02267F78
    .word    0xEB000059          @ 02267F7C
    .word    0xE1570000          @ 02267F80
    .word    0xBA000001          @ 02267F84
    .word    0xE3A00000          @ 02267F88
    .word    0xE8BD83F8          @ 02267F8C
    .word    0xE5C67390          @ 02267F90
    .word    0xE3A00008          @ 02267F94
    .word    0xEAFFFFC5          @ 02267F98
    .word    0xE5980000          @ 02267F9C
    .word    0xE3100008          @ 02267FA0
    .word    0x0A00001A          @ 02267FA4
    .word    0xE5980020          @ 02267FA8
    .word    0xE3500005          @ 02267FAC
    .word    0x11A00005          @ 02267FB0
    .word    0x18BD83F8          @ 02267FB4
    .word    0xE3A00001          @ 02267FB8
    .word    0xEB0001A9          @ 02267FBC
    .word    0xE5960418          @ 02267FC0
    .word    0xE3C00020          @ 02267FC4
    .word    0xE5860418          @ 02267FC8
    .word    0xEA000010          @ 02267FCC
    .word    0xE3500000          @ 02267FD0
    .word    0xE5885024          @ 02267FD4
    .word    0x05885020          @ 02267FD8
    .word    0x0A00000C          @ 02267FDC
    .word    0xE3500004          @ 02267FE0
    .word    0x1A000005          @ 02267FE4
    .word    0xE5980000          @ 02267FE8
    .word    0xE3100C01          @ 02267FEC
    .word    0x0A000002          @ 02267FF0
    .word    0xEB0001BB          @ 02267FF4
    .word    0xE3A0000C          @ 02267FF8
    .word    0xEAFFFFAC          @ 02267FFC
    .word    0xE3A0000D          @ 02268000
    .word    0xEAFFFFAA          @ 02268004
    .word    0xE5980000          @ 02268008
    .word    0xE3800C01          @ 0226800C
    .word    0xE5880000          @ 02268010
loc_02268014:
    mov      r0, #1                   @ 02268014 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02268018 f883bde8
    .word    0x022782C0          @ 0226801C
    .word    0x00001354          @ 02268020
    .word    0x022675F4          @ 02268024 | func pointer -> sub_022675F4

@ ======================================================================
@ sub_02268028  [arm]  addr=0x02268028 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268028:
    .arm
    push     {r3, lr}                 @ 02268028 08402de9
    bl       sub_020120C0             @ 0226802C 23a8f6eb
    cmp      r0, #3                   @ 02268030 030050e3
    addls    pc, pc, r0, lsl #2       @ 02268034 00f18f90
    b        loc_0226806C             @ 02268038 0b0000ea
    .word    0xEA000002          @ 0226803C
    .word    0xEA000003          @ 02268040
    .word    0xEA000004          @ 02268044
    .word    0xEA000005          @ 02268048
    .word    0xE3A00000          @ 0226804C
    .word    0xE8BD8008          @ 02268050
    .word    0xE3A00001          @ 02268054
    .word    0xE8BD8008          @ 02268058
    .word    0xE3A00002          @ 0226805C
    .word    0xE8BD8008          @ 02268060
    .word    0xE3A00003          @ 02268064
    .word    0xE8BD8008          @ 02268068
loc_0226806C:
    mvn      r0, #0                   @ 0226806C 0000e0e3
    pop      {r3, pc}                 @ 02268070 0880bde8

@ ======================================================================
@ sub_02268074  [arm]  addr=0x02268074 size=0x74  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268074:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02268074 f0412de9
    ldr      r2, [pc, #0x64]          @ 02268078 64209fe5
    mov      r5, #0x18                @ 0226807C 1850a0e3
    ldr      r7, [r2, #4]             @ 02268080 047092e5
    mov      r6, #0                   @ 02268084 0060a0e3
    mov      r4, r0                   @ 02268088 0040a0e1
    mov      r8, r1                   @ 0226808C 0180a0e1
    mov      r1, r6                   @ 02268090 0610a0e1
    mov      r2, r5                   @ 02268094 0520a0e1
    add      r0, r7, #0x20            @ 02268098 200087e2
    bl       mi_cpu_fill8             @ 0226809C b97ff6eb
    mov      r0, r8                   @ 022680A0 0800a0e1
    mov      r2, r5                   @ 022680A4 0520a0e1
    add      r1, r7, #0x20            @ 022680A8 201087e2
    bl       mi_cpu_copy8             @ 022680AC 1380f6eb
    mov      r5, #0x40                @ 022680B0 4050a0e3
    mov      r1, r6                   @ 022680B4 0610a0e1
    mov      r2, r5                   @ 022680B8 0520a0e1
    add      r0, r7, #0x3c            @ 022680BC 3c0087e2
    bl       mi_cpu_fill8             @ 022680C0 b07ff6eb
    add      r0, r8, #0x18            @ 022680C4 180088e2
    add      r1, r7, #0x3c            @ 022680C8 3c1087e2
    mov      r2, r5                   @ 022680CC 0520a0e1
    bl       mi_cpu_copy8             @ 022680D0 0a80f6eb
    ldr      r0, [r4]                 @ 022680D4 000094e5
    orr      r0, r0, #1               @ 022680D8 010080e3
    str      r0, [r4]                 @ 022680DC 000084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 022680E0 f081bde8
    .word    0x022782C0          @ 022680E4

@ ======================================================================
@ sub_022680E8  [arm]  addr=0x022680E8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02268120, thunk_02265618
@   - Called from 1 known site(s)
@ ======================================================================
sub_022680E8:
    .arm
    push     {r3, r4, r5, lr}         @ 022680E8 38402de9
    mov      r5, r0                   @ 022680EC 0050a0e1
    ldr      r1, [r5]                 @ 022680F0 001095e5
    ldr      r0, [pc, #0x60]          @ 022680F4 60009fe5
    tst      r1, #8                   @ 022680F8 080011e3
    ldr      r4, [r0, #4]             @ 022680FC 044090e5
    mov      r0, #0                   @ 02268100 0000a0e3
    beq      sub_02268120             @ 02268104 0500000a
    ldrsb    r1, [r4, #0x39]          @ 02268108 d913d4e1
    cmp      r1, #0                   @ 0226810C 000051e3
    blt      sub_02268120             @ 02268110 020000ba
    bl       thunk_02265618           @ 02268114 3ff5ffeb
    bl       sub_0201981C             @ 02268118 bfc5f6eb
    sub      r0, r0, #1               @ 0226811C 010040e2

@ ======================================================================
@ sub_02268120  [arm]  addr=0x02268120 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02268120:
    .arm
    ldr      r1, [r5]                 @ 02268120 001095e5
    tst      r1, #0x10                @ 02268124 100011e3
    popeq    {r3, r4, r5, pc}         @ 02268128 3880bd08
    mov      r3, #0                   @ 0226812C 0030a0e3
    mov      r1, #0xc4                @ 02268130 c410a0e3
    b        loc_02268150             @ 02268134 050000ea

@ ======================================================================
@ sub_02268138  [arm]  addr=0x02268138 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02268138
@   - Called from 1 known site(s)
@ ======================================================================
sub_02268138:
    .arm
    mla      r2, r3, r1, r4           @ 02268138 934122e0
    add      r2, r2, #0x100           @ 0226813C 012c82e2
    ldrsh    r2, [r2, #0x40]          @ 02268140 f024d2e1
    add      r3, r3, #1               @ 02268144 013083e2
    cmp      r2, #0                   @ 02268148 000052e3
    addgt    r0, r0, #1               @ 0226814C 010080c2
loc_02268150:
    cmp      r3, #4                   @ 02268150 040053e3
    blt      sub_02268138             @ 02268154 f7ffffba
    pop      {r3, r4, r5, pc}         @ 02268158 3880bde8
    .word    0x022782C0          @ 0226815C

@ ======================================================================
@ sub_02268160  [arm]  addr=0x02268160 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02268180
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268160:
    .arm
    push     {r4, r5, r6, lr}         @ 02268160 70402de9
    movs     r6, r1                   @ 02268164 0160b0e1
    mov      r5, r2                   @ 02268168 0250a0e1
    bmi      loc_02268178             @ 0226816C 0100004a
    cmp      r6, #4                   @ 02268170 040056e3
    blt      sub_02268180             @ 02268174 010000ba
loc_02268178:
    mov      r0, #0                   @ 02268178 0000a0e3
    pop      {r4, r5, r6, pc}         @ 0226817C 7080bde8

@ ======================================================================
@ sub_02268180  [arm]  addr=0x02268180 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022680E8, thunk_02265628, thunk_02265638
@   - Called from 1 known site(s)
@ ======================================================================
sub_02268180:
    .arm
    bl       sub_022680E8             @ 02268180 d8ffffeb
    cmp      r6, r0                   @ 02268184 000056e1
    movge    r0, #0                   @ 02268188 0000a0a3
    popge    {r4, r5, r6, pc}         @ 0226818C 7080bda8
    bl       thunk_02265628           @ 02268190 24f5ffeb
    cmp      r0, #4                   @ 02268194 040050e3
    bne      loc_022681A8             @ 02268198 0200001a
    bl       thunk_02265638           @ 0226819C 25f5ffeb
    cmp      r0, #0                   @ 022681A0 000050e3
    moveq    r6, #0                   @ 022681A4 0060a003
loc_022681A8:
    ldr      r0, [pc, #0x44]          @ 022681A8 44009fe5
    mov      r1, #0xc4                @ 022681AC c410a0e3
    ldr      r2, [r0, #4]             @ 022681B0 042090e5
    mov      r0, r5                   @ 022681B4 0500a0e1
    add      r2, r2, #0x80            @ 022681B8 802082e2
    mla      r4, r6, r1, r2           @ 022681BC 962124e0
    mov      r1, #0                   @ 022681C0 0010a0e3
    mov      r2, #0x58                @ 022681C4 5820a0e3
    bl       mi_cpu_fill8             @ 022681C8 6e7ff6eb
    mov      r1, r5                   @ 022681CC 0510a0e1
    add      r0, r4, #0x50            @ 022681D0 500084e2
    mov      r2, #0x18                @ 022681D4 1820a0e3
    bl       mi_cpu_copy8             @ 022681D8 c87ff6eb
    add      r0, r4, #0x6c            @ 022681DC 6c0084e2
    add      r1, r5, #0x18            @ 022681E0 181085e2
    mov      r2, #0x40                @ 022681E4 4020a0e3
    bl       mi_cpu_copy8             @ 022681E8 c47ff6eb
    mov      r0, #1                   @ 022681EC 0100a0e3
    pop      {r4, r5, r6, pc}         @ 022681F0 7080bde8
    .word    0x022782C0          @ 022681F4

@ ======================================================================
@ sub_022681F8  [arm]  addr=0x022681F8 size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022681F8:
    .arm
    push     {r3, r4, r5, lr}         @ 022681F8 38402de9
    ldr      r4, [pc, #0x5c]          @ 022681FC 5c409fe5
    mov      r5, r1                   @ 02268200 0150a0e1
    ldr      r1, [r4, #4]             @ 02268204 041094e5
    cmp      r1, #0                   @ 02268208 000051e3
    moveq    r0, #0                   @ 0226820C 0000a003
    popeq    {r3, r4, r5, pc}         @ 02268210 3880bd08
    ldr      r0, [r0]                 @ 02268214 000090e5
    tst      r0, #1                   @ 02268218 010010e3
    moveq    r0, #0                   @ 0226821C 0000a003
    popeq    {r3, r4, r5, pc}         @ 02268220 3880bd08
    mov      r0, r5                   @ 02268224 0500a0e1
    mov      r1, #0                   @ 02268228 0010a0e3
    mov      r2, #0x58                @ 0226822C 5820a0e3
    bl       mi_cpu_fill8             @ 02268230 547ff6eb
    ldr      r4, [r4, #4]             @ 02268234 044094e5
    mov      r1, r5                   @ 02268238 0510a0e1
    add      r0, r4, #0x20            @ 0226823C 200084e2
    mov      r2, #0x18                @ 02268240 1820a0e3
    bl       mi_cpu_copy8             @ 02268244 ad7ff6eb
    add      r0, r4, #0x3c            @ 02268248 3c0084e2
    add      r1, r5, #0x18            @ 0226824C 181085e2
    mov      r2, #0x40                @ 02268250 4020a0e3
    bl       mi_cpu_copy8             @ 02268254 a97ff6eb
    mov      r0, #1                   @ 02268258 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0226825C 3880bde8
    .word    0x022782C0          @ 02268260
    .word    0xE59F1024          @ 02268264
    .word    0xE3500000          @ 02268268
    .word    0xE5912004          @ 0226826C
    .word    0xE3A01000          @ 02268270
    .word    0x05920418          @ 02268274
    .word    0x03800902          @ 02268278
    .word    0x05820418          @ 0226827C
    .word    0xE59F0008          @ 02268280
    .word    0xE582141C          @ 02268284
    .word    0xE5801000          @ 02268288
    .word    0xE12FFF1E          @ 0226828C
    .word    0x022782C0          @ 02268290

@ ======================================================================
@ sub_02268294  [arm]  addr=0x02268294 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02265628, sub_022671EC, sub_02269D30, thunk_02265D8C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268294:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02268294 f0412de9
    sub      sp, sp, #8               @ 02268298 08d04de2
    ldr      r4, [pc, #0xb4]          @ 0226829C b4409fe5
    mov      r5, r0                   @ 022682A0 0050a0e1
    ldr      r4, [r4, #4]             @ 022682A4 044094e5
    mov      r6, r1                   @ 022682A8 0160a0e1
    cmp      r4, #0                   @ 022682AC 000054e3
    mov      r8, r2                   @ 022682B0 0280a0e1
    mov      r7, r3                   @ 022682B4 0370a0e1
    addeq    sp, sp, #8               @ 022682B8 08d08d02
    mvneq    r0, #0                   @ 022682BC 0000e003
    popeq    {r4, r5, r6, r7, r8, pc} @ 022682C0 f081bd08
    bl       thunk_02265628           @ 022682C4 d7f4ffeb
    cmp      r0, #4                   @ 022682C8 040050e3
    addne    sp, sp, #8               @ 022682CC 08d08d12
    mvnne    r0, #0                   @ 022682D0 0000e013
    popne    {r4, r5, r6, r7, r8, pc} @ 022682D4 f081bd18
    ldr      r0, [r4, #0x418]         @ 022682D8 180494e5
    tst      r0, #2                   @ 022682DC 020010e3
    addne    sp, sp, #8               @ 022682E0 08d08d12
    mvnne    r0, #0                   @ 022682E4 0000e013
    popne    {r4, r5, r6, r7, r8, pc} @ 022682E8 f081bd18
    orr      r1, r0, #2               @ 022682EC 021080e3
    mov      r0, r5                   @ 022682F0 0500a0e1
    str      r1, [r4, #0x418]         @ 022682F4 181484e5
    bl       sub_022671EC             @ 022682F8 bbfbffeb
    str      r8, [sp]                 @ 022682FC 00808de5
    mov      r5, r0                   @ 02268300 0050a0e1
    str      r7, [sp, #4]             @ 02268304 04708de5
    ldr      r0, [r4, #0x3a0]         @ 02268308 a00394e5
    mov      r1, r5                   @ 0226830C 0510a0e1
    mov      r3, r6                   @ 02268310 0630a0e1
    add      r2, r4, #0x20            @ 02268314 202084e2
    bl       sub_02269D30             @ 02268318 840600eb
    cmp      r0, #0                   @ 0226831C 000050e3
    ldrne    r0, [r4, #0x418]         @ 02268320 18049415
    ldr      r2, [pc, #0x30]          @ 02268324 30209fe5 | ptr 0x02268264
    orrne    r0, r0, #4               @ 02268328 04008013
    strne    r0, [r4, #0x418]         @ 0226832C 18048415
    ldr      r0, [r4, #0x3a0]         @ 02268330 a00394e5
    mov      r1, #0x74                @ 02268334 7410a0e3
    bl       thunk_02265D8C           @ 02268338 93f6ffeb
    mov      r2, #1                   @ 0226833C 0120a0e3
    ldr      r1, [pc, #0x10]          @ 02268340 10109fe5
    str      r2, [r4, #0x41c]         @ 02268344 1c2484e5
    str      r2, [r1]                 @ 02268348 002081e5
    mov      r0, r5                   @ 0226834C 0500a0e1
    add      sp, sp, #8               @ 02268350 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02268354 f081bde8
    .word    0x022782C0          @ 02268358
    .word    0x02268264          @ 0226835C
    .word    0xE59F0020          @ 02268360
    .word    0xE5900004          @ 02268364
    .word    0xE3500000          @ 02268368
    .word    0x03A00001          @ 0226836C
    .word    0x012FFF1E          @ 02268370
    .word    0xE5900418          @ 02268374
    .word    0xE3100002          @ 02268378
    .word    0x13A00001          @ 0226837C
    .word    0x03A00000          @ 02268380
    .word    0xE12FFF1E          @ 02268384
    .word    0x022782C0          @ 02268388

@ ======================================================================
@ sub_0226838C  [arm]  addr=0x0226838C size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_02265638, sub_02268554
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226838C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0226838C f04f2de9
    sub      sp, sp, #0x14            @ 02268390 14d04de2
    movs     sb, r1                   @ 02268394 0190b0e1
    mov      sl, r0                   @ 02268398 00a0a0e1
    addeq    sp, sp, #0x14            @ 0226839C 14d08d02
    moveq    r0, #0                   @ 022683A0 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 022683A4 f08fbd08
    bl       thunk_02265638           @ 022683A8 a2f4ffeb
    cmp      r0, #0                   @ 022683AC 000050e3
    moveq    r0, #1                   @ 022683B0 0100a003
    streq    r0, [sp, #8]             @ 022683B4 08008d05
    bl       thunk_02265638           @ 022683B8 9ef4ffeb
    cmp      r0, #1                   @ 022683BC 010050e3
    moveq    r0, #0                   @ 022683C0 0000a003
    streq    r0, [sp, #8]             @ 022683C4 08008d05
    add      r1, sb, #0x410           @ 022683C8 411e89e2
    ldr      r0, [sp, #8]             @ 022683CC 08009de5
    str      r1, [sp, #0xc]           @ 022683D0 0c108de5
    ldrsb    r0, [r1, r0]             @ 022683D4 d00091e1
    mov      r8, #0                   @ 022683D8 0080a0e3
    cmp      r0, #0                   @ 022683DC 000050e3
    ble      sub_02268554             @ 022683E0 5b0000da
    ldr      r0, [sp, #8]             @ 022683E4 08009de5
    mov      r1, #0x28                @ 022683E8 2810a0e3
    mla      r1, r0, r1, sb           @ 022683EC 909121e0
    add      r0, sb, r0               @ 022683F0 000089e0
    add      r0, r0, #0x400           @ 022683F4 010b80e2
    str      r1, [sp, #4]             @ 022683F8 04108de5
    add      r4, sb, #0x18            @ 022683FC 184089e2
    str      r0, [sp, #0x10]          @ 02268400 10008de5
    mvn      fp, #0                   @ 02268404 00b0e0e3

@ ======================================================================
@ sub_02268408  [arm]  addr=0x02268408 size=0x14C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269EA8, sub_02269F4C, sub_02268408
@   - Called from 1 known site(s)
@ ======================================================================
sub_02268408:
    .arm
    ldr      r0, [sp, #4]             @ 02268408 04009de5
    add      r0, r0, r8, lsl #2       @ 0226840C 080180e0
    ldr      r5, [r0, #0x3c0]         @ 02268410 c05390e5
    ldrsb    r1, [r5, #0x1c]          @ 02268414 dc11d5e1
    cmp      r1, #0                   @ 02268418 000051e3
    bne      loc_0226844C             @ 0226841C 0a00001a
    ldr      r0, [r5, #0x20]          @ 02268420 200095e5
    cmp      r0, #0                   @ 02268424 000050e3
    ldreq    r0, [r4, #0x400]         @ 02268428 00049405
    orreq    r0, r0, #0x40            @ 0226842C 40008003
    streq    r0, [r4, #0x400]         @ 02268430 00048405
    beq      loc_02268540             @ 02268434 4100000a
    cmp      r0, #1                   @ 02268438 010050e3
    ldreq    r0, [r4, #0x400]         @ 0226843C 00049405
    orreq    r0, r0, #0x80            @ 02268440 80008003
    streq    r0, [r4, #0x400]         @ 02268444 00048405
    beq      loc_02268540             @ 02268448 3c00000a
loc_0226844C:
    cmp      r1, #5                   @ 0226844C 050051e3
    bne      loc_02268480             @ 02268450 0a00001a
    ldr      r0, [r5, #0x20]          @ 02268454 200095e5
    cmp      r0, #0                   @ 02268458 000050e3
    ldreq    r0, [r4, #0x400]         @ 0226845C 00049405
    orreq    r0, r0, #0x100           @ 02268460 010c8003
    streq    r0, [r4, #0x400]         @ 02268464 00048405
    beq      loc_02268540             @ 02268468 3400000a
    cmp      r0, #1                   @ 0226846C 010050e3
    ldreq    r0, [r4, #0x400]         @ 02268470 00049405
    orreq    r0, r0, #0x200           @ 02268474 020c8003
    streq    r0, [r4, #0x400]         @ 02268478 00048405
    beq      loc_02268540             @ 0226847C 2f00000a
loc_02268480:
    cmp      r1, #3                   @ 02268480 030051e3
    ldreq    r0, [r5]                 @ 02268484 00009505
    streq    r0, [sl, #0x28]          @ 02268488 28008a05
    beq      loc_02268540             @ 0226848C 2b00000a
    cmp      r1, #4                   @ 02268490 040051e3
    ldreq    r0, [r5]                 @ 02268494 00009505
    streq    r0, [sl, #0x2c]          @ 02268498 2c008a05
    beq      loc_02268540             @ 0226849C 2700000a
    ldr      r0, [r5, #0x20]          @ 022684A0 200095e5
    ldr      r6, [sl, #0xc]           @ 022684A4 0c609ae5
    cmp      r0, fp                   @ 022684A8 0b0050e1
    ldr      r7, [sl, #0x10]          @ 022684AC 10709ae5
    ldr      r0, [sb, #0x418]         @ 022684B0 180499e5
    moveq    r7, #0x60                @ 022684B4 6070a003
    addeq    r6, sb, #0xd0            @ 022684B8 d0608902
    tst      r0, #0x10                @ 022684BC 100010e3
    mov      r0, r5                   @ 022684C0 0500a0e1
    bne      loc_022684E4             @ 022684C4 0600001a
    mov      r1, r6                   @ 022684C8 0610a0e1
    mov      r2, r7                   @ 022684CC 0720a0e1
    bl       sub_02269EA8             @ 022684D0 740600eb
    cmp      r0, #0                   @ 022684D4 000050e3
    ldreq    r0, [r4, #0x400]         @ 022684D8 00049405
    orreq    r0, r0, #0x10            @ 022684DC 10008003
    b        loc_022684F4             @ 022684E0 030000ea
loc_022684E4:
    bl       sub_02269F4C             @ 022684E4 980600eb
    cmp      r0, #1                   @ 022684E8 010050e3
    ldreq    r0, [r4, #0x400]         @ 022684EC 00049405
    biceq    r0, r0, #0x10            @ 022684F0 1000c003
loc_022684F4:
    streq    r0, [r4, #0x400]         @ 022684F4 00048405
    ldr      r0, [sb, #0x418]         @ 022684F8 180499e5
    tst      r0, #0x10                @ 022684FC 100010e3
    bne      loc_02268540             @ 02268500 0e00001a
    ldr      r0, [r5, #0x20]          @ 02268504 200095e5
    cmp      r0, fp                   @ 02268508 0b0050e1
    ldreq    r0, [r4, #0x400]         @ 0226850C 00049405
    orreq    r0, r0, #0x20            @ 02268510 20008003
    streq    r0, [r4, #0x400]         @ 02268514 00048405
    ldr      ip, [sl, #0x14]          @ 02268518 14c09ae5
    cmp      ip, #0                   @ 0226851C 00005ce3
    beq      loc_02268540             @ 02268520 0600000a
    mov      r2, r6                   @ 02268524 0620a0e1
    mov      r3, r7                   @ 02268528 0730a0e1
    ldr      r0, [sl, #0x18]          @ 0226852C 18009ae5
    str      r0, [sp]                 @ 02268530 00008de5
    ldr      r0, [r5]                 @ 02268534 000095e5
    ldr      r1, [r5, #0x20]          @ 02268538 201095e5
    blx      ip                       @ 0226853C 3cff2fe1
loc_02268540:
    ldr      r0, [sp, #0x10]          @ 02268540 10009de5
    add      r8, r8, #1               @ 02268544 018088e2
    ldrsb    r0, [r0, #0x10]          @ 02268548 d001d0e1
    cmp      r8, r0                   @ 0226854C 000058e1
    blt      sub_02268408             @ 02268550 acffffba

@ ======================================================================
@ sub_02268554  [arm]  addr=0x02268554 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02268554:
    .arm
    ldr      r1, [sp, #0xc]           @ 02268554 0c109de5
    ldr      r0, [sp, #8]             @ 02268558 08009de5
    mov      r2, #0                   @ 0226855C 0020a0e3
    strb     r2, [r1, r0]             @ 02268560 0020c1e7
    mov      r0, #1                   @ 02268564 0100a0e3
    add      sp, sp, #0x14            @ 02268568 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226856C f08fbde8

@ ======================================================================
@ sub_02268570  [arm]  addr=0x02268570 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02265628, sub_02269C48, thunk_02265D8C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268570:
    .arm
    push     {r4, r5, r6, lr}         @ 02268570 70402de9
    ldr      r4, [pc, #0x68]          @ 02268574 68409fe5
    mov      r6, r1                   @ 02268578 0160a0e1
    ldr      r5, [r4, #4]             @ 0226857C 045094e5
    cmp      r5, #0                   @ 02268580 000055e3
    moveq    r0, #0                   @ 02268584 0000a003
    popeq    {r4, r5, r6, pc}         @ 02268588 7080bd08
    bl       thunk_02265628           @ 0226858C 25f4ffeb
    cmp      r0, #4                   @ 02268590 040050e3
    movne    r0, #0                   @ 02268594 0000a013
    popne    {r4, r5, r6, pc}         @ 02268598 7080bd18
    ldr      r0, [r5, #0x418]         @ 0226859C 180495e5
    tst      r0, #2                   @ 022685A0 020010e3
    movne    r0, #0                   @ 022685A4 0000a013
    popne    {r4, r5, r6, pc}         @ 022685A8 7080bd18
    ldr      r0, [r5, #0x3a0]         @ 022685AC a00395e5
    mov      r1, r6                   @ 022685B0 0610a0e1
    bl       sub_02269C48             @ 022685B4 a30500eb
    ldr      r0, [r5, #0x418]         @ 022685B8 180495e5
    ldr      r2, [pc, #0x24]          @ 022685BC 24209fe5 | ptr 0x02268264
    orr      r0, r0, #6               @ 022685C0 060080e3
    str      r0, [r5, #0x418]         @ 022685C4 180485e5
    ldr      r0, [r5, #0x3a0]         @ 022685C8 a00395e5
    mov      r1, #0x74                @ 022685CC 7410a0e3
    bl       thunk_02265D8C           @ 022685D0 edf5ffeb
    mov      r0, #1                   @ 022685D4 0100a0e3
    str      r0, [r5, #0x41c]         @ 022685D8 1c0485e5
    str      r0, [r4]                 @ 022685DC 000084e5
    pop      {r4, r5, r6, pc}         @ 022685E0 7080bde8
    .word    0x022782C0          @ 022685E4
    .word    0x02268264          @ 022685E8

@ ======================================================================
@ sub_022685EC  [arm]  addr=0x022685EC size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02265628, sub_02269CA0, thunk_02265D8C
@   - Called from 0 known site(s)
@ ======================================================================
sub_022685EC:
    .arm
    push     {r4, r5, r6, lr}         @ 022685EC 70402de9
    ldr      r4, [pc, #0x68]          @ 022685F0 68409fe5
    mov      r6, r1                   @ 022685F4 0160a0e1
    ldr      r5, [r4, #4]             @ 022685F8 045094e5
    cmp      r5, #0                   @ 022685FC 000055e3
    moveq    r0, #0                   @ 02268600 0000a003
    popeq    {r4, r5, r6, pc}         @ 02268604 7080bd08
    bl       thunk_02265628           @ 02268608 06f4ffeb
    cmp      r0, #4                   @ 0226860C 040050e3
    movne    r0, #0                   @ 02268610 0000a013
    popne    {r4, r5, r6, pc}         @ 02268614 7080bd18
    ldr      r0, [r5, #0x418]         @ 02268618 180495e5
    tst      r0, #2                   @ 0226861C 020010e3
    movne    r0, #0                   @ 02268620 0000a013
    popne    {r4, r5, r6, pc}         @ 02268624 7080bd18
    ldr      r0, [r5, #0x3a0]         @ 02268628 a00395e5
    mov      r1, r6                   @ 0226862C 0610a0e1
    bl       sub_02269CA0             @ 02268630 9a0500eb
    ldr      r0, [r5, #0x418]         @ 02268634 180495e5
    ldr      r2, [pc, #0x24]          @ 02268638 24209fe5 | ptr 0x02268264
    orr      r0, r0, #6               @ 0226863C 060080e3
    str      r0, [r5, #0x418]         @ 02268640 180485e5
    ldr      r0, [r5, #0x3a0]         @ 02268644 a00395e5
    mov      r1, #0x74                @ 02268648 7410a0e3
    bl       thunk_02265D8C           @ 0226864C cef5ffeb
    mov      r0, #1                   @ 02268650 0100a0e3
    str      r0, [r5, #0x41c]         @ 02268654 1c0485e5
    str      r0, [r4]                 @ 02268658 000084e5
    pop      {r4, r5, r6, pc}         @ 0226865C 7080bde8
    .word    0x022782C0          @ 02268660
    .word    0x02268264          @ 02268664

@ ======================================================================
@ sub_02268668  [arm]  addr=0x02268668 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02265628, sub_02269B9C, thunk_02265D8C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268668:
    .arm
    push     {r4, r5, r6, lr}         @ 02268668 70402de9
    ldr      r4, [pc, #0x6c]          @ 0226866C 6c409fe5
    mov      r6, r0                   @ 02268670 0060a0e1
    ldr      r5, [r4, #4]             @ 02268674 045094e5
    cmp      r5, #0                   @ 02268678 000055e3
    moveq    r0, #0                   @ 0226867C 0000a003
    popeq    {r4, r5, r6, pc}         @ 02268680 7080bd08
    bl       thunk_02265628           @ 02268684 e7f3ffeb
    cmp      r0, #4                   @ 02268688 040050e3
    movne    r0, #0                   @ 0226868C 0000a013
    popne    {r4, r5, r6, pc}         @ 02268690 7080bd18
    ldr      r0, [r5, #0x418]         @ 02268694 180495e5
    tst      r0, #2                   @ 02268698 020010e3
    movne    r0, #0                   @ 0226869C 0000a013
    popne    {r4, r5, r6, pc}         @ 022686A0 7080bd18
    ldr      r0, [r5, #0x3a0]         @ 022686A4 a00395e5
    mov      r1, r6                   @ 022686A8 0610a0e1
    bl       sub_02269B9C             @ 022686AC 3a0500eb
    ldr      r0, [r5, #0x418]         @ 022686B0 180495e5
    ldr      r2, [pc, #0x28]          @ 022686B4 28209fe5 | ptr 0x02268264
    orr      r0, r0, #6               @ 022686B8 060080e3
    str      r0, [r5, #0x418]         @ 022686BC 180485e5
    ldr      r0, [r5, #0x3a0]         @ 022686C0 a00395e5
    mov      r1, #0x74                @ 022686C4 7410a0e3
    bl       thunk_02265D8C           @ 022686C8 aff5ffeb
    mov      r0, #1                   @ 022686CC 0100a0e3
    str      r0, [r5, #0x41c]         @ 022686D0 1c0485e5
    str      r0, [r4]                 @ 022686D4 000084e5
    mov      r0, #1                   @ 022686D8 0100a0e3
    pop      {r4, r5, r6, pc}         @ 022686DC 7080bde8
    .word    0x022782C0          @ 022686E0
    .word    0x02268264          @ 022686E4

@ ======================================================================
@ sub_022686E8  [arm]  addr=0x022686E8 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02265628, thunk_02265638, sub_02269BF0, thunk_02265D8C
@   - Called from 0 known site(s)
@ ======================================================================
sub_022686E8:
    .arm
    push     {r3, r4, r5, lr}         @ 022686E8 38402de9
    ldr      r0, [pc, #0x88]          @ 022686EC 88009fe5
    ldr      r4, [r0, #4]             @ 022686F0 044090e5
    cmp      r4, #0                   @ 022686F4 000054e3
    moveq    r0, #0                   @ 022686F8 0000a003
    popeq    {r3, r4, r5, pc}         @ 022686FC 3880bd08
    bl       thunk_02265628           @ 02268700 c8f3ffeb
    cmp      r0, #4                   @ 02268704 040050e3
    movne    r0, #0                   @ 02268708 0000a013
    popne    {r3, r4, r5, pc}         @ 0226870C 3880bd18
    ldr      r0, [r4, #0x418]         @ 02268710 180494e5
    tst      r0, #2                   @ 02268714 020010e3
    movne    r0, #0                   @ 02268718 0000a013
    popne    {r3, r4, r5, pc}         @ 0226871C 3880bd18
    mvn      r5, #0                   @ 02268720 0050e0e3
    bl       thunk_02265638           @ 02268724 c3f3ffeb
    cmp      r0, #0                   @ 02268728 000050e3
    moveq    r5, #0                   @ 0226872C 0050a003
    bl       thunk_02265638           @ 02268730 c0f3ffeb
    cmp      r0, #1                   @ 02268734 010050e3
    moveq    r5, #1                   @ 02268738 0150a003
    ldr      r0, [r4, #0x3a0]         @ 0226873C a00394e5
    mov      r1, r5                   @ 02268740 0510a0e1
    bl       sub_02269BF0             @ 02268744 290500eb
    ldr      r0, [r4, #0x418]         @ 02268748 180494e5
    ldr      r2, [pc, #0x2c]          @ 0226874C 2c209fe5 | ptr 0x02268264
    orr      r0, r0, #6               @ 02268750 060080e3
    str      r0, [r4, #0x418]         @ 02268754 180484e5
    ldr      r0, [r4, #0x3a0]         @ 02268758 a00394e5
    mov      r1, #0x74                @ 0226875C 7410a0e3
    bl       thunk_02265D8C           @ 02268760 89f5ffeb
    mov      r1, #1                   @ 02268764 0110a0e3
    ldr      r0, [pc, #0xc]           @ 02268768 0c009fe5
    str      r1, [r4, #0x41c]         @ 0226876C 1c1484e5
    str      r1, [r0]                 @ 02268770 001080e5
    mov      r0, #1                   @ 02268774 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02268778 3880bde8
    .word    0x022782C0          @ 0226877C
    .word    0x02268264          @ 02268780

@ ======================================================================
@ sub_02268784  [arm]  addr=0x02268784 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269E10, thunk_02265D8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02268784:
    .arm
    push     {r4, lr}                 @ 02268784 10402de9
    movs     r4, r1                   @ 02268788 0140b0e1
    popeq    {r4, pc}                 @ 0226878C 1080bd08
    ldr      r1, [r4, #0x418]         @ 02268790 181494e5
    tst      r1, #2                   @ 02268794 020011e3
    ldrne    r0, [r4, #0x41c]         @ 02268798 1c049415
    cmpne    r0, #1                   @ 0226879C 01005013
    popeq    {r4, pc}                 @ 022687A0 1080bd08
    tst      r1, #4                   @ 022687A4 040011e3
    bicne    r0, r1, #6               @ 022687A8 0600c113
    strne    r0, [r4, #0x418]         @ 022687AC 18048415
    popne    {r4, pc}                 @ 022687B0 1080bd18
    ldr      r0, [r4, #0x3a0]         @ 022687B4 a00394e5
    bl       sub_02269E10             @ 022687B8 940500eb
    cmp      r0, #0                   @ 022687BC 000050e3
    ldrne    r0, [r4, #0x418]         @ 022687C0 18049415
    ldr      r2, [pc, #0x24]          @ 022687C4 24209fe5 | ptr 0x02268264
    orrne    r0, r0, #4               @ 022687C8 04008013
    strne    r0, [r4, #0x418]         @ 022687CC 18048415
    ldr      r0, [r4, #0x3a0]         @ 022687D0 a00394e5
    mov      r1, #0x74                @ 022687D4 7410a0e3
    bl       thunk_02265D8C           @ 022687D8 6bf5ffeb
    mov      r1, #1                   @ 022687DC 0110a0e3
    ldr      r0, [pc, #0xc]           @ 022687E0 0c009fe5
    str      r1, [r4, #0x41c]         @ 022687E4 1c1484e5
    str      r1, [r0]                 @ 022687E8 001080e5
    pop      {r4, pc}                 @ 022687EC 1080bde8
    .word    0x02268264          @ 022687F0
    .word    0x022782C0          @ 022687F4

@ ======================================================================
@ sub_022687F8  [arm]  addr=0x022687F8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02267070
@   - Called from 0 known site(s)
@ ======================================================================
sub_022687F8:
    .arm
    push     {r4, r5, r6, lr}         @ 022687F8 70402de9
    mov      r6, r1                   @ 022687FC 0160a0e1
    mov      r4, r2                   @ 02268800 0240a0e1
    bl       sub_020072F4             @ 02268804 ba7af6eb
    mov      r5, r0                   @ 02268808 0050a0e1
    mov      r0, r6                   @ 0226880C 0600a0e1
    mov      r1, r4                   @ 02268810 0410a0e1
    bl       sub_02267070             @ 02268814 15faffeb
    mov      r4, r0                   @ 02268818 0040a0e1
    mov      r0, r5                   @ 0226881C 0500a0e1
    bl       sub_02007308             @ 02268820 b87af6eb
    mov      r0, r4                   @ 02268824 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02268828 7080bde8

@ ======================================================================
@ sub_0226882C  [arm]  addr=0x0226882C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022670C8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226882C:
    .arm
    push     {r3, r4, r5, lr}         @ 0226882C 38402de9
    movs     r5, r1                   @ 02268830 0150b0e1
    popeq    {r3, r4, r5, pc}         @ 02268834 3880bd08
    bl       sub_020072F4             @ 02268838 ad7af6eb
    mov      r4, r0                   @ 0226883C 0040a0e1
    mov      r0, r5                   @ 02268840 0500a0e1
    bl       sub_022670C8             @ 02268844 1ffaffeb
    mov      r0, r4                   @ 02268848 0400a0e1
    bl       sub_02007308             @ 0226884C ad7af6eb
    pop      {r3, r4, r5, pc}         @ 02268850 3880bde8

@ ======================================================================
@ sub_02268854  [arm]  addr=0x02268854 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268854:
    .arm
    push     {r3, r4, r5, lr}         @ 02268854 38402de9
    sub      sp, sp, #8               @ 02268858 08d04de2
    mov      r5, r0                   @ 0226885C 0050a0e1
    mov      r2, #3                   @ 02268860 0320a0e3
    mov      r4, r1                   @ 02268864 0140a0e1
    str      r2, [r5]                 @ 02268868 002085e5
    mov      r2, #1                   @ 0226886C 0120a0e3
    add      r0, sp, #4               @ 02268870 04008de2
    add      r1, sp, #0               @ 02268874 00108de2
    str      r2, [r4]                 @ 02268878 002084e5
    bl       #0x2060fc4               @ 0226887C d0e1f7eb
    cmp      r0, #0                   @ 02268880 000050e3
    ldrne    r0, [sp, #4]             @ 02268884 04009d15
    strne    r0, [r5]                 @ 02268888 00008515
    ldrne    r0, [sp]                 @ 0226888C 00009d15
    strne    r0, [r4]                 @ 02268890 00008415
    add      sp, sp, #8               @ 02268894 08d08de2
    pop      {r3, r4, r5, pc}         @ 02268898 3880bde8
    .word    0xE12FFF1E          @ 0226889C
    .word    0xE5920068          @ 022688A0
    .word    0xE3C00B01          @ 022688A4
    .word    0xE5820068          @ 022688A8
    .word    0xE12FFF1E          @ 022688AC

@ ======================================================================
@ sub_022688B0  [arm]  addr=0x022688B0 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022688B0:
    .arm
    push     {r4, lr}                 @ 022688B0 10402de9
    cmp      r1, #0                   @ 022688B4 000051e3
    popeq    {r4, pc}                 @ 022688B8 1080bd08
    add      ip, r3, #0x400           @ 022688BC 01cb83e2
    ldrsb    r4, [ip, #0xc0]          @ 022688C0 d04cdce1
    ldrsb    ip, [r3, #0x81]          @ 022688C4 d1c8d3e1
    add      lr, r4, #1               @ 022688C8 01e084e2
    strb     lr, [r3, #0x4c0]         @ 022688CC c0e4c3e5
    cmp      r0, ip                   @ 022688D0 0c0050e1
    popne    {r4, pc}                 @ 022688D4 1080bd18
    add      ip, r3, #0x120           @ 022688D8 12ce83e2
    mov      r3, #0x74                @ 022688DC 7430a0e3
    mov      r0, r1                   @ 022688E0 0100a0e1
    mla      r1, r4, r3, ip           @ 022688E4 94c321e0
    bl       mi_cpu_copy8             @ 022688E8 047ef6eb
    pop      {r4, pc}                 @ 022688EC 1080bde8

@ ======================================================================
@ sub_022688F0  [arm]  addr=0x022688F0 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022688F0:
    .arm
    push     {r4, lr}                 @ 022688F0 10402de9
    mov      r4, r2                   @ 022688F4 0240a0e1
    cmp      r0, #0                   @ 022688F8 000050e3
    popne    {r4, pc}                 @ 022688FC 1080bd18
    ldr      r0, [pc, #0x34]          @ 02268900 34009fe5
    bl       sub_0206FF54             @ 02268904 921df8eb
    ldr      r0, [pc, #0x30]          @ 02268908 30009fe5 | ptr 0x0226889C
    mov      r1, #0                   @ 0226890C 0010a0e3
    bl       #0x2064458               @ 02268910 d0eef7eb
    ldr      r0, [pc, #0x28]          @ 02268914 28009fe5 | ptr 0x022688A0
    mov      r1, r4                   @ 02268918 0410a0e1
    bl       #0x206fe44               @ 0226891C 481df8eb
    ldr      r0, [pc, #0x20]          @ 02268920 20009fe5 | func pointer
    mov      r1, r4                   @ 02268924 0410a0e1
    bl       #0x206fe6c               @ 02268928 4f1df8eb
    ldr      r0, [r4, #0x68]          @ 0226892C 680094e5
    orr      r0, r0, #2               @ 02268930 020080e3
    str      r0, [r4, #0x68]          @ 02268934 680084e5
    pop      {r4, pc}                 @ 02268938 1080bde8
    .word    0x00007530          @ 0226893C
    .word    0x0226889C          @ 02268940
    .word    0x022688A0          @ 02268944
    .word    0x022688B0          @ 02268948 | func pointer -> sub_022688B0

@ ======================================================================
@ sub_0226894C  [arm]  addr=0x0226894C size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226894C:
    .arm
    push     {r4, lr}                 @ 0226894C 10402de9
    cmp      r0, #0                   @ 02268950 000050e3
    ldr      r4, [sp, #0xc]           @ 02268954 0c409de5
    beq      loc_02268970             @ 02268958 0400000a
    cmp      r0, #0xa                 @ 0226895C 0a0050e3
    moveq    r0, #3                   @ 02268960 0300a003
    movne    r0, #4                   @ 02268964 0400a013
    str      r0, [r4, #0x6c]          @ 02268968 6c0084e5
    pop      {r4, pc}                 @ 0226896C 1080bde8
loc_02268970:
    cmp      r1, #0                   @ 02268970 000051e3
    movne    r0, #2                   @ 02268974 0200a013
    strne    r0, [r4, #0x6c]          @ 02268978 6c008415
    popne    {r4, pc}                 @ 0226897C 1080bd18
    bl       sub_02064638             @ 02268980 2ceff7eb
    strb     r0, [r4, #0x80]          @ 02268984 8000c4e5
    mvn      r0, #0                   @ 02268988 0000e0e3
    strb     r0, [r4, #0x81]          @ 0226898C 8100c4e5
    bl       sub_02064708             @ 02268990 5ceff7eb
    ldrsb    r1, [r4, #0x80]          @ 02268994 d018d4e1
    mov      r2, #1                   @ 02268998 0120a0e3
    mov      r3, #0                   @ 0226899C 0030a0e3
    mvn      r1, r2, lsl r1           @ 022689A0 1211e0e1
    and      r2, r0, r1               @ 022689A4 012000e0
    mov      r1, #1                   @ 022689A8 0110a0e3

@ ======================================================================
@ sub_022689AC  [arm]  addr=0x022689AC size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022689AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_022689AC:
    .arm
    tst      r2, r1, lsl r3           @ 022689AC 110312e1
    strbne   r3, [r4, #0x81]          @ 022689B0 8130c415
    bne      loc_022689CC             @ 022689B4 0400001a
    add      r0, r3, #1               @ 022689B8 010083e2
    lsl      r0, r0, #0x18            @ 022689BC 000ca0e1
    asr      r3, r0, #0x18            @ 022689C0 403ca0e1
    cmp      r3, #0x10                @ 022689C4 100053e3
    blt      sub_022689AC             @ 022689C8 f7ffffba
loc_022689CC:
    ldrsb    r0, [r4, #0x81]          @ 022689CC d108d4e1
    cmn      r0, #1                   @ 022689D0 010070e3
    popeq    {r4, pc}                 @ 022689D4 1080bd08
    add      r1, r4, #0xc1            @ 022689D8 c11084e2
    and      r0, r0, #0xff            @ 022689DC ff0000e2
    add      r1, r1, #0x400           @ 022689E0 011b81e2
    mov      r2, #0x80                @ 022689E4 8020a0e3
    bl       sub_0206FDF8             @ 022689E8 021df8eb
    mov      r0, #1                   @ 022689EC 0100a0e3
    str      r0, [r4, #0x6c]          @ 022689F0 6c0084e5
    pop      {r4, pc}                 @ 022689F4 1080bde8

@ ======================================================================
@ net_set_gamespy_game_keys  [arm]  addr=0x022689F8 size=0xC0  category=unknown
@   - References strings: "game_mode" | "game_grade"
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
net_set_gamespy_game_keys:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 022689F8 f8402de9
    mov      r6, r1                   @ 022689FC 0160a0e1
    mvn      r5, #0                   @ 02268A00 0050e0e3
    ldr      r1, [pc, #0x70]          @ 02268A04 70109fe5 | string "game_mode"
    mov      r2, r5                   @ 02268A08 0520a0e1
    mov      r7, r0                   @ 02268A0C 0070a0e1
    bl       sub_02065958             @ 02268A10 d0f3f7eb
    mov      r4, r0                   @ 02268A14 0040a0e1
    ldr      r1, [pc, #0x60]          @ 02268A18 60109fe5 | string "game_grade"
    mov      r0, r7                   @ 02268A1C 0700a0e1
    mov      r2, r5                   @ 02268A20 0520a0e1
    bl       sub_02065958             @ 02268A24 cbf3f7eb
    cmp      r6, #0                   @ 02268A28 000056e3
    moveq    r0, #0                   @ 02268A2C 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02268A30 f880bd08
    cmp      r4, r5                   @ 02268A34 050054e1
    cmpne    r0, r5                   @ 02268A38 05005011
    moveq    r0, #0                   @ 02268A3C 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02268A40 f880bd08
    ldr      r1, [r6, #4]             @ 02268A44 041096e5
    cmp      r1, r4                   @ 02268A48 040051e1
    movne    r0, #0                   @ 02268A4C 0000a013
    popne    {r3, r4, r5, r6, r7, pc} @ 02268A50 f880bd18
    ldr      r1, [r6, #8]             @ 02268A54 081096e5
    subs     r1, r1, r0               @ 02268A58 001051e0
    mulmi    r0, r1, r5               @ 02268A5C 91050040
    movmi    r1, r0                   @ 02268A60 0010a041
    ldr      r0, [pc, #0x18]          @ 02268A64 18009fe5
    cmp      r1, r0                   @ 02268A68 000051e1
    movgt    r1, r0                   @ 02268A6C 0010a0c1
    ldr      r0, [pc, #0xc]           @ 02268A70 0c009fe5
    sub      r0, r0, r1               @ 02268A74 010040e0
    pop      {r3, r4, r5, r6, r7, pc} @ 02268A78 f880bde8
    .word    0x02275820          @ 02268A7C | ptr to string "game_mode"
    .word    0x0227582C          @ 02268A80 | ptr to string "game_grade"
    .word    0x007FFFFF          @ 02268A84
    .word    0xE3500000          @ 02268A88
    .word    0x112FFF1E          @ 02268A8C
    .word    0xE5920068          @ 02268A90
    .word    0xE3100002          @ 02268A94
    .word    0x012FFF1E          @ 02268A98
    .word    0xE3510000          @ 02268A9C
    .word    0x13800902          @ 02268AA0
    .word    0x15820068          @ 02268AA4
    .word    0xE5920068          @ 02268AA8
    .word    0xE3800004          @ 02268AAC
    .word    0xE5820068          @ 02268AB0
    .word    0xE12FFF1E          @ 02268AB4

@ ======================================================================
@ sub_02268AB8  [arm]  addr=0x02268AB8 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02266708, sub_022669A4, sub_0226671C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268AB8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02268AB8 f0412de9
    mov      r4, r0                   @ 02268ABC 0040a0e1
    mov      r7, r3                   @ 02268AC0 0370a0e1
    mov      r5, r1                   @ 02268AC4 0150a0e1
    mov      r0, r7                   @ 02268AC8 0700a0e1
    mov      r1, r4                   @ 02268ACC 0410a0e1
    mov      r8, r2                   @ 02268AD0 0280a0e1
    bl       sub_02266708             @ 02268AD4 0bf7ffeb
    mov      r6, r0                   @ 02268AD8 0060a0e1
    cmp      r5, #0                   @ 02268ADC 000055e3
    beq      loc_02268AF0             @ 02268AE0 0200000a
    ldrsb    r0, [r8]                 @ 02268AE4 d000d8e1
    cmp      r0, #0                   @ 02268AE8 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 02268AEC f081bd08
loc_02268AF0:
    cmp      r5, #4                   @ 02268AF0 040055e3
    addls    pc, pc, r5, lsl #2       @ 02268AF4 05f18f90
    b        loc_02268B28             @ 02268AF8 0a0000ea
    .word    0xEA000003          @ 02268AFC
    .word    0xEA000003          @ 02268B00
    .word    0xEA000004          @ 02268B04
    .word    0xEA000004          @ 02268B08
    .word    0xEA000004          @ 02268B0C
    .word    0xEA000004          @ 02268B10
    .word    0xE3A05001          @ 02268B14
    .word    0xEA000003          @ 02268B18
    .word    0xEAFFFFFC          @ 02268B1C
    .word    0xEAFFFFFB          @ 02268B20
    .word    0xEAFFFFFA          @ 02268B24
loc_02268B28:
    mov      r5, #0                   @ 02268B28 0050a0e3
    mov      r0, r7                   @ 02268B2C 0700a0e1
    mov      r1, r4                   @ 02268B30 0410a0e1
    bl       sub_022669A4             @ 02268B34 9af7ffeb
    bl       sub_0205AAA8             @ 02268B38 dac7f7eb
    cmp      r0, #0                   @ 02268B3C 000050e3
    moveq    r5, #0                   @ 02268B40 0050a003
    cmp      r5, #0                   @ 02268B44 000055e3
    cmpne    r6, #0                   @ 02268B48 00005613
    popeq    {r4, r5, r6, r7, r8, pc} @ 02268B4C f081bd08
    mov      r0, r6                   @ 02268B50 0600a0e1
    mov      r1, r8                   @ 02268B54 0810a0e1
    mov      r2, #0x1a                @ 02268B58 1a20a0e3
    bl       strlen_0201AF04          @ 02268B5C e8c8f6eb
    cmp      r0, #0                   @ 02268B60 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 02268B64 f081bd08
    mov      r0, r7                   @ 02268B68 0700a0e1
    mov      r1, r4                   @ 02268B6C 0410a0e1
    mov      r2, r8                   @ 02268B70 0820a0e1
    bl       sub_0226671C             @ 02268B74 e8f6ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02268B78 f081bde8
    .word    0xE59FC004          @ 02268B7C
    .word    0xE1A00002          @ 02268B80
    .word    0xE12FFF1C          @ 02268B84
    .word    0x02266280          @ 02268B88
    .word    0xE59FC004          @ 02268B8C
    .word    0xE1A00001          @ 02268B90
    .word    0xE12FFF1C          @ 02268B94
    .word    0x02266280          @ 02268B98

@ ======================================================================
@ sub_02268B9C  [arm]  addr=0x02268B9C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02267070
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268B9C:
    .arm
    push     {r3, lr}                 @ 02268B9C 08402de9
    mov      r0, #0x690               @ 02268BA0 690ea0e3
    mov      r1, #0x20                @ 02268BA4 2010a0e3
    bl       sub_02267070             @ 02268BA8 30f9ffeb
    ldr      r1, [pc, #4]             @ 02268BAC 04109fe5
    str      r0, [r1]                 @ 02268BB0 000081e5
    pop      {r3, pc}                 @ 02268BB4 0880bde8
    .word    0x022782C8          @ 02268BB8

@ ======================================================================
@ sub_02268BBC  [arm]  addr=0x02268BBC size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022670C8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268BBC:
    .arm
    push     {r4, lr}                 @ 02268BBC 10402de9
    ldr      r4, [pc, #0x10]          @ 02268BC0 10409fe5
    ldr      r0, [r4]                 @ 02268BC4 000094e5
    bl       sub_022670C8             @ 02268BC8 3ef9ffeb
    mov      r0, #0                   @ 02268BCC 0000a0e3
    str      r0, [r4]                 @ 02268BD0 000084e5
    pop      {r4, pc}                 @ 02268BD4 1080bde8
    .word    0x022782C8          @ 02268BD8
    .word    0xE59F0010          @ 02268BDC
    .word    0xE59F1010          @ 02268BE0
    .word    0xE59F2010          @ 02268BE4
    .word    0xE59F3010          @ 02268BE8
    .word    0xE59FC010          @ 02268BEC
    .word    0xE12FFF1C          @ 02268BF0
    .word    0x02275838          @ 02268BF4 | ptr to string "digimonsleds"
    .word    0x424C454A          @ 02268BF8
    .word    0x022687F8          @ 02268BFC | func pointer -> sub_022687F8
    .word    0x0226882C          @ 02268C00 | func pointer -> sub_0226882C
    .word    0x020610F4          @ 02268C04

@ ======================================================================
@ thunk_02268C08  [arm]  addr=0x02268C08 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02268C08:
    .arm
    ldr      r0, [pc]                 @ 02268C08 00009fe5 | ptr 0x022757EC
    bx       lr                       @ 02268C0C 1eff2fe1
    .word    0x022757EC          @ 02268C10

@ ======================================================================
@ sub_02268C14  [arm]  addr=0x02268C14 size=0x560  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02268C14:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02268C14 f0472de9
    sub      sp, sp, #0x10            @ 02268C18 10d04de2
    ldr      r1, [pc, #0x52c]         @ 02268C1C 2c159fe5
    mov      r8, r0                   @ 02268C20 0080a0e1
    ldr      r7, [r1]                 @ 02268C24 007091e5
    mov      r4, #0xe                 @ 02268C28 0e40a0e3
    cmp      r7, #0                   @ 02268C2C 000057e3
    mov      r5, #0                   @ 02268C30 0050a0e3
    addeq    sp, sp, #0x10            @ 02268C34 10d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02268C38 f087bd08
    ldr      r0, [r8, #0x20]          @ 02268C3C 200098e5
    cmp      r0, #0xe                 @ 02268C40 0e0050e3
    addls    pc, pc, r0, lsl #2       @ 02268C44 00f18f90
    b        loc_02269124             @ 02268C48 350100ea
    .word    0xEA000134          @ 02268C4C
    .word    0xEA000133          @ 02268C50
    .word    0xEA00000B          @ 02268C54
    .word    0xEA000038          @ 02268C58
    .word    0xEA000049          @ 02268C5C
    .word    0xEA000058          @ 02268C60
    .word    0xEA00006C          @ 02268C64
    .word    0xEA00009C          @ 02268C68
    .word    0xEA0000AB          @ 02268C6C
    .word    0xEA0000C9          @ 02268C70
    .word    0xEA0000F3          @ 02268C74
    .word    0xEA000100          @ 02268C78
    .word    0xEA000109          @ 02268C7C
    .word    0xEA000113          @ 02268C80
    .word    0xEA00011A          @ 02268C84
    .word    0xEBF7BD98          @ 02268C88
    .word    0xEBF7BD82          @ 02268C8C
    .word    0xE3500000          @ 02268C90
    .word    0x0A000122          @ 02268C94
    .word    0xE1A00005          @ 02268C98
    .word    0xEBF7E0C0          @ 02268C9C
    .word    0xE3500000          @ 02268CA0
    .word    0x1A00011E          @ 02268CA4
    .word    0xE5970068          @ 02268CA8
    .word    0xE3800001          @ 02268CAC
    .word    0xE5870068          @ 02268CB0
    .word    0xE5980030          @ 02268CB4
    .word    0xEBFFF737          @ 02268CB8
    .word    0xEBF7CA1E          @ 02268CBC
    .word    0xE5980010          @ 02268CC0
    .word    0xE3A01074          @ 02268CC4
    .word    0xE280003F          @ 02268CC8
    .word    0xE3C0203F          @ 02268CCC
    .word    0xE1A002C2          @ 02268CD0
    .word    0xE0820D20          @ 02268CD4
    .word    0xE1A00340          @ 02268CD8
    .word    0xE0060190          @ 02268CDC
    .word    0xE5980030          @ 02268CE0
    .word    0xEBFFF72C          @ 02268CE4
    .word    0xE1A0A000          @ 02268CE8
    .word    0xE5980030          @ 02268CEC
    .word    0xE1A01005          @ 02268CF0
    .word    0xEBFFF72A          @ 02268CF4
    .word    0xE1A09000          @ 02268CF8
    .word    0xE5980030          @ 02268CFC
    .word    0xEBFFF639          @ 02268D00
    .word    0xE88D0240          @ 02268D04
    .word    0xE58D0008          @ 02268D08
    .word    0xE59F1440          @ 02268D0C
    .word    0xE59F2440          @ 02268D10
    .word    0xE1A03006          @ 02268D14
    .word    0xE1A0000A          @ 02268D18
    .word    0xEBF7EB48          @ 02268D1C
    .word    0xE2870E5E          @ 02268D20
    .word    0xE59F2430          @ 02268D24
    .word    0xE1A01005          @ 02268D28
    .word    0xE2800006          @ 02268D2C
    .word    0xE1A03007          @ 02268D30
    .word    0xEBF7ECB2          @ 02268D34
    .word    0xE3A00003          @ 02268D38
    .word    0xEA000053          @ 02268D3C
    .word    0xEBF7EC19          @ 02268D40
    .word    0xE5970068          @ 02268D44
    .word    0xE3100002          @ 02268D48
    .word    0x0A0000F4          @ 02268D4C
    .word    0xE5985030          @ 02268D50
    .word    0xE59F0404          @ 02268D54
    .word    0xE58D5000          @ 02268D58
    .word    0xE58D0004          @ 02268D5C
    .word    0xE59F13FC          @ 02268D60
    .word    0xE59F33FC          @ 02268D64
    .word    0xE1A02007          @ 02268D68
    .word    0xE3A00000          @ 02268D6C
    .word    0xE58D5008          @ 02268D70
    .word    0xEBF7ECE2          @ 02268D74
    .word    0xE2880034          @ 02268D78
    .word    0xEBF7E2B0          @ 02268D7C
    .word    0xE3A00004          @ 02268D80
    .word    0xEA000041          @ 02268D84
    .word    0xEBF7EC07          @ 02268D88
    .word    0xE5970068          @ 02268D8C
    .word    0xE3100004          @ 02268D90
    .word    0x0A0000E2          @ 02268D94
    .word    0xE3100902          @ 02268D98
    .word    0x0A000004          @ 02268D9C
    .word    0xE5980030          @ 02268DA0
    .word    0xEBFFF535          @ 02268DA4
    .word    0xE5970068          @ 02268DA8
    .word    0xE3C00902          @ 02268DAC
    .word    0xE5870068          @ 02268DB0
    .word    0xE5981030          @ 02268DB4
    .word    0xE59F03AC          @ 02268DB8
    .word    0xEBF7E2D7          @ 02268DBC
    .word    0xE3A00005          @ 02268DC0
    .word    0xEA000031          @ 02268DC4
    .word    0xEBF7EBF7          @ 02268DC8
    .word    0xE3E03000          @ 02268DCC
    .word    0xE587306C          @ 02268DD0
    .word    0xE3A06080          @ 02268DD4
    .word    0xE5C73080          @ 02268DD8
    .word    0xE1A01005          @ 02268DDC
    .word    0xE1A02006          @ 02268DE0
    .word    0xE28700A0          @ 02268DE4
    .word    0xE5C73081          @ 02268DE8
    .word    0xEBF67C65          @ 02268DEC
    .word    0xE1A01005          @ 02268DF0
    .word    0xE2870E12          @ 02268DF4
    .word    0xE3A02B01          @ 02268DF8
    .word    0xEBF67C61          @ 02268DFC
    .word    0xE28700C1          @ 02268E00
    .word    0xE1A02006          @ 02268E04
    .word    0xE2800B01          @ 02268E08
    .word    0xE1A01005          @ 02268E0C
    .word    0xE5C754C0          @ 02268E10
    .word    0xEBF67C5B          @ 02268E14
    .word    0xEA0000C1          @ 02268E18
    .word    0xEBF7EBE2          @ 02268E1C
    .word    0xE597006C          @ 02268E20
    .word    0xE3500000          @ 02268E24
    .word    0x0A0000BD          @ 02268E28
    .word    0xE3500001          @ 02268E2C
    .word    0x1A000018          @ 02268E30
    .word    0xE5D70081          @ 02268E34
    .word    0xEBF7EE43          @ 02268E38
    .word    0xE3500000          @ 02268E3C
    .word    0x0A0000B7          @ 02268E40
    .word    0xE5D70081          @ 02268E44
    .word    0xEBF81B70          @ 02268E48
    .word    0xE3500000          @ 02268E4C
    .word    0x0A0000B3          @ 02268E50
    .word    0xE5970068          @ 02268E54
    .word    0xE3800008          @ 02268E58
    .word    0xE5870068          @ 02268E5C
    .word    0xE5980000          @ 02268E60
    .word    0xE3C02018          @ 02268E64
    .word    0xE5882000          @ 02268E68
    .word    0xE1D718D0          @ 02268E6C
    .word    0xE1D708D1          @ 02268E70
    .word    0xE1510000          @ 02268E74
    .word    0xB3820008          @ 02268E78
    .word    0xA3820010          @ 02268E7C
    .word    0xE5880000          @ 02268E80
    .word    0xE3A00064          @ 02268E84
    .word    0xE5870070          @ 02268E88
    .word    0xE3A00007          @ 02268E8C
    .word    0xE5880020          @ 02268E90
    .word    0xEA0000A2          @ 02268E94
    .word    0xE3500002          @ 02268E98
    .word    0x03A00005          @ 02268E9C
    .word    0x05880020          @ 02268EA0
    .word    0x0A00009E          @ 02268EA4
    .word    0xE3500003          @ 02268EA8
    .word    0x1A000005          @ 02268EAC
    .word    0xE3A01004          @ 02268EB0
    .word    0xE3A00001          @ 02268EB4
    .word    0xE5881024          @ 02268EB8
    .word    0xE5880044          @ 02268EBC
    .word    0xE5884020          @ 02268EC0
    .word    0xEA000096          @ 02268EC4
    .word    0xE3500004          @ 02268EC8
    .word    0x1A000094          @ 02268ECC
    .word    0xE2880024          @ 02268ED0
    .word    0xE2881044          @ 02268ED4
    .word    0xEBF7E039          @ 02268ED8
    .word    0xEAFFFFF7          @ 02268EDC
    .word    0xEBF7EBB1          @ 02268EE0
    .word    0xE5970070          @ 02268EE4
    .word    0xE2400001          @ 02268EE8
    .word    0xE5870070          @ 02268EEC
    .word    0xE3500000          @ 02268EF0
    .word    0xCA00008A          @ 02268EF4
    .word    0xE3E05000          @ 02268EF8
    .word    0xE1A00008          @ 02268EFC
    .word    0xE1A01005          @ 02268F00
    .word    0xE2872E5E          @ 02268F04
    .word    0xE3A03058          @ 02268F08
    .word    0xEB0001D5          @ 02268F0C
    .word    0xE1500005          @ 02268F10
    .word    0x13A00008          @ 02268F14
    .word    0x15880020          @ 02268F18
    .word    0xEA000080          @ 02268F1C
    .word    0xEBF7EBA1          @ 02268F20
    .word    0xE5D70081          @ 02268F24
    .word    0xEBF7EE07          @ 02268F28
    .word    0xE3500000          @ 02268F2C
    .word    0x0A000003          @ 02268F30
    .word    0xE5D70081          @ 02268F34
    .word    0xEBF81B34          @ 02268F38
    .word    0xE3500000          @ 02268F3C
    .word    0x1A000003          @ 02268F40
    .word    0xE2880024          @ 02268F44
    .word    0xE2881044          @ 02268F48
    .word    0xEBFFFE40          @ 02268F4C
    .word    0xEAFFFFDA          @ 02268F50
    .word    0xE5970068          @ 02268F54
    .word    0xE3100C01          @ 02268F58
    .word    0x1A000070          @ 02268F5C
    .word    0xE3100010          @ 02268F60
    .word    0x0A000007          @ 02268F64
    .word    0xEBF8478A          @ 02268F68
    .word    0xE58705D4          @ 02268F6C
    .word    0xE58755D8          @ 02268F70
    .word    0xE58755DC          @ 02268F74
    .word    0xE2451001          @ 02268F78
    .word    0xE3A00009          @ 02268F7C
    .word    0xE588102C          @ 02268F80
    .word    0xEAFFFFC1          @ 02268F84
    .word    0xE59F21E0          @ 02268F88
    .word    0xE1A00005          @ 02268F8C
    .word    0xE3A0100B          @ 02268F90
    .word    0xEBF8491C          @ 02268F94
    .word    0xEA000061          @ 02268F98
    .word    0xEBF7EB82          @ 02268F9C
    .word    0xEBF8477C          @ 02268FA0
    .word    0xE59715D4          @ 02268FA4
    .word    0xE59725D8          @ 02268FA8
    .word    0xE0400001          @ 02268FAC
    .word    0xE0820000          @ 02268FB0
    .word    0xE58705D8          @ 02268FB4
    .word    0xEBF84776          @ 02268FB8
    .word    0xE58705D4          @ 02268FBC
    .word    0xE59705D8          @ 02268FC0
    .word    0xE3500FE1          @ 02268FC4
    .word    0xBA000003          @ 02268FC8
    .word    0xE1A00007          @ 02268FCC
    .word    0xEB0002B0          @ 02268FD0
    .word    0xE3500000          @ 02268FD4
    .word    0x158755D8          @ 02268FD8
    .word    0xE5980024          @ 02268FDC
    .word    0xE3500000          @ 02268FE0
    .word    0x1A00004E          @ 02268FE4
    .word    0xE5D70081          @ 02268FE8
    .word    0xEBF7EDD6          @ 02268FEC
    .word    0xE3500000          @ 02268FF0
    .word    0x0A000003          @ 02268FF4
    .word    0xE5D70081          @ 02268FF8
    .word    0xEBF81B03          @ 02268FFC
    .word    0xE3500000          @ 02269000
    .word    0x1A000003          @ 02269004
    .word    0xE5980000          @ 02269008
    .word    0xE3100C01          @ 0226900C
    .word    0x1A000043          @ 02269010
    .word    0xEAFFFFCA          @ 02269014
    .word    0xEB00039D          @ 02269018
    .word    0xE3500000          @ 0226901C
    .word    0x13A00001          @ 02269020
    .word    0x15880024          @ 02269024
    .word    0x15880044          @ 02269028
    .word    0x15884020          @ 0226902C
    .word    0x1A00003B          @ 02269030
    .word    0xEB0003E8          @ 02269034
    .word    0xE3500000          @ 02269038
    .word    0x0A000038          @ 0226903C
    .word    0xE3A01002          @ 02269040
    .word    0xEAFFFF9A          @ 02269044
    .word    0xEBF7EB57          @ 02269048
    .word    0xE5970068          @ 0226904C
    .word    0xE3100008          @ 02269050
    .word    0x03A0000B          @ 02269054
    .word    0x05880020          @ 02269058
    .word    0x0A000030          @ 0226905C
    .word    0xEBF7ED06          @ 02269060
    .word    0xE5980000          @ 02269064
    .word    0xE3C00060          @ 02269068
    .word    0xE3C00018          @ 0226906C
    .word    0xE5880000          @ 02269070
    .word    0xE5970068          @ 02269074
    .word    0xE3C00008          @ 02269078
    .word    0xEA000007          @ 0226907C
    .word    0xE5970068          @ 02269080
    .word    0xE3100002          @ 02269084
    .word    0x03A0000C          @ 02269088
    .word    0x05880020          @ 0226908C
    .word    0x0A000023          @ 02269090
    .word    0xEBF7EAF6          @ 02269094
    .word    0xE5970068          @ 02269098
    .word    0xE3C00002          @ 0226909C
    .word    0xE5870068          @ 022690A0
    .word    0xEA00001E          @ 022690A4
    .word    0xE5970068          @ 022690A8
    .word    0xE3100001          @ 022690AC
    .word    0x0A00001B          @ 022690B0
    .word    0xEBF7BD7F          @ 022690B4
    .word    0xE3500000          @ 022690B8
    .word    0x0A000018          @ 022690BC
    .word    0xE5971068          @ 022690C0
    .word    0xE3A0000D          @ 022690C4
    .word    0xE3C11001          @ 022690C8
    .word    0xE5871068          @ 022690CC
    .word    0xEAFFFF6E          @ 022690D0
    .word    0xEBF7BD54          @ 022690D4
    .word    0xEBF7DFF0          @ 022690D8
    .word    0xE5980030          @ 022690DC
    .word    0xEBFFF5CA          @ 022690E0
    .word    0xEBFFFEB4          @ 022690E4
    .word    0xEB000292          @ 022690E8
    .word    0xE5885020          @ 022690EC
    .word    0xEA00000B          @ 022690F0
    .word    0xE5980044          @ 022690F4
    .word    0xE3500007          @ 022690F8
    .word    0x0A000008          @ 022690FC
    .word    0xE28D100C          @ 02269100
    .word    0xE1A00005          @ 02269104
    .word    0xEBF7DFAD          @ 02269108
    .word    0xE59D000C          @ 0226910C
    .word    0xE3500007          @ 02269110
    .word    0x1A000002          @ 02269114
    .word    0xE2880024          @ 02269118
    .word    0xE2881044          @ 0226911C
    .word    0xEBF7DFA7          @ 02269120
loc_02269124:
    ldr      r0, [r8, #0x24]          @ 02269124 240098e5
    cmp      r0, #0                   @ 02269128 000050e3
    addne    sp, sp, #0x10            @ 0226912C 10d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02269130 f087bd18
    add      r0, r8, #0x24            @ 02269134 240088e2
    add      r1, r8, #0x44            @ 02269138 441088e2
    bl       #0x2060fc4               @ 0226913C a0dff7eb
    cmp      r0, #0                   @ 02269140 000050e3
    strne    r4, [r8, #0x20]          @ 02269144 20408815
    add      sp, sp, #0x10            @ 02269148 10d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0226914C f087bde8
    .word    0x022782C8          @ 02269150
    .word    0x00002FC4          @ 02269154
    .word    0x02275848          @ 02269158 | ptr to string "mB26Li"
    .word    0x022688F0          @ 0226915C | func pointer -> sub_022688F0
    .word    0x02268B7C          @ 02269160
    .word    0x02268A88          @ 02269164
    .word    0x02268AB8          @ 02269168 | func pointer -> sub_02268AB8
    .word    0x02268B8C          @ 0226916C
    .word    0x02275850          @ 02269170 | ptr to string "op wait"

@ ======================================================================
@ sub_02269174  [arm]  addr=0x02269174 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226989C, sub_0226993C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02269174:
    .arm
    push     {r3, r4, r5, lr}         @ 02269174 38402de9
    ldr      r1, [pc, #0x24]          @ 02269178 24109fe5
    movs     r5, r0                   @ 0226917C 0050b0e1
    ldr      r4, [r1]                 @ 02269180 004091e5
    cmpne    r4, #0                   @ 02269184 00005413
    popeq    {r3, r4, r5, pc}         @ 02269188 3880bd08
    mov      r1, r4                   @ 0226918C 0410a0e1
    bl       sub_0226989C             @ 02269190 c10100eb
    mov      r0, r5                   @ 02269194 0500a0e1
    mov      r1, r4                   @ 02269198 0410a0e1
    bl       sub_0226993C             @ 0226919C e60100eb
    pop      {r3, r4, r5, pc}         @ 022691A0 3880bde8
    .word    0x022782C8          @ 022691A4

@ ======================================================================
@ sub_022691A8  [arm]  addr=0x022691A8 size=0x34C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022691A8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 022691A8 f8412de9
    sub      sp, sp, #0x24            @ 022691AC 24d04de2
    ldr      r2, [pc, #0x300]         @ 022691B0 00239fe5
    mov      r6, r0                   @ 022691B4 0060a0e1
    ldr      r5, [r2]                 @ 022691B8 005092e5
    cmp      r1, #0xb                 @ 022691BC 0b0051e3
    mov      r4, #0                   @ 022691C0 0040a0e3
    addls    pc, pc, r1, lsl #2       @ 022691C4 01f18f90
    b        loc_022694AC             @ 022691C8 b70000ea
    .word    0xEA0000B6          @ 022691CC
    .word    0xEA000009          @ 022691D0
    .word    0xEA000031          @ 022691D4
    .word    0xEA0000B3          @ 022691D8
    .word    0xEA0000B2          @ 022691DC
    .word    0xEA0000B1          @ 022691E0
    .word    0xEA0000B0          @ 022691E4
    .word    0xEA0000AC          @ 022691E8
    .word    0xEA00003B          @ 022691EC
    .word    0xEA00003F          @ 022691F0
    .word    0xEA000073          @ 022691F4
    .word    0xEA00009D          @ 022691F8
    .word    0xEBF7BD0A          @ 022691FC
    .word    0xEBF7DFA6          @ 02269200
    .word    0xEB000241          @ 02269204
    .word    0xEBFFFE63          @ 02269208
    .word    0xE1A05000          @ 0226920C
    .word    0xE3E00000          @ 02269210
    .word    0xE585006C          @ 02269214
    .word    0xE5C50080          @ 02269218
    .word    0xE5C50081          @ 0226921C
    .word    0xE5961004          @ 02269220
    .word    0xE3A07080          @ 02269224
    .word    0xE5851074          @ 02269228
    .word    0xE5962008          @ 0226922C
    .word    0xE28500A0          @ 02269230
    .word    0xE5852078          @ 02269234
    .word    0xE585407C          @ 02269238
    .word    0xE58545D8          @ 0226923C
    .word    0xE1A01004          @ 02269240
    .word    0xE1A02007          @ 02269244
    .word    0xE58545DC          @ 02269248
    .word    0xEBF67B4D          @ 0226924C
    .word    0xE2850E12          @ 02269250
    .word    0xE1A01004          @ 02269254
    .word    0xE3A02B01          @ 02269258
    .word    0xEBF67B49          @ 0226925C
    .word    0xE28500C1          @ 02269260
    .word    0xE1A02007          @ 02269264
    .word    0xE5C544C0          @ 02269268
    .word    0xE2800B01          @ 0226926C
    .word    0xE1A01004          @ 02269270
    .word    0xEBF67B43          @ 02269274
    .word    0xE5960030          @ 02269278
    .word    0xEBFFF3CA          @ 0226927C
    .word    0xE3500000          @ 02269280
    .word    0x1A000001          @ 02269284
    .word    0xE5960030          @ 02269288
    .word    0xEBFFF3D1          @ 0226928C
    .word    0xE5854068          @ 02269290
    .word    0xE3A00001          @ 02269294
    .word    0xE5860020          @ 02269298
    .word    0xEA000082          @ 0226929C
    .word    0xEBF7DF7E          @ 022692A0
    .word    0xE3A0000D          @ 022692A4
    .word    0xE5860020          @ 022692A8
    .word    0xE5950068          @ 022692AC
    .word    0xE3100001          @ 022692B0
    .word    0x13A0000C          @ 022692B4
    .word    0x15860020          @ 022692B8
    .word    0xE5950068          @ 022692BC
    .word    0xE3100002          @ 022692C0
    .word    0x13A0000B          @ 022692C4
    .word    0x15860020          @ 022692C8
    .word    0xE5950068          @ 022692CC
    .word    0xE3100008          @ 022692D0
    .word    0x13A0000A          @ 022692D4
    .word    0x15860020          @ 022692D8
    .word    0xEA000072          @ 022692DC
    .word    0xE1A00005          @ 022692E0
    .word    0xEBF7BB93          @ 022692E4
    .word    0xEBF7BB9E          @ 022692E8
    .word    0xE3A00002          @ 022692EC
    .word    0xEAFFFFE8          @ 022692F0
    .word    0xE5950068          @ 022692F4
    .word    0xE3100001          @ 022692F8
    .word    0x028DD024          @ 022692FC
    .word    0x01A00004          @ 02269300
    .word    0x08BD81F8          @ 02269304
    .word    0xE59F11AC          @ 02269308
    .word    0xE59F21AC          @ 0226930C
    .word    0xE1A00004          @ 02269310
    .word    0xE585406C          @ 02269314
    .word    0xEBF7F143          @ 02269318
    .word    0xE59F11A0          @ 0226931C
    .word    0xE1A00004          @ 02269320
    .word    0xE285207C          @ 02269324
    .word    0xEBF7F0F5          @ 02269328
    .word    0xE59F1194          @ 0226932C
    .word    0xE1A00004          @ 02269330
    .word    0xE2852074          @ 02269334
    .word    0xEBF7F0F1          @ 02269338
    .word    0xE59F1188          @ 0226933C
    .word    0xE1A00004          @ 02269340
    .word    0xE2852078          @ 02269344
    .word    0xEBF7F0ED          @ 02269348
    .word    0xE59F817C          @ 0226934C
    .word    0xE3A0707F          @ 02269350
    .word    0xE1A01004          @ 02269354
    .word    0xE1A00008          @ 02269358
    .word    0xE1A02007          @ 0226935C
    .word    0xEBF67B08          @ 02269360
    .word    0xE59F2168          @ 02269364
    .word    0xE595307C          @ 02269368
    .word    0xE1A01007          @ 0226936C
    .word    0xE1A00008          @ 02269370
    .word    0xEBF6C91D          @ 02269374
    .word    0xE58D5000          @ 02269378
    .word    0xE58D4004          @ 0226937C
    .word    0xE59F1150          @ 02269380
    .word    0xE58D4008          @ 02269384
    .word    0xE58D100C          @ 02269388
    .word    0xE58D6010          @ 0226938C
    .word    0xE58D4014          @ 02269390
    .word    0xE3A00002          @ 02269394
    .word    0xE58D4018          @ 02269398
    .word    0xE59F3138          @ 0226939C
    .word    0xE1A02008          @ 022693A0
    .word    0xE58D401C          @ 022693A4
    .word    0xE1A01000          @ 022693A8
    .word    0xEBF7EB7D          @ 022693AC
    .word    0xE3A00006          @ 022693B0
    .word    0xE5961000          @ 022693B4
    .word    0xE5860020          @ 022693B8
    .word    0xE3C10060          @ 022693BC
    .word    0xE3800020          @ 022693C0
    .word    0xEA000037          @ 022693C4
    .word    0xE5950068          @ 022693C8
    .word    0xE3100001          @ 022693CC
    .word    0x028DD024          @ 022693D0
    .word    0x01A00004          @ 022693D4
    .word    0x08BD81F8          @ 022693D8
    .word    0xE59F10FC          @ 022693DC
    .word    0xE59F20FC          @ 022693E0
    .word    0xE1A00004          @ 022693E4
    .word    0xE585406C          @ 022693E8
    .word    0xEBF7F10E          @ 022693EC
    .word    0xE59F10F0          @ 022693F0
    .word    0xE1A00004          @ 022693F4
    .word    0xE285207C          @ 022693F8
    .word    0xEBF7F0C0          @ 022693FC
    .word    0xE59F10E4          @ 02269400
    .word    0xE1A00004          @ 02269404
    .word    0xE2852074          @ 02269408
    .word    0xEBF7F0BC          @ 0226940C
    .word    0xE59F10D8          @ 02269410
    .word    0xE1A00004          @ 02269414
    .word    0xE2852078          @ 02269418
    .word    0xEBF7F0B8          @ 0226941C
    .word    0xE59F10B4          @ 02269420
    .word    0xE59F00AC          @ 02269424
    .word    0xE88D0022          @ 02269428
    .word    0xE58D4008          @ 0226942C
    .word    0xE58D400C          @ 02269430
    .word    0xE58D0010          @ 02269434
    .word    0xE58D6014          @ 02269438
    .word    0xE58D4018          @ 0226943C
    .word    0xE58D401C          @ 02269440
    .word    0xE3A00002          @ 02269444
    .word    0xE58D4020          @ 02269448
    .word    0xE1A01004          @ 0226944C
    .word    0xE1A02004          @ 02269450
    .word    0xE1A03000          @ 02269454
    .word    0xEBF7EB86          @ 02269458
    .word    0xE3A00006          @ 0226945C
    .word    0xE5961000          @ 02269460
    .word    0xE5860020          @ 02269464
    .word    0xE3C10060          @ 02269468
    .word    0xE3800040          @ 0226946C
    .word    0xEA00000C          @ 02269470
    .word    0xE595006C          @ 02269474
    .word    0xE3500000          @ 02269478
    .word    0x128DD024          @ 0226947C
    .word    0x11A00004          @ 02269480
    .word    0x18BD81F8          @ 02269484
    .word    0xEBF7EBFC          @ 02269488
    .word    0xE5961000          @ 0226948C
    .word    0xE3A00005          @ 02269490
    .word    0xE3C11060          @ 02269494
    .word    0xE5861000          @ 02269498
    .word    0xEAFFFF7D          @ 0226949C
    .word    0xE5960000          @ 022694A0
    .word    0xE3800C01          @ 022694A4
    .word    0xE5860000          @ 022694A8
loc_022694AC:
    mov      r0, #1                   @ 022694AC 0100a0e3
    add      sp, sp, #0x24            @ 022694B0 24d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 022694B4 f881bde8
    .word    0x022782C8          @ 022694B8
    .word    0x02275858          @ 022694BC | ptr to string "game_region"
    .word    0x02275864          @ 022694C0
    .word    0x02275868          @ 022694C4 | ptr to string "game_debug"
    .word    0x02275874          @ 022694C8 | ptr to string "game_mode"
    .word    0x02275880          @ 022694CC | ptr to string "game_grade"
    .word    0x022782CC          @ 022694D0
    .word    0x0227588C          @ 022694D4 | ptr to string "game_region='jp' and game_debug=%d"
    .word    0x022689F8          @ 022694D8 | func pointer -> net_set_gamespy_game_keys
    .word    0x0226894C          @ 022694DC | func pointer -> sub_0226894C
    .word    0x022758B0          @ 022694E0 | ptr to string "game_region"
    .word    0x022758BC          @ 022694E4
    .word    0x022758C0          @ 022694E8 | ptr to string "game_debug"
    .word    0x022758CC          @ 022694EC | ptr to string "game_mode"
    .word    0x022758D8          @ 022694F0 | ptr to string "game_grade"

@ ======================================================================
@ sub_022694F4  [arm]  addr=0x022694F4 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022694F4:
    .arm
    push     {r4, lr}                 @ 022694F4 10402de9
    bl       #0x2058798               @ 022694F8 a6bcf7eb
    mov      r4, #0                   @ 022694FC 0040a0e3
    mov      r3, r0                   @ 02269500 0030a0e1
    ldr      r2, [pc, #0x50]          @ 02269504 50209fe5 | ptr 0x022758E4
    mov      r0, r4                   @ 02269508 0400a0e1
    mov      r1, #0xf                 @ 0226950C 0f10a0e3
    bl       thunk_0207B40C           @ 02269510 bd47f8eb
    bl       #0x2058798               @ 02269514 9fbcf7eb
    cmp      r0, #3                   @ 02269518 030050e3
    addls    pc, pc, r0, lsl #2       @ 0226951C 00f18f90
    b        loc_02269554             @ 02269520 0b0000ea
    .word    0xEA000002          @ 02269524
    .word    0xEA000003          @ 02269528
    .word    0xEA000004          @ 0226952C
    .word    0xEA000005          @ 02269530
    .word    0xE1A00004          @ 02269534
    .word    0xE8BD8010          @ 02269538
    .word    0xE3A00001          @ 0226953C
    .word    0xE8BD8010          @ 02269540
    .word    0xE3A00002          @ 02269544
    .word    0xE8BD8010          @ 02269548
    .word    0xE3A00003          @ 0226954C
    .word    0xE8BD8010          @ 02269550
loc_02269554:
    mvn      r0, #0                   @ 02269554 0000e0e3
    pop      {r4, pc}                 @ 02269558 1080bde8
    .word    0x022758E4          @ 0226955C

@ ======================================================================
@ sub_02269560  [arm]  addr=0x02269560 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02269560:
    .arm
    push     {r3, lr}                 @ 02269560 08402de9
    ldr      r0, [pc, #0x1c]          @ 02269564 1c009fe5
    ldr      r2, [r0]                 @ 02269568 002090e5
    cmp      r2, #0                   @ 0226956C 000052e3
    popeq    {r3, pc}                 @ 02269570 0880bd08
    mov      r0, r1                   @ 02269574 0100a0e1
    add      r1, r2, #0x5e0           @ 02269578 5e1e82e2
    mov      r2, #0x58                @ 0226957C 5820a0e3
    bl       mi_cpu_copy8             @ 02269580 de7af6eb
    pop      {r3, pc}                 @ 02269584 0880bde8
    .word    0x022782C8          @ 02269588

@ ======================================================================
@ sub_0226958C  [arm]  addr=0x0226958C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226958C:
    .arm
    push     {r3, lr}                 @ 0226958C 08402de9
    ldr      r0, [pc, #0x28]          @ 02269590 28009fe5
    ldr      r0, [r0]                 @ 02269594 000090e5
    cmp      r0, #0                   @ 02269598 000050e3
    moveq    r0, #0                   @ 0226959C 0000a003
    popeq    {r3, pc}                 @ 022695A0 0880bd08
    add      r0, r0, #0x238           @ 022695A4 8e0f80e2
    mov      r1, r2                   @ 022695A8 0210a0e1
    add      r0, r0, #0x400           @ 022695AC 010b80e2
    mov      r2, #0x58                @ 022695B0 5820a0e3
    bl       mi_cpu_copy8             @ 022695B4 d17af6eb
    mov      r0, #1                   @ 022695B8 0100a0e3
    pop      {r3, pc}                 @ 022695BC 0880bde8
    .word    0x022782C8          @ 022695C0

@ ======================================================================
@ sub_022695C4  [arm]  addr=0x022695C4 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022695C4:
    .arm
    push     {r3, lr}                 @ 022695C4 08402de9
    ldr      r0, [pc, #0x20]          @ 022695C8 20009fe5
    ldr      r0, [r0]                 @ 022695CC 000090e5
    cmp      r0, #0                   @ 022695D0 000050e3
    moveq    r0, #0                   @ 022695D4 0000a003
    popeq    {r3, pc}                 @ 022695D8 0880bd08
    add      r0, r0, #0x5e0           @ 022695DC 5e0e80e2
    mov      r2, #0x58                @ 022695E0 5820a0e3
    bl       mi_cpu_copy8             @ 022695E4 c57af6eb
    mov      r0, #1                   @ 022695E8 0100a0e3
    pop      {r3, pc}                 @ 022695EC 0880bde8
    .word    0x022782C8          @ 022695F0

@ ======================================================================
@ sub_022695F4  [arm]  addr=0x022695F4 size=0x74  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022695F4:
    .arm
    push     {r3, lr}                 @ 022695F4 08402de9
    ldr      r2, [pc, #0x64]          @ 022695F8 64209fe5
    cmp      r0, #0                   @ 022695FC 000050e3
    ldr      r0, [r2]                 @ 02269600 000092e5
    cmpne    r0, #0                   @ 02269604 00005013
    moveq    r0, #0                   @ 02269608 0000a003
    popeq    {r3, pc}                 @ 0226960C 0880bd08
    cmp      r1, #2                   @ 02269610 020051e3
    beq      loc_02269624             @ 02269614 0200000a
    cmp      r1, #3                   @ 02269618 030051e3
    beq      loc_02269648             @ 0226961C 0900000a
    b        loc_0226965C             @ 02269620 0d0000ea
loc_02269624:
    ldr      r0, [r0, #0x68]          @ 02269624 680090e5
    tst      r0, #2                   @ 02269628 020010e3
    moveq    r0, #1                   @ 0226962C 0100a003
    popeq    {r3, pc}                 @ 02269630 0880bd08
    bl       #0x2070b64               @ 02269634 4a1df8eb
    cmp      r0, #1                   @ 02269638 010050e3
    movne    r0, #1                   @ 0226963C 0100a013
    moveq    r0, #0                   @ 02269640 0000a003
    pop      {r3, pc}                 @ 02269644 0880bde8
loc_02269648:
    ldr      r0, [r0, #0x68]          @ 02269648 680090e5
    tst      r0, #1                   @ 0226964C 010010e3
    movne    r0, #1                   @ 02269650 0100a013
    moveq    r0, #0                   @ 02269654 0000a003
    pop      {r3, pc}                 @ 02269658 0880bde8
loc_0226965C:
    mov      r0, #0                   @ 0226965C 0000a0e3
    pop      {r3, pc}                 @ 02269660 0880bde8
    .word    0x022782C8          @ 02269664

@ ======================================================================
@ sub_02269668  [arm]  addr=0x02269668 size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022671EC, sub_02269D30
@   - Called from 0 known site(s)
@ ======================================================================
sub_02269668:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02269668 f8432de9
    sub      sp, sp, #8               @ 0226966C 08d04de2
    ldr      r5, [pc, #0xe4]          @ 02269670 e4509fe5
    mov      r4, r0                   @ 02269674 0040a0e1
    ldr      r5, [r5]                 @ 02269678 005095e5
    mov      r8, r1                   @ 0226967C 0180a0e1
    cmp      r5, #0                   @ 02269680 000055e3
    mov      r7, r2                   @ 02269684 0270a0e1
    mov      r6, r3                   @ 02269688 0360a0e1
    addeq    sp, sp, #8               @ 0226968C 08d08d02
    mvneq    r0, #0                   @ 02269690 0000e003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02269694 f883bd08
    ldrsb    r0, [r5, #0x81]          @ 02269698 d108d5e1
    mvn      sb, #0                   @ 0226969C 0090e0e3
    cmp      r0, sb                   @ 022696A0 090050e1
    addeq    sp, sp, #8               @ 022696A4 08d08d02
    moveq    r0, sb                   @ 022696A8 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 022696AC f883bd08
    and      r0, r0, #0xff            @ 022696B0 ff0000e2
    bl       sub_0206474C             @ 022696B4 24ecf7eb
    cmp      r0, #0                   @ 022696B8 000050e3
    addeq    sp, sp, #8               @ 022696BC 08d08d02
    moveq    r0, sb                   @ 022696C0 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 022696C4 f883bd08
    ldrb     r0, [r5, #0x81]          @ 022696C8 8100d5e5
    bl       #0x206fc10               @ 022696CC 4f19f8eb
    cmp      r0, #0                   @ 022696D0 000050e3
    addeq    sp, sp, #8               @ 022696D4 08d08d02
    moveq    r0, sb                   @ 022696D8 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 022696DC f883bd08
    ldr      r0, [r5, #0x68]          @ 022696E0 680095e5
    tst      r0, #0x100               @ 022696E4 010c10e3
    addne    sp, sp, #8               @ 022696E8 08d08d12
    movne    r0, sb                   @ 022696EC 0900a011
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 022696F0 f883bd18
    orr      r1, r0, #0x100           @ 022696F4 011c80e3
    mov      r0, r4                   @ 022696F8 0400a0e1
    str      r1, [r5, #0x68]          @ 022696FC 681085e5
    bl       sub_022671EC             @ 02269700 b9f6ffeb
    mov      r4, r0                   @ 02269704 0040a0e1
    str      r7, [sp]                 @ 02269708 00708de5
    mov      r1, r4                   @ 0226970C 0410a0e1
    mov      r3, r8                   @ 02269710 0830a0e1
    add      r0, r5, #0xa0            @ 02269714 a00085e2
    add      r2, r5, #0x5e0           @ 02269718 5e2e85e2
    str      r6, [sp, #4]             @ 0226971C 04608de5
    bl       sub_02269D30             @ 02269720 820100eb
    cmp      r0, #0                   @ 02269724 000050e3
    ldrne    r0, [r5, #0x68]          @ 02269728 68009515
    add      r1, r5, #0xa0            @ 0226972C a01085e2
    orrne    r0, r0, #0x200           @ 02269730 020c8013
    strne    r0, [r5, #0x68]          @ 02269734 68008515
    ldr      r0, [r5, #0x68]          @ 02269738 680095e5
    mov      r2, #0x74                @ 0226973C 7420a0e3
    orr      r0, r0, #0x400           @ 02269740 010b80e3
    str      r0, [r5, #0x68]          @ 02269744 680085e5
    ldrb     r0, [r5, #0x81]          @ 02269748 8100d5e5
    bl       sub_0206FCB4             @ 0226974C 5819f8eb
    mov      r0, r4                   @ 02269750 0400a0e1
    add      sp, sp, #8               @ 02269754 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02269758 f883bde8
    .word    0x022782C8          @ 0226975C
    .word    0xE59F0020          @ 02269760
    .word    0xE5900000          @ 02269764
    .word    0xE3500000          @ 02269768
    .word    0x03A00001          @ 0226976C
    .word    0x012FFF1E          @ 02269770
    .word    0xE5900068          @ 02269774
    .word    0xE3100C01          @ 02269778
    .word    0x13A00001          @ 0226977C
    .word    0x03A00000          @ 02269780
    .word    0xE12FFF1E          @ 02269784
    .word    0x022782C8          @ 02269788

@ ======================================================================
@ sub_0226978C  [arm]  addr=0x0226978C size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269C48
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226978C:
    .arm
    push     {r3, r4, r5, lr}         @ 0226978C 38402de9
    ldr      r0, [pc, #0x78]          @ 02269790 78009fe5
    mov      r5, r1                   @ 02269794 0150a0e1
    ldr      r4, [r0]                 @ 02269798 004090e5
    cmp      r4, #0                   @ 0226979C 000054e3
    moveq    r0, #0                   @ 022697A0 0000a003
    popeq    {r3, r4, r5, pc}         @ 022697A4 3880bd08
    ldrb     r0, [r4, #0x81]          @ 022697A8 8100d4e5
    bl       sub_0206474C             @ 022697AC e6ebf7eb
    cmp      r0, #0                   @ 022697B0 000050e3
    mvneq    r0, #0                   @ 022697B4 0000e003
    popeq    {r3, r4, r5, pc}         @ 022697B8 3880bd08
    ldrb     r0, [r4, #0x81]          @ 022697BC 8100d4e5
    bl       #0x206fc10               @ 022697C0 1219f8eb
    cmp      r0, #0                   @ 022697C4 000050e3
    mvneq    r0, #0                   @ 022697C8 0000e003
    popeq    {r3, r4, r5, pc}         @ 022697CC 3880bd08
    ldr      r0, [r4, #0x68]          @ 022697D0 680094e5
    tst      r0, #0x100               @ 022697D4 010c10e3
    mvnne    r0, #0                   @ 022697D8 0000e013
    popne    {r3, r4, r5, pc}         @ 022697DC 3880bd18
    mov      r1, r5                   @ 022697E0 0510a0e1
    add      r0, r4, #0xa0            @ 022697E4 a00084e2
    bl       sub_02269C48             @ 022697E8 160100eb
    ldr      r0, [r4, #0x68]          @ 022697EC 680094e5
    add      r1, r4, #0xa0            @ 022697F0 a01084e2
    orr      r0, r0, #0x700           @ 022697F4 070c80e3
    str      r0, [r4, #0x68]          @ 022697F8 680084e5
    ldrb     r0, [r4, #0x81]          @ 022697FC 8100d4e5
    mov      r2, #0x74                @ 02269800 7420a0e3
    bl       sub_0206FCB4             @ 02269804 2a19f8eb
    mov      r0, #1                   @ 02269808 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0226980C 3880bde8
    .word    0x022782C8          @ 02269810

@ ======================================================================
@ sub_02269814  [arm]  addr=0x02269814 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269CA0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02269814:
    .arm
    push     {r3, r4, r5, lr}         @ 02269814 38402de9
    ldr      r0, [pc, #0x78]          @ 02269818 78009fe5
    mov      r5, r1                   @ 0226981C 0150a0e1
    ldr      r4, [r0]                 @ 02269820 004090e5
    cmp      r4, #0                   @ 02269824 000054e3
    moveq    r0, #0                   @ 02269828 0000a003
    popeq    {r3, r4, r5, pc}         @ 0226982C 3880bd08
    ldrb     r0, [r4, #0x81]          @ 02269830 8100d4e5
    bl       sub_0206474C             @ 02269834 c4ebf7eb
    cmp      r0, #0                   @ 02269838 000050e3
    mvneq    r0, #0                   @ 0226983C 0000e003
    popeq    {r3, r4, r5, pc}         @ 02269840 3880bd08
    ldrb     r0, [r4, #0x81]          @ 02269844 8100d4e5
    bl       #0x206fc10               @ 02269848 f018f8eb
    cmp      r0, #0                   @ 0226984C 000050e3
    mvneq    r0, #0                   @ 02269850 0000e003
    popeq    {r3, r4, r5, pc}         @ 02269854 3880bd08
    ldr      r0, [r4, #0x68]          @ 02269858 680094e5
    tst      r0, #0x100               @ 0226985C 010c10e3
    mvnne    r0, #0                   @ 02269860 0000e013
    popne    {r3, r4, r5, pc}         @ 02269864 3880bd18
    mov      r1, r5                   @ 02269868 0510a0e1
    add      r0, r4, #0xa0            @ 0226986C a00084e2
    bl       sub_02269CA0             @ 02269870 0a0100eb
    ldr      r0, [r4, #0x68]          @ 02269874 680094e5
    add      r1, r4, #0xa0            @ 02269878 a01084e2
    orr      r0, r0, #0x700           @ 0226987C 070c80e3
    str      r0, [r4, #0x68]          @ 02269880 680084e5
    ldrb     r0, [r4, #0x81]          @ 02269884 8100d4e5
    mov      r2, #0x74                @ 02269888 7420a0e3
    bl       sub_0206FCB4             @ 0226988C 0819f8eb
    mov      r0, #1                   @ 02269890 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02269894 3880bde8
    .word    0x022782C8          @ 02269898

@ ======================================================================
@ sub_0226989C  [arm]  addr=0x0226989C size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269E10
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226989C:
    .arm
    push     {r4, lr}                 @ 0226989C 10402de9
    movs     r4, r1                   @ 022698A0 0140b0e1
    ldrsbne  r1, [r4, #0x81]          @ 022698A4 d118d411
    cmnne    r1, #1                   @ 022698A8 01007113
    popeq    {r4, pc}                 @ 022698AC 1080bd08
    ldr      r0, [r4, #0x68]          @ 022698B0 680094e5
    tst      r0, #8                   @ 022698B4 080010e3
    popeq    {r4, pc}                 @ 022698B8 1080bd08
    tst      r0, #0x100               @ 022698BC 010c10e3
    popeq    {r4, pc}                 @ 022698C0 1080bd08
    tst      r0, #0x400               @ 022698C4 010b10e3
    popne    {r4, pc}                 @ 022698C8 1080bd18
    tst      r0, #0x200               @ 022698CC 020c10e3
    bicne    r0, r0, #0x300           @ 022698D0 030cc013
    strne    r0, [r4, #0x68]          @ 022698D4 68008415
    popne    {r4, pc}                 @ 022698D8 1080bd18
    and      r0, r1, #0xff            @ 022698DC ff0001e2
    bl       sub_0206474C             @ 022698E0 99ebf7eb
    cmp      r0, #0                   @ 022698E4 000050e3
    popeq    {r4, pc}                 @ 022698E8 1080bd08
    ldrb     r0, [r4, #0x81]          @ 022698EC 8100d4e5
    bl       #0x206fc10               @ 022698F0 c618f8eb
    cmp      r0, #0                   @ 022698F4 000050e3
    popeq    {r4, pc}                 @ 022698F8 1080bd08
    add      r0, r4, #0xa0            @ 022698FC a00084e2
    bl       sub_02269E10             @ 02269900 420100eb
    cmp      r0, #0                   @ 02269904 000050e3
    ldrne    r0, [r4, #0x68]          @ 02269908 68009415
    mov      r2, #0x74                @ 0226990C 7420a0e3
    orrne    r0, r0, #0x200           @ 02269910 020c8013
    strne    r0, [r4, #0x68]          @ 02269914 68008415
    ldr      r1, [r4, #0x68]          @ 02269918 681094e5
    ldrb     r0, [r4, #0x81]          @ 0226991C 8100d4e5
    orr      r3, r1, #0x400           @ 02269920 013b81e3
    add      r1, r4, #0xa0            @ 02269924 a01084e2
    str      r3, [r4, #0x68]          @ 02269928 683084e5
    bl       sub_0206FCB4             @ 0226992C e018f8eb
    mov      r0, #0                   @ 02269930 0000a0e3
    str      r0, [r4, #0x5d8]         @ 02269934 d80584e5
    pop      {r4, pc}                 @ 02269938 1080bde8

@ ======================================================================
@ sub_0226993C  [arm]  addr=0x0226993C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269A88
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226993C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0226993C f84f2de9
    sub      sp, sp, #0x10            @ 02269940 10d04de2
    movs     sb, r1                   @ 02269944 0190b0e1
    mov      sl, r0                   @ 02269948 00a0a0e1
    addeq    sp, sp, #0x10            @ 0226994C 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02269950 f88fbd08
    add      r0, sb, #0x400           @ 02269954 010b89e2
    str      r0, [sp, #8]             @ 02269958 08008de5
    ldrsb    r0, [r0, #0xc0]          @ 0226995C d00cd0e1
    mov      r5, #0                   @ 02269960 0050a0e3
    cmp      r0, #0                   @ 02269964 000050e3
    ble      sub_02269A88             @ 02269968 460000da
    add      r0, sb, #0x238           @ 0226996C 8e0f89e2
    str      r0, [sp, #0xc]           @ 02269970 0c008de5
    add      r0, sb, #0x120           @ 02269974 120e89e2
    add      r4, sb, #0x1dc           @ 02269978 774f89e2
    str      r0, [sp, #4]             @ 0226997C 04008de5
    mvn      fp, #0                   @ 02269980 00b0e0e3

@ ======================================================================
@ sub_02269984  [arm]  addr=0x02269984 size=0xF0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02269EA8, sub_02269F4C, sub_02269A74
@   - Called from 1 known site(s)
@ ======================================================================
sub_02269984:
    .arm
    ldr      r0, [sp, #4]             @ 02269984 04009de5
    mov      r1, #0x74                @ 02269988 7410a0e3
    mla      r8, r5, r1, r0           @ 0226998C 950128e0
    ldrsb    r0, [r8, #0x1c]          @ 02269990 dc01d8e1
    cmp      r0, #6                   @ 02269994 060050e3
    ldreq    r0, [r4, #0x400]         @ 02269998 00049405
    subeq    r0, r0, #1               @ 0226999C 01004002
    streq    r0, [r4, #0x400]         @ 022699A0 00048405
    beq      sub_02269A74             @ 022699A4 3200000a
    cmp      r0, #3                   @ 022699A8 030050e3
    ldreq    r0, [r8]                 @ 022699AC 00009805
    streq    r0, [sl, #0x28]          @ 022699B0 28008a05
    beq      sub_02269A74             @ 022699B4 2e00000a
    cmp      r0, #4                   @ 022699B8 040050e3
    ldreq    r0, [r8]                 @ 022699BC 00009805
    streq    r0, [sl, #0x2c]          @ 022699C0 2c008a05
    beq      sub_02269A74             @ 022699C4 2a00000a
    ldr      r0, [r8, #0x20]          @ 022699C8 200098e5
    ldr      r6, [sl, #0xc]           @ 022699CC 0c609ae5
    cmp      r0, fp                   @ 022699D0 0b0050e1
    ldreq    r0, [sp, #0xc]           @ 022699D4 0c009d05
    ldr      r7, [sl, #0x10]          @ 022699D8 10709ae5
    addeq    r6, r0, #0x400           @ 022699DC 016b8002
    ldr      r0, [sb, #0x68]          @ 022699E0 680099e5
    moveq    r7, #0x58                @ 022699E4 5870a003
    tst      r0, #0x800               @ 022699E8 020b10e3
    mov      r0, r8                   @ 022699EC 0800a0e1
    bne      loc_02269A10             @ 022699F0 0600001a
    mov      r1, r6                   @ 022699F4 0610a0e1
    mov      r2, r7                   @ 022699F8 0720a0e1
    bl       sub_02269EA8             @ 022699FC 290100eb
    cmp      r0, #0                   @ 02269A00 000050e3
    ldreq    r0, [sb, #0x68]          @ 02269A04 68009905
    orreq    r0, r0, #0x800           @ 02269A08 020b8003
    b        loc_02269A20             @ 02269A0C 030000ea
loc_02269A10:
    bl       sub_02269F4C             @ 02269A10 4d0100eb
    cmp      r0, #1                   @ 02269A14 010050e3
    ldreq    r0, [sb, #0x68]          @ 02269A18 68009905
    biceq    r0, r0, #0x800           @ 02269A1C 020bc003
loc_02269A20:
    streq    r0, [sb, #0x68]          @ 02269A20 68008905
    ldr      r0, [sb, #0x68]          @ 02269A24 680099e5
    tst      r0, #0x800               @ 02269A28 020b10e3
    bne      sub_02269A74             @ 02269A2C 1000001a
    ldr      r0, [r8, #0x20]          @ 02269A30 200098e5
    cmp      r0, fp                   @ 02269A34 0b0050e1
    ldreq    r0, [sb, #0x68]          @ 02269A38 68009905
    orreq    r0, r0, #0x10            @ 02269A3C 10008003
    streq    r0, [sb, #0x68]          @ 02269A40 68008905
    ldr      r1, [r8, #0x20]          @ 02269A44 201098e5
    cmp      r1, #0                   @ 02269A48 000051e3
    blt      sub_02269A74             @ 02269A4C 080000ba
    ldr      ip, [sl, #0x14]          @ 02269A50 14c09ae5
    cmp      ip, #0                   @ 02269A54 00005ce3
    beq      sub_02269A74             @ 02269A58 0500000a
    mov      r2, r6                   @ 02269A5C 0620a0e1
    mov      r3, r7                   @ 02269A60 0730a0e1
    ldr      r0, [sl, #0x18]          @ 02269A64 18009ae5
    str      r0, [sp]                 @ 02269A68 00008de5
    ldr      r0, [r8]                 @ 02269A6C 000098e5
    blx      ip                       @ 02269A70 3cff2fe1

@ ======================================================================
@ sub_02269A74  [arm]  addr=0x02269A74 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269984
@   - Called from 1 known site(s)
@ ======================================================================
sub_02269A74:
    .arm
    ldr      r0, [sp, #8]             @ 02269A74 08009de5
    add      r5, r5, #1               @ 02269A78 015085e2
    ldrsb    r0, [r0, #0xc0]          @ 02269A7C d00cd0e1
    cmp      r5, r0                   @ 02269A80 000055e1
    blt      sub_02269984             @ 02269A84 beffffba

@ ======================================================================
@ sub_02269A88  [arm]  addr=0x02269A88 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02269A88:
    .arm
    mov      r0, #0                   @ 02269A88 0000a0e3
    strb     r0, [sb, #0x4c0]         @ 02269A8C c004c9e5
    add      sp, sp, #0x10            @ 02269A90 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02269A94 f88fbde8

@ ======================================================================
@ sub_02269A98  [arm]  addr=0x02269A98 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269CF8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02269A98:
    .arm
    push     {r4, lr}                 @ 02269A98 10402de9
    movs     r4, r0                   @ 02269A9C 0040b0e1
    moveq    r0, #0                   @ 02269AA0 0000a003
    popeq    {r4, pc}                 @ 02269AA4 1080bd08
    ldr      r0, [r4, #0x68]          @ 02269AA8 680094e5
    tst      r0, #8                   @ 02269AAC 080010e3
    moveq    r0, #0                   @ 02269AB0 0000a003
    popeq    {r4, pc}                 @ 02269AB4 1080bd08
    tst      r0, #0x100               @ 02269AB8 010c10e3
    movne    r0, #0                   @ 02269ABC 0000a013
    popne    {r4, pc}                 @ 02269AC0 1080bd18
    ldrb     r0, [r4, #0x81]          @ 02269AC4 8100d4e5
    bl       #0x206fc10               @ 02269AC8 5018f8eb
    cmp      r0, #0                   @ 02269ACC 000050e3
    moveq    r0, #0                   @ 02269AD0 0000a003
    popeq    {r4, pc}                 @ 02269AD4 1080bd08
    add      r0, r4, #0x560           @ 02269AD8 560e84e2
    bl       sub_02269CF8             @ 02269ADC 850000eb
    ldr      r1, [r4, #0x68]          @ 02269AE0 681094e5
    ldrb     r0, [r4, #0x81]          @ 02269AE4 8100d4e5
    orr      r3, r1, #0x700           @ 02269AE8 073c81e3
    add      r1, r4, #0x560           @ 02269AEC 561e84e2
    mov      r2, #0x74                @ 02269AF0 7420a0e3
    str      r3, [r4, #0x68]          @ 02269AF4 683084e5
    bl       sub_0206FCB4             @ 02269AF8 6d18f8eb
    ldr      r1, [r4, #0x5dc]         @ 02269AFC dc1594e5
    mov      r0, #1                   @ 02269B00 0100a0e3
    add      r1, r1, #1               @ 02269B04 011081e2
    str      r1, [r4, #0x5dc]         @ 02269B08 dc1584e5
    pop      {r4, pc}                 @ 02269B0C 1080bde8

@ ======================================================================
@ sub_02269B10  [arm]  addr=0x02269B10 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02267070, sub_02269B58, sub_02269B74
@   - Called from 0 known site(s)
@ ======================================================================
sub_02269B10:
    .arm
    push     {r3, lr}                 @ 02269B10 08402de9
    mov      r0, #0x28                @ 02269B14 2800a0e3
    mov      r1, #4                   @ 02269B18 0410a0e3
    bl       sub_02267070             @ 02269B1C 53f5ffeb
    ldr      r1, [pc, #0xc]           @ 02269B20 0c109fe5
    str      r0, [r1]                 @ 02269B24 000081e5
    bl       sub_02269B58             @ 02269B28 0a0000eb
    bl       sub_02269B74             @ 02269B2C 100000eb
    pop      {r3, pc}                 @ 02269B30 0880bde8
    .word    0x0227834C          @ 02269B34

@ ======================================================================
@ sub_02269B38  [arm]  addr=0x02269B38 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022670C8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02269B38:
    .arm
    push     {r4, lr}                 @ 02269B38 10402de9
    ldr      r4, [pc, #0x10]          @ 02269B3C 10409fe5
    ldr      r0, [r4]                 @ 02269B40 000094e5
    bl       sub_022670C8             @ 02269B44 5ff5ffeb
    mov      r0, #0                   @ 02269B48 0000a0e3
    str      r0, [r4]                 @ 02269B4C 000084e5
    pop      {r4, pc}                 @ 02269B50 1080bde8
    .word    0x0227834C          @ 02269B54

@ ======================================================================
@ sub_02269B58  [arm]  addr=0x02269B58 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02269B58:
    .arm
    ldr      r0, [pc, #0x10]          @ 02269B58 10009fe5
    mov      r1, #0                   @ 02269B5C 0010a0e3
    ldr      r0, [r0]                 @ 02269B60 000090e5
    str      r1, [r0]                 @ 02269B64 001080e5
    str      r1, [r0, #4]             @ 02269B68 041080e5
    bx       lr                       @ 02269B6C 1eff2fe1
    .word    0x0227834C          @ 02269B70

@ ======================================================================
@ sub_02269B74  [arm]  addr=0x02269B74 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02269B74:
    .arm
    ldr      r0, [pc, #0x1c]          @ 02269B74 1c009fe5
    mov      r1, #0                   @ 02269B78 0010a0e3
    ldr      r0, [r0]                 @ 02269B7C 000090e5
    str      r1, [r0, #8]             @ 02269B80 081080e5
    str      r1, [r0, #0xc]           @ 02269B84 0c1080e5
    str      r1, [r0, #0x10]          @ 02269B88 101080e5
    str      r1, [r0, #0x14]          @ 02269B8C 141080e5
    strh     r1, [r0, #0x18]          @ 02269B90 b811c0e1
    bx       lr                       @ 02269B94 1eff2fe1
    .word    0x0227834C          @ 02269B98

@ ======================================================================
@ sub_02269B9C  [arm]  addr=0x02269B9C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269B58
@   - Called from 1 known site(s)
@ ======================================================================
sub_02269B9C:
    .arm
    push     {r4, r5, r6, lr}         @ 02269B9C 70402de9
    mov      r6, r0                   @ 02269BA0 0060a0e1
    mov      r5, r1                   @ 02269BA4 0150a0e1
    bl       sub_02269B58             @ 02269BA8 eaffffeb
    ldr      r0, [pc, #0x38]          @ 02269BAC 38009fe5
    mov      r4, #0                   @ 02269BB0 0040a0e3
    ldr      r3, [r0]                 @ 02269BB4 003090e5
    mov      r0, r6                   @ 02269BB8 0600a0e1
    str      r4, [r3]                 @ 02269BBC 004083e5
    mov      r1, r4                   @ 02269BC0 0410a0e1
    mov      r2, #0x74                @ 02269BC4 7420a0e3
    str      r4, [r3, #4]             @ 02269BC8 044083e5
    bl       mi_cpu_fill8             @ 02269BCC ed78f6eb
    mov      r0, #1                   @ 02269BD0 0100a0e3
    str      r4, [r6]                 @ 02269BD4 004086e5
    strb     r4, [r6, #0x1c]          @ 02269BD8 1c40c6e5
    str      r5, [r6, #0x20]          @ 02269BDC 205086e5
    strh     r4, [r6, #0x30]          @ 02269BE0 b043c6e1
    strh     r0, [r6, #0x32]          @ 02269BE4 b203c6e1
    pop      {r4, r5, r6, pc}         @ 02269BE8 7080bde8
    .word    0x0227834C          @ 02269BEC

@ ======================================================================
@ sub_02269BF0  [arm]  addr=0x02269BF0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269B58
@   - Called from 1 known site(s)
@ ======================================================================
sub_02269BF0:
    .arm
    push     {r4, r5, r6, lr}         @ 02269BF0 70402de9
    mov      r6, r0                   @ 02269BF4 0060a0e1
    mov      r5, r1                   @ 02269BF8 0150a0e1
    bl       sub_02269B58             @ 02269BFC d5ffffeb
    ldr      r0, [pc, #0x3c]          @ 02269C00 3c009fe5
    mov      r4, #0                   @ 02269C04 0040a0e3
    ldr      r3, [r0]                 @ 02269C08 003090e5
    mov      r0, r6                   @ 02269C0C 0600a0e1
    str      r4, [r3]                 @ 02269C10 004083e5
    mov      r1, r4                   @ 02269C14 0410a0e1
    mov      r2, #0x74                @ 02269C18 7420a0e3
    str      r4, [r3, #4]             @ 02269C1C 044083e5
    bl       mi_cpu_fill8             @ 02269C20 d878f6eb
    mov      r1, #5                   @ 02269C24 0510a0e3
    mov      r0, #1                   @ 02269C28 0100a0e3
    str      r4, [r6]                 @ 02269C2C 004086e5
    strb     r1, [r6, #0x1c]          @ 02269C30 1c10c6e5
    str      r5, [r6, #0x20]          @ 02269C34 205086e5
    strh     r4, [r6, #0x30]          @ 02269C38 b043c6e1
    strh     r0, [r6, #0x32]          @ 02269C3C b203c6e1
    pop      {r4, r5, r6, pc}         @ 02269C40 7080bde8
    .word    0x0227834C          @ 02269C44

@ ======================================================================
@ sub_02269C48  [arm]  addr=0x02269C48 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269B58
@   - Called from 2 known site(s)
@ ======================================================================
sub_02269C48:
    .arm
    push     {r4, r5, r6, lr}         @ 02269C48 70402de9
    mov      r6, r0                   @ 02269C4C 0060a0e1
    mov      r5, r1                   @ 02269C50 0150a0e1
    bl       sub_02269B58             @ 02269C54 bfffffeb
    ldr      r0, [pc, #0x3c]          @ 02269C58 3c009fe5
    mov      r4, #0                   @ 02269C5C 0040a0e3
    ldr      r3, [r0]                 @ 02269C60 003090e5
    mov      r0, r6                   @ 02269C64 0600a0e1
    str      r4, [r3]                 @ 02269C68 004083e5
    mov      r1, r4                   @ 02269C6C 0410a0e1
    mov      r2, #0x74                @ 02269C70 7420a0e3
    str      r4, [r3, #4]             @ 02269C74 044083e5
    bl       mi_cpu_fill8             @ 02269C78 c278f6eb
    mov      r1, #3                   @ 02269C7C 0310a0e3
    mov      r0, #1                   @ 02269C80 0100a0e3
    str      r5, [r6]                 @ 02269C84 005086e5
    strb     r1, [r6, #0x1c]          @ 02269C88 1c10c6e5
    str      r4, [r6, #0x20]          @ 02269C8C 204086e5
    strh     r4, [r6, #0x30]          @ 02269C90 b043c6e1
    strh     r0, [r6, #0x32]          @ 02269C94 b203c6e1
    pop      {r4, r5, r6, pc}         @ 02269C98 7080bde8
    .word    0x0227834C          @ 02269C9C

@ ======================================================================
@ sub_02269CA0  [arm]  addr=0x02269CA0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269B58
@   - Called from 2 known site(s)
@ ======================================================================
sub_02269CA0:
    .arm
    push     {r4, r5, r6, lr}         @ 02269CA0 70402de9
    mov      r6, r0                   @ 02269CA4 0060a0e1
    mov      r5, r1                   @ 02269CA8 0150a0e1
    bl       sub_02269B58             @ 02269CAC a9ffffeb
    ldr      r0, [pc, #0x3c]          @ 02269CB0 3c009fe5
    mov      r4, #0                   @ 02269CB4 0040a0e3
    ldr      r3, [r0]                 @ 02269CB8 003090e5
    mov      r0, r6                   @ 02269CBC 0600a0e1
    str      r4, [r3]                 @ 02269CC0 004083e5
    mov      r1, r4                   @ 02269CC4 0410a0e1
    mov      r2, #0x74                @ 02269CC8 7420a0e3
    str      r4, [r3, #4]             @ 02269CCC 044083e5
    bl       mi_cpu_fill8             @ 02269CD0 ac78f6eb
    mov      r1, #4                   @ 02269CD4 0410a0e3
    mov      r0, #1                   @ 02269CD8 0100a0e3
    str      r5, [r6]                 @ 02269CDC 005086e5
    strb     r1, [r6, #0x1c]          @ 02269CE0 1c10c6e5
    str      r4, [r6, #0x20]          @ 02269CE4 204086e5
    strh     r4, [r6, #0x30]          @ 02269CE8 b043c6e1
    strh     r0, [r6, #0x32]          @ 02269CEC b203c6e1
    pop      {r4, r5, r6, pc}         @ 02269CF0 7080bde8
    .word    0x0227834C          @ 02269CF4

@ ======================================================================
@ sub_02269CF8  [arm]  addr=0x02269CF8 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02269CF8:
    .arm
    push     {r3, r4, r5, lr}         @ 02269CF8 38402de9
    mov      r4, #0                   @ 02269CFC 0040a0e3
    mov      r1, r4                   @ 02269D00 0410a0e1
    mov      r2, #0x74                @ 02269D04 7420a0e3
    mov      r5, r0                   @ 02269D08 0050a0e1
    bl       mi_cpu_fill8             @ 02269D0C 9d78f6eb
    mov      r1, #6                   @ 02269D10 0610a0e3
    mov      r0, #1                   @ 02269D14 0100a0e3
    str      r4, [r5]                 @ 02269D18 004085e5
    strb     r1, [r5, #0x1c]          @ 02269D1C 1c10c5e5
    str      r4, [r5, #0x20]          @ 02269D20 204085e5
    strh     r4, [r5, #0x30]          @ 02269D24 b043c5e1
    strh     r0, [r5, #0x32]          @ 02269D28 b203c5e1
    pop      {r3, r4, r5, pc}         @ 02269D2C 3880bde8

@ ======================================================================
@ sub_02269D30  [arm]  addr=0x02269D30 size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02269B58
@   - Called from 2 known site(s)
@ ======================================================================
sub_02269D30:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02269D30 f0472de9
    mov      sl, r0                   @ 02269D34 00a0a0e1
    mov      sb, r1                   @ 02269D38 0190a0e1
    mov      r8, r2                   @ 02269D3C 0280a0e1
    mov      r7, r3                   @ 02269D40 0370a0e1
    ldr      r6, [sp, #0x24]          @ 02269D44 24609de5
    bl       sub_02269B58             @ 02269D48 82ffffeb
    ldr      r0, [pc, #0xb8]          @ 02269D4C b8009fe5
    ldr      r1, [sp, #0x20]          @ 02269D50 20109de5
    ldr      r5, [r0]                 @ 02269D54 005090e5
    mov      r4, #0                   @ 02269D58 0040a0e3
    stm      r5, {r1, r4}             @ 02269D5C 120085e8
    mov      r0, sl                   @ 02269D60 0a00a0e1
    mov      r1, r4                   @ 02269D64 0410a0e1
    mov      r2, #0x74                @ 02269D68 7420a0e3
    bl       mi_cpu_fill8             @ 02269D6C 8578f6eb
    mov      r0, r8                   @ 02269D70 0800a0e1
    add      r1, sl, #4               @ 02269D74 04108ae2
    mov      r2, #0x18                @ 02269D78 1820a0e3
    str      sb, [sl]                 @ 02269D7C 00908ae5
    bl       mi_cpu_copy8             @ 02269D80 de78f6eb
    mov      r0, #1                   @ 02269D84 0100a0e3
    strb     r0, [sl, #0x1c]          @ 02269D88 1c00cae5
    add      r0, r6, #0x3f            @ 02269D8C 3f0086e2
    bic      r0, r0, #0x3f            @ 02269D90 3f00c0e3
    lsr      r0, r0, #6               @ 02269D94 2003a0e1
    strh     r0, [sl, #0x32]          @ 02269D98 b203cae1
    mov      r1, #0                   @ 02269D9C 0010a0e3
    ldrh     r0, [sl, #0x32]          @ 02269DA0 b203dae1
    mov      r2, r6                   @ 02269DA4 0620a0e1
    cmp      r6, #0x40                @ 02269DA8 400056e3
    movhs    r2, #0x40                @ 02269DAC 4020a023
    cmp      r0, #0                   @ 02269DB0 000050e3
    moveq    r0, #1                   @ 02269DB4 0100a003
    strheq   r0, [sl, #0x32]          @ 02269DB8 b203ca01
    str      r7, [sl, #0x20]          @ 02269DBC 20708ae5
    str      r4, [sl, #0x24]          @ 02269DC0 24408ae5
    str      r2, [sl, #0x28]          @ 02269DC4 28208ae5
    str      r6, [sl, #0x2c]          @ 02269DC8 2c608ae5
    strh     r1, [sl, #0x30]          @ 02269DCC b013cae1
    cmp      r6, #0                   @ 02269DD0 000056e3
    beq      loc_02269DF0             @ 02269DD4 0500000a
    ldr      r1, [r5]                 @ 02269DD8 001095e5
    ldr      r0, [sl, #0x24]          @ 02269DDC 24009ae5
    ldr      r2, [sl, #0x28]          @ 02269DE0 28209ae5
    add      r0, r1, r0               @ 02269DE4 000081e0
    add      r1, sl, #0x34            @ 02269DE8 34108ae2
    bl       mi_cpu_copy8             @ 02269DEC c378f6eb
loc_02269DF0:
    ldrh     r1, [sl, #0x30]          @ 02269DF0 b013dae1
    ldrh     r0, [sl, #0x32]          @ 02269DF4 b203dae1
    add      r1, r1, #1               @ 02269DF8 011081e2
    cmp      r1, r0                   @ 02269DFC 000051e1
    movge    r0, #1                   @ 02269E00 0100a0a3
    movlt    r0, #0                   @ 02269E04 0000a0b3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02269E08 f087bde8
    .word    0x0227834C          @ 02269E0C

@ ======================================================================
@ sub_02269E10  [arm]  addr=0x02269E10 size=0x98  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02269E10:
    .arm
    push     {r4, lr}                 @ 02269E10 10402de9
    mov      r4, r0                   @ 02269E14 0040a0e1
    ldrh     r1, [r4, #0x30]          @ 02269E18 b013d4e1
    ldr      r0, [pc, #0x6c]          @ 02269E1C 6c009fe5
    ldr      r2, [r4, #0x2c]          @ 02269E20 2c2094e5
    add      r1, r1, #1               @ 02269E24 011081e2
    lsl      ip, r1, #6               @ 02269E28 01c3a0e1
    ldr      r3, [r0]                 @ 02269E2C 003090e5
    ldrh     r0, [r4, #0x30]          @ 02269E30 b003d4e1
    add      r1, ip, #0x40            @ 02269E34 40108ce2
    cmp      r2, r1                   @ 02269E38 010052e1
    sublo    r2, r2, ip               @ 02269E3C 0c204230
    movhs    r2, #0x40                @ 02269E40 4020a023
    mov      r1, #2                   @ 02269E44 0210a0e3
    add      r0, r0, #1               @ 02269E48 010080e2
    strb     r1, [r4, #0x1c]          @ 02269E4C 1c10c4e5
    str      ip, [r4, #0x24]          @ 02269E50 24c084e5
    str      r2, [r4, #0x28]          @ 02269E54 282084e5
    strh     r0, [r4, #0x30]          @ 02269E58 b003c4e1
    cmp      r2, #0                   @ 02269E5C 000052e3
    beq      loc_02269E74             @ 02269E60 0300000a
    ldr      r0, [r3]                 @ 02269E64 000093e5
    add      r1, r4, #0x34            @ 02269E68 341084e2
    add      r0, r0, ip               @ 02269E6C 0c0080e0
    bl       mi_cpu_copy8             @ 02269E70 a278f6eb
loc_02269E74:
    ldrh     r1, [r4, #0x30]          @ 02269E74 b013d4e1
    ldrh     r0, [r4, #0x32]          @ 02269E78 b203d4e1
    add      r1, r1, #1               @ 02269E7C 011081e2
    cmp      r1, r0                   @ 02269E80 000051e1
    movge    r0, #1                   @ 02269E84 0100a0a3
    movlt    r0, #0                   @ 02269E88 0000a0b3
    pop      {r4, pc}                 @ 02269E8C 1080bde8
    .word    0x0227834C          @ 02269E90
    .word    0xE59F0008          @ 02269E94
    .word    0xE5900000          @ 02269E98
    .word    0xE5900004          @ 02269E9C
    .word    0xE12FFF1E          @ 02269EA0
    .word    0x0227834C          @ 02269EA4

@ ======================================================================
@ sub_02269EA8  [arm]  addr=0x02269EA8 size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02269EA8:
    .arm
    push     {r4, lr}                 @ 02269EA8 10402de9
    ldr      r3, [pc, #0x94]          @ 02269EAC 94309fe5
    mov      r4, r0                   @ 02269EB0 0040a0e1
    ldr      r3, [r3]                 @ 02269EB4 003093e5
    mov      r0, #0                   @ 02269EB8 0000a0e3
    str      r1, [r3, #8]             @ 02269EBC 081083e5
    str      r2, [r3, #0xc]           @ 02269EC0 0c2083e5
    str      r0, [r3, #0x10]          @ 02269EC4 100083e5
    ldr      r1, [r4, #0x2c]          @ 02269EC8 2c1094e5
    cmp      r1, r2                   @ 02269ECC 020051e1
    movhi    r1, #1                   @ 02269ED0 0110a083
    strhi    r1, [r3, #0x10]          @ 02269ED4 10108385
    pophi    {r4, pc}                 @ 02269ED8 1080bd88
    ldrh     r0, [r4, #0x30]          @ 02269EDC b003d4e1
    cmp      r0, #0                   @ 02269EE0 000050e3
    ldreq    r0, [r4, #0x24]          @ 02269EE4 24009405
    cmpeq    r0, #0                   @ 02269EE8 00005003
    movne    r0, #2                   @ 02269EEC 0200a013
    strne    r0, [r3, #0x10]          @ 02269EF0 10008315
    movne    r0, #0                   @ 02269EF4 0000a013
    popne    {r4, pc}                 @ 02269EF8 1080bd18
    ldr      r0, [r4]                 @ 02269EFC 000094e5
    str      r0, [r3, #0x14]          @ 02269F00 140083e5
    ldrh     r0, [r4, #0x30]          @ 02269F04 b003d4e1
    strh     r0, [r3, #0x18]          @ 02269F08 b801c3e1
    ldr      r2, [r4, #0x28]          @ 02269F0C 282094e5
    cmp      r2, #0                   @ 02269F10 000052e3
    beq      loc_02269F2C             @ 02269F14 0400000a
    ldr      r3, [r3, #8]             @ 02269F18 083093e5
    ldr      r1, [r4, #0x24]          @ 02269F1C 241094e5
    add      r0, r4, #0x34            @ 02269F20 340084e2
    add      r1, r3, r1               @ 02269F24 011083e0
    bl       mi_cpu_copy8             @ 02269F28 7478f6eb
loc_02269F2C:
    ldrh     r1, [r4, #0x30]          @ 02269F2C b013d4e1
    ldrh     r0, [r4, #0x32]          @ 02269F30 b203d4e1
    add      r1, r1, #1               @ 02269F34 011081e2
    cmp      r1, r0                   @ 02269F38 000051e1
    movge    r0, #1                   @ 02269F3C 0100a0a3
    movlt    r0, #0                   @ 02269F40 0000a0b3
    pop      {r4, pc}                 @ 02269F44 1080bde8
    .word    0x0227834C          @ 02269F48

@ ======================================================================
@ sub_02269F4C  [arm]  addr=0x02269F4C size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02269F4C:
    .arm
    push     {r4, lr}                 @ 02269F4C 10402de9
    ldr      r1, [pc, #0x80]          @ 02269F50 80109fe5
    mov      r4, r0                   @ 02269F54 0040a0e1
    ldr      r3, [r1]                 @ 02269F58 003091e5
    ldr      r1, [r4]                 @ 02269F5C 001094e5
    ldr      r0, [r3, #0x14]          @ 02269F60 140093e5
    cmp      r1, r0                   @ 02269F64 000051e1
    movne    r0, #3                   @ 02269F68 0300a013
    strne    r0, [r3, #0x10]          @ 02269F6C 10008315
    movne    r0, #0                   @ 02269F70 0000a013
    popne    {r4, pc}                 @ 02269F74 1080bd18
    ldrh     r0, [r3, #0x18]          @ 02269F78 b801d3e1
    ldrh     r1, [r4, #0x30]          @ 02269F7C b013d4e1
    add      r0, r0, #1               @ 02269F80 010080e2
    cmp      r1, r0                   @ 02269F84 000051e1
    movne    r0, #4                   @ 02269F88 0400a013
    strne    r0, [r3, #0x10]          @ 02269F8C 10008315
    movne    r0, #0                   @ 02269F90 0000a013
    popne    {r4, pc}                 @ 02269F94 1080bd18
    strh     r1, [r3, #0x18]          @ 02269F98 b811c3e1
    ldr      r2, [r4, #0x28]          @ 02269F9C 282094e5
    cmp      r2, #0                   @ 02269FA0 000052e3
    beq      loc_02269FBC             @ 02269FA4 0400000a
    ldr      r3, [r3, #8]             @ 02269FA8 083093e5
    ldr      r1, [r4, #0x24]          @ 02269FAC 241094e5
    add      r0, r4, #0x34            @ 02269FB0 340084e2
    add      r1, r3, r1               @ 02269FB4 011083e0
    bl       mi_cpu_copy8             @ 02269FB8 5078f6eb
loc_02269FBC:
    ldrh     r1, [r4, #0x30]          @ 02269FBC b013d4e1
    ldrh     r0, [r4, #0x32]          @ 02269FC0 b203d4e1
    add      r1, r1, #1               @ 02269FC4 011081e2
    cmp      r1, r0                   @ 02269FC8 000051e1
    movge    r0, #1                   @ 02269FCC 0100a0a3
    movlt    r0, #0                   @ 02269FD0 0000a0b3
    pop      {r4, pc}                 @ 02269FD4 1080bde8
    .word    0x0227834C          @ 02269FD8
    .word    0xE59F0008          @ 02269FDC
    .word    0xE5900000          @ 02269FE0
    .word    0xE5900010          @ 02269FE4
    .word    0xE12FFF1E          @ 02269FE8
    .word    0x0227834C          @ 02269FEC

@ ======================================================================
@ sub_02269FF0  [arm]  addr=0x02269FF0 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02266DE8, sub_02266E14
@   - Called from 8 known site(s)
@ ======================================================================
sub_02269FF0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02269FF0 f8432de9
    sub      sp, sp, #0x28            @ 02269FF4 28d04de2
    mov      sb, r0                   @ 02269FF8 0090a0e1
    mov      r8, r1                   @ 02269FFC 0180a0e1
    ldr      r0, [pc, #0xb0]          @ 0226A000 b0009fe5 | func pointer
    mov      r1, #0x200               @ 0226A004 021ca0e3
    mov      r7, r2                   @ 0226A008 0270a0e1
    mov      r6, r3                   @ 0226A00C 0360a0e1
    bl       task_create              @ 0226A010 053cf8eb
    mov      r4, r0                   @ 0226A014 0040a0e1
    ldr      r1, [r4, #0x14]          @ 0226A018 141094e5
    ldr      r0, [pc, #0x98]          @ 0226A01C 98009fe5
    mvn      r5, #0                   @ 0226A020 0050e0e3
    str      r1, [r0]                 @ 0226A024 001080e5
    str      r5, [r4, #0x1c]          @ 0226A028 1c5084e5
    bl       sub_02266DE8             @ 0226A02C 6df3ffeb
    cmp      r0, #0                   @ 0226A030 000050e3
    movne    r5, #0x14                @ 0226A034 1450a013
    bl       sub_02266E14             @ 0226A038 75f3ffeb
    cmp      r0, #0                   @ 0226A03C 000050e3
    movne    r5, #0x12                @ 0226A040 1250a013
    ldr      r1, [sp, #0x4c]          @ 0226A044 4c109de5
    cmn      r5, #1                   @ 0226A048 010075e3
    moveq    r5, #0x12                @ 0226A04C 1250a003
    cmp      r8, #0                   @ 0226A050 000058e3
    cmplt    r7, #0                   @ 0226A054 000057b3
    movlt    r7, #0xb0                @ 0226A058 b070a0b3
    movlt    r8, #0xf0                @ 0226A05C f080a0b3
    ldr      r0, [sp, #0x48]          @ 0226A060 48009de5
    ldr      r2, [pc, #0x54]          @ 0226A064 54209fe5
    strb     r1, [sp, #0x1c]          @ 0226A068 1c10cde5
    str      r7, [sp, #0xc]           @ 0226A06C 0c708de5
    mov      r7, #0                   @ 0226A070 0070a0e3
    str      r2, [sp, #4]             @ 0226A074 04208de5
    strb     r0, [sp, #0x1d]          @ 0226A078 1d00cde5
    str      r8, [sp, #8]             @ 0226A07C 08808de5
    add      r8, sp, #4               @ 0226A080 04808de2
    mov      r1, #0                   @ 0226A084 0010a0e3
    cmp      sb, #0                   @ 0226A088 000059e3
    movne    r1, #1                   @ 0226A08C 0110a013
    mov      r0, r5                   @ 0226A090 0500a0e1
    mov      r3, r7                   @ 0226A094 0730a0e1
    and      r2, r6, #0xff            @ 0226A098 ff2006e2
    str      r8, [sp]                 @ 0226A09C 00808de5
    bl       obj_create               @ 0226A0A0 416af8eb
    str      r0, [r4, #0x1c]          @ 0226A0A4 1c0084e5
    sub      r0, r7, #1               @ 0226A0A8 010047e2
    str      r0, [r4, #0x20]          @ 0226A0AC 200084e5
    add      sp, sp, #0x28            @ 0226A0B0 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0226A0B4 f883bde8
    .word    0x0226A164          @ 0226A0B8 | func pointer -> sub_0226A164
    .word    0x02278350          @ 0226A0BC
    .word    0x00020061          @ 0226A0C0

@ ======================================================================
@ sub_0226A0C4  [arm]  addr=0x0226A0C4 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_0226A0C4:
    .arm
    push     {r3, r4, r5, lr}         @ 0226A0C4 38402de9
    ldr      r0, [pc, #0x48]          @ 0226A0C8 48009fe5
    ldr      r0, [r0]                 @ 0226A0CC 000090e5
    cmp      r0, #0                   @ 0226A0D0 000050e3
    moveq    r0, #0                   @ 0226A0D4 0000a003
    popeq    {r3, r4, r5, pc}         @ 0226A0D8 3880bd08
    bl       sub_0207915C             @ 0226A0DC 1e3cf8eb
    mov      r5, r0                   @ 0226A0E0 0050a0e1
    ldr      r0, [r5, #0x1c]          @ 0226A0E4 1c0095e5
    mvn      r4, #0                   @ 0226A0E8 0040e0e3
    cmp      r0, r4                   @ 0226A0EC 040050e1
    beq      loc_0226A0FC             @ 0226A0F0 0100000a
    bl       obj_destroy              @ 0226A0F4 2a6bf8eb
    str      r4, [r5, #0x1c]          @ 0226A0F8 1c4085e5
loc_0226A0FC:
    ldr      r4, [pc, #0x14]          @ 0226A0FC 14409fe5
    ldr      r0, [r4]                 @ 0226A100 000094e5
    bl       sub_02079128             @ 0226A104 073cf8eb
    mov      r0, #0                   @ 0226A108 0000a0e3
    str      r0, [r4]                 @ 0226A10C 000084e5
    mov      r0, #1                   @ 0226A110 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0226A114 3880bde8
    .word    0x02278350          @ 0226A118

@ ======================================================================
@ sub_0226A11C  [arm]  addr=0x0226A11C size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_0226A11C:
    .arm
    push     {r4, lr}                 @ 0226A11C 10402de9
    ldr      r1, [pc, #0x38]          @ 0226A120 38109fe5
    mov      r4, r0                   @ 0226A124 0040a0e1
    ldr      r0, [r1]                 @ 0226A128 000091e5
    cmp      r0, #0                   @ 0226A12C 000050e3
    popeq    {r4, pc}                 @ 0226A130 1080bd08
    bl       sub_0207915C             @ 0226A134 083cf8eb
    ldr      r0, [r0, #0x1c]          @ 0226A138 1c0090e5
    cmn      r0, #1                   @ 0226A13C 010070e3
    popeq    {r4, pc}                 @ 0226A140 1080bd08
    cmp      r4, #0                   @ 0226A144 000054e3
    mov      r1, #2                   @ 0226A148 0210a0e3
    beq      loc_0226A158             @ 0226A14C 0100000a
    bl       obj_flags_clear          @ 0226A150 d56bf8eb
    pop      {r4, pc}                 @ 0226A154 1080bde8
loc_0226A158:
    bl       obj_flags_set            @ 0226A158 c96bf8eb
    pop      {r4, pc}                 @ 0226A15C 1080bde8
    .word    0x02278350          @ 0226A160

@ ======================================================================
@ sub_0226A164  [arm]  addr=0x0226A164 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02266C70
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A164:
    .arm
    push     {r3, r4, r5, lr}         @ 0226A164 38402de9
    bl       task_get_current         @ 0226A168 f43bf8eb
    mov      r5, r0                   @ 0226A16C 0050a0e1
    ldr      r0, [r5, #0x1c]          @ 0226A170 1c0095e5
    cmn      r0, #1                   @ 0226A174 010070e3
    popeq    {r3, r4, r5, pc}         @ 0226A178 3880bd08
    bl       sub_02266C70             @ 0226A17C bbf2ffeb
    ldr      r1, [r5, #0x20]          @ 0226A180 201095e5
    mov      r4, r0                   @ 0226A184 0040a0e1
    cmp      r1, r4                   @ 0226A188 040051e1
    popeq    {r3, r4, r5, pc}         @ 0226A18C 3880bd08
    cmp      r4, #0                   @ 0226A190 000054e3
    bge      loc_0226A1A4             @ 0226A194 020000aa
    ldr      r0, [r5, #0x1c]          @ 0226A198 1c0095e5
    mov      r1, #2                   @ 0226A19C 0210a0e3
    bl       obj_flags_set            @ 0226A1A0 b76bf8eb
loc_0226A1A4:
    ldr      r0, [r5, #0x1c]          @ 0226A1A4 1c0095e5
    mov      r1, r4                   @ 0226A1A8 0410a0e1
    bl       sub_02084F00             @ 0226A1AC 536bf8eb
    str      r4, [r5, #0x20]          @ 0226A1B0 204085e5
    pop      {r3, r4, r5, pc}         @ 0226A1B4 3880bde8

@ ======================================================================
@ sub_0226A1B8  [arm]  addr=0x0226A1B8 size=0x78  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0226A1B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0226A1B8 f84f2de9
    sub      sp, sp, #0x28            @ 0226A1BC 28d04de2
    mov      sl, r0                   @ 0226A1C0 00a0a0e1
    mov      sb, r1                   @ 0226A1C4 0190a0e1
    ldr      r0, [pc, #0xb0]          @ 0226A1C8 b0009fe5 | func pointer
    mov      r1, #0x200               @ 0226A1CC 021ca0e3
    mov      r8, r2                   @ 0226A1D0 0280a0e1
    mov      r4, r3                   @ 0226A1D4 0340a0e1
    bl       task_create              @ 0226A1D8 933bf8eb
    mov      r6, r0                   @ 0226A1DC 0060a0e1
    cmp      sb, #0                   @ 0226A1E0 000059e3
    cmplt    r8, #0                   @ 0226A1E4 000058b3
    movlt    sb, #0                   @ 0226A1E8 0090a0b3
    ldr      r2, [r6, #0x14]          @ 0226A1EC 142096e5
    ldr      r0, [pc, #0x8c]          @ 0226A1F0 8c009fe5
    mvn      r1, #0                   @ 0226A1F4 0010e0e3
    str      r2, [r0]                 @ 0226A1F8 002080e5
    str      r1, [r6, #0x20]          @ 0226A1FC 201086e5
    str      r1, [r6, #0x1c]          @ 0226A200 1c1086e5
    ldr      r1, [sp, #0x54]          @ 0226A204 54109de5
    ldr      r0, [sp, #0x50]          @ 0226A208 50009de5
    ldr      r2, [pc, #0x74]          @ 0226A20C 74209fe5
    movlt    r8, sb                   @ 0226A210 0980a0b1
    strb     r1, [sp, #0x1c]          @ 0226A214 1c10cde5
    str      r2, [sp, #4]             @ 0226A218 04208de5
    strb     r0, [sp, #0x1d]          @ 0226A21C 1d00cde5
    mov      r7, #0                   @ 0226A220 0070a0e3
    and      r4, r4, #0xff            @ 0226A224 ff4004e2
    add      r5, sp, #4               @ 0226A228 04508de2
    mov      fp, #0x18                @ 0226A22C 18b0a0e3

@ ======================================================================
@ sub_0226A230  [arm]  addr=0x0226A230 size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0226A230
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A230:
    .arm
    mla      r0, r7, fp, sb           @ 0226A230 979b20e0
    str      r0, [sp, #8]             @ 0226A234 08008de5
    str      r8, [sp, #0xc]           @ 0226A238 0c808de5
    mov      r1, #0                   @ 0226A23C 0010a0e3
    cmp      sl, #0                   @ 0226A240 00005ae3
    ldr      r0, [pc, #0x40]          @ 0226A244 40009fe5
    movne    r1, #1                   @ 0226A248 0110a013
    mov      r2, r4                   @ 0226A24C 0420a0e1
    mov      r3, #0                   @ 0226A250 0030a0e3
    str      r5, [sp]                 @ 0226A254 00508de5
    bl       obj_create               @ 0226A258 d369f8eb
    add      r1, r6, r7, lsl #2       @ 0226A25C 071186e0
    str      r0, [r1, #0x1c]          @ 0226A260 1c0081e5
    mov      r1, #2                   @ 0226A264 0210a0e3
    bl       obj_flags_set            @ 0226A268 856bf8eb
    add      r7, r7, #1               @ 0226A26C 017087e2
    cmp      r7, #2                   @ 0226A270 020057e3
    blt      sub_0226A230             @ 0226A274 edffffba
    add      sp, sp, #0x28            @ 0226A278 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226A27C f88fbde8
    .word    0x0226A430          @ 0226A280 | func pointer -> sub_0226A430
    .word    0x02278354          @ 0226A284
    .word    0x00020061          @ 0226A288
    .word    0x000009BE          @ 0226A28C

@ ======================================================================
@ sub_0226A290  [arm]  addr=0x0226A290 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A290:
    .arm
    push     {r3, r4, r5, lr}         @ 0226A290 38402de9
    ldr      r0, [pc, #0x44]          @ 0226A294 44009fe5
    ldr      r0, [r0]                 @ 0226A298 000090e5
    cmp      r0, #0                   @ 0226A29C 000050e3
    popeq    {r3, r4, r5, pc}         @ 0226A2A0 3880bd08
    bl       sub_0207915C             @ 0226A2A4 ac3bf8eb
    mov      r5, r0                   @ 0226A2A8 0050a0e1
    mov      r4, #0                   @ 0226A2AC 0040a0e3

@ ======================================================================
@ sub_0226A2B0  [arm]  addr=0x0226A2B0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A2B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A2B0:
    .arm
    add      r0, r5, r4, lsl #2       @ 0226A2B0 040185e0
    ldr      r0, [r0, #0x1c]          @ 0226A2B4 1c0090e5
    bl       obj_destroy              @ 0226A2B8 b96af8eb
    add      r4, r4, #1               @ 0226A2BC 014084e2
    cmp      r4, #2                   @ 0226A2C0 020054e3
    blt      sub_0226A2B0             @ 0226A2C4 f9ffffba
    mov      r0, r5                   @ 0226A2C8 0500a0e1
    bl       sub_02079118             @ 0226A2CC 913bf8eb
    ldr      r0, [pc, #8]             @ 0226A2D0 08009fe5
    mov      r1, #0                   @ 0226A2D4 0010a0e3
    str      r1, [r0]                 @ 0226A2D8 001080e5
    pop      {r3, r4, r5, pc}         @ 0226A2DC 3880bde8
    .word    0x02278354          @ 0226A2E0

@ ======================================================================
@ sub_0226A2E4  [arm]  addr=0x0226A2E4 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0226A2E4:
    .arm
    push     {r4, r5, r6, lr}         @ 0226A2E4 70402de9
    ldr      r3, [pc, #0x34]          @ 0226A2E8 34309fe5
    mov      r6, r0                   @ 0226A2EC 0060a0e1
    ldr      r0, [r3]                 @ 0226A2F0 000093e5
    mov      r5, r1                   @ 0226A2F4 0150a0e1
    mov      r4, r2                   @ 0226A2F8 0240a0e1
    cmp      r0, #0                   @ 0226A2FC 000050e3
    popeq    {r4, r5, r6, pc}         @ 0226A300 7080bd08
    bl       sub_0207915C             @ 0226A304 943bf8eb
    str      r6, [r0, #0x34]          @ 0226A308 346080e5
    str      r5, [r0, #0x38]          @ 0226A30C 385080e5
    str      r4, [r0, #0x3c]          @ 0226A310 3c4080e5
    str      r6, [r0, #0x28]          @ 0226A314 286080e5
    str      r5, [r0, #0x2c]          @ 0226A318 2c5080e5
    str      r4, [r0, #0x30]          @ 0226A31C 304080e5
    pop      {r4, r5, r6, pc}         @ 0226A320 7080bde8
    .word    0x02278354          @ 0226A324

@ ======================================================================
@ sub_0226A328  [arm]  addr=0x0226A328 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0226A328:
    .arm
    push     {r4, r5, r6, lr}         @ 0226A328 70402de9
    ldr      r0, [pc, #0x40]          @ 0226A32C 40009fe5
    ldr      r0, [r0]                 @ 0226A330 000090e5
    cmp      r0, #0                   @ 0226A334 000050e3
    popeq    {r4, r5, r6, pc}         @ 0226A338 7080bd08
    bl       sub_0207915C             @ 0226A33C 863bf8eb
    mov      r5, r0                   @ 0226A340 0050a0e1
    mov      r6, #0                   @ 0226A344 0060a0e3
    mov      r4, #2                   @ 0226A348 0240a0e3

@ ======================================================================
@ sub_0226A34C  [arm]  addr=0x0226A34C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A34C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A34C:
    .arm
    add      r0, r5, r6, lsl #2       @ 0226A34C 060185e0
    ldr      r0, [r0, #0x1c]          @ 0226A350 1c0090e5
    mov      r1, r4                   @ 0226A354 0410a0e1
    bl       obj_flags_clear          @ 0226A358 536bf8eb
    add      r6, r6, #1               @ 0226A35C 016086e2
    cmp      r6, #2                   @ 0226A360 020056e3
    blt      sub_0226A34C             @ 0226A364 f8ffffba
    mov      r0, #1                   @ 0226A368 0100a0e3
    str      r0, [r5, #0x24]          @ 0226A36C 240085e5
    pop      {r4, r5, r6, pc}         @ 0226A370 7080bde8
    .word    0x02278354          @ 0226A374

@ ======================================================================
@ sub_0226A378  [arm]  addr=0x0226A378 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A378:
    .arm
    push     {r4, r5, r6, lr}         @ 0226A378 70402de9
    ldr      r0, [pc, #0x64]          @ 0226A37C 64009fe5
    ldr      r0, [r0]                 @ 0226A380 000090e5
    cmp      r0, #0                   @ 0226A384 000050e3
    popeq    {r4, r5, r6, pc}         @ 0226A388 7080bd08
    bl       sub_0207915C             @ 0226A38C 723bf8eb
    mov      r5, r0                   @ 0226A390 0050a0e1
    mov      r6, #0                   @ 0226A394 0060a0e3
    mov      r4, #2                   @ 0226A398 0240a0e3

@ ======================================================================
@ sub_0226A39C  [arm]  addr=0x0226A39C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A39C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A39C:
    .arm
    add      r0, r5, r6, lsl #2       @ 0226A39C 060185e0
    ldr      r0, [r0, #0x1c]          @ 0226A3A0 1c0090e5
    mov      r1, r4                   @ 0226A3A4 0410a0e1
    bl       obj_flags_set            @ 0226A3A8 356bf8eb
    add      r6, r6, #1               @ 0226A3AC 016086e2
    cmp      r6, #2                   @ 0226A3B0 020056e3
    blt      sub_0226A39C             @ 0226A3B4 f8ffffba
    ldr      r0, [r5, #0x34]          @ 0226A3B8 340095e5
    mov      r4, #0                   @ 0226A3BC 0040a0e3
    str      r0, [r5, #0x28]          @ 0226A3C0 280085e5
    ldr      r0, [r5, #0x38]          @ 0226A3C4 380095e5
    str      r0, [r5, #0x2c]          @ 0226A3C8 2c0085e5
    ldr      r0, [r5, #0x3c]          @ 0226A3CC 3c0095e5
    str      r0, [r5, #0x30]          @ 0226A3D0 300085e5
    str      r4, [r5, #0x24]          @ 0226A3D4 244085e5
    bl       #0x207ad98               @ 0226A3D8 6e42f8eb
    str      r0, [r5, #0x40]          @ 0226A3DC 400085e5
    str      r4, [r5, #0x44]          @ 0226A3E0 444085e5
    pop      {r4, r5, r6, pc}         @ 0226A3E4 7080bde8
    .word    0x02278354          @ 0226A3E8

@ ======================================================================
@ sub_0226A3EC  [arm]  addr=0x0226A3EC size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0226A3EC:
    .arm
    push     {r3, lr}                 @ 0226A3EC 08402de9
    ldr      r0, [pc, #0x34]          @ 0226A3F0 34009fe5
    ldr      r0, [r0]                 @ 0226A3F4 000090e5
    cmp      r0, #0                   @ 0226A3F8 000050e3
    moveq    r0, #0                   @ 0226A3FC 0000a003
    popeq    {r3, pc}                 @ 0226A400 0880bd08
    bl       sub_0207915C             @ 0226A404 543bf8eb
    ldr      r1, [r0, #0x24]          @ 0226A408 241090e5
    cmp      r1, #0                   @ 0226A40C 000051e3
    moveq    r0, #0                   @ 0226A410 0000a003
    popeq    {r3, pc}                 @ 0226A414 0880bd08
    ldr      r0, [r0, #0x28]          @ 0226A418 280090e5
    cmp      r0, #0                   @ 0226A41C 000050e3
    movle    r0, #1                   @ 0226A420 0100a0d3
    movgt    r0, #0                   @ 0226A424 0000a0c3
    pop      {r3, pc}                 @ 0226A428 0880bde8
    .word    0x02278354          @ 0226A42C

@ ======================================================================
@ sub_0226A430  [arm]  addr=0x0226A430 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0226A488
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A430:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0226A430 f8402de9
    bl       task_get_current         @ 0226A434 413bf8eb
    mov      r7, r0                   @ 0226A438 0070a0e1
    bl       #0x207ad98               @ 0226A43C 5542f8eb
    ldr      r1, [r7, #0x40]          @ 0226A440 401097e5
    sub      r0, r0, r1               @ 0226A444 010040e0
    str      r0, [r7, #0x44]          @ 0226A448 440087e5
    bl       #0x207ad98               @ 0226A44C 5142f8eb
    str      r0, [r7, #0x40]          @ 0226A450 400087e5
    ldr      r0, [r7, #0x24]          @ 0226A454 240097e5
    cmp      r0, #0                   @ 0226A458 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0226A45C f880bd08
    ldr      r2, [r7, #0x28]          @ 0226A460 282097e5
    cmp      r2, #0                   @ 0226A464 000052e3
    ble      sub_0226A488             @ 0226A468 060000da
    ldr      r1, [r7, #0x2c]          @ 0226A46C 2c1097e5
    ldr      r0, [r7, #0x44]          @ 0226A470 440097e5
    mul      r0, r1, r0               @ 0226A474 910000e0
    subs     r0, r2, r0               @ 0226A478 000052e0
    str      r0, [r7, #0x28]          @ 0226A47C 280087e5
    movmi    r0, #0                   @ 0226A480 0000a043
    strmi    r0, [r7, #0x28]          @ 0226A484 28008745

@ ======================================================================
@ sub_0226A488  [arm]  addr=0x0226A488 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A488:
    .arm
    ldr      r1, [r7, #0x30]          @ 0226A488 301097e5
    ldr      r0, [r7, #0x28]          @ 0226A48C 280097e5
    add      r0, r0, r1               @ 0226A490 010080e0
    sub      r0, r0, #1               @ 0226A494 010040e2
    bl       sub_02023F68             @ 0226A498 b2e6f6eb
    mov      r5, r0                   @ 0226A49C 0050a0e1
    cmp      r5, #0x63                @ 0226A4A0 630055e3
    movgt    r5, #0x63                @ 0226A4A4 6350a0c3
    ldr      r4, [pc, #0x48]          @ 0226A4A8 48409fe5
    mov      r6, #0                   @ 0226A4AC 0060a0e3
    cmp      r5, #0xa                 @ 0226A4B0 0a0055e3
    smull    r1, r2, r4, r5           @ 0226A4B4 9415c2e0
    lsr      r0, r5, #0x1f            @ 0226A4B8 a50fa0e1
    add      r2, r0, r2, asr #2       @ 0226A4BC 422180e0
    movlt    r6, #0x14                @ 0226A4C0 1460a0b3
    ldr      r0, [r7, #0x1c]          @ 0226A4C4 1c0097e5
    add      r1, r6, r2               @ 0226A4C8 021086e0
    bl       sub_02084F00             @ 0226A4CC 8b6af8eb
    smull    r1, r3, r4, r5           @ 0226A4D0 9415c3e0
    lsr      r0, r5, #0x1f            @ 0226A4D4 a50fa0e1
    add      r3, r0, r3, asr #2       @ 0226A4D8 433180e0
    mov      r2, #0xa                 @ 0226A4DC 0a20a0e3
    smull    r0, r1, r2, r3           @ 0226A4E0 9203c1e0
    sub      r3, r5, r0               @ 0226A4E4 003045e0
    ldr      r0, [r7, #0x20]          @ 0226A4E8 200097e5
    add      r1, r6, r3               @ 0226A4EC 031086e0
    bl       sub_02084F00             @ 0226A4F0 826af8eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0226A4F4 f880bde8
    .word    0x66666667          @ 0226A4F8

@ ======================================================================
@ sub_0226A4FC  [arm]  addr=0x0226A4FC size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A4FC:
    .arm
    cmp      r1, #0                   @ 0226A4FC 000051e3
    moveq    r0, #5                   @ 0226A500 0500a003
    bxeq     lr                       @ 0226A504 1eff2f01
    cmp      r1, #1                   @ 0226A508 010051e3
    moveq    r0, #6                   @ 0226A50C 0600a003
    bxeq     lr                       @ 0226A510 1eff2f01
    cmp      r1, #2                   @ 0226A514 020051e3
    moveq    r0, #8                   @ 0226A518 0800a003
    bxeq     lr                       @ 0226A51C 1eff2f01
    sub      r0, r1, #3               @ 0226A520 030041e2
    cmp      r0, #1                   @ 0226A524 010050e3
    movls    r0, #9                   @ 0226A528 0900a093
    bxls     lr                       @ 0226A52C 1eff2f91
    cmp      r1, #5                   @ 0226A530 050051e3
    moveq    r0, #4                   @ 0226A534 0400a003
    bxeq     lr                       @ 0226A538 1eff2f01
    mov      r0, #0xb                 @ 0226A53C 0b00a0e3
    cmp      r1, #6                   @ 0226A540 060051e3
    movne    r0, #4                   @ 0226A544 0400a013
    bx       lr                       @ 0226A548 1eff2fe1

@ ======================================================================
@ sub_0226A54C  [arm]  addr=0x0226A54C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A658
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A54C:
    .arm
    push     {r4, r5, r6, lr}         @ 0226A54C 70402de9
    ldr      r4, [pc, #0x4c]          @ 0226A550 4c409fe5
    mov      r6, r0                   @ 0226A554 0060a0e1
    ldr      r0, [r4]                 @ 0226A558 000094e5
    cmp      r0, #0                   @ 0226A55C 000050e3
    movne    r0, #0                   @ 0226A560 0000a013
    popne    {r4, r5, r6, pc}         @ 0226A564 7080bd18
    ldr      r0, [pc, #0x38]          @ 0226A568 38009fe5 | func pointer
    ldr      r1, [pc, #0x38]          @ 0226A56C 38109fe5 | func pointer
    mov      r2, #0x200               @ 0226A570 022ca0e3
    bl       cache_mpu_02079040       @ 0226A574 b13af8eb
    mov      r5, r0                   @ 0226A578 0050a0e1
    ldr      r0, [r5, #0x14]          @ 0226A57C 140095e5
    cmp      r6, #0                   @ 0226A580 000056e3
    str      r0, [r4]                 @ 0226A584 000084e5
    bne      loc_0226A594             @ 0226A588 0100001a
    mov      r0, #0                   @ 0226A58C 0000a0e3
    bl       sub_0208BFE0             @ 0226A590 9286f8eb
loc_0226A594:
    mov      r0, r5                   @ 0226A594 0500a0e1
    mov      r1, r6                   @ 0226A598 0610a0e1
    bl       sub_0226A658             @ 0226A59C 2d0000eb
    pop      {r4, r5, r6, pc}         @ 0226A5A0 7080bde8
    .word    0x02278358          @ 0226A5A4
    .word    0x0226A61C          @ 0226A5A8 | func pointer -> sub_0226A61C
    .word    0x0226A62C          @ 0226A5AC | func pointer -> sub_0226A62C
    .word    0xE59F0010          @ 0226A5B0
    .word    0xE5900000          @ 0226A5B4
    .word    0xE3500000          @ 0226A5B8
    .word    0x03A00001          @ 0226A5BC
    .word    0x13A00000          @ 0226A5C0
    .word    0xE12FFF1E          @ 0226A5C4
    .word    0x02278358          @ 0226A5C8

@ ======================================================================
@ sub_0226A5CC  [arm]  addr=0x0226A5CC size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A5CC:
    .arm
    push     {r3, lr}                 @ 0226A5CC 08402de9
    ldr      r0, [pc, #0x18]          @ 0226A5D0 18009fe5
    ldr      r0, [r0]                 @ 0226A5D4 000090e5
    cmp      r0, #0                   @ 0226A5D8 000050e3
    moveq    r0, #0                   @ 0226A5DC 0000a003
    popeq    {r3, pc}                 @ 0226A5E0 0880bd08
    bl       sub_0207915C             @ 0226A5E4 dc3af8eb
    add      r0, r0, #0x34            @ 0226A5E8 340080e2
    pop      {r3, pc}                 @ 0226A5EC 0880bde8
    .word    0x02278358          @ 0226A5F0

@ ======================================================================
@ sub_0226A5F4  [arm]  addr=0x0226A5F4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A5F4:
    .arm
    push     {r3, lr}                 @ 0226A5F4 08402de9
    ldr      r0, [pc, #0x18]          @ 0226A5F8 18009fe5
    ldr      r0, [r0]                 @ 0226A5FC 000090e5
    cmp      r0, #0                   @ 0226A600 000050e3
    moveq    r0, #0                   @ 0226A604 0000a003
    popeq    {r3, pc}                 @ 0226A608 0880bd08
    bl       sub_0207915C             @ 0226A60C d23af8eb
    add      r0, r0, #0x8c            @ 0226A610 8c0080e2
    pop      {r3, pc}                 @ 0226A614 0880bde8
    .word    0x02278358          @ 0226A618

@ ======================================================================
@ sub_0226A61C  [arm]  addr=0x0226A61C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A758
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A61C:
    .arm
    push     {r3, lr}                 @ 0226A61C 08402de9
    bl       task_get_current         @ 0226A620 c63af8eb
    bl       sub_0226A758             @ 0226A624 4b0000eb
    pop      {r3, pc}                 @ 0226A628 0880bde8

@ ======================================================================
@ sub_0226A62C  [arm]  addr=0x0226A62C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A690
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A62C:
    .arm
    push     {r3, lr}                 @ 0226A62C 08402de9
    bl       task_get_current         @ 0226A630 c23af8eb
    bl       sub_0226A690             @ 0226A634 150000eb
    bl       thunk_020DFEA0           @ 0226A638 18d6f9eb
    bl       sub_0208C648             @ 0226A63C 0188f8eb
    bl       sub_0208C678             @ 0226A640 0c88f8eb
    ldr      r0, [pc, #8]             @ 0226A644 08009fe5
    mov      r1, #0                   @ 0226A648 0010a0e3
    str      r1, [r0]                 @ 0226A64C 001080e5
    pop      {r3, pc}                 @ 0226A650 0880bde8
    .word    0x02278358          @ 0226A654

@ ======================================================================
@ sub_0226A658  [arm]  addr=0x0226A658 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226ADF8, sub_0226AEC4, sub_022669BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A658:
    .arm
    push     {r3, lr}                 @ 0226A658 08402de9
    mov      r2, #0                   @ 0226A65C 0020a0e3
    str      r1, [r0, #0x20]          @ 0226A660 201080e5
    str      r2, [r0, #0x1c]          @ 0226A664 1c2080e5
    str      r2, [r0, #0xe4]          @ 0226A668 e42080e5
    str      r2, [r0, #0xe8]          @ 0226A66C e82080e5
    str      r2, [r0, #0xec]          @ 0226A670 ec2080e5
    str      r2, [r0, #0xf0]          @ 0226A674 f02080e5
    bl       sub_0226ADF8             @ 0226A678 de0100eb
    bl       sub_0226AEC4             @ 0226A67C 100200eb
    bl       sub_020AD398             @ 0226A680 440bf9eb
    bl       sub_022669BC             @ 0226A684 ccf0ffeb
    mov      r0, #1                   @ 0226A688 0100a0e3
    pop      {r3, pc}                 @ 0226A68C 0880bde8

@ ======================================================================
@ sub_0226A690  [arm]  addr=0x0226A690 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226AE44, thunk_0226AEDC, sub_02266A08
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A690:
    .arm
    push     {r3, r4, r5, lr}         @ 0226A690 38402de9
    mov      r4, r0                   @ 0226A694 0040a0e1
    ldr      r0, [r4, #0xe4]          @ 0226A698 e40094e5
    cmp      r0, #0                   @ 0226A69C 000050e3
    beq      loc_0226A6E8             @ 0226A6A0 1000000a
    ldr      r0, [r0]                 @ 0226A6A4 000090e5
    cmp      r0, #0                   @ 0226A6A8 000050e3
    beq      loc_0226A6C0             @ 0226A6AC 0300000a
    bl       #0x223d1b4               @ 0226A6B0 bf4affeb
    ldr      r0, [r4, #0xe4]          @ 0226A6B4 e40094e5
    mov      r1, #0                   @ 0226A6B8 0010a0e3
    str      r1, [r0]                 @ 0226A6BC 001080e5
loc_0226A6C0:
    ldr      r5, [r4, #0xe4]          @ 0226A6C0 e45094e5
    cmp      r5, #0                   @ 0226A6C4 000055e3
    beq      loc_0226A6D0             @ 0226A6C8 0000000a
    bl       alloc_count_dec          @ 0226A6CC 973ef8eb
loc_0226A6D0:
    ldr      r0, [pc, #0x7c]          @ 0226A6D0 7c009fe5
    mov      r1, r5                   @ 0226A6D4 0510a0e1
    ldr      r0, [r0]                 @ 0226A6D8 000090e5
    bl       heap_free                @ 0226A6DC 06f8f6eb
    mov      r0, #0                   @ 0226A6E0 0000a0e3
    str      r0, [r4, #0xe4]          @ 0226A6E4 e40084e5
loc_0226A6E8:
    ldr      r5, [r4, #0xe8]          @ 0226A6E8 e85094e5
    cmp      r5, #0                   @ 0226A6EC 000055e3
    beq      loc_0226A714             @ 0226A6F0 0700000a
    beq      loc_0226A6FC             @ 0226A6F4 0000000a
    bl       alloc_count_dec          @ 0226A6F8 8c3ef8eb
loc_0226A6FC:
    ldr      r0, [pc, #0x50]          @ 0226A6FC 50009fe5
    mov      r1, r5                   @ 0226A700 0510a0e1
    ldr      r0, [r0]                 @ 0226A704 000090e5
    bl       heap_free                @ 0226A708 fbf7f6eb
    mov      r0, #0                   @ 0226A70C 0000a0e3
    str      r0, [r4, #0xe8]          @ 0226A710 e80084e5
loc_0226A714:
    ldr      r5, [r4, #0xec]          @ 0226A714 ec5094e5
    cmp      r5, #0                   @ 0226A718 000055e3
    beq      loc_0226A740             @ 0226A71C 0700000a
    beq      loc_0226A728             @ 0226A720 0000000a
    bl       alloc_count_dec          @ 0226A724 813ef8eb
loc_0226A728:
    ldr      r0, [pc, #0x24]          @ 0226A728 24009fe5
    mov      r1, r5                   @ 0226A72C 0510a0e1
    ldr      r0, [r0]                 @ 0226A730 000090e5
    bl       heap_free                @ 0226A734 f0f7f6eb
    mov      r0, #0                   @ 0226A738 0000a0e3
    str      r0, [r4, #0xec]          @ 0226A73C ec0084e5
loc_0226A740:
    bl       sub_0226AE44             @ 0226A740 bf0100eb
    bl       thunk_0226AEDC           @ 0226A744 e40100eb
    bl       sub_02266A08             @ 0226A748 aef0ffeb
    mov      r0, #1                   @ 0226A74C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0226A750 3880bde8
    .word    0x02173614          @ 0226A754

@ ======================================================================
@ sub_0226A758  [arm]  addr=0x0226A758 size=0xB0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226A758:
    .arm
    push     {r4, lr}                 @ 0226A758 10402de9
    mov      r4, r0                   @ 0226A75C 0040a0e1
    ldr      r2, [r4, #0x1c]          @ 0226A760 1c2094e5
    cmn      r2, #1                   @ 0226A764 010072e3
    moveq    r0, #1                   @ 0226A768 0100a003
    popeq    {r4, pc}                 @ 0226A76C 1080bd08
    ldr      r1, [pc, #0x44]          @ 0226A770 44109fe5 | ptr 0x022758E8
    add      r0, r4, #0x20            @ 0226A774 200084e2
    ldr      r1, [r1, r2, lsl #2]     @ 0226A778 021191e7
    blx      r1                       @ 0226A77C 31ff2fe1
    ldr      r1, [r4, #0x1c]          @ 0226A780 1c1094e5
    cmp      r1, r0                   @ 0226A784 000051e1
    movne    r1, #0                   @ 0226A788 0010a013
    strne    r0, [r4, #0x1c]          @ 0226A78C 1c008415
    strne    r1, [r4, #0x24]          @ 0226A790 24108415
    cmn      r0, #1                   @ 0226A794 010070e3
    bne      loc_0226A7B4             @ 0226A798 0500001a
    ldr      r0, [r4, #0x20]          @ 0226A79C 200094e5
    cmp      r0, #0                   @ 0226A7A0 000050e3
    bne      loc_0226A7AC             @ 0226A7A4 0000001a
    bl       sub_0208C0BC             @ 0226A7A8 4386f8eb
loc_0226A7AC:
    mov      r0, r4                   @ 0226A7AC 0400a0e1
    bl       sub_02079118             @ 0226A7B0 583af8eb
loc_0226A7B4:
    mov      r0, #1                   @ 0226A7B4 0100a0e3
    pop      {r4, pc}                 @ 0226A7B8 1080bde8
    .word    0x022758E8          @ 0226A7BC
    .word    0xE5901000          @ 0226A7C0
    .word    0xE3510001          @ 0226A7C4
    .word    0x1A000005          @ 0226A7C8
    .word    0xE3A02001          @ 0226A7CC
    .word    0xE3A01005          @ 0226A7D0
    .word    0xE580200C          @ 0226A7D4
    .word    0xE5801010          @ 0226A7D8
    .word    0xE3A00002          @ 0226A7DC
    .word    0xE12FFF1E          @ 0226A7E0
    .word    0xE3510002          @ 0226A7E4
    .word    0x13A00001          @ 0226A7E8
    .word    0x112FFF1E          @ 0226A7EC
    .word    0xE3A02000          @ 0226A7F0
    .word    0xE3A01006          @ 0226A7F4
    .word    0xE580200C          @ 0226A7F8
    .word    0xE5801010          @ 0226A7FC
    .word    0xE3A00002          @ 0226A800
    .word    0xE12FFF1E          @ 0226A804

@ ======================================================================
@ sub_0226A808  [arm]  addr=0x0226A808 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226B3C0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A808:
    .arm
    push     {r4, lr}                 @ 0226A808 10402de9
    mov      r4, r0                   @ 0226A80C 0040a0e1
    ldr      r0, [r4, #4]             @ 0226A810 040094e5
    cmp      r0, #0                   @ 0226A814 000050e3
    beq      loc_0226A828             @ 0226A818 0200000a
    cmp      r0, #0x64                @ 0226A81C 640050e3
    beq      loc_0226A844             @ 0226A820 0700000a
    b        loc_0226A86C             @ 0226A824 100000ea
loc_0226A828:
    add      r0, r4, #8               @ 0226A828 080084e2
    add      r1, r4, #0xc             @ 0226A82C 0c1084e2
    add      r2, r4, #0x10            @ 0226A830 102084e2
    bl       sub_0226B3C0             @ 0226A834 e10200eb
    mov      r0, #0x64                @ 0226A838 6400a0e3
    str      r0, [r4, #4]             @ 0226A83C 040084e5
    b        loc_0226A86C             @ 0226A840 090000ea
loc_0226A844:
    ldr      r0, [r4, #8]             @ 0226A844 080094e5
    cmp      r0, #0                   @ 0226A848 000050e3
    beq      loc_0226A86C             @ 0226A84C 0600000a
    cmp      r0, #1                   @ 0226A850 010050e3
    moveq    r0, #4                   @ 0226A854 0400a003
    popeq    {r4, pc}                 @ 0226A858 1080bd08
    cmp      r0, #2                   @ 0226A85C 020050e3
    mvnne    r0, #0                   @ 0226A860 0000e013
    moveq    r0, #2                   @ 0226A864 0200a003
    pop      {r4, pc}                 @ 0226A868 1080bde8
loc_0226A86C:
    mov      r0, #1                   @ 0226A86C 0100a0e3
    pop      {r4, pc}                 @ 0226A870 1080bde8

@ ======================================================================
@ sub_0226A874  [arm]  addr=0x0226A874 size=0xF0  category=unknown
@   - Contains a loop
@   - Calls: sub_0226C750, sub_0226E320, sub_0226A4FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A874:
    .arm
    push     {r3, r4, lr}             @ 0226A874 18402de9
    sub      sp, sp, #4               @ 0226A878 04d04de2
    mov      r4, r0                   @ 0226A87C 0040a0e1
    ldr      r0, [r4, #4]             @ 0226A880 040094e5
    cmp      r0, #0                   @ 0226A884 000050e3
    beq      loc_0226A8A0             @ 0226A888 0400000a
    cmp      r0, #0x64                @ 0226A88C 640050e3
    beq      loc_0226A90C             @ 0226A890 1d00000a
    cmp      r0, #0xc8                @ 0226A894 c80050e3
    beq      loc_0226A944             @ 0226A898 2900000a
    b        loc_0226A958             @ 0226A89C 2d0000ea
loc_0226A8A0:
    bl       sub_0208C660             @ 0226A8A0 6e87f8eb
    bl       sub_0208C690             @ 0226A8A4 7987f8eb
    ldr      r1, [r4, #0xc]           @ 0226A8A8 0c1094e5
    cmp      r1, #0                   @ 0226A8AC 000051e3
    bne      loc_0226A8D8             @ 0226A8B0 0800001a
    add      r0, r4, #0x6c            @ 0226A8B4 6c0084e2
    str      r0, [sp]                 @ 0226A8B8 00008de5
    ldr      r2, [r4, #0x10]          @ 0226A8BC 102094e5
    add      r0, r4, #8               @ 0226A8C0 080084e2
    add      r3, r4, #0x14            @ 0226A8C4 143084e2
    bl       sub_0226C750             @ 0226A8C8 a00700eb
loc_0226A8CC:
    mov      r0, #0x64                @ 0226A8CC 6400a0e3
    str      r0, [r4, #4]             @ 0226A8D0 040084e5
    b        loc_0226A958             @ 0226A8D4 1f0000ea
loc_0226A8D8:
    sub      r0, r1, #1               @ 0226A8D8 010041e2
    cmp      r0, #1                   @ 0226A8DC 010050e3
    bhi      loc_0226A900             @ 0226A8E0 0600008a
    add      r0, r4, #0x6c            @ 0226A8E4 6c0084e2
    str      r0, [sp]                 @ 0226A8E8 00008de5
    ldr      r2, [r4, #0x10]          @ 0226A8EC 102094e5
    add      r0, r4, #8               @ 0226A8F0 080084e2
    add      r3, r4, #0x14            @ 0226A8F4 143084e2
    bl       sub_0226E320             @ 0226A8F8 880e00eb
    b        loc_0226A8CC             @ 0226A8FC f2ffffea
loc_0226A900:
    add      sp, sp, #4               @ 0226A900 04d08de2
    mov      r0, #4                   @ 0226A904 0400a0e3
    pop      {r3, r4, pc}             @ 0226A908 1880bde8
loc_0226A90C:
    ldr      r0, [r4, #8]             @ 0226A90C 080094e5
    cmp      r0, #0                   @ 0226A910 000050e3
    beq      loc_0226A958             @ 0226A914 0f00000a
    cmp      r0, #2                   @ 0226A918 020050e3
    addeq    sp, sp, #4               @ 0226A91C 04d08d02
    moveq    r0, #4                   @ 0226A920 0400a003
    popeq    {r3, r4, pc}             @ 0226A924 1880bd08
    cmp      r0, #1                   @ 0226A928 010050e3
    moveq    r0, #0xc8                @ 0226A92C c800a003
    streq    r0, [r4, #4]             @ 0226A930 04008405
    beq      loc_0226A958             @ 0226A934 0700000a
    add      sp, sp, #4               @ 0226A938 04d08de2
    mvn      r0, #0                   @ 0226A93C 0000e0e3
    pop      {r3, r4, pc}             @ 0226A940 1880bde8
loc_0226A944:
    ldr      r0, [r4, #0xc]           @ 0226A944 0c0094e5
    ldr      r1, [r4, #0x10]          @ 0226A948 101094e5
    bl       sub_0226A4FC             @ 0226A94C eafeffeb
    add      sp, sp, #4               @ 0226A950 04d08de2
    pop      {r3, r4, pc}             @ 0226A954 1880bde8
loc_0226A958:
    mov      r0, #2                   @ 0226A958 0200a0e3
    add      sp, sp, #4               @ 0226A95C 04d08de2
    pop      {r3, r4, pc}             @ 0226A960 1880bde8

@ ======================================================================
@ sub_0226A964  [arm]  addr=0x0226A964 size=0xEC  category=unknown
@   - Contains a loop
@   - Calls: sub_02266FA8, sub_0226C880, sub_0226E3D0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226A964:
    .arm
    push     {r4, lr}                 @ 0226A964 10402de9
    mov      r4, r0                   @ 0226A968 0040a0e1
    ldr      r0, [r4, #4]             @ 0226A96C 040094e5
    cmp      r0, #0                   @ 0226A970 000050e3
    beq      loc_0226A984             @ 0226A974 0200000a
    cmp      r0, #0x64                @ 0226A978 640050e3
    beq      loc_0226A9DC             @ 0226A97C 1600000a
    b        loc_0226AA40             @ 0226A980 2e0000ea
loc_0226A984:
    bl       sub_02266FA8             @ 0226A984 87f1ffeb
    ldr      r1, [r4, #0xc]           @ 0226A988 0c1094e5
    mov      r2, #1                   @ 0226A98C 0120a0e3
    str      r0, [r4, #0xd0]          @ 0226A990 d00084e5
    str      r2, [r4, #8]             @ 0226A994 082084e5
    cmp      r1, #0                   @ 0226A998 000051e3
    bne      loc_0226A9B8             @ 0226A99C 0500001a
    ldr      r2, [r4, #0x10]          @ 0226A9A0 102094e5
    add      r0, r4, #8               @ 0226A9A4 080084e2
    bl       sub_0226C880             @ 0226A9A8 b40700eb
loc_0226A9AC:
    mov      r0, #0x64                @ 0226A9AC 6400a0e3
    str      r0, [r4, #4]             @ 0226A9B0 040084e5
    b        loc_0226AA40             @ 0226A9B4 210000ea
loc_0226A9B8:
    sub      r0, r1, #1               @ 0226A9B8 010041e2
    cmp      r0, #1                   @ 0226A9BC 010050e3
    bhi      loc_0226A9D4             @ 0226A9C0 0300008a
    ldr      r2, [r4, #0x10]          @ 0226A9C4 102094e5
    add      r0, r4, #8               @ 0226A9C8 080084e2
    bl       sub_0226E3D0             @ 0226A9CC 7f0e00eb
    b        loc_0226A9AC             @ 0226A9D0 f5ffffea
loc_0226A9D4:
    mov      r0, #4                   @ 0226A9D4 0400a0e3
    pop      {r4, pc}                 @ 0226A9D8 1080bde8
loc_0226A9DC:
    ldr      r0, [r4, #8]             @ 0226A9DC 080094e5
    cmp      r0, #0                   @ 0226A9E0 000050e3
    beq      loc_0226AA40             @ 0226A9E4 1500000a
    bl       sub_0208C648             @ 0226A9E8 1687f8eb
    bl       sub_0208C678             @ 0226A9EC 2187f8eb
    ldr      r0, [r4, #8]             @ 0226A9F0 080094e5
    cmp      r0, #1                   @ 0226A9F4 010050e3
    bne      loc_0226AA38             @ 0226A9F8 0e00001a
    ldr      r0, [r4, #0xd0]          @ 0226A9FC d00094e5
    cmp      r0, #0                   @ 0226AA00 000050e3
    bne      loc_0226AA30             @ 0226AA04 0900001a
    ldr      r0, [r4, #0x10]          @ 0226AA08 100094e5
    cmp      r0, #1                   @ 0226AA0C 010050e3
    moveq    r0, #7                   @ 0226AA10 0700a003
    popeq    {r4, pc}                 @ 0226AA14 1080bd08
    cmp      r0, #4                   @ 0226AA18 040050e3
    moveq    r0, #0xa                 @ 0226AA1C 0a00a003
    popeq    {r4, pc}                 @ 0226AA20 1080bd08
    cmp      r0, #6                   @ 0226AA24 060050e3
    moveq    r0, #0xc                 @ 0226AA28 0c00a003
    popeq    {r4, pc}                 @ 0226AA2C 1080bd08
loc_0226AA30:
    mov      r0, #4                   @ 0226AA30 0400a0e3
    pop      {r4, pc}                 @ 0226AA34 1080bde8
loc_0226AA38:
    mov      r0, #4                   @ 0226AA38 0400a0e3
    pop      {r4, pc}                 @ 0226AA3C 1080bde8
loc_0226AA40:
    mov      r0, #3                   @ 0226AA40 0300a0e3
    pop      {r4, pc}                 @ 0226AA44 1080bde8
    .word    0xE3E00000          @ 0226AA48
    .word    0xE12FFF1E          @ 0226AA4C

@ ======================================================================
@ sub_0226AA50  [arm]  addr=0x0226AA50 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02266FA8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226AA50:
    .arm
    push     {r3, lr}                 @ 0226AA50 08402de9
    ldr      r1, [r0, #4]             @ 0226AA54 041090e5
    cmp      r1, #0                   @ 0226AA58 000051e3
    beq      loc_0226AA6C             @ 0226AA5C 0200000a
    cmp      r1, #0x64                @ 0226AA60 640051e3
    beq      loc_0226AA78             @ 0226AA64 0300000a
    b        loc_0226AA98             @ 0226AA68 0a0000ea
loc_0226AA6C:
    mov      r1, #0x64                @ 0226AA6C 6410a0e3
    str      r1, [r0, #4]             @ 0226AA70 041080e5
    b        loc_0226AA98             @ 0226AA74 070000ea
loc_0226AA78:
    bl       thunk_0207A3C0           @ 0226AA78 503ef8eb
    tst      r0, #1                   @ 0226AA7C 010010e3
    movne    r0, #3                   @ 0226AA80 0300a013
    popne    {r3, pc}                 @ 0226AA84 0880bd18
    bl       sub_02266FA8             @ 0226AA88 46f1ffeb
    cmp      r0, #0                   @ 0226AA8C 000050e3
    movne    r0, #3                   @ 0226AA90 0300a013
    popne    {r3, pc}                 @ 0226AA94 0880bd18
loc_0226AA98:
    mov      r0, #0xd                 @ 0226AA98 0d00a0e3
    pop      {r3, pc}                 @ 0226AA9C 0880bde8

@ ======================================================================
@ sub_0226AAA0  [arm]  addr=0x0226AAA0 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226FCB8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226AAA0:
    .arm
    push     {r4, lr}                 @ 0226AAA0 10402de9
    mov      r4, r0                   @ 0226AAA4 0040a0e1
    ldr      r0, [r4, #4]             @ 0226AAA8 040094e5
    cmp      r0, #0                   @ 0226AAAC 000050e3
    beq      loc_0226AAC0             @ 0226AAB0 0200000a
    cmp      r0, #0x64                @ 0226AAB4 640050e3
    beq      loc_0226AAD4             @ 0226AAB8 0500000a
    b        loc_0226AAE4             @ 0226AABC 080000ea
loc_0226AAC0:
    add      r0, r4, #8               @ 0226AAC0 080084e2
    bl       sub_0226FCB8             @ 0226AAC4 7b1400eb
    mov      r0, #0x64                @ 0226AAC8 6400a0e3
    str      r0, [r4, #4]             @ 0226AACC 040084e5
    b        loc_0226AAE4             @ 0226AAD0 030000ea
loc_0226AAD4:
    ldr      r0, [r4, #8]             @ 0226AAD4 080094e5
    cmp      r0, #0                   @ 0226AAD8 000050e3
    movne    r0, #3                   @ 0226AADC 0300a013
    popne    {r4, pc}                 @ 0226AAE0 1080bd18
loc_0226AAE4:
    mov      r0, #5                   @ 0226AAE4 0500a0e3
    pop      {r4, pc}                 @ 0226AAE8 1080bde8

@ ======================================================================
@ sub_0226AAEC  [arm]  addr=0x0226AAEC size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02270144
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226AAEC:
    .arm
    push     {r4, r5, r6, lr}         @ 0226AAEC 70402de9
    mov      r4, r0                   @ 0226AAF0 0040a0e1
    ldr      r0, [r4, #4]             @ 0226AAF4 040094e5
    cmp      r0, #0                   @ 0226AAF8 000050e3
    beq      loc_0226AB0C             @ 0226AAFC 0200000a
    cmp      r0, #0x64                @ 0226AB00 640050e3
    beq      loc_0226AB70             @ 0226AB04 1900000a
    b        loc_0226AB80             @ 0226AB08 1c0000ea
loc_0226AB0C:
    ldr      r0, [pc, #0x74]          @ 0226AB0C 74009fe5
    ldr      r1, [pc, #0x74]          @ 0226AB10 74109fe5
    ldr      r0, [r0]                 @ 0226AB14 000090e5
    mov      r2, #4                   @ 0226AB18 0420a0e3
    bl       heap_alloc               @ 0226AB1C eaf6f6eb
    movs     r6, r0                   @ 0226AB20 0060b0e1
    beq      loc_0226AB2C             @ 0226AB24 0000000a
    bl       alloc_count_inc          @ 0226AB28 7a3df8eb
loc_0226AB2C:
    mov      r5, #0                   @ 0226AB2C 0050a0e3
    ldr      r2, [pc, #0x54]          @ 0226AB30 54209fe5
    mov      r0, r6                   @ 0226AB34 0600a0e1
    mov      r1, r5                   @ 0226AB38 0510a0e1
    str      r6, [r4, #0xc4]          @ 0226AB3C c46084e5
    bl       mi_cpu_fill8             @ 0226AB40 1075f6eb
    ldr      r0, [r4, #0xc4]          @ 0226AB44 c40094e5
    str      r5, [r0]                 @ 0226AB48 005080e5
    bl       #0x223d0dc               @ 0226AB4C 6249ffeb
    ldr      r1, [r4, #0xc4]          @ 0226AB50 c41094e5
    str      r0, [r1]                 @ 0226AB54 000081e5
    ldr      r1, [r4, #0xc4]          @ 0226AB58 c41094e5
    add      r0, r4, #8               @ 0226AB5C 080084e2
    bl       sub_02270144             @ 0226AB60 771500eb
    mov      r0, #0x64                @ 0226AB64 6400a0e3
    str      r0, [r4, #4]             @ 0226AB68 040084e5
    b        loc_0226AB80             @ 0226AB6C 030000ea
loc_0226AB70:
    ldr      r0, [r4, #8]             @ 0226AB70 080094e5
    cmp      r0, #0                   @ 0226AB74 000050e3
    movne    r0, #3                   @ 0226AB78 0300a013
    popne    {r4, r5, r6, pc}         @ 0226AB7C 7080bd18
loc_0226AB80:
    mov      r0, #6                   @ 0226AB80 0600a0e3
    pop      {r4, r5, r6, pc}         @ 0226AB84 7080bde8
    .word    0x02173614          @ 0226AB88
    .word    0x00001620          @ 0226AB8C

@ ======================================================================
@ sub_0226AB90  [arm]  addr=0x0226AB90 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226AB90:
    .arm
    push     {r4, lr}                 @ 0226AB90 10402de9
    mov      r4, r0                   @ 0226AB94 0040a0e1
    ldr      r0, [r4, #4]             @ 0226AB98 040094e5
    cmp      r0, #0                   @ 0226AB9C 000050e3
    beq      loc_0226ABB0             @ 0226ABA0 0200000a
    cmp      r0, #0x64                @ 0226ABA4 640050e3
    beq      loc_0226ABC8             @ 0226ABA8 0600000a
    b        loc_0226ABD8             @ 0226ABAC 090000ea
loc_0226ABB0:
    ldr      r0, [r4, #0xc4]          @ 0226ABB0 c40094e5
    add      r0, r0, #4               @ 0226ABB4 040080e2
    bl       #0x223bc00               @ 0226ABB8 1044ffeb
    mov      r0, #0x64                @ 0226ABBC 6400a0e3
    str      r0, [r4, #4]             @ 0226ABC0 040084e5
    b        loc_0226ABD8             @ 0226ABC4 030000ea
loc_0226ABC8:
    bl       #0x223d0c0               @ 0226ABC8 3c49ffeb
    cmp      r0, #0                   @ 0226ABCC 000050e3
    movne    r0, #4                   @ 0226ABD0 0400a013
    popne    {r4, pc}                 @ 0226ABD4 1080bd18
loc_0226ABD8:
    mov      r0, #7                   @ 0226ABD8 0700a0e3
    pop      {r4, pc}                 @ 0226ABDC 1080bde8

@ ======================================================================
@ sub_0226ABE0  [arm]  addr=0x0226ABE0 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_022702AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226ABE0:
    .arm
    push     {r4, lr}                 @ 0226ABE0 10402de9
    mov      r4, r0                   @ 0226ABE4 0040a0e1
    ldr      r0, [r4, #4]             @ 0226ABE8 040094e5
    cmp      r0, #0                   @ 0226ABEC 000050e3
    beq      loc_0226AC00             @ 0226ABF0 0200000a
    cmp      r0, #0x64                @ 0226ABF4 640050e3
    beq      loc_0226AC14             @ 0226ABF8 0500000a
    b        loc_0226AC24             @ 0226ABFC 080000ea
loc_0226AC00:
    add      r0, r4, #8               @ 0226AC00 080084e2
    bl       format_022702AC          @ 0226AC04 a81500eb
    mov      r0, #0x64                @ 0226AC08 6400a0e3
    str      r0, [r4, #4]             @ 0226AC0C 040084e5
    b        loc_0226AC24             @ 0226AC10 030000ea
loc_0226AC14:
    ldr      r0, [r4, #8]             @ 0226AC14 080094e5
    cmp      r0, #0                   @ 0226AC18 000050e3
    movne    r0, #3                   @ 0226AC1C 0300a013
    popne    {r4, pc}                 @ 0226AC20 1080bd18
loc_0226AC24:
    mov      r0, #8                   @ 0226AC24 0800a0e3
    pop      {r4, pc}                 @ 0226AC28 1080bde8

@ ======================================================================
@ sub_0226AC2C  [arm]  addr=0x0226AC2C size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_022703E4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226AC2C:
    .arm
    push     {r3, r4, r5, lr}         @ 0226AC2C 38402de9
    mov      r5, r0                   @ 0226AC30 0050a0e1
    ldr      r0, [r5, #4]             @ 0226AC34 040095e5
    cmp      r0, #0                   @ 0226AC38 000050e3
    beq      loc_0226AC4C             @ 0226AC3C 0200000a
    cmp      r0, #0x64                @ 0226AC40 640050e3
    beq      loc_0226ACA4             @ 0226AC44 1600000a
    b        loc_0226ACB4             @ 0226AC48 190000ea
loc_0226AC4C:
    ldr      r0, [r5, #0x10]          @ 0226AC4C 100095e5
    cmp      r0, #4                   @ 0226AC50 040050e3
    bne      loc_0226AC8C             @ 0226AC54 0c00001a
    ldr      r0, [pc, #0x5c]          @ 0226AC58 5c009fe5
    mov      r1, #0xf4                @ 0226AC5C f410a0e3
    ldr      r0, [r0]                 @ 0226AC60 000090e5
    mov      r2, #4                   @ 0226AC64 0420a0e3
    bl       heap_alloc               @ 0226AC68 97f6f6eb
    movs     r4, r0                   @ 0226AC6C 0040b0e1
    beq      loc_0226AC78             @ 0226AC70 0000000a
    bl       alloc_count_inc          @ 0226AC74 273df8eb
loc_0226AC78:
    mov      r0, r4                   @ 0226AC78 0400a0e1
    mov      r1, #0                   @ 0226AC7C 0010a0e3
    mov      r2, #0xf4                @ 0226AC80 f420a0e3
    str      r4, [r5, #0xc8]          @ 0226AC84 c84085e5
    bl       mi_cpu_fill8             @ 0226AC88 be74f6eb
loc_0226AC8C:
    ldr      r1, [r5, #0xc8]          @ 0226AC8C c81095e5
    add      r0, r5, #8               @ 0226AC90 080085e2
    bl       format_022703E4          @ 0226AC94 d21500eb
    mov      r0, #0x64                @ 0226AC98 6400a0e3
    str      r0, [r5, #4]             @ 0226AC9C 040085e5
    b        loc_0226ACB4             @ 0226ACA0 030000ea
loc_0226ACA4:
    ldr      r0, [r5, #8]             @ 0226ACA4 080095e5
    cmp      r0, #0                   @ 0226ACA8 000050e3
    movne    r0, #3                   @ 0226ACAC 0300a013
    popne    {r3, r4, r5, pc}         @ 0226ACB0 3880bd18
loc_0226ACB4:
    mov      r0, #9                   @ 0226ACB4 0900a0e3
    pop      {r3, r4, r5, pc}         @ 0226ACB8 3880bde8
    .word    0x02173614          @ 0226ACBC

@ ======================================================================
@ sub_0226ACC0  [arm]  addr=0x0226ACC0 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226ACC0:
    .arm
    push     {r4, lr}                 @ 0226ACC0 10402de9
    mov      r4, r0                   @ 0226ACC4 0040a0e1
    ldr      r0, [r4, #4]             @ 0226ACC8 040094e5
    cmp      r0, #0                   @ 0226ACCC 000050e3
    beq      loc_0226ACE0             @ 0226ACD0 0200000a
    cmp      r0, #0x64                @ 0226ACD4 640050e3
    beq      loc_0226AD08             @ 0226ACD8 0a00000a
    b        loc_0226AD18             @ 0226ACDC 0d0000ea
loc_0226ACE0:
    ldr      r0, [r4, #0xc8]          @ 0226ACE0 c80094e5
    ldr      r1, [r0, #0xf0]          @ 0226ACE4 f01090e5
    cmp      r1, #0                   @ 0226ACE8 000051e3
    moveq    r0, #4                   @ 0226ACEC 0400a003
    popeq    {r4, pc}                 @ 0226ACF0 1080bd08
    add      r1, r0, #0x78            @ 0226ACF4 781080e2
    bl       sub_021035AC             @ 0226ACF8 2b62faeb
    mov      r0, #0x64                @ 0226ACFC 6400a0e3
    str      r0, [r4, #4]             @ 0226AD00 040084e5
    b        loc_0226AD18             @ 0226AD04 030000ea
loc_0226AD08:
    bl       #0x2103600               @ 0226AD08 3c62faeb
    cmp      r0, #0                   @ 0226AD0C 000050e3
    movne    r0, #4                   @ 0226AD10 0400a013
    popne    {r4, pc}                 @ 0226AD14 1080bd18
loc_0226AD18:
    mov      r0, #0xa                 @ 0226AD18 0a00a0e3
    pop      {r4, pc}                 @ 0226AD1C 1080bde8

@ ======================================================================
@ sub_0226AD20  [arm]  addr=0x0226AD20 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02273688
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226AD20:
    .arm
    push     {r3, r4, r5, lr}         @ 0226AD20 38402de9
    mov      r5, r0                   @ 0226AD24 0050a0e1
    ldr      r0, [r5, #4]             @ 0226AD28 040095e5
    cmp      r0, #0                   @ 0226AD2C 000050e3
    beq      loc_0226AD40             @ 0226AD30 0200000a
    cmp      r0, #0x64                @ 0226AD34 640050e3
    beq      loc_0226AD8C             @ 0226AD38 1300000a
    b        loc_0226AD9C             @ 0226AD3C 160000ea
loc_0226AD40:
    ldr      r0, [pc, #0x5c]          @ 0226AD40 5c009fe5
    mov      r1, #0x1c                @ 0226AD44 1c10a0e3
    ldr      r0, [r0]                 @ 0226AD48 000090e5
    mov      r2, #4                   @ 0226AD4C 0420a0e3
    bl       heap_alloc               @ 0226AD50 5df6f6eb
    movs     r4, r0                   @ 0226AD54 0040b0e1
    beq      loc_0226AD60             @ 0226AD58 0000000a
    bl       alloc_count_inc          @ 0226AD5C ed3cf8eb
loc_0226AD60:
    mov      r0, r4                   @ 0226AD60 0400a0e1
    str      r4, [r5, #0xcc]          @ 0226AD64 cc4085e5
    mov      r1, #0                   @ 0226AD68 0010a0e3
    mov      r2, #0x1c                @ 0226AD6C 1c20a0e3
    bl       mi_cpu_fill8             @ 0226AD70 8474f6eb
    ldr      r1, [r5, #0xcc]          @ 0226AD74 cc1095e5
    add      r0, r5, #8               @ 0226AD78 080085e2
    bl       sub_02273688             @ 0226AD7C 412200eb
    mov      r0, #0x64                @ 0226AD80 6400a0e3
    str      r0, [r5, #4]             @ 0226AD84 040085e5
    b        loc_0226AD9C             @ 0226AD88 030000ea
loc_0226AD8C:
    ldr      r0, [r5, #8]             @ 0226AD8C 080095e5
    cmp      r0, #0                   @ 0226AD90 000050e3
    movne    r0, #3                   @ 0226AD94 0300a013
    popne    {r3, r4, r5, pc}         @ 0226AD98 3880bd18
loc_0226AD9C:
    mov      r0, #0xb                 @ 0226AD9C 0b00a0e3
    pop      {r3, r4, r5, pc}         @ 0226ADA0 3880bde8
    .word    0x02173614          @ 0226ADA4

@ ======================================================================
@ sub_0226ADA8  [arm]  addr=0x0226ADA8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02273B8C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226ADA8:
    .arm
    push     {r4, lr}                 @ 0226ADA8 10402de9
    mov      r4, r0                   @ 0226ADAC 0040a0e1
    ldr      r0, [r4, #4]             @ 0226ADB0 040094e5
    cmp      r0, #0                   @ 0226ADB4 000050e3
    beq      loc_0226ADC8             @ 0226ADB8 0200000a
    cmp      r0, #0x64                @ 0226ADBC 640050e3
    beq      loc_0226ADE0             @ 0226ADC0 0600000a
    b        loc_0226ADF0             @ 0226ADC4 090000ea
loc_0226ADC8:
    ldr      r1, [r4, #0xcc]          @ 0226ADC8 cc1094e5
    add      r0, r4, #8               @ 0226ADCC 080084e2
    bl       sub_02273B8C             @ 0226ADD0 6d2300eb
    mov      r0, #0x64                @ 0226ADD4 6400a0e3
    str      r0, [r4, #4]             @ 0226ADD8 040084e5
    b        loc_0226ADF0             @ 0226ADDC 030000ea
loc_0226ADE0:
    ldr      r0, [r4, #8]             @ 0226ADE0 080094e5
    cmp      r0, #0                   @ 0226ADE4 000050e3
    movne    r0, #4                   @ 0226ADE8 0400a013
    popne    {r4, pc}                 @ 0226ADEC 1080bd18
loc_0226ADF0:
    mov      r0, #0xc                 @ 0226ADF0 0c00a0e3
    pop      {r4, pc}                 @ 0226ADF4 1080bde8

@ ======================================================================
@ sub_0226ADF8  [arm]  addr=0x0226ADF8 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226ADF8:
    .arm
    push     {r3, lr}                 @ 0226ADF8 08402de9
    ldr      r0, [pc, #0x38]          @ 0226ADFC 38009fe5
    ldr      r0, [r0]                 @ 0226AE00 000090e5
    cmp      r0, #0                   @ 0226AE04 000050e3
    bne      loc_0226AE28             @ 0226AE08 0600001a
    bl       msg_alloc_slot           @ 0226AE0C edeaf8eb
    ldr      ip, [pc, #0x28]          @ 0226AE10 28c09fe5 | ptr 0x02275920
    mov      r1, #1                   @ 0226AE14 0110a0e3
    mov      r2, #0xa                 @ 0226AE18 0a20a0e3
    mov      r3, #0                   @ 0226AE1C 0030a0e3
    str      r0, [ip]                 @ 0226AE20 00008ce5
    bl       msg_load_pack            @ 0226AE24 0beaf8eb
loc_0226AE28:
    ldr      r0, [pc, #0xc]           @ 0226AE28 0c009fe5
    ldr      r1, [r0]                 @ 0226AE2C 001090e5
    add      r1, r1, #1               @ 0226AE30 011081e2
    str      r1, [r0]                 @ 0226AE34 001080e5
    pop      {r3, pc}                 @ 0226AE38 0880bde8
    .word    0x0227835C          @ 0226AE3C
    .word    0x02275920          @ 0226AE40

@ ======================================================================
@ sub_0226AE44  [arm]  addr=0x0226AE44 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226AE44:
    .arm
    push     {r4, lr}                 @ 0226AE44 10402de9
    ldr      r0, [pc, #0x24]          @ 0226AE48 24009fe5
    ldr      r1, [r0]                 @ 0226AE4C 001090e5
    subs     r1, r1, #1               @ 0226AE50 011051e2
    str      r1, [r0]                 @ 0226AE54 001080e5
    popne    {r4, pc}                 @ 0226AE58 1080bd18
    ldr      r4, [pc, #0x14]          @ 0226AE5C 14409fe5 | ptr 0x02275920
    ldr      r0, [r4]                 @ 0226AE60 000094e5
    bl       msg_free_slot            @ 0226AE64 6beaf8eb
    mvn      r0, #0                   @ 0226AE68 0000e0e3
    str      r0, [r4]                 @ 0226AE6C 000084e5
    pop      {r4, pc}                 @ 0226AE70 1080bde8
    .word    0x0227835C          @ 0226AE74
    .word    0x02275920          @ 0226AE78

@ ======================================================================
@ sub_0226AE7C  [arm]  addr=0x0226AE7C size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 26 known site(s)
@ ======================================================================
sub_0226AE7C:
    .arm
    push     {r3, lr}                 @ 0226AE7C 08402de9
    ldr      r2, [pc, #0x34]          @ 0226AE80 34209fe5
    mov      r1, r0                   @ 0226AE84 0010a0e1
    ldr      r0, [r2]                 @ 0226AE88 000092e5
    cmp      r0, #0                   @ 0226AE8C 000050e3
    beq      loc_0226AEA8             @ 0226AE90 0400000a
    ldr      r0, [pc, #0x24]          @ 0226AE94 24009fe5 | ptr 0x02275920
    ldr      r0, [r0]                 @ 0226AE98 000090e5
    cmp      r0, #0                   @ 0226AE9C 000050e3
    cmpge    r1, #0                   @ 0226AEA0 000051a3
    bge      loc_0226AEB4             @ 0226AEA4 020000aa
loc_0226AEA8:
    mov      r0, #0                   @ 0226AEA8 0000a0e3
    bl       sub_02106474             @ 0226AEAC 706dfaeb
    pop      {r3, pc}                 @ 0226AEB0 0880bde8
loc_0226AEB4:
    bl       msg_get_string           @ 0226AEB4 6ceaf8eb
    pop      {r3, pc}                 @ 0226AEB8 0880bde8
    .word    0x0227835C          @ 0226AEBC
    .word    0x02275920          @ 0226AEC0

@ ======================================================================
@ sub_0226AEC4  [arm]  addr=0x0226AEC4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226AEC4:
    .arm
    push     {r3, lr}                 @ 0226AEC4 08402de9
    bl       sub_0208BF10             @ 0226AEC8 1084f8eb
    mov      r0, #0x1b                @ 0226AECC 1b00a0e3
    bl       sub_0208BE88             @ 0226AED0 ec83f8eb
    bl       sub_0208BEB4             @ 0226AED4 f683f8eb
    pop      {r3, pc}                 @ 0226AED8 0880bde8

@ ======================================================================
@ thunk_0226AEDC  [arm]  addr=0x0226AEDC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0226AEDC:
    .arm
    ldr      ip, [pc]                 @ 0226AEDC 00c09fe5 | func pointer
    bx       ip                       @ 0226AEE0 1cff2fe1
    .word    0x0208BF10          @ 0226AEE4

@ ======================================================================
@ sub_0226AEE8  [arm]  addr=0x0226AEE8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226AEE8:
    .arm
    cmp      r0, #0                   @ 0226AEE8 000050e3
    moveq    r0, #0x380               @ 0226AEEC 0e0da003
    bxeq     lr                       @ 0226AEF0 1eff2f01
    cmp      r0, #1                   @ 0226AEF4 010050e3
    ldreq    r0, [pc, #4]             @ 0226AEF8 04009f05
    movne    r0, #0x200               @ 0226AEFC 020ca013
    bx       lr                       @ 0226AF00 1eff2fe1
    .word    0x00003160          @ 0226AF04

@ ======================================================================
@ sub_0226AF08  [arm]  addr=0x0226AF08 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02266B00
@   - Called from 2 known site(s)
@ ======================================================================
sub_0226AF08:
    .arm
    push     {r4, r5, r6, lr}         @ 0226AF08 70402de9
    sub      sp, sp, #0x20            @ 0226AF0C 20d04de2
    mov      r6, r0                   @ 0226AF10 0060a0e1
    bl       get_player_name_ptr      @ 0226AF14 df0af9eb
    mov      r5, #0                   @ 0226AF18 0050a0e3
    mov      r4, r0                   @ 0226AF1C 0040a0e1
    mov      r0, r6                   @ 0226AF20 0600a0e1
    mov      r1, r5                   @ 0226AF24 0510a0e1
    mov      r2, #0x58                @ 0226AF28 5820a0e3
    bl       mi_cpu_fill8             @ 0226AF2C 1574f6eb
    bl       #0x20adaac               @ 0226AF30 dd0af9eb
    str      r0, [r6]                 @ 0226AF34 000086e5
    add      r0, r6, #6               @ 0226AF38 060086e2
    mov      r1, #8                   @ 0226AF3C 0810a0e3
    mov      r2, r4                   @ 0226AF40 0420a0e1
    bl       sub_02266B00             @ 0226AF44 edeeffeb
    mov      r1, r4                   @ 0226AF48 0410a0e1
    add      r4, sp, #0               @ 0226AF4C 00408de2
    strh     r0, [r6, #4]             @ 0226AF50 b400c6e1
    mov      r0, r5                   @ 0226AF54 0500a0e1
    mov      r3, #0x10                @ 0226AF58 1030a0e3
    mov      r2, r4                   @ 0226AF5C 0420a0e1
    bl       sub_020E9B74             @ 0226AF60 03fbf9eb
    mov      r0, r5                   @ 0226AF64 0500a0e1
    mov      r1, r5                   @ 0226AF68 0510a0e1
    mov      r2, r5                   @ 0226AF6C 0520a0e1
    bl       sub_020AD2D4             @ 0226AF70 d708f9eb
    str      r0, [sp, #0x10]          @ 0226AF74 10008de5
    bl       sub_020AD884             @ 0226AF78 410af9eb
    str      r0, [sp, #0x14]          @ 0226AF7C 14008de5
    bl       sub_020AD930             @ 0226AF80 6a0af9eb
    strh     r0, [sp, #0x18]          @ 0226AF84 b801cde1
    bl       #0x20af10c               @ 0226AF88 5f10f9eb
    strh     r0, [sp, #0x1a]          @ 0226AF8C ba01cde1
    bl       #0x20af0cc               @ 0226AF90 4d10f9eb
    strh     r0, [sp, #0x1c]          @ 0226AF94 bc01cde1
    bl       #0x20af0ec               @ 0226AF98 5310f9eb
    strh     r0, [sp, #0x1e]          @ 0226AF9C be01cde1
    add      r1, r6, #0x18            @ 0226AFA0 181086e2
    mov      r0, r4                   @ 0226AFA4 0400a0e1
    mov      r2, #0x20                @ 0226AFA8 2020a0e3
    bl       mi_cpu_copy8             @ 0226AFAC 5374f6eb
    add      sp, sp, #0x20            @ 0226AFB0 20d08de2
    pop      {r4, r5, r6, pc}         @ 0226AFB4 7080bde8

@ ======================================================================
@ sub_0226AFB8  [arm]  addr=0x0226AFB8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A5CC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226AFB8:
    .arm
    push     {r3, lr}                 @ 0226AFB8 08402de9
    bl       sub_0226A5CC             @ 0226AFBC 82fdffeb
    cmp      r0, #0                   @ 0226AFC0 000050e3
    addne    r0, r0, #0x18            @ 0226AFC4 18008012
    moveq    r0, #0                   @ 0226AFC8 0000a003
    pop      {r3, pc}                 @ 0226AFCC 0880bde8

@ ======================================================================
@ sub_0226AFD0  [arm]  addr=0x0226AFD0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226A5F4
@   - Called from 4 known site(s)
@ ======================================================================
sub_0226AFD0:
    .arm
    push     {r3, lr}                 @ 0226AFD0 08402de9
    bl       sub_0226A5F4             @ 0226AFD4 86fdffeb
    cmp      r0, #0                   @ 0226AFD8 000050e3
    addne    r0, r0, #0x18            @ 0226AFDC 18008012
    moveq    r0, #0                   @ 0226AFE0 0000a003
    pop      {r3, pc}                 @ 0226AFE4 0880bde8

@ ======================================================================
@ sub_0226AFE8  [arm]  addr=0x0226AFE8 size=0xB0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0226AFE8:
    .arm
    cmp      r0, #0                   @ 0226AFE8 000050e3
    mvn      r2, #0                   @ 0226AFEC 0020e0e3
    bne      loc_0226B050             @ 0226AFF0 1600001a
    add      r2, r1, #1               @ 0226AFF4 012081e2
    cmp      r2, #5                   @ 0226AFF8 050052e3
    addls    pc, pc, r2, lsl #2       @ 0226AFFC 02f18f90
    b        loc_0226B01C             @ 0226B000 050000ea
    .word    0xEA000006          @ 0226B004
    .word    0xEA000007          @ 0226B008
    .word    0xEA000008          @ 0226B00C
    .word    0xEA000009          @ 0226B010
    .word    0xEA00000A          @ 0226B014
    .word    0xEA00000B          @ 0226B018
loc_0226B01C:
    mvn      r2, #0                   @ 0226B01C 0020e0e3
    b        loc_0226B050             @ 0226B020 0a0000ea
    .word    0xE3A02000          @ 0226B024
    .word    0xEA000008          @ 0226B028
    .word    0xE3A02004          @ 0226B02C
    .word    0xEA000006          @ 0226B030
    .word    0xE3A02006          @ 0226B034
    .word    0xEA000004          @ 0226B038
    .word    0xE3A02008          @ 0226B03C
    .word    0xEA000002          @ 0226B040
    .word    0xE3A0200A          @ 0226B044
    .word    0xEA000000          @ 0226B048
    .word    0xE3A0200C          @ 0226B04C
loc_0226B050:
    cmp      r0, #1                   @ 0226B050 010050e3
    bne      loc_0226B070             @ 0226B054 0500001a
    cmn      r1, #1                   @ 0226B058 010071e3
    moveq    r2, #2                   @ 0226B05C 0220a003
    cmp      r1, #0                   @ 0226B060 000051e3
    moveq    r2, #0xe                 @ 0226B064 0e20a003
    cmp      r1, #1                   @ 0226B068 010051e3
    moveq    r2, #0x10                @ 0226B06C 1020a003
loc_0226B070:
    cmp      r0, #2                   @ 0226B070 020050e3
    bne      loc_0226B090             @ 0226B074 0500001a
    cmn      r1, #1                   @ 0226B078 010071e3
    moveq    r2, #2                   @ 0226B07C 0220a003
    cmp      r1, #0                   @ 0226B080 000051e3
    moveq    r2, #0x18                @ 0226B084 1820a003
    cmp      r1, #1                   @ 0226B088 010051e3
    moveq    r2, #0x12                @ 0226B08C 1220a003
loc_0226B090:
    mov      r0, r2                   @ 0226B090 0200a0e1
    bx       lr                       @ 0226B094 1eff2fe1

@ ======================================================================
@ sub_0226B098  [arm]  addr=0x0226B098 size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226B098:
    .arm
    push     {r4, lr}                 @ 0226B098 10402de9
    mov      r4, r0                   @ 0226B09C 0040a0e1
    bl       sub_020ADE88             @ 0226B0A0 780bf9eb
    cmp      r0, #0                   @ 0226B0A4 000050e3
    moveq    r0, #0                   @ 0226B0A8 0000a003
    popeq    {r4, pc}                 @ 0226B0AC 1080bd08
    ldr      r0, [r4, #0x24]          @ 0226B0B0 240094e5
    tst      r0, #0x200               @ 0226B0B4 020c10e3
    moveq    r0, #0                   @ 0226B0B8 0000a003
    popeq    {r4, pc}                 @ 0226B0BC 1080bd08
    ldrsh    r0, [r4, #0xc]           @ 0226B0C0 fc00d4e1
    bl       sub_020AC7D8             @ 0226B0C4 c305f9eb
    cmp      r0, #0                   @ 0226B0C8 000050e3
    moveq    r0, #0                   @ 0226B0CC 0000a003
    popeq    {r4, pc}                 @ 0226B0D0 1080bd08
    ldr      r0, [r0, #4]             @ 0226B0D4 040090e5
    cmp      r0, #0                   @ 0226B0D8 000050e3
    moveq    r0, #0                   @ 0226B0DC 0000a003
    popeq    {r4, pc}                 @ 0226B0E0 1080bd08
    ldrsh    r0, [r0, #0xe]           @ 0226B0E4 fe00d0e1
    cmp      r0, #0                   @ 0226B0E8 000050e3
    movlt    r0, #0                   @ 0226B0EC 0000a0b3
    poplt    {r4, pc}                 @ 0226B0F0 1080bdb8
    bl       sub_02106474             @ 0226B0F4 de6cfaeb
    movs     r1, r0                   @ 0226B0F8 0010b0e1
    mov      r0, #0                   @ 0226B0FC 0000a0e3
    popeq    {r4, pc}                 @ 0226B100 1080bd08
    add      r2, r4, #0xe             @ 0226B104 0e2084e2
    mov      r3, #0x10                @ 0226B108 1030a0e3
    bl       sub_020E9B74             @ 0226B10C 98faf9eb
    mov      r0, #1                   @ 0226B110 0100a0e3
    pop      {r4, pc}                 @ 0226B114 1080bde8

@ ======================================================================
@ sub_0226B118  [arm]  addr=0x0226B118 size=0xE0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0226B118:
    .arm
    push     {r3, lr}                 @ 0226B118 08402de9
    mvn      lr, #0                   @ 0226B11C 00e0e0e3
    mov      ip, lr                   @ 0226B120 0ec0a0e1
    cmp      r0, #0                   @ 0226B124 000050e3
    bne      loc_0226B180             @ 0226B128 1400001a
    add      ip, r1, #1               @ 0226B12C 01c081e2
    cmp      ip, #4                   @ 0226B130 04005ce3
    mov      lr, #0                   @ 0226B134 00e0a0e3
    addls    pc, pc, ip, lsl #2       @ 0226B138 0cf18f90
    b        loc_0226B154             @ 0226B13C 040000ea
    .word    0xEA000003          @ 0226B140
    .word    0xEA000004          @ 0226B144
    .word    0xEA000005          @ 0226B148
    .word    0xEA000006          @ 0226B14C
    .word    0xEA000007          @ 0226B150
loc_0226B154:
    mvn      ip, #0                   @ 0226B154 00c0e0e3
    b        loc_0226B180             @ 0226B158 080000ea
    .word    0xE1A0C00E          @ 0226B15C
    .word    0xEA000006          @ 0226B160
    .word    0xE3A0C001          @ 0226B164
    .word    0xEA000004          @ 0226B168
    .word    0xE3A0C002          @ 0226B16C
    .word    0xEA000002          @ 0226B170
    .word    0xE3A0C004          @ 0226B174
    .word    0xE3520000          @ 0226B178
    .word    0x03A0C003          @ 0226B17C
loc_0226B180:
    cmp      r0, #1                   @ 0226B180 010050e3
    bne      loc_0226B1E0             @ 0226B184 1500001a
    add      r0, r1, #1               @ 0226B188 010081e2
    cmp      r0, #4                   @ 0226B18C 040050e3
    addls    pc, pc, r0, lsl #2       @ 0226B190 00f18f90
    b        loc_0226B1AC             @ 0226B194 040000ea
    .word    0xEA000003          @ 0226B198
    .word    0xEA000005          @ 0226B19C
    .word    0xEA000007          @ 0226B1A0
    .word    0xEA000008          @ 0226B1A4
    .word    0xEA00000A          @ 0226B1A8
loc_0226B1AC:
    mov      lr, #1                   @ 0226B1AC 01e0a0e3
    sub      ip, lr, #2               @ 0226B1B0 02c04ee2
    b        loc_0226B1E0             @ 0226B1B4 090000ea
    .word    0xE3A0E001          @ 0226B1B8
    .word    0xE3A0C000          @ 0226B1BC
    .word    0xEA000006          @ 0226B1C0
    .word    0xE3A0E002          @ 0226B1C4
    .word    0xEAFFFFFB          @ 0226B1C8
    .word    0xE3A0E001          @ 0226B1CC
    .word    0xE1A0C00E          @ 0226B1D0
    .word    0xEA000001          @ 0226B1D4
    .word    0xE3A0E002          @ 0226B1D8
    .word    0xE3A0C001          @ 0226B1DC
loc_0226B1E0:
    ldr      r0, [sp, #8]             @ 0226B1E0 08009de5
    cmp      r3, #0                   @ 0226B1E4 000053e3
    strne    lr, [r3]                 @ 0226B1E8 00e08315
    cmp      r0, #0                   @ 0226B1EC 000050e3
    strne    ip, [r0]                 @ 0226B1F0 00c08015
    pop      {r3, pc}                 @ 0226B1F4 0880bde8

@ ======================================================================
@ sub_0226B1F8  [arm]  addr=0x0226B1F8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226B118, sub_0226AFE8
@   - Called from 3 known site(s)
@ ======================================================================
sub_0226B1F8:
    .arm
    stmdb    sp!, {lr}                @ 0226B1F8 00402de9
    sub      sp, sp, #0xc             @ 0226B1FC 0cd04de2
    add      ip, sp, #4               @ 0226B200 04c08de2
    add      r3, sp, #8               @ 0226B204 08308de2
    str      ip, [sp]                 @ 0226B208 00c08de5
    bl       sub_0226B118             @ 0226B20C c1ffffeb
    ldr      r0, [sp, #8]             @ 0226B210 08009de5
    ldr      r1, [sp, #4]             @ 0226B214 04109de5
    bl       sub_0226AFE8             @ 0226B218 72ffffeb
    add      sp, sp, #0xc             @ 0226B21C 0cd08de2
    ldm      sp!, {pc}                @ 0226B220 0080bde8

@ ======================================================================
@ sub_0226B224  [arm]  addr=0x0226B224 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226AE7C
@   - Called from 3 known site(s)
@ ======================================================================
sub_0226B224:
    .arm
    push     {r4, lr}                 @ 0226B224 10402de9
    mov      r4, r0                   @ 0226B228 0040a0e1
    mov      r0, r1                   @ 0226B22C 0100a0e1
    mov      r1, #1                   @ 0226B230 0110a0e3
    bl       sub_020E0180             @ 0226B234 d1d3f9eb
    cmp      r0, #0                   @ 0226B238 000050e3
    bge      loc_0226B24C             @ 0226B23C 020000aa
    mov      r0, r4                   @ 0226B240 0400a0e1
    bl       sub_02110BA0             @ 0226B244 5596faeb
    pop      {r4, pc}                 @ 0226B248 1080bde8
loc_0226B24C:
    bl       sub_0226AE7C             @ 0226B24C 0affffeb
    mov      r1, r0                   @ 0226B250 0010a0e1
    mov      r0, r4                   @ 0226B254 0400a0e1
    bl       sub_02110BBC             @ 0226B258 5796faeb
    pop      {r4, pc}                 @ 0226B25C 1080bde8

@ ======================================================================
@ sub_0226B260  [arm]  addr=0x0226B260 size=0x160  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226AE7C, sub_022665EC
@   - Called from 3 known site(s)
@ ======================================================================
sub_0226B260:
    .arm
    push     {r4, r5, r6, lr}         @ 0226B260 70402de9
    movs     r6, r0                   @ 0226B264 0060b0e1
    mov      r5, r1                   @ 0226B268 0150a0e1
    mov      r4, r2                   @ 0226B26C 0240a0e1
    bne      loc_0226B32C             @ 0226B270 2d00001a
    cmn      r5, #1                   @ 0226B274 010075e3
    moveq    r0, #0                   @ 0226B278 0000a003
    popeq    {r4, r5, r6, pc}         @ 0226B27C 7080bd08
    cmp      r5, #1                   @ 0226B280 010055e3
    bne      loc_0226B2C8             @ 0226B284 0f00001a
    bl       #0x223d90c               @ 0226B288 9f49ffeb
    cmp      r0, #1                   @ 0226B28C 010050e3
    bne      loc_0226B2A0             @ 0226B290 0200001a
    mov      r0, #0x63                @ 0226B294 6300a0e3
    bl       sub_0226AE7C             @ 0226B298 f7feffeb
    pop      {r4, r5, r6, pc}         @ 0226B29C 7080bde8
loc_0226B2A0:
    cmp      r0, #3                   @ 0226B2A0 030050e3
    bne      loc_0226B2B4             @ 0226B2A4 0200001a
    mov      r0, #0x65                @ 0226B2A8 6500a0e3
    bl       sub_0226AE7C             @ 0226B2AC f2feffeb
    pop      {r4, r5, r6, pc}         @ 0226B2B0 7080bde8
loc_0226B2B4:
    cmp      r0, #2                   @ 0226B2B4 020050e3
    bne      loc_0226B2C8             @ 0226B2B8 0200001a
    mov      r0, #0x64                @ 0226B2BC 6400a0e3
    bl       sub_0226AE7C             @ 0226B2C0 edfeffeb
    pop      {r4, r5, r6, pc}         @ 0226B2C4 7080bde8
loc_0226B2C8:
    cmp      r5, #2                   @ 0226B2C8 020055e3
    bne      loc_0226B2E8             @ 0226B2CC 0500001a
    bl       sub_020AE544             @ 0226B2D0 9b0cf9eb
    cmp      r0, #1                   @ 0226B2D4 010050e3
    bne      loc_0226B2E8             @ 0226B2D8 0200001a
    mov      r0, #0x66                @ 0226B2DC 6600a0e3
    bl       sub_0226AE7C             @ 0226B2E0 e5feffeb
    pop      {r4, r5, r6, pc}         @ 0226B2E4 7080bde8
loc_0226B2E8:
    cmp      r5, #3                   @ 0226B2E8 030055e3
    bne      loc_0226B32C             @ 0226B2EC 0e00001a
    cmp      r4, #0                   @ 0226B2F0 000054e3
    beq      loc_0226B300             @ 0226B2F4 0100000a
    bl       sub_020AE62C             @ 0226B2F8 cb0cf9eb
    b        loc_0226B32C             @ 0226B2FC 0a0000ea
loc_0226B300:
    bl       sub_020AE5AC             @ 0226B300 a90cf9eb
    cmp      r0, #2                   @ 0226B304 020050e3
    bne      loc_0226B318             @ 0226B308 0200001a
    mov      r0, #0x68                @ 0226B30C 6800a0e3
    bl       sub_0226AE7C             @ 0226B310 d9feffeb
    pop      {r4, r5, r6, pc}         @ 0226B314 7080bde8
loc_0226B318:
    cmp      r0, #3                   @ 0226B318 030050e3
    bne      loc_0226B32C             @ 0226B31C 0200001a
    mov      r0, #0x67                @ 0226B320 6700a0e3
    bl       sub_0226AE7C             @ 0226B324 d4feffeb
    pop      {r4, r5, r6, pc}         @ 0226B328 7080bde8
loc_0226B32C:
    cmp      r6, #1                   @ 0226B32C 010056e3
    bne      loc_0226B3B8             @ 0226B330 2000001a
    cmn      r5, #1                   @ 0226B334 010075e3
    moveq    r0, #0                   @ 0226B338 0000a003
    popeq    {r4, r5, r6, pc}         @ 0226B33C 7080bd08
    cmp      r5, #0                   @ 0226B340 000055e3
    beq      loc_0226B350             @ 0226B344 0100000a
    cmp      r5, #2                   @ 0226B348 020055e3
    bne      loc_0226B36C             @ 0226B34C 0600001a
loc_0226B350:
    bl       sub_020AD398             @ 0226B350 1008f9eb
    bl       sub_022665EC             @ 0226B354 a4ecffeb
    cmp      r0, #0                   @ 0226B358 000050e3
    bne      loc_0226B36C             @ 0226B35C 0200001a
    mov      r0, #0x62                @ 0226B360 6200a0e3
    bl       sub_0226AE7C             @ 0226B364 c4feffeb
    pop      {r4, r5, r6, pc}         @ 0226B368 7080bde8
loc_0226B36C:
    sub      r0, r5, #2               @ 0226B36C 020045e2
    cmp      r0, #1                   @ 0226B370 010050e3
    bhi      loc_0226B3B8             @ 0226B374 0f00008a
    bl       #0x223d90c               @ 0226B378 6349ffeb
    cmp      r0, #1                   @ 0226B37C 010050e3
    bne      loc_0226B390             @ 0226B380 0200001a
    mov      r0, #0x63                @ 0226B384 6300a0e3
    bl       sub_0226AE7C             @ 0226B388 bbfeffeb
    pop      {r4, r5, r6, pc}         @ 0226B38C 7080bde8
loc_0226B390:
    cmp      r0, #3                   @ 0226B390 030050e3
    bne      loc_0226B3A4             @ 0226B394 0200001a
    mov      r0, #0x65                @ 0226B398 6500a0e3
    bl       sub_0226AE7C             @ 0226B39C b6feffeb
    pop      {r4, r5, r6, pc}         @ 0226B3A0 7080bde8
loc_0226B3A4:
    cmp      r0, #2                   @ 0226B3A4 020050e3
    bne      loc_0226B3B8             @ 0226B3A8 0200001a
    mov      r0, #0x64                @ 0226B3AC 6400a0e3
    bl       sub_0226AE7C             @ 0226B3B0 b1feffeb
    pop      {r4, r5, r6, pc}         @ 0226B3B4 7080bde8
loc_0226B3B8:
    mov      r0, #0                   @ 0226B3B8 0000a0e3
    pop      {r4, r5, r6, pc}         @ 0226B3BC 7080bde8

@ ======================================================================
@ sub_0226B3C0  [arm]  addr=0x0226B3C0 size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226B3C0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0226B3C0 f0412de9
    ldr      r6, [pc, #0x8c]          @ 0226B3C4 8c609fe5
    mov      r5, r0                   @ 0226B3C8 0050a0e1
    ldr      r0, [r6]                 @ 0226B3CC 000096e5
    mov      r8, r1                   @ 0226B3D0 0180a0e1
    cmp      r0, #0                   @ 0226B3D4 000050e3
    mov      r7, r2                   @ 0226B3D8 0270a0e1
    movne    r0, #0                   @ 0226B3DC 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 0226B3E0 f081bd18
    ldr      r0, [pc, #0x70]          @ 0226B3E4 70009fe5 | func pointer
    ldr      r1, [pc, #0x70]          @ 0226B3E8 70109fe5 | func pointer
    mov      r2, #0x200               @ 0226B3EC 022ca0e3
    bl       cache_mpu_02079040       @ 0226B3F0 1237f8eb
    mov      r4, r0                   @ 0226B3F4 0040a0e1
    ldr      r1, [r4, #0x14]          @ 0226B3F8 141094e5
    mov      r0, #0xe                 @ 0226B3FC 0e00a0e3
    str      r1, [r6]                 @ 0226B400 001086e5
    bl       mode_change              @ 0226B404 c061f8eb
    str      r5, [r4, #0x4c]          @ 0226B408 4c5084e5
    str      r8, [r4, #0x50]          @ 0226B40C 508084e5
    str      r7, [r4, #0x54]          @ 0226B410 547084e5
    mov      r1, #0                   @ 0226B414 0010a0e3
    str      r1, [r4, #0x48]          @ 0226B418 481084e5
    str      r1, [r5]                 @ 0226B41C 001085e5
    str      r1, [r4, #0x1c]          @ 0226B420 1c1084e5
    mov      r0, #8                   @ 0226B424 0800a0e3
    str      r1, [r4, #0x20]          @ 0226B428 201084e5
    bl       #0x20ae200               @ 0226B42C 730bf9eb
    mov      r5, r0                   @ 0226B430 0050a0e1
    mov      r0, #4                   @ 0226B434 0400a0e3
    bl       #0x20ae200               @ 0226B438 700bf9eb
    cmp      r5, #0                   @ 0226B43C 000055e3
    cmpgt    r0, #0                   @ 0226B440 000050c3
    ldrgt    r0, [r4, #0x1c]          @ 0226B444 1c0094c5
    orrgt    r0, r0, #1               @ 0226B448 010080c3
    strgt    r0, [r4, #0x1c]          @ 0226B44C 1c0084c5
    mov      r0, #1                   @ 0226B450 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0226B454 f081bde8
    .word    0x02278360          @ 0226B458
    .word    0x0226B464          @ 0226B45C | func pointer -> sub_0226B464
    .word    0x0226B474          @ 0226B460 | func pointer -> sub_0226B474

@ ======================================================================
@ sub_0226B464  [arm]  addr=0x0226B464 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226B4A4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226B464:
    .arm
    push     {r3, lr}                 @ 0226B464 08402de9
    bl       task_get_current         @ 0226B468 3437f8eb
    bl       sub_0226B4A4             @ 0226B46C 0c0000eb
    pop      {r3, pc}                 @ 0226B470 0880bde8

@ ======================================================================
@ sub_0226B474  [arm]  addr=0x0226B474 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226B474:
    .arm
    push     {r4, lr}                 @ 0226B474 10402de9
    bl       task_get_current         @ 0226B478 3037f8eb
    mov      r4, r0                   @ 0226B47C 0040a0e1
    bl       display_02083B54         @ 0226B480 b361f8eb
    ldr      r2, [r4, #0x48]          @ 0226B484 482094e5
    ldr      r1, [r4, #0x4c]          @ 0226B488 4c1094e5
    ldr      r0, [pc, #0xc]           @ 0226B48C 0c009fe5
    str      r2, [r1]                 @ 0226B490 002081e5
    mov      r1, #0                   @ 0226B494 0010a0e3
    str      r1, [r0]                 @ 0226B498 001080e5
    pop      {r4, pc}                 @ 0226B49C 1080bde8
    .word    0x02278360          @ 0226B4A0

@ ======================================================================
@ sub_0226B4A4  [arm]  addr=0x0226B4A4 size=0x418  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226AE7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226B4A4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0226B4A4 f84f2de9
    sub      sp, sp, #0x78            @ 0226B4A8 78d04de2
    ldr      r1, [pc, #0xf50]         @ 0226B4AC 501f9fe5 | ptr 0x02273FAC
    mov      sl, r0                   @ 0226B4B0 00a0a0e1
    add      r3, sp, #0x20            @ 0226B4B4 20308de2
    ldm      r1, {r0, r1, r2}         @ 0226B4B8 070091e8
    stm      r3, {r0, r1, r2}         @ 0226B4BC 070083e8
    ldr      r0, [sl, #0x20]          @ 0226B4C0 20009ae5
    ldr      r5, [pc, #0xf3c]         @ 0226B4C4 3c5f9fe5
    mov      fp, #4                   @ 0226B4C8 04b0a0e3
    cmp      r0, r5                   @ 0226B4CC 050050e1
    mov      sb, #3                   @ 0226B4D0 0390a0e3
    mov      r8, #2                   @ 0226B4D4 0280a0e3
    mov      r7, #1                   @ 0226B4D8 0170a0e3
    bgt      loc_0226B5EC             @ 0226B4DC 420000ca
    cmp      r0, r5                   @ 0226B4E0 050050e1
    mov      r4, #0xc                 @ 0226B4E4 0c40a0e3
    mov      r6, fp                   @ 0226B4E8 0b60a0e1
    bge      loc_0226C0C8             @ 0226B4EC f50200aa
    cmp      r0, r5, lsr #1           @ 0226B4F0 a50050e1
    bgt      loc_0226B56C             @ 0226B4F4 1c0000ca
    bge      loc_0226BCB8             @ 0226B4F8 ee0100aa
    ldr      r4, [pc, #0xf08]         @ 0226B4FC 084f9fe5
    cmp      r0, r4                   @ 0226B500 040050e1
    bgt      loc_0226B530             @ 0226B504 090000ca
    bge      loc_0226B970             @ 0226B508 180100aa
    cmp      r0, #0xa                 @ 0226B50C 0a0050e3
    bgt      loc_0226B524             @ 0226B510 030000ca
    bge      loc_0226B82C             @ 0226B514 c40000aa
    cmp      r0, #0                   @ 0226B518 000050e3
    beq      loc_0226B718             @ 0226B51C 7d00000a
    b        loc_0226C6E8             @ 0226B520 700400ea
loc_0226B524:
    cmp      r0, #0x3e8               @ 0226B524 fa0f50e3
    beq      loc_0226B93C             @ 0226B528 0301000a
    b        loc_0226C6E8             @ 0226B52C 6d0400ea
loc_0226B530:
    add      r1, r4, #0x14            @ 0226B530 141084e2
    cmp      r0, r1                   @ 0226B534 010050e1
    bgt      loc_0226B54C             @ 0226B538 030000ca
    bge      loc_0226BBA4             @ 0226B53C 980100aa
    cmp      r0, #0x3fc               @ 0226B540 ff0f50e3
    beq      loc_0226B9CC             @ 0226B544 2001000a
    b        loc_0226C6E8             @ 0226B548 660400ea
loc_0226B54C:
    cmp      r0, #0x7d0               @ 0226B54C 7d0e50e3
    bgt      loc_0226B55C             @ 0226B550 010000ca
    beq      loc_0226BC54             @ 0226B554 be01000a
    b        loc_0226C6E8             @ 0226B558 620400ea
loc_0226B55C:
    ldr      r1, [pc, #0xeac]         @ 0226B55C ac1e9fe5
    cmp      r0, r1                   @ 0226B560 010050e1
    beq      loc_0226BC94             @ 0226B564 ca01000a
    b        loc_0226C6E8             @ 0226B568 5e0400ea
loc_0226B56C:
    ldr      r6, [pc, #0xea0]         @ 0226B56C a06e9fe5
    cmp      r0, r6                   @ 0226B570 060050e1
    bgt      loc_0226B5A8             @ 0226B574 0b0000ca
    bge      loc_0226BDD4             @ 0226B578 150200aa
    cmp      r0, #0xfa0               @ 0226B57C fa0e50e3
    bgt      loc_0226B598             @ 0226B580 040000ca
    bge      loc_0226BD7C             @ 0226B584 fc0100aa
    ldr      r4, [pc, #0xe88]         @ 0226B588 884e9fe5
    cmp      r0, r4                   @ 0226B58C 040050e1
    beq      loc_0226BD40             @ 0226B590 ea01000a
    b        loc_0226C6E8             @ 0226B594 530400ea
loc_0226B598:
    sub      r1, r6, #0xa             @ 0226B598 0a1046e2
    cmp      r0, r1                   @ 0226B59C 010050e1
    beq      loc_0226BD9C             @ 0226B5A0 fd01000a
    b        loc_0226C6E8             @ 0226B5A4 4f0400ea
loc_0226B5A8:
    add      r1, r6, #0x14            @ 0226B5A8 141086e2
    cmp      r0, r1                   @ 0226B5AC 010050e1
    bgt      loc_0226B5C8             @ 0226B5B0 040000ca
    bge      loc_0226BFC8             @ 0226B5B4 830200aa
    add      r1, r6, #0xa             @ 0226B5B8 0a1086e2
    cmp      r0, r1                   @ 0226B5BC 010050e1
    beq      loc_0226BFAC             @ 0226B5C0 7902000a
    b        loc_0226C6E8             @ 0226B5C4 470400ea
loc_0226B5C8:
    add      r1, r6, #0x3d4           @ 0226B5C8 f51f86e2
    cmp      r0, r1                   @ 0226B5CC 010050e1
    bgt      loc_0226B5DC             @ 0226B5D0 010000ca
    beq      loc_0226C064             @ 0226B5D4 a202000a
    b        loc_0226C6E8             @ 0226B5D8 420400ea
loc_0226B5DC:
    sub      r1, r5, #0x384           @ 0226B5DC e11f45e2
    cmp      r0, r1                   @ 0226B5E0 010050e1
    beq      loc_0226C0A4             @ 0226B5E4 ae02000a
    b        loc_0226C6E8             @ 0226B5E8 3e0400ea
loc_0226B5EC:
    ldr      r4, [pc, #0xe28]         @ 0226B5EC 284e9fe5
    mov      r6, #0xc                 @ 0226B5F0 0c60a0e3
    cmp      r0, r4                   @ 0226B5F4 040050e1
    bgt      loc_0226B680             @ 0226B5F8 200000ca
    cmp      r0, r4                   @ 0226B5FC 040050e1
    bge      loc_0226C52C             @ 0226B600 c90300aa
    ldr      r5, [pc, #0xe14]         @ 0226B604 145e9fe5
    cmp      r0, r5                   @ 0226B608 050050e1
    bgt      loc_0226B644             @ 0226B60C 0c0000ca
    bge      loc_0226C1B8             @ 0226B610 e80200aa
    sub      r1, r4, #0x820           @ 0226B614 821e44e2
    cmp      r0, r1                   @ 0226B618 010050e1
    bgt      loc_0226B634             @ 0226B61C 040000ca
    bge      loc_0226C17C             @ 0226B620 d50200aa
    sub      r1, r5, #0x3e8           @ 0226B624 fa1f45e2
    cmp      r0, r1                   @ 0226B628 010050e1
    beq      loc_0226C154             @ 0226B62C c802000a
    b        loc_0226C6E8             @ 0226B630 2c0400ea
loc_0226B634:
    sub      r1, r5, #0xa             @ 0226B634 0a1045e2
    cmp      r0, r1                   @ 0226B638 010050e1
    beq      loc_0226C1AC             @ 0226B63C da02000a
    b        loc_0226C6E8             @ 0226B640 280400ea
loc_0226B644:
    add      r1, r5, #0x14            @ 0226B644 141085e2
    cmp      r0, r1                   @ 0226B648 010050e1
    bgt      loc_0226B664             @ 0226B64C 040000ca
    bge      loc_0226C3CC             @ 0226B650 5d0300aa
    add      r1, r5, #0xa             @ 0226B654 0a1085e2
    cmp      r0, r1                   @ 0226B658 010050e1
    beq      loc_0226C1F4             @ 0226B65C e402000a
    b        loc_0226C6E8             @ 0226B660 200400ea
loc_0226B664:
    cmp      r0, #0x1b80              @ 0226B664 6e0d50e3
    bgt      loc_0226B674             @ 0226B668 010000ca
    beq      loc_0226C458             @ 0226B66C 7903000a
    b        loc_0226C6E8             @ 0226B670 1c0400ea
loc_0226B674:
    cmp      r0, #0x1f40              @ 0226B674 7d0d50e3
    beq      loc_0226C4F4             @ 0226B678 9d03000a
    b        loc_0226C6E8             @ 0226B67C 190400ea
loc_0226B680:
    ldr      r6, [pc, #0xd9c]         @ 0226B680 9c6d9fe5
    cmp      r0, r6                   @ 0226B684 060050e1
    bgt      loc_0226B6D4             @ 0226B688 110000ca
    bge      loc_0226B8D8             @ 0226B68C 910000aa
    sub      r1, r6, #0x3e8           @ 0226B690 fa1f46e2
    cmp      r0, r1                   @ 0226B694 010050e1
    bgt      loc_0226B6B0             @ 0226B698 040000ca
    bge      loc_0226C5F0             @ 0226B69C d30300aa
    add      r1, r4, #0x384           @ 0226B6A0 e11f84e2
    cmp      r0, r1                   @ 0226B6A4 010050e1
    beq      loc_0226C550             @ 0226B6A8 a803000a
    b        loc_0226C6E8             @ 0226B6AC 0d0400ea
loc_0226B6B0:
    add      r1, r4, #0x398           @ 0226B6B0 e61f84e2
    cmp      r0, r1                   @ 0226B6B4 010050e1
    bgt      loc_0226B6C4             @ 0226B6B8 010000ca
    beq      loc_0226C62C             @ 0226B6BC da03000a
    b        loc_0226C6E8             @ 0226B6C0 080400ea
loc_0226B6C4:
    sub      r1, r6, #0xa             @ 0226B6C4 0a1046e2
    cmp      r0, r1                   @ 0226B6C8 010050e1
    beq      loc_0226B840             @ 0226B6CC 5b00000a
    b        loc_0226C6E8             @ 0226B6D0 040400ea
loc_0226B6D4:
    ldr      r2, [pc, #0xd4c]         @ 0226B6D4 4c2d9fe5
    cmp      r0, r2                   @ 0226B6D8 020050e1
    bgt      loc_0226B6F4             @ 0226B6DC 040000ca
    bge      loc_0226C65C             @ 0226B6E0 dd0300aa
    sub      r1, r2, #0x3d4           @ 0226B6E4 f51f42e2
    cmp      r0, r1                   @ 0226B6E8 010050e1
    beq      loc_0226B92C             @ 0226B6EC 8e00000a
    b        loc_0226C6E8             @ 0226B6F0 fc0300ea
loc_0226B6F4:
    add      r1, r2, #0x3e8           @ 0226B6F4 fa1f82e2
    cmp      r0, r1                   @ 0226B6F8 010050e1
    bgt      loc_0226B708             @ 0226B6FC 010000ca
    beq      loc_0226C694             @ 0226B700 e303000a
    b        loc_0226C6E8             @ 0226B704 f70300ea
loc_0226B708:
    add      r1, r6, #0x7d0           @ 0226B708 7d1e86e2
    cmp      r0, r1                   @ 0226B70C 010050e1
    beq      loc_0226C6B0             @ 0226B710 e603000a
    b        loc_0226C6E8             @ 0226B714 f30300ea
loc_0226B718:
    mov      r0, r3                   @ 0226B718 0300a0e1
    mov      r1, r3                   @ 0226B71C 0310a0e1
    bl       sub_021061D0             @ 0226B720 aa6afaeb
    mov      r3, #0                   @ 0226B724 0030a0e3
    mov      r4, r7                   @ 0226B728 0740a0e1
    str      r0, [sl, #0x24]          @ 0226B72C 24008ae5
    mov      r5, r3                   @ 0226B730 0350a0e1
    ldr      r1, [pc, #0xcf0]         @ 0226B734 f01c9fe5 | ptr 0x02273F7C
    mov      r0, r4                   @ 0226B738 0400a0e1
    mov      r2, sb                   @ 0226B73C 0920a0e1
    str      r5, [sp]                 @ 0226B740 00508de5
    bl       sub_020DFEAC             @ 0226B744 d8d1f9eb
    ldr      r1, [pc, #0xce0]         @ 0226B748 e01c9fe5 | ptr 0x02273FB8
    str      r0, [sl, #0x30]          @ 0226B74C 30008ae5
    bl       sub_020DFF38             @ 0226B750 f8d1f9eb
    sub      r0, sb, #4               @ 0226B754 040049e2
    stm      sp, {r0, sb}             @ 0226B758 01028de8
    mov      r0, r5                   @ 0226B75C 0500a0e1
    mov      r1, r8                   @ 0226B760 0810a0e1
    mov      r2, r4                   @ 0226B764 0420a0e1
    mov      r3, r0                   @ 0226B768 0030a0e1
    str      r0, [sp, #8]             @ 0226B76C 08008de5
    bl       sub_021108E8             @ 0226B770 5c94faeb
    mov      r1, sb                   @ 0226B774 0910a0e1
    str      r0, [sl, #0x28]          @ 0226B778 28008ae5
    bl       thunk_02110CC8           @ 0226B77C 5195faeb
    mov      r0, r5                   @ 0226B780 0500a0e1
    mov      r1, r8                   @ 0226B784 0810a0e1
    mov      r2, r0                   @ 0226B788 0020a0e1
    mov      r3, #0x28                @ 0226B78C 2830a0e3
    bl       sub_0207FB50             @ 0226B790 ee50f8eb
    mov      r0, r5                   @ 0226B794 0500a0e1
    ldr      r1, [pc, #0xc94]         @ 0226B798 941c9fe5 | ptr 0x02274028
    mov      r2, #0xc                 @ 0226B79C 0c20a0e3
    mov      r3, r0                   @ 0226B7A0 0030a0e1
    str      r0, [sp]                 @ 0226B7A4 00008de5
    bl       sub_020DFEAC             @ 0226B7A8 bfd1f9eb
    ldr      r1, [pc, #0xc84]         @ 0226B7AC 841c9fe5 | ptr 0x022740E8
    str      r0, [sl, #0x2c]          @ 0226B7B0 2c008ae5
    bl       sub_020DFF38             @ 0226B7B4 dfd1f9eb
    ldr      r0, [sl, #0x1c]          @ 0226B7B8 1c009ae5
    mov      r1, #0                   @ 0226B7BC 0010a0e3
    tst      r0, #1                   @ 0226B7C0 010010e3
    moveq    r4, r5                   @ 0226B7C4 0540a001
    ldr      r0, [sl, #0x2c]          @ 0226B7C8 2c009ae5
    mov      r2, r4                   @ 0226B7CC 0420a0e1
    bl       sub_020E01AC             @ 0226B7D0 75d2f9eb
    mov      r4, #0xa                 @ 0226B7D4 0a40a0e3
    ldr      r0, [sl, #0x2c]          @ 0226B7D8 2c009ae5
    mov      r1, r4                   @ 0226B7DC 0410a0e1
    bl       sub_020DFF58             @ 0226B7E0 dcd1f9eb
    ldr      r0, [sl, #0x2c]          @ 0226B7E4 2c009ae5
    mov      r1, #0x6e                @ 0226B7E8 6e10a0e3
    bl       sub_020DFF58             @ 0226B7EC d9d1f9eb
    ldr      r0, [sl, #0x2c]          @ 0226B7F0 2c009ae5
    mov      r1, #0xd2                @ 0226B7F4 d210a0e3
    bl       sub_020DFF58             @ 0226B7F8 d6d1f9eb
    ldr      r0, [sl, #0x30]          @ 0226B7FC 30009ae5
    mov      r1, #0                   @ 0226B800 0010a0e3
    bl       sub_020DFF58             @ 0226B804 d3d1f9eb
    mov      r0, #0                   @ 0226B808 0000a0e3
    mov      r1, #0                   @ 0226B80C 0010a0e3
    str      r0, [sl, #0x34]          @ 0226B810 34008ae5
    str      r0, [sl, #0x38]          @ 0226B814 38008ae5
    mov      r0, #3                   @ 0226B818 0300a0e3
    mov      r2, r1                   @ 0226B81C 0120a0e1
    sub      r3, r0, #4               @ 0226B820 043040e2
    bl       sub_020797EC             @ 0226B824 f037f8eb
loc_0226B828:
    b        loc_0226BCB0             @ 0226B828 200100ea
loc_0226B82C:
    mov      r0, sb                   @ 0226B82C 0900a0e1
    bl       sub_02079920             @ 0226B830 3a38f8eb
    cmp      r0, #0                   @ 0226B834 000050e3
    addne    r0, r5, #0xfa0           @ 0226B838 fa0e8512
    b        loc_0226C624             @ 0226B83C 780300ea
loc_0226B840:
    mov      r0, #0x11                @ 0226B840 1100a0e3
    bl       sub_0226AE7C             @ 0226B844 8cfdffeb
    mov      r4, r0                   @ 0226B848 0040a0e1
    mov      r0, #0x12                @ 0226B84C 1200a0e3
    bl       sub_0226AE7C             @ 0226B850 89fdffeb
    str      r0, [sp, #0xc]           @ 0226B854 0c008de5
    mov      r0, #0x13                @ 0226B858 1300a0e3
    bl       sub_0226AE7C             @ 0226B85C 86fdffeb
    str      r0, [sp, #0x10]          @ 0226B860 10008de5
    mov      r0, #0                   @ 0226B864 0000a0e3
    str      r0, [sp, #0x2c]          @ 0226B868 2c008de5
    str      r0, [sp, #0x30]          @ 0226B86C 30008de5
    strb     r0, [sp, #0x38]          @ 0226B870 3800cde5
    str      r0, [sp, #0x3c]          @ 0226B874 3c008de5
    str      r0, [sp, #0x58]          @ 0226B878 58008de5
    orr      r0, r7, #0x10000         @ 0226B87C 010887e3
    orr      r0, r0, #0x8000000       @ 0226B880 020380e3
    str      r0, [sp, #0x54]          @ 0226B884 54008de5
    mov      r0, #0                   @ 0226B888 0000a0e3
    sub      r0, r0, #1               @ 0226B88C 010040e2
    str      r0, [sp, #0x34]          @ 0226B890 34008de5
    add      r0, sl, #0x44            @ 0226B894 44008ae2
    str      r0, [sp, #0x50]          @ 0226B898 50008de5
    strb     r8, [sp, #0x3a]          @ 0226B89C 3a80cde5
    strh     sb, [sp, #0x70]          @ 0226B8A0 b097cde1
    mov      r1, r4                   @ 0226B8A4 0410a0e1
    strb     r7, [sp, #0x39]          @ 0226B8A8 3970cde5
    str      r7, [sp, #0x40]          @ 0226B8AC 40708de5
    str      r7, [sp, #0x44]          @ 0226B8B0 44708de5
    add      r0, sp, #0x2c            @ 0226B8B4 2c008de2
    add      r2, sp, #0xc             @ 0226B8B8 0c208de2

@ ======================================================================
@ sub_0226B8BC  [thumb]  addr=0x0226B8BC size=0x21C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226BAD8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226B8BC:
    .thumb
    push     {r0, r1, r2, r3, r4, r5, r6, lr} @ 0226B8BC 7fb5
    .hword   0xEBF8              @ 0226B8BE
    .word    0xE3A01000          @ 0226B8C0
    .word    0xE59A002C          @ 0226B8C4
    .word    0xE1A02001          @ 0226B8C8
    .word    0xEBF9D243          @ 0226B8CC
    .arm
loc_0226B8D0:
    str      r6, [sl, #0x20]          @ 0226B8D0 20608ae5
    b        loc_0226C6E8             @ 0226B8D4 830300ea
loc_0226B8D8:
    bl       sub_0209AB68             @ 0226B8D8 a2bcf8eb
    cmp      r0, #0                   @ 0226B8DC 000050e3
    beq      loc_0226C6E8             @ 0226B8E0 8003000a
    ldr      r0, [sl, #0x44]          @ 0226B8E4 44009ae5
    cmp      r0, #0                   @ 0226B8E8 000050e3
    lslne    r0, r5, #1               @ 0226B8EC 8500a011
    strne    r7, [sl, #0x48]          @ 0226B8F0 48708a15
    strne    r0, [sl, #0x20]          @ 0226B8F4 20008a15
    bne      loc_0226C6E8             @ 0226B8F8 7a03001a
    mov      r2, #0                   @ 0226B8FC 0020a0e3
    add      r1, sp, #0x14            @ 0226B900 14108de2
    add      r0, sl, #0x44            @ 0226B904 44008ae2
    str      r2, [sp, #0x14]          @ 0226B908 14208de5
    str      r2, [sp, #0x18]          @ 0226B90C 18208de5
    strb     r2, [sp, #0x1c]          @ 0226B910 1c20cde5
    strb     fp, [sp, #0x1d]          @ 0226B914 1db0cde5
    strb     r2, [sp, #0x1e]          @ 0226B918 1e20cde5
    strb     r2, [sp, #0x1f]          @ 0226B91C 1f20cde5
    bl       sub_02110CD0             @ 0226B920 ea94faeb
    add      r0, r6, #0xa             @ 0226B924 0a0086e2
    b        loc_0226C68C             @ 0226B928 570300ea
loc_0226B92C:
    ldr      r0, [sl, #0x44]          @ 0226B92C 44009ae5
    cmp      r0, #0                   @ 0226B930 000050e3
    movne    r0, #0x3e8               @ 0226B934 fa0fa013
    b        loc_0226C624             @ 0226B938 390300ea
loc_0226B93C:
    mov      r0, sb                   @ 0226B93C 0900a0e1
    bl       sub_02079920             @ 0226B940 f637f8eb
    cmp      r0, #0                   @ 0226B944 000050e3
    beq      loc_0226C6E8             @ 0226B948 6603000a
    mov      r0, #0                   @ 0226B94C 0000a0e3
    mov      r2, r0                   @ 0226B950 0020a0e1
    mov      r3, r0                   @ 0226B954 0030a0e1
    mov      r1, r8                   @ 0226B958 0810a0e1
    bl       sub_0207FB50             @ 0226B95C 7b50f8eb
    ldr      r0, [sl, #0x2c]          @ 0226B960 2c009ae5
    mov      r1, #0xb                 @ 0226B964 0b10a0e3
    bl       sub_020DFF58             @ 0226B968 7ad1f9eb
    b        loc_0226B828             @ 0226B96C adffffea
loc_0226B970:
    ldr      r0, [sl, #0x2c]          @ 0226B970 2c009ae5
    mov      r1, r7                   @ 0226B974 0710a0e1
    mov      r2, r6                   @ 0226B978 0620a0e1
    bl       sub_020E0014             @ 0226B97C a4d1f9eb
    cmp      r0, #0                   @ 0226B980 000050e3
    bne      loc_0226C6E8             @ 0226B984 5703001a
    ldr      r0, [sl, #0x2c]          @ 0226B988 2c009ae5
    mov      r2, r6                   @ 0226B98C 0620a0e1
    mov      r1, r8                   @ 0226B990 0810a0e1
    bl       sub_020E0014             @ 0226B994 9ed1f9eb
    cmp      r0, #0                   @ 0226B998 000050e3
    bne      loc_0226C6E8             @ 0226B99C 5103001a
    ldr      r1, [sl, #0x34]          @ 0226B9A0 34109ae5
    ldr      r0, [sl, #0x2c]          @ 0226B9A4 2c009ae5
    mov      r2, #0x3fc               @ 0226B9A8 ff2fa0e3
    add      r1, r1, #0x14            @ 0226B9AC 141081e2
    str      r2, [sl, #0x20]          @ 0226B9B0 20208ae5
    bl       sub_020DFF58             @ 0226B9B4 67d1f9eb
    ldr      r0, [sl, #0x2c]          @ 0226B9B8 2c009ae5
    mov      r2, r7                   @ 0226B9BC 0720a0e1
    mov      r1, #0                   @ 0226B9C0 0010a0e3
    bl       #0x20e01e0               @ 0226B9C4 05d2f9eb
    b        loc_0226BB94             @ 0226B9C8 710000ea
loc_0226B9CC:
    mov      r5, #0                   @ 0226B9CC 0050a0e3
    mov      r6, r5                   @ 0226B9D0 0560a0e1
    ldr      r4, [sl, #0x34]          @ 0226B9D4 34409ae5
    bl       thunk_0207B370           @ 0226B9D8 643ef8eb
    cmp      r0, #0                   @ 0226B9DC 000050e3
    beq      loc_0226BA30             @ 0226B9E0 1200000a
    bl       touch_get_x              @ 0226B9E4 713ef8eb
    mov      r8, r0                   @ 0226B9E8 0080a0e1
    bl       touch_get_y              @ 0226B9EC 733ef8eb
    mov      r2, r8                   @ 0226B9F0 0820a0e1
    mov      r3, r0                   @ 0226B9F4 0030a0e1
    ldr      r0, [sl, #0x2c]          @ 0226B9F8 2c009ae5
    sub      r1, r5, #1               @ 0226B9FC 011045e2
    bl       sub_020E00F0             @ 0226BA00 bad1f9eb
    cmp      r0, #0                   @ 0226BA04 000050e3
    blt      sub_0226BAD8             @ 0226BA08 320000ba
    moveq    r6, r7                   @ 0226BA0C 0760a001
    cmp      r0, #1                   @ 0226BA10 010050e3
    moveq    r4, #0                   @ 0226BA14 0040a003
    cmp      r0, #2                   @ 0226BA18 020050e3
    ldr      r0, [sl, #0x34]          @ 0226BA1C 34009ae5
    moveq    r4, #1                   @ 0226BA20 0140a003
    cmp      r4, r0                   @ 0226BA24 000054e1
    moveq    r5, #1                   @ 0226BA28 0150a003
    b        sub_0226BAD8             @ 0226BA2C 290000ea
loc_0226BA30:
    bl       thunk_0207A3E0           @ 0226BA30 6a3af8eb
    and      r0, r0, #0x40            @ 0226BA34 400000e2
    cmp      r0, #0x40                @ 0226BA38 400050e3
    bne      loc_0226BA60             @ 0226BA3C 0700001a
    cmp      r4, #0                   @ 0226BA40 000054e3
    movne    r0, r7                   @ 0226BA44 0700a011
    bne      loc_0226BA64             @ 0226BA48 0500001a
    bl       thunk_0207A3C0           @ 0226BA4C 5b3af8eb
    and      r0, r0, #0x40            @ 0226BA50 400000e2
    cmp      r0, #0x40                @ 0226BA54 400050e3
    moveq    r0, r7                   @ 0226BA58 0700a001
    beq      loc_0226BA64             @ 0226BA5C 0000000a
loc_0226BA60:
    mov      r0, #0                   @ 0226BA60 0000a0e3
loc_0226BA64:
    cmp      r0, #0                   @ 0226BA64 000050e3
    addne    r0, r4, #1               @ 0226BA68 01008412
    lsrne    r1, r0, #0x1f            @ 0226BA6C a01fa011
    rsbne    r0, r1, r0, lsl #31      @ 0226BA70 800f6110
    addne    r4, r1, r0, ror #31      @ 0226BA74 e04f8110
    bl       thunk_0207A3E0           @ 0226BA78 583af8eb
    and      r0, r0, #0x80            @ 0226BA7C 800000e2
    cmp      r0, #0x80                @ 0226BA80 800050e3
    bne      loc_0226BAA8             @ 0226BA84 0700001a
    cmp      r4, #1                   @ 0226BA88 010054e3
    movne    r0, #1                   @ 0226BA8C 0100a013
    bne      loc_0226BAAC             @ 0226BA90 0500001a
    bl       thunk_0207A3C0           @ 0226BA94 493af8eb
    and      r0, r0, #0x80            @ 0226BA98 800000e2
    cmp      r0, #0x80                @ 0226BA9C 800050e3
    moveq    r0, #1                   @ 0226BAA0 0100a003
    beq      loc_0226BAAC             @ 0226BAA4 0000000a
loc_0226BAA8:
    mov      r0, #0                   @ 0226BAA8 0000a0e3
loc_0226BAAC:
    cmp      r0, #0                   @ 0226BAAC 000050e3
    addne    r0, r4, #3               @ 0226BAB0 03008412
    lsrne    r1, r0, #0x1f            @ 0226BAB4 a01fa011
    rsbne    r0, r1, r0, lsl #31      @ 0226BAB8 800f6110
    addne    r4, r1, r0, ror #31      @ 0226BABC e04f8110
    bl       thunk_0207A3C0           @ 0226BAC0 3e3af8eb
    tst      r0, #1                   @ 0226BAC4 010010e3
    movne    r5, #1                   @ 0226BAC8 0150a013
    bl       thunk_0207A3C0           @ 0226BACC 3b3af8eb
    tst      r0, #2                   @ 0226BAD0 020010e3
    movne    r6, #1                   @ 0226BAD4 0160a013

@ ======================================================================
@ sub_0226BAD8  [arm]  addr=0x0226BAD8 size=0x418  category=unknown
@   - Contains a loop
@   - Calls: sub_0226B224, sub_0226B260, sub_0226B1F8, sub_0226AE7C, sub_0226BEF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226BAD8:
    .arm
    cmp      r6, #0                   @ 0226BAD8 000056e3
    beq      loc_0226BB08             @ 0226BADC 0900000a
    mov      r0, #2                   @ 0226BAE0 0200a0e3
    bl       sub_0208C1D4             @ 0226BAE4 ba81f8eb
    ldr      r0, [sl, #0x2c]          @ 0226BAE8 2c009ae5
    mov      r1, #0xc                 @ 0226BAEC 0c10a0e3
    bl       sub_020DFF58             @ 0226BAF0 18d1f9eb
    ldr      r0, [sl, #0x28]          @ 0226BAF4 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226BAF8 2c109ae5
    bl       sub_0226B224             @ 0226BAFC c8fdffeb
    ldr      r0, [pc, #0x934]         @ 0226BB00 34099fe5
    b        loc_0226C68C             @ 0226BB04 e00200ea
loc_0226BB08:
    cmp      r5, #0                   @ 0226BB08 000055e3
    beq      loc_0226BB64             @ 0226BB0C 1400000a
    mov      r0, r7                   @ 0226BB10 0700a0e1
    bl       sub_0208C1D4             @ 0226BB14 ae81f8eb
    ldr      r2, [sl, #0x1c]          @ 0226BB18 1c209ae5
    ldr      r0, [sl, #0x34]          @ 0226BB1C 34009ae5
    sub      r1, r7, #2               @ 0226BB20 021047e2
    and      r2, r2, #1               @ 0226BB24 012002e2
    bl       sub_0226B260             @ 0226BB28 ccfdffeb
    str      r0, [sl, #0x3c]          @ 0226BB2C 3c008ae5
    cmp      r0, #0                   @ 0226BB30 000050e3
    movne    r0, #0x7d0               @ 0226BB34 7d0ea013
    strne    r0, [sl, #0x20]          @ 0226BB38 20008a15
    bne      loc_0226C6E8             @ 0226BB3C e902001a
    ldr      r1, [sl, #0x34]          @ 0226BB40 34109ae5
    ldr      r0, [sl, #0x2c]          @ 0226BB44 2c009ae5
    add      r1, r1, #0x1e            @ 0226BB48 1e1081e2
    bl       sub_020DFF58             @ 0226BB4C 01d1f9eb
    ldr      r0, [sl, #0x28]          @ 0226BB50 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226BB54 2c109ae5
    bl       sub_0226B224             @ 0226BB58 b1fdffeb
    ldr      r0, [pc, #0x8dc]         @ 0226BB5C dc089fe5
    b        loc_0226C68C             @ 0226BB60 c90200ea
loc_0226BB64:
    ldr      r0, [sl, #0x34]          @ 0226BB64 34009ae5
    cmp      r4, r0                   @ 0226BB68 000054e1
    beq      loc_0226C6E8             @ 0226BB6C dd02000a
    mov      r0, #0                   @ 0226BB70 0000a0e3
    str      r4, [sl, #0x34]          @ 0226BB74 34408ae5
    bl       sub_0208C2DC             @ 0226BB78 d781f8eb
    mov      r0, #0                   @ 0226BB7C 0000a0e3
    bl       sub_0208C1D4             @ 0226BB80 9381f8eb
    ldr      r1, [sl, #0x34]          @ 0226BB84 34109ae5
    ldr      r0, [sl, #0x2c]          @ 0226BB88 2c009ae5
    add      r1, r1, #0x14            @ 0226BB8C 141081e2
loc_0226BB90:
    bl       sub_020DFF58             @ 0226BB90 f0d0f9eb
loc_0226BB94:
    ldr      r0, [sl, #0x28]          @ 0226BB94 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226BB98 2c109ae5
    bl       sub_0226B224             @ 0226BB9C a0fdffeb
    b        loc_0226C6E8             @ 0226BBA0 d00200ea
loc_0226BBA4:
    ldr      r0, [sl, #0x2c]          @ 0226BBA4 2c009ae5
    mov      r1, r7                   @ 0226BBA8 0710a0e1
    mov      r2, r6                   @ 0226BBAC 0620a0e1
    bl       sub_020E0014             @ 0226BBB0 17d1f9eb
    cmp      r0, #0                   @ 0226BBB4 000050e3
    bne      loc_0226C6E8             @ 0226BBB8 ca02001a
    ldr      r0, [sl, #0x2c]          @ 0226BBBC 2c009ae5
    mov      r1, r8                   @ 0226BBC0 0810a0e1
    mov      r2, r6                   @ 0226BBC4 0620a0e1
    bl       sub_020E0014             @ 0226BBC8 11d1f9eb
    cmp      r0, #0                   @ 0226BBCC 000050e3
    bne      loc_0226C6E8             @ 0226BBD0 c402001a
    ldr      r2, [sl, #0x1c]          @ 0226BBD4 1c209ae5
    sub      r4, r8, #3               @ 0226BBD8 034048e2
    ldr      r0, [sl, #0x34]          @ 0226BBDC 34009ae5
    mov      r1, r4                   @ 0226BBE0 0410a0e1
    and      r2, r2, #1               @ 0226BBE4 012002e2
    bl       sub_0226B1F8             @ 0226BBE8 82fdffeb
    mov      r2, r0                   @ 0226BBEC 0020a0e1
    ldr      r0, [sl, #0x30]          @ 0226BBF0 30009ae5
    mov      r1, r7                   @ 0226BBF4 0710a0e1
    mov      r3, r4                   @ 0226BBF8 0430a0e1
    bl       sub_020E0288             @ 0226BBFC a1d1f9eb
    ldr      r0, [sl, #0x30]          @ 0226BC00 30009ae5
    mov      r1, r7                   @ 0226BC04 0710a0e1
    bl       sub_020DFF58             @ 0226BC08 d2d0f9eb
    ldr      r0, [sl, #0x34]          @ 0226BC0C 34009ae5
    cmp      r0, #0                   @ 0226BC10 000050e3
    bne      loc_0226BC38             @ 0226BC14 0700001a
    ldr      r0, [sl, #0x2c]          @ 0226BC18 2c009ae5
    mov      r1, #0x6e                @ 0226BC1C 6e10a0e3
    bl       sub_020DFF58             @ 0226BC20 ccd0f9eb
    mov      r1, #0xfa0               @ 0226BC24 fa1ea0e3
loc_0226BC28:
    mov      r0, #0                   @ 0226BC28 0000a0e3
    str      r0, [sl, #0x38]          @ 0226BC2C 38008ae5
    str      r1, [sl, #0x20]          @ 0226BC30 20108ae5
    b        loc_0226C6E8             @ 0226BC34 ab0200ea
loc_0226BC38:
    cmp      r0, #1                   @ 0226BC38 010050e3
    bne      loc_0226C6E8             @ 0226BC3C a902001a
    ldr      r0, [sl, #0x2c]          @ 0226BC40 2c009ae5
    mov      r1, #0xd2                @ 0226BC44 d210a0e3
    bl       sub_020DFF58             @ 0226BC48 c2d0f9eb
    add      r1, r5, #0x3e8           @ 0226BC4C fa1f85e2
    b        loc_0226BC28             @ 0226BC50 f4ffffea
loc_0226BC54:
    bl       sub_02111110             @ 0226BC54 2d95faeb
    ldr      r0, [pc, #0x7e4]         @ 0226BC58 e4079fe5 | ptr 0x02273F78
    bl       sub_02111140             @ 0226BC5C 3795faeb
    ldr      r2, [sl, #0x3c]          @ 0226BC60 3c209ae5
    mov      r0, #0                   @ 0226BC64 0000a0e3
    str      r2, [sp]                 @ 0226BC68 00208de5
    ldr      r3, [pc, #0x7d4]         @ 0226BC6C d4379fe5
    mov      r1, r0                   @ 0226BC70 0010a0e1
    mov      r2, r0                   @ 0226BC74 0020a0e1
    bl       sub_021111B0             @ 0226BC78 4c95faeb
    mov      r1, #0                   @ 0226BC7C 0010a0e3
    ldr      r0, [sl, #0x2c]          @ 0226BC80 2c009ae5
    mov      r2, r1                   @ 0226BC84 0120a0e1
    bl       #0x20e01e0               @ 0226BC88 54d1f9eb
    ldr      r0, [pc, #0x77c]         @ 0226BC8C 7c079fe5
    b        loc_0226C68C             @ 0226BC90 7d0200ea
loc_0226BC94:
    bl       sub_02111304             @ 0226BC94 9a95faeb
    cmp      r0, #0                   @ 0226BC98 000050e3
    beq      loc_0226C6E8             @ 0226BC9C 9102000a
    ldr      r0, [sl, #0x2c]          @ 0226BCA0 2c009ae5
    mov      r1, #0                   @ 0226BCA4 0010a0e3
    mov      r2, r7                   @ 0226BCA8 0720a0e1
loc_0226BCAC:
    bl       #0x20e01e0               @ 0226BCAC 4bd1f9eb
loc_0226BCB0:
    str      r4, [sl, #0x20]          @ 0226BCB0 20408ae5
    b        loc_0226C6E8             @ 0226BCB4 8b0200ea
loc_0226BCB8:
    mov      r0, #0xb                 @ 0226BCB8 0b00a0e3
    bl       sub_0226AE7C             @ 0226BCBC 6efcffeb
    mov      r4, r0                   @ 0226BCC0 0040a0e1
    mov      r0, #0xc                 @ 0226BCC4 0c00a0e3
    bl       sub_0226AE7C             @ 0226BCC8 6bfcffeb
    str      r0, [sp, #0xc]           @ 0226BCCC 0c008de5
    mov      r0, #0xd                 @ 0226BCD0 0d00a0e3
    bl       sub_0226AE7C             @ 0226BCD4 68fcffeb
    str      r0, [sp, #0x10]          @ 0226BCD8 10008de5
    mov      r0, #0                   @ 0226BCDC 0000a0e3
    mov      r2, #0                   @ 0226BCE0 0020a0e3
    str      r2, [sp, #0x58]          @ 0226BCE4 58208de5
    str      r0, [sp, #0x2c]          @ 0226BCE8 2c008de5
    str      r0, [sp, #0x30]          @ 0226BCEC 30008de5
    strb     r0, [sp, #0x38]          @ 0226BCF0 3800cde5
    str      r0, [sp, #0x3c]          @ 0226BCF4 3c008de5
    sub      r0, r0, #1               @ 0226BCF8 010040e2
    str      r0, [sp, #0x34]          @ 0226BCFC 34008de5
    add      r0, sl, #0x44            @ 0226BD00 44008ae2
    str      r0, [sp, #0x50]          @ 0226BD04 50008de5
    mov      r1, r4                   @ 0226BD08 0410a0e1
    strb     r7, [sp, #0x39]          @ 0226BD0C 3970cde5
    strb     r8, [sp, #0x3a]          @ 0226BD10 3a80cde5
    str      r7, [sp, #0x40]          @ 0226BD14 40708de5
    str      r7, [sp, #0x54]          @ 0226BD18 54708de5
    add      r0, sp, #0x2c            @ 0226BD1C 2c008de2
    add      r2, sp, #0xc             @ 0226BD20 0c208de2
    bl       sub_02098EC0             @ 0226BD24 65b4f8eb
    mov      r1, #0                   @ 0226BD28 0010a0e3
    ldr      r0, [sl, #0x2c]          @ 0226BD2C 2c009ae5
    mov      r2, r1                   @ 0226BD30 0120a0e1
    bl       #0x20e01e0               @ 0226BD34 29d1f9eb
    add      r0, r8, #0xbc0           @ 0226BD38 2f0d88e2
    b        loc_0226C68C             @ 0226BD3C 520200ea
loc_0226BD40:
    bl       sub_0209AB68             @ 0226BD40 88bbf8eb
    cmp      r0, #0                   @ 0226BD44 000050e3
    beq      loc_0226C6E8             @ 0226BD48 6602000a
    ldr      r0, [sl, #0x44]          @ 0226BD4C 44009ae5
    cmp      r0, #1                   @ 0226BD50 010050e3
    lslne    r0, r5, #1               @ 0226BD54 8500a011
    strne    r7, [sl, #0x48]          @ 0226BD58 48708a15
    strne    r0, [sl, #0x20]          @ 0226BD5C 20008a15
    bne      loc_0226C6E8             @ 0226BD60 6002001a
    ldr      r0, [sl, #0x2c]          @ 0226BD64 2c009ae5
    mov      r1, #0                   @ 0226BD68 0010a0e3
    mov      r2, r7                   @ 0226BD6C 0720a0e1
    bl       #0x20e01e0               @ 0226BD70 1ad1f9eb
    sub      r0, r4, #0x7d0           @ 0226BD74 7d0e44e2
    b        loc_0226C68C             @ 0226BD78 430200ea
loc_0226BD7C:
    mov      r0, sb                   @ 0226BD7C 0900a0e1
    bl       sub_02079920             @ 0226BD80 e636f8eb
    cmp      r0, #0                   @ 0226BD84 000050e3
    beq      loc_0226C6E8             @ 0226BD88 5602000a
    ldr      r0, [sl, #0x2c]          @ 0226BD8C 2c009ae5
    mov      r1, #0x6f                @ 0226BD90 6f10a0e3
    bl       sub_020DFF58             @ 0226BD94 6fd0f9eb
    b        loc_0226C0C0             @ 0226BD98 c80000ea
loc_0226BD9C:
    ldr      r0, [sl, #0x2c]          @ 0226BD9C 2c009ae5
    mov      r1, #6                   @ 0226BDA0 0610a0e3
    mov      r2, fp                   @ 0226BDA4 0b20a0e1
    bl       sub_020E0014             @ 0226BDA8 99d0f9eb
    cmp      r0, #0                   @ 0226BDAC 000050e3
    bne      loc_0226C6E8             @ 0226BDB0 4c02001a
    ldr      r1, [sl, #0x38]          @ 0226BDB4 38109ae5
    ldr      r0, [sl, #0x2c]          @ 0226BDB8 2c009ae5
    add      r1, r1, #0x78            @ 0226BDBC 781081e2
    bl       sub_020DFF58             @ 0226BDC0 64d0f9eb
    ldr      r0, [sl, #0x28]          @ 0226BDC4 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226BDC8 2c109ae5
    bl       sub_0226B224             @ 0226BDCC 14fdffeb
    b        loc_0226B8D0             @ 0226BDD0 befeffea
loc_0226BDD4:
    mov      r4, #0                   @ 0226BDD4 0040a0e3
    mov      r5, r4                   @ 0226BDD8 0450a0e1
    ldr      r6, [sl, #0x38]          @ 0226BDDC 38609ae5
    bl       thunk_0207B370           @ 0226BDE0 623df8eb
    cmp      r0, #0                   @ 0226BDE4 000050e3
    beq      loc_0226BE48             @ 0226BDE8 1600000a
    bl       touch_get_x              @ 0226BDEC 6f3df8eb
    mov      r7, r0                   @ 0226BDF0 0070a0e1
    bl       touch_get_y              @ 0226BDF4 713df8eb
    mov      r2, r7                   @ 0226BDF8 0720a0e1
    mov      r3, r0                   @ 0226BDFC 0030a0e1
    ldr      r0, [sl, #0x2c]          @ 0226BE00 2c009ae5
    sub      r1, r4, #1               @ 0226BE04 011044e2
    bl       sub_020E00F0             @ 0226BE08 b8d0f9eb
    cmp      r0, #0                   @ 0226BE0C 000050e3
    blt      sub_0226BEF0             @ 0226BE10 360000ba
    moveq    r5, #1                   @ 0226BE14 0150a003
    cmp      r0, #3                   @ 0226BE18 030050e3
    moveq    r6, #0                   @ 0226BE1C 0060a003
    cmp      r0, #4                   @ 0226BE20 040050e3
    moveq    r6, #1                   @ 0226BE24 0160a003
    cmp      r0, #5                   @ 0226BE28 050050e3
    moveq    r6, #2                   @ 0226BE2C 0260a003
    cmp      r0, #6                   @ 0226BE30 060050e3
    ldr      r0, [sl, #0x38]          @ 0226BE34 38009ae5
    moveq    r6, #3                   @ 0226BE38 0360a003
    cmp      r6, r0                   @ 0226BE3C 000056e1
    moveq    r4, #1                   @ 0226BE40 0140a003
    b        sub_0226BEF0             @ 0226BE44 290000ea
loc_0226BE48:
    bl       thunk_0207A3E0           @ 0226BE48 6439f8eb
    and      r0, r0, #0x40            @ 0226BE4C 400000e2
    cmp      r0, #0x40                @ 0226BE50 400050e3
    bne      loc_0226BE78             @ 0226BE54 0700001a
    cmp      r6, #0                   @ 0226BE58 000056e3
    movne    r0, r7                   @ 0226BE5C 0700a011
    bne      loc_0226BE7C             @ 0226BE60 0500001a
    bl       thunk_0207A3C0           @ 0226BE64 5539f8eb
    and      r0, r0, #0x40            @ 0226BE68 400000e2
    cmp      r0, #0x40                @ 0226BE6C 400050e3
    moveq    r0, r7                   @ 0226BE70 0700a001
    beq      loc_0226BE7C             @ 0226BE74 0000000a
loc_0226BE78:
    mov      r0, #0                   @ 0226BE78 0000a0e3
loc_0226BE7C:
    cmp      r0, #0                   @ 0226BE7C 000050e3
    addne    r0, r6, #3               @ 0226BE80 03008612
    lsrne    r1, r0, #0x1f            @ 0226BE84 a01fa011
    rsbne    r0, r1, r0, lsl #30      @ 0226BE88 000f6110
    addne    r6, r1, r0, ror #30      @ 0226BE8C 606f8110
    bl       thunk_0207A3E0           @ 0226BE90 5239f8eb
    and      r0, r0, #0x80            @ 0226BE94 800000e2
    cmp      r0, #0x80                @ 0226BE98 800050e3
    bne      loc_0226BEC0             @ 0226BE9C 0700001a
    cmp      r6, #3                   @ 0226BEA0 030056e3
    movne    r0, #1                   @ 0226BEA4 0100a013
    bne      loc_0226BEC4             @ 0226BEA8 0500001a
    bl       thunk_0207A3C0           @ 0226BEAC 4339f8eb
    and      r0, r0, #0x80            @ 0226BEB0 800000e2
    cmp      r0, #0x80                @ 0226BEB4 800050e3
    moveq    r0, #1                   @ 0226BEB8 0100a003
    beq      loc_0226BEC4             @ 0226BEBC 0000000a
loc_0226BEC0:
    mov      r0, #0                   @ 0226BEC0 0000a0e3
loc_0226BEC4:
    cmp      r0, #0                   @ 0226BEC4 000050e3
    addne    r0, r6, #5               @ 0226BEC8 05008612
    lsrne    r1, r0, #0x1f            @ 0226BECC a01fa011
    rsbne    r0, r1, r0, lsl #30      @ 0226BED0 000f6110
    addne    r6, r1, r0, ror #30      @ 0226BED4 606f8110
    bl       thunk_0207A3C0           @ 0226BED8 3839f8eb
    tst      r0, #1                   @ 0226BEDC 010010e3
    movne    r4, #1                   @ 0226BEE0 0140a013
    bl       thunk_0207A3C0           @ 0226BEE4 3539f8eb
    tst      r0, #2                   @ 0226BEE8 020010e3
    movne    r5, #1                   @ 0226BEEC 0150a013

@ ======================================================================
@ sub_0226BEF0  [arm]  addr=0x0226BEF0 size=0x420  category=unknown
@   - Contains a loop
@   - Calls: sub_0226B224, sub_0226B260, sub_0226B1F8, sub_0226AE7C, sub_0226C310
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226BEF0:
    .arm
    cmp      r5, #0                   @ 0226BEF0 000055e3
    beq      loc_0226BF20             @ 0226BEF4 0900000a
    mov      r0, r8                   @ 0226BEF8 0800a0e1
    bl       sub_0208C1D4             @ 0226BEFC b480f8eb
    ldr      r0, [sl, #0x2c]          @ 0226BF00 2c009ae5
    mov      r1, #0x70                @ 0226BF04 7010a0e3
    bl       sub_020DFF58             @ 0226BF08 12d0f9eb
    ldr      r0, [sl, #0x28]          @ 0226BF0C 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226BF10 2c109ae5
    bl       sub_0226B224             @ 0226BF14 c2fcffeb
    rsb      r0, r8, #0xfc0           @ 0226BF18 3f0d68e2
    b        loc_0226C68C             @ 0226BF1C da0100ea
loc_0226BF20:
    cmp      r4, #0                   @ 0226BF20 000054e3
    beq      loc_0226BF7C             @ 0226BF24 1400000a
    mov      r0, #1                   @ 0226BF28 0100a0e3
    bl       sub_0208C1D4             @ 0226BF2C a880f8eb
    ldr      r2, [sl, #0x1c]          @ 0226BF30 1c209ae5
    ldr      r0, [sl, #0x34]          @ 0226BF34 34009ae5
    ldr      r1, [sl, #0x38]          @ 0226BF38 38109ae5
    and      r2, r2, #1               @ 0226BF3C 012002e2
    bl       sub_0226B260             @ 0226BF40 c6fcffeb
    str      r0, [sl, #0x3c]          @ 0226BF44 3c008ae5
    cmp      r0, #0                   @ 0226BF48 000050e3
    ldrne    r0, [pc, #0x4f8]         @ 0226BF4C f8049f15
    strne    r0, [sl, #0x20]          @ 0226BF50 20008a15
    bne      loc_0226C6E8             @ 0226BF54 e301001a
    ldr      r1, [sl, #0x38]          @ 0226BF58 38109ae5
    ldr      r0, [sl, #0x2c]          @ 0226BF5C 2c009ae5
    add      r1, r1, #0x82            @ 0226BF60 821081e2
    bl       sub_020DFF58             @ 0226BF64 fbcff9eb
    ldr      r0, [sl, #0x28]          @ 0226BF68 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226BF6C 2c109ae5
    bl       sub_0226B224             @ 0226BF70 abfcffeb
    ldr      r0, [pc, #0x4d4]         @ 0226BF74 d4049fe5
    b        loc_0226C68C             @ 0226BF78 c30100ea
loc_0226BF7C:
    ldr      r0, [sl, #0x38]          @ 0226BF7C 38009ae5
    cmp      r6, r0                   @ 0226BF80 000056e1
    beq      loc_0226C6E8             @ 0226BF84 d701000a
    mov      r0, #0                   @ 0226BF88 0000a0e3
    str      r6, [sl, #0x38]          @ 0226BF8C 38608ae5
    bl       sub_0208C2DC             @ 0226BF90 d180f8eb
    mov      r0, #0                   @ 0226BF94 0000a0e3
    bl       sub_0208C1D4             @ 0226BF98 8d80f8eb
    ldr      r1, [sl, #0x38]          @ 0226BF9C 38109ae5
    ldr      r0, [sl, #0x2c]          @ 0226BFA0 2c009ae5
    add      r1, r1, #0x78            @ 0226BFA4 781081e2
    b        loc_0226BB90             @ 0226BFA8 f8feffea
loc_0226BFAC:
    ldr      r0, [sl, #0x2c]          @ 0226BFAC 2c009ae5
    mov      r1, #6                   @ 0226BFB0 0610a0e3
    mov      r2, fp                   @ 0226BFB4 0b20a0e1
    bl       sub_020E0014             @ 0226BFB8 15d0f9eb
    cmp      r0, #0                   @ 0226BFBC 000050e3
    bne      loc_0226C6E8             @ 0226BFC0 c801001a
    b        loc_0226C3E4             @ 0226BFC4 060100ea
loc_0226BFC8:
    ldr      r0, [sl, #0x2c]          @ 0226BFC8 2c009ae5
    mov      r1, sb                   @ 0226BFCC 0910a0e1
    mov      r2, r4                   @ 0226BFD0 0420a0e1
    bl       sub_020E0014             @ 0226BFD4 0ed0f9eb
    cmp      r0, #0                   @ 0226BFD8 000050e3
    bne      loc_0226C6E8             @ 0226BFDC c101001a
    ldr      r0, [sl, #0x2c]          @ 0226BFE0 2c009ae5
    mov      r2, r4                   @ 0226BFE4 0420a0e1
    mov      r1, fp                   @ 0226BFE8 0b10a0e1
    bl       sub_020E0014             @ 0226BFEC 08d0f9eb
    cmp      r0, #0                   @ 0226BFF0 000050e3
    bne      loc_0226C6E8             @ 0226BFF4 bb01001a
    ldr      r0, [sl, #0x2c]          @ 0226BFF8 2c009ae5
    mov      r2, r4                   @ 0226BFFC 0420a0e1
    mov      r1, #5                   @ 0226C000 0510a0e3
    bl       sub_020E0014             @ 0226C004 02d0f9eb
    cmp      r0, #0                   @ 0226C008 000050e3
    bne      loc_0226C6E8             @ 0226C00C b501001a
    ldr      r0, [sl, #0x2c]          @ 0226C010 2c009ae5
    mov      r2, r4                   @ 0226C014 0420a0e1
    mov      r1, #6                   @ 0226C018 0610a0e3
    bl       sub_020E0014             @ 0226C01C fccff9eb
    cmp      r0, #0                   @ 0226C020 000050e3
    bne      loc_0226C6E8             @ 0226C024 af01001a
    ldr      r2, [sl, #0x1c]          @ 0226C028 1c209ae5
    ldr      r0, [sl, #0x34]          @ 0226C02C 34009ae5
    ldr      r1, [sl, #0x38]          @ 0226C030 38109ae5
    and      r2, r2, #1               @ 0226C034 012002e2
    bl       sub_0226B1F8             @ 0226C038 6efcffeb
    mov      r2, r0                   @ 0226C03C 0020a0e1
    mov      r1, r8                   @ 0226C040 0810a0e1
    ldr      r0, [sl, #0x30]          @ 0226C044 30009ae5
    sub      r3, r1, #3               @ 0226C048 033041e2
    bl       sub_020E0288             @ 0226C04C 8dd0f9eb
    ldr      r0, [sl, #0x30]          @ 0226C050 30009ae5
    mov      r1, sb                   @ 0226C054 0910a0e1
loc_0226C058:
    bl       sub_020DFF58             @ 0226C058 becff9eb
    str      r5, [sl, #0x20]          @ 0226C05C 20508ae5
    b        loc_0226C6E8             @ 0226C060 a00100ea
loc_0226C064:
    bl       sub_02111110             @ 0226C064 2994faeb
    ldr      r0, [pc, #0x3d4]         @ 0226C068 d4039fe5 | ptr 0x02273F78
    bl       sub_02111140             @ 0226C06C 3394faeb
    ldr      r1, [sl, #0x3c]          @ 0226C070 3c109ae5
    mov      r0, #0                   @ 0226C074 0000a0e3
    str      r1, [sp]                 @ 0226C078 00108de5
    ldr      r3, [pc, #0x3c4]         @ 0226C07C c4339fe5
    mov      r1, r0                   @ 0226C080 0010a0e1
    mov      r2, r0                   @ 0226C084 0020a0e1
    bl       sub_021111B0             @ 0226C088 4894faeb
    mov      r1, #0                   @ 0226C08C 0010a0e3
    ldr      r0, [sl, #0x2c]          @ 0226C090 2c009ae5
    mov      r2, r1                   @ 0226C094 0120a0e1
    bl       #0x20e01e0               @ 0226C098 50d0f9eb
    sub      r0, r5, #0x384           @ 0226C09C e10f45e2
    b        loc_0226C68C             @ 0226C0A0 790100ea
loc_0226C0A4:
    bl       sub_02111304             @ 0226C0A4 9694faeb
    cmp      r0, #0                   @ 0226C0A8 000050e3
    beq      loc_0226C6E8             @ 0226C0AC 8d01000a
    ldr      r0, [sl, #0x2c]          @ 0226C0B0 2c009ae5
    mov      r1, #0                   @ 0226C0B4 0010a0e3
    mov      r2, r7                   @ 0226C0B8 0720a0e1
    bl       #0x20e01e0               @ 0226C0BC 47d0f9eb
loc_0226C0C0:
    sub      r0, r6, #0xa             @ 0226C0C0 0a0046e2
    b        loc_0226C68C             @ 0226C0C4 700100ea
loc_0226C0C8:
    mov      r0, #0xe                 @ 0226C0C8 0e00a0e3
    bl       sub_0226AE7C             @ 0226C0CC 6afbffeb
    mov      r4, r0                   @ 0226C0D0 0040a0e1
    mov      r0, #0xf                 @ 0226C0D4 0f00a0e3
    bl       sub_0226AE7C             @ 0226C0D8 67fbffeb
    str      r0, [sp, #0xc]           @ 0226C0DC 0c008de5
    mov      r0, #0x10                @ 0226C0E0 1000a0e3
    bl       sub_0226AE7C             @ 0226C0E4 64fbffeb
    str      r0, [sp, #0x10]          @ 0226C0E8 10008de5
    mov      r0, #0                   @ 0226C0EC 0000a0e3
    str      r0, [sp, #0x2c]          @ 0226C0F0 2c008de5
    str      r0, [sp, #0x30]          @ 0226C0F4 30008de5
    strb     r0, [sp, #0x38]          @ 0226C0F8 3800cde5
    str      r0, [sp, #0x3c]          @ 0226C0FC 3c008de5
    str      r0, [sp, #0x58]          @ 0226C100 58008de5
    orr      r0, r7, #0x10000         @ 0226C104 010887e3
    str      r0, [sp, #0x54]          @ 0226C108 54008de5
    mov      r0, #0                   @ 0226C10C 0000a0e3
    sub      r0, r0, #1               @ 0226C110 010040e2
    str      r0, [sp, #0x34]          @ 0226C114 34008de5
    add      r0, sl, #0x44            @ 0226C118 44008ae2
    str      r0, [sp, #0x50]          @ 0226C11C 50008de5
    strb     r8, [sp, #0x3a]          @ 0226C120 3a80cde5
    mov      r1, r4                   @ 0226C124 0410a0e1
    strb     r7, [sp, #0x39]          @ 0226C128 3970cde5
    str      r7, [sp, #0x40]          @ 0226C12C 40708de5
    str      r7, [sp, #0x44]          @ 0226C130 44708de5
    add      r0, sp, #0x2c            @ 0226C134 2c008de2
    add      r2, sp, #0xc             @ 0226C138 0c208de2
    bl       sub_02098EC0             @ 0226C13C 5fb3f8eb
    mov      r1, #0                   @ 0226C140 0010a0e3
    ldr      r0, [sl, #0x2c]          @ 0226C144 2c009ae5
    mov      r2, r1                   @ 0226C148 0120a0e1
    bl       #0x20e01e0               @ 0226C14C 23d0f9eb
    b        loc_0226C1EC             @ 0226C150 250000ea
loc_0226C154:
    bl       sub_0209AB68             @ 0226C154 83baf8eb
    cmp      r0, #0                   @ 0226C158 000050e3
    beq      loc_0226C6E8             @ 0226C15C 6101000a
    ldr      r0, [sl, #0x44]          @ 0226C160 44009ae5
    cmp      r0, #0                   @ 0226C164 000050e3
    ldreq    r0, [pc, #0x2b8]         @ 0226C168 b8029f05
    streq    r8, [sl, #0x48]          @ 0226C16C 48808a05
    streq    r0, [sl, #0x20]          @ 0226C170 20008a05
    subne    r0, r4, #0x820           @ 0226C174 820e4412
    b        loc_0226C624             @ 0226C178 290100ea
loc_0226C17C:
    ldr      r0, [sl, #0x2c]          @ 0226C17C 2c009ae5
    mov      r1, #0x6e                @ 0226C180 6e10a0e3
    bl       sub_020DFF58             @ 0226C184 73cff9eb
    ldr      r0, [sl, #0x2c]          @ 0226C188 2c009ae5
    mov      r1, #0                   @ 0226C18C 0010a0e3
    mov      r2, r7                   @ 0226C190 0720a0e1
    bl       #0x20e01e0               @ 0226C194 11d0f9eb
    ldr      r0, [sl, #0x30]          @ 0226C198 30009ae5
    mov      r1, fp                   @ 0226C19C 0b10a0e1
    bl       sub_020DFF58             @ 0226C1A0 6ccff9eb
    mov      r0, #0xfa0               @ 0226C1A4 fa0ea0e3
    b        loc_0226C68C             @ 0226C1A8 370100ea
loc_0226C1AC:
    ldr      r0, [sl, #0x2c]          @ 0226C1AC 2c009ae5
    mov      r1, #0xd3                @ 0226C1B0 d310a0e3
    b        loc_0226C058             @ 0226C1B4 a7ffffea
loc_0226C1B8:
    ldr      r0, [sl, #0x2c]          @ 0226C1B8 2c009ae5
    mov      r1, #9                   @ 0226C1BC 0910a0e3
    mov      r2, fp                   @ 0226C1C0 0b20a0e1
    bl       sub_020E0014             @ 0226C1C4 92cff9eb
    cmp      r0, #0                   @ 0226C1C8 000050e3
    bne      loc_0226C6E8             @ 0226C1CC 4501001a
    ldr      r1, [sl, #0x38]          @ 0226C1D0 38109ae5
    ldr      r0, [sl, #0x2c]          @ 0226C1D4 2c009ae5
    add      r1, r1, #0xdc            @ 0226C1D8 dc1081e2
    bl       sub_020DFF58             @ 0226C1DC 5dcff9eb
    ldr      r0, [sl, #0x28]          @ 0226C1E0 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226C1E4 2c109ae5
    bl       sub_0226B224             @ 0226C1E8 0dfcffeb
loc_0226C1EC:
    add      r0, r5, #0xa             @ 0226C1EC 0a0085e2
    b        loc_0226C68C             @ 0226C1F0 250100ea
loc_0226C1F4:
    mov      r4, #0                   @ 0226C1F4 0040a0e3
    mov      r5, r4                   @ 0226C1F8 0450a0e1
    ldr      r6, [sl, #0x38]          @ 0226C1FC 38609ae5
    bl       thunk_0207B370           @ 0226C200 5a3cf8eb
    cmp      r0, #0                   @ 0226C204 000050e3
    beq      loc_0226C268             @ 0226C208 1600000a
    bl       touch_get_x              @ 0226C20C 673cf8eb
    mov      r7, r0                   @ 0226C210 0070a0e1
    bl       touch_get_y              @ 0226C214 693cf8eb
    mov      r2, r7                   @ 0226C218 0720a0e1
    mov      r3, r0                   @ 0226C21C 0030a0e1
    ldr      r0, [sl, #0x2c]          @ 0226C220 2c009ae5
    sub      r1, r4, #1               @ 0226C224 011044e2
    bl       sub_020E00F0             @ 0226C228 b0cff9eb
    cmp      r0, #0                   @ 0226C22C 000050e3
    blt      sub_0226C310             @ 0226C230 360000ba
    moveq    r5, #1                   @ 0226C234 0150a003
    cmp      r0, #7                   @ 0226C238 070050e3
    moveq    r6, #0                   @ 0226C23C 0060a003
    cmp      r0, #8                   @ 0226C240 080050e3
    moveq    r6, #1                   @ 0226C244 0160a003
    cmp      r0, #9                   @ 0226C248 090050e3
    moveq    r6, #2                   @ 0226C24C 0260a003
    cmp      r0, #0xa                 @ 0226C250 0a0050e3
    ldr      r0, [sl, #0x38]          @ 0226C254 38009ae5
    moveq    r6, #3                   @ 0226C258 0360a003
    cmp      r6, r0                   @ 0226C25C 000056e1
    moveq    r4, #1                   @ 0226C260 0140a003
    b        sub_0226C310             @ 0226C264 290000ea
loc_0226C268:
    bl       thunk_0207A3E0           @ 0226C268 5c38f8eb
    and      r0, r0, #0x40            @ 0226C26C 400000e2
    cmp      r0, #0x40                @ 0226C270 400050e3
    bne      loc_0226C298             @ 0226C274 0700001a
    cmp      r6, #0                   @ 0226C278 000056e3
    movne    r0, r7                   @ 0226C27C 0700a011
    bne      loc_0226C29C             @ 0226C280 0500001a
    bl       thunk_0207A3C0           @ 0226C284 4d38f8eb
    and      r0, r0, #0x40            @ 0226C288 400000e2
    cmp      r0, #0x40                @ 0226C28C 400050e3
    moveq    r0, r7                   @ 0226C290 0700a001
    beq      loc_0226C29C             @ 0226C294 0000000a
loc_0226C298:
    mov      r0, #0                   @ 0226C298 0000a0e3
loc_0226C29C:
    cmp      r0, #0                   @ 0226C29C 000050e3
    addne    r0, r6, #3               @ 0226C2A0 03008612
    lsrne    r1, r0, #0x1f            @ 0226C2A4 a01fa011
    rsbne    r0, r1, r0, lsl #30      @ 0226C2A8 000f6110
    addne    r6, r1, r0, ror #30      @ 0226C2AC 606f8110
    bl       thunk_0207A3E0           @ 0226C2B0 4a38f8eb
    and      r0, r0, #0x80            @ 0226C2B4 800000e2
    cmp      r0, #0x80                @ 0226C2B8 800050e3
    bne      loc_0226C2E0             @ 0226C2BC 0700001a
    cmp      r6, #3                   @ 0226C2C0 030056e3
    movne    r0, #1                   @ 0226C2C4 0100a013
    bne      loc_0226C2E4             @ 0226C2C8 0500001a
    bl       thunk_0207A3C0           @ 0226C2CC 3b38f8eb
    and      r0, r0, #0x80            @ 0226C2D0 800000e2
    cmp      r0, #0x80                @ 0226C2D4 800050e3
    moveq    r0, #1                   @ 0226C2D8 0100a003
    beq      loc_0226C2E4             @ 0226C2DC 0000000a
loc_0226C2E0:
    mov      r0, #0                   @ 0226C2E0 0000a0e3
loc_0226C2E4:
    cmp      r0, #0                   @ 0226C2E4 000050e3
    addne    r0, r6, #5               @ 0226C2E8 05008612
    lsrne    r1, r0, #0x1f            @ 0226C2EC a01fa011
    rsbne    r0, r1, r0, lsl #30      @ 0226C2F0 000f6110
    addne    r6, r1, r0, ror #30      @ 0226C2F4 606f8110
    bl       thunk_0207A3C0           @ 0226C2F8 3038f8eb
    tst      r0, #1                   @ 0226C2FC 010010e3
    movne    r4, #1                   @ 0226C300 0140a013
    bl       thunk_0207A3C0           @ 0226C304 2d38f8eb
    tst      r0, #2                   @ 0226C308 020010e3
    movne    r5, #1                   @ 0226C30C 0150a013

@ ======================================================================
@ sub_0226C310  [arm]  addr=0x0226C310 size=0x3E8  category=unknown
@   - Contains a loop
@   - Calls: sub_0226B224, sub_0226B260, sub_0226B1F8, sub_0226AE7C, sub_0226B118
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226C310:
    .arm
    cmp      r5, #0                   @ 0226C310 000055e3
    beq      loc_0226C340             @ 0226C314 0900000a
    mov      r0, #2                   @ 0226C318 0200a0e3
    bl       sub_0208C1D4             @ 0226C31C ac7ff8eb
    ldr      r0, [sl, #0x2c]          @ 0226C320 2c009ae5
    mov      r1, #0xd4                @ 0226C324 d410a0e3
    bl       sub_020DFF58             @ 0226C328 0acff9eb
    ldr      r0, [sl, #0x28]          @ 0226C32C 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226C330 2c109ae5
    bl       sub_0226B224             @ 0226C334 bafbffeb
    ldr      r0, [pc, #0x114]         @ 0226C338 14019fe5
    b        loc_0226C68C             @ 0226C33C d20000ea
loc_0226C340:
    cmp      r4, #0                   @ 0226C340 000054e3
    beq      loc_0226C39C             @ 0226C344 1400000a
    mov      r0, #1                   @ 0226C348 0100a0e3
    bl       sub_0208C1D4             @ 0226C34C a07ff8eb
    ldr      r2, [sl, #0x1c]          @ 0226C350 1c209ae5
    ldr      r0, [sl, #0x34]          @ 0226C354 34009ae5
    ldr      r1, [sl, #0x38]          @ 0226C358 38109ae5
    and      r2, r2, #1               @ 0226C35C 012002e2
    bl       sub_0226B260             @ 0226C360 befbffeb
    str      r0, [sl, #0x3c]          @ 0226C364 3c008ae5
    cmp      r0, #0                   @ 0226C368 000050e3
    movne    r0, #0x1f40              @ 0226C36C 7d0da013
    strne    r0, [sl, #0x20]          @ 0226C370 20008a15
    bne      loc_0226C6E8             @ 0226C374 db00001a
    ldr      r1, [sl, #0x38]          @ 0226C378 38109ae5
    ldr      r0, [sl, #0x2c]          @ 0226C37C 2c009ae5
    add      r1, r1, #0xe6            @ 0226C380 e61081e2
    bl       sub_020DFF58             @ 0226C384 f3cef9eb
    ldr      r0, [sl, #0x28]          @ 0226C388 28009ae5
    ldr      r1, [sl, #0x2c]          @ 0226C38C 2c109ae5
    bl       sub_0226B224             @ 0226C390 a3fbffeb
    mov      r0, #0x1b80              @ 0226C394 6e0da0e3
    b        loc_0226C68C             @ 0226C398 bb0000ea
loc_0226C39C:
    ldr      r0, [sl, #0x38]          @ 0226C39C 38009ae5
    cmp      r6, r0                   @ 0226C3A0 000056e1
    beq      loc_0226C6E8             @ 0226C3A4 cf00000a
    mov      r0, #0                   @ 0226C3A8 0000a0e3
    str      r6, [sl, #0x38]          @ 0226C3AC 38608ae5
    bl       sub_0208C2DC             @ 0226C3B0 c97ff8eb
    mov      r0, #0                   @ 0226C3B4 0000a0e3
    bl       sub_0208C1D4             @ 0226C3B8 857ff8eb
    ldr      r1, [sl, #0x38]          @ 0226C3BC 38109ae5
    ldr      r0, [sl, #0x2c]          @ 0226C3C0 2c009ae5
    add      r1, r1, #0xdc            @ 0226C3C4 dc1081e2
    b        loc_0226BB90             @ 0226C3C8 f0fdffea
loc_0226C3CC:
    ldr      r0, [sl, #0x2c]          @ 0226C3CC 2c009ae5
    mov      r1, #9                   @ 0226C3D0 0910a0e3
    mov      r2, fp                   @ 0226C3D4 0b20a0e1
    bl       sub_020E0014             @ 0226C3D8 0dcff9eb
    cmp      r0, #0                   @ 0226C3DC 000050e3
    bne      loc_0226C6E8             @ 0226C3E0 c000001a
loc_0226C3E4:
    ldr      r0, [sl, #0x2c]          @ 0226C3E4 2c009ae5
    mov      r1, #0xa                 @ 0226C3E8 0a10a0e3
    bl       sub_020DFF58             @ 0226C3EC d9cef9eb
    ldr      r0, [sl, #0x30]          @ 0226C3F0 30009ae5
    mov      r1, r8                   @ 0226C3F4 0810a0e1
    bl       sub_020DFF58             @ 0226C3F8 d6cef9eb
    mov      r0, #0x3e8               @ 0226C3FC fa0fa0e3
    b        loc_0226C68C             @ 0226C400 a10000ea
    .word    0x02273FAC          @ 0226C404
    .word    0x00001770          @ 0226C408
    .word    0x000003F2          @ 0226C40C
    .word    0x00000834          @ 0226C410
    .word    0x00000FB4          @ 0226C414
    .word    0x00000BC2          @ 0226C418
    .word    0x00001FA4          @ 0226C41C
    .word    0x00001B62          @ 0226C420
    .word    0x0000271A          @ 0226C424
    .word    0x00002AF8          @ 0226C428
    .word    0x02273F7C          @ 0226C42C
    .word    0x02273FB8          @ 0226C430
    .word    0x02274028          @ 0226C434
    .word    0x022740E8          @ 0226C438
    .word    0x00000BB8          @ 0226C43C
    .word    0x00000406          @ 0226C440
    .word    0x02273F78          @ 0226C444
    .word    0x00000501          @ 0226C448
    .word    0x00001388          @ 0226C44C
    .word    0x00000FC8          @ 0226C450
    .word    0x00001B76          @ 0226C454
loc_0226C458:
    ldr      r0, [sl, #0x2c]          @ 0226C458 2c009ae5
    mov      r2, r6                   @ 0226C45C 0620a0e1
    mov      r1, #7                   @ 0226C460 0710a0e3
    bl       sub_020E0014             @ 0226C464 eacef9eb
    cmp      r0, #0                   @ 0226C468 000050e3
    bne      loc_0226C6E8             @ 0226C46C 9d00001a
    ldr      r0, [sl, #0x2c]          @ 0226C470 2c009ae5
    mov      r2, r6                   @ 0226C474 0620a0e1
    mov      r1, #8                   @ 0226C478 0810a0e3
    bl       sub_020E0014             @ 0226C47C e4cef9eb
    cmp      r0, #0                   @ 0226C480 000050e3
    bne      loc_0226C6E8             @ 0226C484 9700001a
    ldr      r0, [sl, #0x2c]          @ 0226C488 2c009ae5
    mov      r2, r6                   @ 0226C48C 0620a0e1
    mov      r1, #0xa                 @ 0226C490 0a10a0e3
    bl       sub_020E0014             @ 0226C494 decef9eb
    cmp      r0, #0                   @ 0226C498 000050e3
    bne      loc_0226C6E8             @ 0226C49C 9100001a
    ldr      r0, [sl, #0x2c]          @ 0226C4A0 2c009ae5
    mov      r2, r6                   @ 0226C4A4 0620a0e1
    mov      r1, #9                   @ 0226C4A8 0910a0e3
    bl       sub_020E0014             @ 0226C4AC d8cef9eb
    cmp      r0, #0                   @ 0226C4B0 000050e3
    bne      loc_0226C6E8             @ 0226C4B4 8b00001a
    ldr      r2, [sl, #0x1c]          @ 0226C4B8 1c209ae5
    ldr      r0, [sl, #0x34]          @ 0226C4BC 34009ae5
    ldr      r1, [sl, #0x38]          @ 0226C4C0 38109ae5
    and      r2, r2, #1               @ 0226C4C4 012002e2
    bl       sub_0226B1F8             @ 0226C4C8 4afbffeb
    mov      r2, r0                   @ 0226C4CC 0020a0e1
    mov      r1, r8                   @ 0226C4D0 0810a0e1
    ldr      r0, [sl, #0x30]          @ 0226C4D4 30009ae5
    sub      r3, r1, #3               @ 0226C4D8 033041e2
    bl       sub_020E0288             @ 0226C4DC 69cff9eb
    ldr      r0, [sl, #0x30]          @ 0226C4E0 30009ae5
    mov      r1, sb                   @ 0226C4E4 0910a0e1
    bl       sub_020DFF58             @ 0226C4E8 9acef9eb
    add      r0, r4, #0x384           @ 0226C4EC e10f84e2
    b        loc_0226C68C             @ 0226C4F0 650000ea
loc_0226C4F4:
    bl       sub_02111110             @ 0226C4F4 0593faeb
    ldr      r0, [pc, #-0xbc]         @ 0226C4F8 bc001fe5 | ptr 0x02273F78
    bl       sub_02111140             @ 0226C4FC 0f93faeb
    ldr      r1, [sl, #0x3c]          @ 0226C500 3c109ae5
    mov      r0, #0                   @ 0226C504 0000a0e3
    str      r1, [sp]                 @ 0226C508 00108de5
    ldr      r3, [pc, #-0xcc]         @ 0226C50C cc301fe5
    mov      r1, r0                   @ 0226C510 0010a0e1
    mov      r2, r0                   @ 0226C514 0020a0e1
    bl       sub_021111B0             @ 0226C518 2493faeb
    mov      r1, #0                   @ 0226C51C 0010a0e3
    ldr      r0, [sl, #0x2c]          @ 0226C520 2c009ae5
    mov      r2, r1                   @ 0226C524 0120a0e1
    b        loc_0226BCAC             @ 0226C528 dffdffea
loc_0226C52C:
    bl       sub_02111304             @ 0226C52C 7493faeb
    cmp      r0, #0                   @ 0226C530 000050e3
    beq      loc_0226C6E8             @ 0226C534 6b00000a
    ldr      r0, [sl, #0x2c]          @ 0226C538 2c009ae5
    mov      r1, #0                   @ 0226C53C 0010a0e3
    mov      r2, r7                   @ 0226C540 0720a0e1
    bl       #0x20e01e0               @ 0226C544 25cff9eb
    ldr      r0, [pc, #-0x130]        @ 0226C548 30011fe5
    b        loc_0226C68C             @ 0226C54C 4e0000ea
loc_0226C550:
    mov      r4, #0xe                 @ 0226C550 0e40a0e3
    mov      r0, r4                   @ 0226C554 0400a0e1
    bl       sub_0226AE7C             @ 0226C558 47faffeb
    mov      r5, r0                   @ 0226C55C 0050a0e1
    mov      r0, #0xf                 @ 0226C560 0f00a0e3
    bl       sub_0226AE7C             @ 0226C564 44faffeb
    str      r0, [sp, #0xc]           @ 0226C568 0c008de5
    mov      r0, #0x10                @ 0226C56C 1000a0e3
    bl       sub_0226AE7C             @ 0226C570 41faffeb
    str      r0, [sp, #0x10]          @ 0226C574 10008de5
    mov      r0, #0                   @ 0226C578 0000a0e3
    str      r0, [sp, #0x2c]          @ 0226C57C 2c008de5
    str      r0, [sp, #0x30]          @ 0226C580 30008de5
    strb     r0, [sp, #0x38]          @ 0226C584 3800cde5
    str      r0, [sp, #0x3c]          @ 0226C588 3c008de5
    str      r0, [sp, #0x58]          @ 0226C58C 58008de5
    sub      r0, r0, #1               @ 0226C590 010040e2
    str      r0, [sp, #0x34]          @ 0226C594 34008de5
    add      r0, sl, #0x44            @ 0226C598 44008ae2
    str      r0, [sp, #0x50]          @ 0226C59C 50008de5
    orr      r0, r7, #0x10000         @ 0226C5A0 010887e3
    str      r0, [sp, #0x54]          @ 0226C5A4 54008de5
    strb     r8, [sp, #0x3a]          @ 0226C5A8 3a80cde5
    mov      r1, r5                   @ 0226C5AC 0510a0e1
    strb     r7, [sp, #0x39]          @ 0226C5B0 3970cde5
    str      r7, [sp, #0x40]          @ 0226C5B4 40708de5
    str      r7, [sp, #0x44]          @ 0226C5B8 44708de5
    add      r0, sp, #0x2c            @ 0226C5BC 2c008de2
    add      r2, sp, #0xc             @ 0226C5C0 0c208de2
    bl       sub_02098EC0             @ 0226C5C4 3db2f8eb
    mov      r1, #0                   @ 0226C5C8 0010a0e3
    ldr      r0, [sl, #0x2c]          @ 0226C5CC 2c009ae5
    mov      r2, r1                   @ 0226C5D0 0120a0e1
    bl       #0x20e01e0               @ 0226C5D4 01cff9eb
    ldr      r0, [sl, #0x2c]          @ 0226C5D8 2c009ae5
    mov      r2, r7                   @ 0226C5DC 0720a0e1
    mov      r1, #0xb                 @ 0226C5E0 0b10a0e3
    bl       #0x20e01e0               @ 0226C5E4 fdcef9eb
    rsb      r0, r4, #0x2340          @ 0226C5E8 8d0d64e2
    b        loc_0226C68C             @ 0226C5EC 260000ea
loc_0226C5F0:
    bl       sub_0209AB68             @ 0226C5F0 5cb9f8eb
    cmp      r0, #0                   @ 0226C5F4 000050e3
    beq      loc_0226C6E8             @ 0226C5F8 3a00000a
    ldr      r0, [sl, #0x2c]          @ 0226C5FC 2c009ae5
    mov      r1, #0xb                 @ 0226C600 0b10a0e3
    mov      r2, #0                   @ 0226C604 0020a0e3
    bl       #0x20e01e0               @ 0226C608 f4cef9eb
    ldr      r0, [sl, #0x44]          @ 0226C60C 44009ae5
    cmp      r0, #0                   @ 0226C610 000050e3
    ldreq    r0, [pc, #-0x1f4]        @ 0226C614 f4011f05
    streq    r8, [sl, #0x48]          @ 0226C618 48808a05
    streq    r0, [sl, #0x20]          @ 0226C61C 20008a05
    addne    r0, r4, #0x398           @ 0226C620 e60f8412
loc_0226C624:
    strne    r0, [sl, #0x20]          @ 0226C624 20008a15
    b        loc_0226C6E8             @ 0226C628 2e0000ea
loc_0226C62C:
    ldr      r0, [sl, #0x2c]          @ 0226C62C 2c009ae5
    mov      r1, #0xd2                @ 0226C630 d210a0e3
    bl       sub_020DFF58             @ 0226C634 47cef9eb
    ldr      r0, [sl, #0x2c]          @ 0226C638 2c009ae5
    mov      r1, #0                   @ 0226C63C 0010a0e3
    mov      r2, r7                   @ 0226C640 0720a0e1
    bl       #0x20e01e0               @ 0226C644 e5cef9eb
    ldr      r0, [sl, #0x30]          @ 0226C648 30009ae5
    mov      r1, fp                   @ 0226C64C 0b10a0e1
    bl       sub_020DFF58             @ 0226C650 40cef9eb
    add      r0, r5, #0x3e8           @ 0226C654 fa0f85e2
    b        loc_0226C68C             @ 0226C658 0b0000ea
loc_0226C65C:
    ldr      r0, [sl, #0x1c]          @ 0226C65C 1c009ae5
    tst      r0, #1                   @ 0226C660 010010e3
    ldr      r0, [sl, #0x54]          @ 0226C664 54009ae5
    movne    r2, r7                   @ 0226C668 0720a011
    str      r0, [sp]                 @ 0226C66C 00008de5
    ldr      r0, [sl, #0x34]          @ 0226C670 34009ae5
    ldr      r1, [sl, #0x38]          @ 0226C674 38109ae5
    ldr      r3, [sl, #0x50]          @ 0226C678 50309ae5
    moveq    r2, #0                   @ 0226C67C 0020a003
    bl       sub_0226B118             @ 0226C680 a4faffeb
    ldr      r0, [pc, #0x68]          @ 0226C684 68009fe5
    str      r8, [sl, #0x48]          @ 0226C688 48808ae5
loc_0226C68C:
    str      r0, [sl, #0x20]          @ 0226C68C 20008ae5
    b        loc_0226C6E8             @ 0226C690 140000ea
loc_0226C694:
    mov      r2, #0                   @ 0226C694 0020a0e3
    sub      r3, r2, #1               @ 0226C698 013042e2
    mov      r0, sb                   @ 0226C69C 0900a0e1
    mov      r1, r7                   @ 0226C6A0 0710a0e1
    bl       sub_020797EC             @ 0226C6A4 5034f8eb
    add      r0, r6, #0x7d0           @ 0226C6A8 7d0e86e2
    b        loc_0226C68C             @ 0226C6AC f6ffffea
loc_0226C6B0:
    mov      r0, sb                   @ 0226C6B0 0900a0e1
    bl       sub_02079920             @ 0226C6B4 9934f8eb
    cmp      r0, #0                   @ 0226C6B8 000050e3
    beq      loc_0226C6E8             @ 0226C6BC 0900000a
    ldr      r0, [sl, #0x2c]          @ 0226C6C0 2c009ae5
    bl       sub_020DFFD8             @ 0226C6C4 43cef9eb
    ldr      r0, [sl, #0x30]          @ 0226C6C8 30009ae5
    bl       sub_020DFFD8             @ 0226C6CC 41cef9eb
    ldr      r0, [sl, #0x28]          @ 0226C6D0 28009ae5
    bl       sub_02110AF4             @ 0226C6D4 0691faeb
    ldr      r0, [sl, #0x24]          @ 0226C6D8 24009ae5
    bl       sub_02106358             @ 0226C6DC 1d67faeb
    mov      r0, sl                   @ 0226C6E0 0a00a0e1
    bl       sub_02079118             @ 0226C6E4 8b32f8eb
loc_0226C6E8:
    mov      r0, #1                   @ 0226C6E8 0100a0e3
    add      sp, sp, #0x78            @ 0226C6EC 78d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226C6F0 f88fbde8
    .word    0x00002EE0          @ 0226C6F4

@ ======================================================================
@ sub_0226C6F8  [arm]  addr=0x0226C6F8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0226C720, sub_0226C728
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226C6F8:
    .arm
    asr      r2, r0, #2               @ 0226C6F8 4021a0e1
    add      r0, r0, r2, lsr #29      @ 0226C6FC a20e80e0
    asr      r2, r1, #2               @ 0226C700 4121a0e1
    asr      r3, r0, #3               @ 0226C704 c031a0e1
    add      r0, r1, r2, lsr #29      @ 0226C708 a20e81e0
    cmp      r3, #3                   @ 0226C70C 030053e3
    asr      r0, r0, #3               @ 0226C710 c001a0e1
    blt      thunk_0226C720           @ 0226C714 010000ba
    cmp      r3, #0x1e                @ 0226C718 1e0053e3
    ble      sub_0226C728             @ 0226C71C 010000da

@ ======================================================================
@ thunk_0226C720  [arm]  addr=0x0226C720 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0226C720:
    .arm
    mvn      r0, #0                   @ 0226C720 0000e0e3
    bx       lr                       @ 0226C724 1eff2fe1

@ ======================================================================
@ sub_0226C728  [arm]  addr=0x0226C728 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0226C738, sub_0226C740
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226C728:
    .arm
    cmp      r0, #0xa                 @ 0226C728 0a0050e3
    blt      thunk_0226C738           @ 0226C72C 010000ba
    cmp      r0, #0x12                @ 0226C730 120050e3
    ble      sub_0226C740             @ 0226C734 010000da

@ ======================================================================
@ thunk_0226C738  [arm]  addr=0x0226C738 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0226C738:
    .arm
    mvn      r0, #0                   @ 0226C738 0000e0e3
    bx       lr                       @ 0226C73C 1eff2fe1

@ ======================================================================
@ sub_0226C740  [arm]  addr=0x0226C740 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226C740:
    .arm
    sub      r0, r0, #0xa             @ 0226C740 0a0040e2
    add      r0, r0, r0, lsr #31      @ 0226C744 a00f80e0
    asr      r0, r0, #1               @ 0226C748 c000a0e1
    bx       lr                       @ 0226C74C 1eff2fe1

@ ======================================================================
@ sub_0226C750  [arm]  addr=0x0226C750 size=0x130  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0226AEE8, sub_02266B3C, sub_02269FF0, sub_0226A11C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226C750:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0226C750 f8432de9
    sub      sp, sp, #8               @ 0226C754 08d04de2
    ldr      sb, [pc, #0x110]         @ 0226C758 10919fe5
    mov      r8, r0                   @ 0226C75C 0080a0e1
    ldr      r0, [sb]                 @ 0226C760 000099e5
    mov      r7, r1                   @ 0226C764 0170a0e1
    cmp      r0, #0                   @ 0226C768 000050e3
    mov      r6, r2                   @ 0226C76C 0260a0e1
    mov      r5, r3                   @ 0226C770 0350a0e1
    addne    sp, sp, #8               @ 0226C774 08d08d12
    movne    r0, #0                   @ 0226C778 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0226C77C f883bd18
    ldr      r0, [pc, #0xec]          @ 0226C780 ec009fe5 | func pointer
    ldr      r1, [pc, #0xec]          @ 0226C784 ec109fe5 | func pointer
    mov      r2, #0x200               @ 0226C788 022ca0e3
    bl       cache_mpu_02079040       @ 0226C78C 2b32f8eb
    mov      r4, r0                   @ 0226C790 0040a0e1
    ldr      r1, [r4, #0x14]          @ 0226C794 141094e5
    mov      r0, #0xe                 @ 0226C798 0e00a0e3
    str      r1, [sb]                 @ 0226C79C 001089e5
    bl       mode_change              @ 0226C7A0 d95cf8eb
    str      r7, [r4, #0x2c]          @ 0226C7A4 2c7084e5
    str      r6, [r4, #0x30]          @ 0226C7A8 306084e5
    mov      r7, #0                   @ 0226C7AC 0070a0e3
    ldr      r0, [sp, #0x28]          @ 0226C7B0 28009de5
    str      r5, [r4, #0x24]          @ 0226C7B4 245084e5
    str      r0, [r4, #0x28]          @ 0226C7B8 280084e5
    str      r8, [r4, #0x38]          @ 0226C7BC 388084e5
    str      r7, [r8]                 @ 0226C7C0 007088e5
    str      r7, [r4, #0x34]          @ 0226C7C4 347084e5
    str      r7, [r4, #0x1c]          @ 0226C7C8 1c7084e5
    str      r7, [r4, #0x48]          @ 0226C7CC 487084e5
    str      r7, [r4, #0x4c]          @ 0226C7D0 4c7084e5
    sub      r6, r7, #1               @ 0226C7D4 016047e2
    str      r6, [r4, #0x40]          @ 0226C7D8 406084e5
    str      r6, [r4, #0x44]          @ 0226C7DC 446084e5
    str      r7, [r4, #0x54]          @ 0226C7E0 547084e5
    ldr      r5, [r4, #0x30]          @ 0226C7E4 305094e5
    mov      r0, r5                   @ 0226C7E8 0500a0e1
    bl       sub_0226AEE8             @ 0226C7EC bdf9ffeb
    mov      r2, r5                   @ 0226C7F0 0520a0e1
    mov      r5, #1                   @ 0226C7F4 0150a0e3
    mov      r1, r0                   @ 0226C7F8 0010a0e1
    mov      r0, r5                   @ 0226C7FC 0500a0e1
    bl       sub_02266B3C             @ 0226C800 cde8ffeb
    str      r7, [sp]                 @ 0226C804 00708de5
    mov      r0, r5                   @ 0226C808 0500a0e1
    mov      r1, r6                   @ 0226C80C 0610a0e1
    mov      r2, r6                   @ 0226C810 0620a0e1
    mov      r3, #0xf                 @ 0226C814 0f30a0e3
    str      r7, [sp, #4]             @ 0226C818 04708de5
    bl       sub_02269FF0             @ 0226C81C f3f5ffeb
    mov      r0, r7                   @ 0226C820 0700a0e1
    bl       sub_0226A11C             @ 0226C824 3cf6ffeb
    ldr      r0, [pc, #0x4c]          @ 0226C828 4c009fe5
    mov      r1, #0x7a                @ 0226C82C 7a10a0e3
    ldr      r0, [r0]                 @ 0226C830 000090e5
    mov      r2, #4                   @ 0226C834 0420a0e3
    bl       heap_alloc               @ 0226C838 a3eff6eb
    movs     r6, r0                   @ 0226C83C 0060b0e1
    beq      loc_0226C848             @ 0226C840 0000000a
    bl       alloc_count_inc          @ 0226C844 3336f8eb
loc_0226C848:
    mov      r5, #0                   @ 0226C848 0050a0e3
    mov      r0, r6                   @ 0226C84C 0600a0e1
    mov      r1, r5                   @ 0226C850 0510a0e1
    mov      r2, #0x7a                @ 0226C854 7a20a0e3
    str      r6, [r4, #0x60]          @ 0226C858 606084e5
    bl       mi_cpu_fill8             @ 0226C85C c96df6eb
    str      r5, [r4, #0x64]          @ 0226C860 645084e5
    mov      r0, #1                   @ 0226C864 0100a0e3
    add      sp, sp, #8               @ 0226C868 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0226C86C f883bde8
    .word    0x02278364          @ 0226C870
    .word    0x0226C914          @ 0226C874 | func pointer -> format_0226C914
    .word    0x0226C924          @ 0226C878 | func pointer -> format_0226C924
    .word    0x02173614          @ 0226C87C

@ ======================================================================
@ sub_0226C880  [arm]  addr=0x0226C880 size=0x94  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226C880:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0226C880 f0412de9
    ldr      r5, [pc, #0x7c]          @ 0226C884 7c509fe5
    mov      r4, r0                   @ 0226C888 0040a0e1
    ldr      r0, [r5]                 @ 0226C88C 000095e5
    mov      r8, r1                   @ 0226C890 0180a0e1
    cmp      r0, #0                   @ 0226C894 000050e3
    mov      r7, r2                   @ 0226C898 0270a0e1
    movne    r0, #0                   @ 0226C89C 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 0226C8A0 f081bd18
    ldr      r0, [pc, #0x60]          @ 0226C8A4 60009fe5 | func pointer
    ldr      r1, [pc, #0x60]          @ 0226C8A8 60109fe5 | func pointer
    mov      r2, #0x200               @ 0226C8AC 022ca0e3
    bl       cache_mpu_02079040       @ 0226C8B0 e231f8eb
    mov      r6, r0                   @ 0226C8B4 0060a0e1
    ldr      r1, [r6, #0x14]          @ 0226C8B8 141096e5
    mov      r0, #0xe                 @ 0226C8BC 0e00a0e3
    str      r1, [r5]                 @ 0226C8C0 001085e5
    bl       mode_change              @ 0226C8C4 905cf8eb
    str      r8, [r6, #0x2c]          @ 0226C8C8 2c8086e5
    str      r7, [r6, #0x30]          @ 0226C8CC 307086e5
    mov      r1, #0                   @ 0226C8D0 0010a0e3
    str      r4, [r6, #0x38]          @ 0226C8D4 384086e5
    str      r1, [r4]                 @ 0226C8D8 001084e5
    str      r1, [r6, #0x34]          @ 0226C8DC 341086e5
    str      r1, [r6, #0x1c]          @ 0226C8E0 1c1086e5
    str      r1, [r6, #0x48]          @ 0226C8E4 481086e5
    str      r1, [r6, #0x4c]          @ 0226C8E8 4c1086e5
    sub      r0, r1, #1               @ 0226C8EC 010041e2
    str      r0, [r6, #0x40]          @ 0226C8F0 400086e5
    str      r0, [r6, #0x44]          @ 0226C8F4 440086e5
    str      r1, [r6, #0x60]          @ 0226C8F8 601086e5
    str      r1, [r6, #0x64]          @ 0226C8FC 641086e5
    mov      r0, #1                   @ 0226C900 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0226C904 f081bde8
    .word    0x02278364          @ 0226C908
    .word    0x0226DD38          @ 0226C90C | func pointer -> format_0226DD38
    .word    0x0226DD48          @ 0226C910 | func pointer -> format_0226DD48

