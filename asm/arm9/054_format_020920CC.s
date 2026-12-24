@ FILE 054_format_020920CC.s  addr=0x020920CC-0x02094DE8  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ format_020920CC  [arm]  addr=0x020920CC size=0x6C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_0208F35C, msg_setup_pack4, sub_0208F584
@   - Called from 0 known site(s)
@ ======================================================================
format_020920CC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020920CC f04f2de9
    sub      sp, sp, #0x7c            @ 020920D0 7cd04de2
    movs     r8, r0                   @ 020920D4 0080b0e1
    add      sb, sp, #4               @ 020920D8 04908de2
    mov      r6, r1                   @ 020920DC 0160a0e1
    mov      r7, #0                   @ 020920E0 0070a0e3
    addmi    sp, sp, #0x7c            @ 020920E4 7cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020920E8 f08fbd48
    mov      r5, r7                   @ 020920EC 0750a0e1
    mov      r0, sb                   @ 020920F0 0900a0e1
    mov      r1, r5                   @ 020920F4 0510a0e1
    mov      r2, #0x78                @ 020920F8 7820a0e3
    bl       mi_cpu_fill8             @ 020920FC a1d7fdeb
    bl       sub_0208F35C             @ 02092100 95f4ffeb
    ldr      r4, [pc, #0x2f8]         @ 02092104 f8429fe5
    mov      r1, r5                   @ 02092108 0510a0e1
    ldr      r0, [r4]                 @ 0209210C 000094e5
    ldr      r0, [r0, #0x24]          @ 02092110 240090e5
    bl       msg_setup_pack4          @ 02092114 0ed101eb
    ldr      r1, [r4]                 @ 02092118 001094e5
    mov      r0, #0x2c                @ 0209211C 2c00a0e3
    ldr      r1, [r1, #0x1c]          @ 02092120 1c1091e5
    add      r1, r1, #0x98            @ 02092124 981081e2
    bl       sub_0208F584             @ 02092128 15f5ffeb
    cmp      r8, #9                   @ 0209212C 090058e3
    bge      loc_02092194             @ 02092130 170000aa
    mov      r4, sb                   @ 02092134 0940a0e1

@ ======================================================================
@ sub_02092138  [arm]  addr=0x02092138 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBBB8, sub_02092138
@   - Called from 1 known site(s)
@ ======================================================================
sub_02092138:
    .arm
    mov      r0, r8                   @ 02092138 0800a0e1
    mov      r1, r6                   @ 0209213C 0610a0e1
    mov      r2, r5                   @ 02092140 0520a0e1
    bl       sub_020CBBB8             @ 02092144 9be600eb
    add      r1, r5, #1               @ 02092148 011085e2
    add      r2, sb, r5, lsl #1       @ 0209214C 852089e0
    lsl      r1, r1, #0x10            @ 02092150 0118a0e1
    asr      r5, r1, #0x10            @ 02092154 4158a0e1
    strh     r0, [r2, #0x34]          @ 02092158 b403c2e1
    cmp      r5, #9                   @ 0209215C 090055e3
    blt      sub_02092138             @ 02092160 f4ffffba
    mov      r5, #0                   @ 02092164 0050a0e3

@ ======================================================================
@ sub_02092168  [arm]  addr=0x02092168 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBC10, sub_02092168
@   - Called from 1 known site(s)
@ ======================================================================
sub_02092168:
    .arm
    mov      r0, r8                   @ 02092168 0800a0e1
    mov      r1, r5                   @ 0209216C 0510a0e1
    bl       sub_020CBC10             @ 02092170 a6e600eb
    add      r1, r5, #1               @ 02092174 011085e2
    add      r2, r4, r5               @ 02092178 052084e0
    lsl      r1, r1, #0x10            @ 0209217C 0118a0e1
    asr      r5, r1, #0x10            @ 02092180 4158a0e1
    strb     r0, [r2, #0x46]          @ 02092184 4600c2e5
    cmp      r5, #3                   @ 02092188 030055e3
    blt      sub_02092168             @ 0209218C f5ffffba
    b        loc_020921F0             @ 02092190 160000ea
loc_02092194:
    sub      r0, r8, #9               @ 02092194 090048e2
    lsl      r0, r0, #0x10            @ 02092198 0008a0e1
    asr      r4, r0, #0x10            @ 0209219C 4048a0e1

@ ======================================================================
@ sub_020921A0  [arm]  addr=0x020921A0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CBBE4, sub_020921A0, thunk_020CBC28
@   - Called from 1 known site(s)
@ ======================================================================
sub_020921A0:
    .arm
    mov      r0, r4                   @ 020921A0 0400a0e1
    mov      r1, r6                   @ 020921A4 0610a0e1
    mov      r2, r5                   @ 020921A8 0520a0e1
    bl       sub_020CBBE4             @ 020921AC 8ce600eb
    add      r1, r5, #1               @ 020921B0 011085e2
    add      r2, sb, r5, lsl #1       @ 020921B4 852089e0
    lsl      r1, r1, #0x10            @ 020921B8 0118a0e1
    asr      r5, r1, #0x10            @ 020921BC 4158a0e1
    strh     r0, [r2, #0x34]          @ 020921C0 b403c2e1
    cmp      r5, #9                   @ 020921C4 090055e3
    blt      sub_020921A0             @ 020921C8 f4ffffba
    sub      r0, r8, #9               @ 020921CC 090048e2
    lsl      r0, r0, #0x10            @ 020921D0 0008a0e1
    asr      r0, r0, #0x10            @ 020921D4 4008a0e1
    bl       thunk_020CBC28           @ 020921D8 92e600eb
    mvn      r1, #0                   @ 020921DC 0010e0e3
    strb     r1, [sp, #0x4c]          @ 020921E0 4c10cde5
    ldrsb    r1, [sp, #0x4c]          @ 020921E4 dc14dde1
    strb     r0, [sp, #0x4a]          @ 020921E8 4a00cde5
    strb     r1, [sp, #0x4b]          @ 020921EC 4b10cde5
loc_020921F0:
    mov      r6, #0                   @ 020921F0 0060a0e3
    ldr      r5, [pc, #0x208]         @ 020921F4 08529fe5
    mov      r4, r6                   @ 020921F8 0640a0e1
    mov      r8, #0x80                @ 020921FC 8080a0e3
    mov      fp, #2                   @ 02092200 02b0a0e3

@ ======================================================================
@ sub_02092204  [arm]  addr=0x02092204 size=0x204  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02106474, sub_0208F448, sub_020A51B8, sub_0208F584, sub_02092204, sub_0208F194, sub_0208F32C, msg_free_slot
@   - Called from 1 known site(s)
@ ======================================================================
sub_02092204:
    .arm
    add      r0, r4, r4, lsr #31      @ 02092204 a40f84e0
    asr      r0, r0, #1               @ 02092208 c000a0e1
    lsl      sl, r0, #4               @ 0209220C 00a2a0e1
    tst      r4, #1                   @ 02092210 010014e3
    add      r0, r4, #0x25            @ 02092214 250084e2
    beq      loc_020922BC             @ 02092218 2700000a
    add      r0, r0, #0xa00           @ 0209221C 0a0c80e2
    bl       sub_02106474             @ 02092220 93d001eb
    mov      r3, r0                   @ 02092224 0030a0e1
    mov      r0, r8                   @ 02092228 0800a0e1
    mov      r1, sl                   @ 0209222C 0a10a0e1
    mov      r2, fp                   @ 02092230 0b20a0e1
    bl       sub_0208F448             @ 02092234 83f4ffeb
    str      r7, [sp]                 @ 02092238 00708de5
    ldr      r3, [r5]                 @ 0209223C 003095e5
    add      r0, sb, r4, lsl #1       @ 02092240 840089e0
    ldrsh    r0, [r0, #0x34]          @ 02092244 f403d0e1
    ldr      r3, [r3, #0x1c]          @ 02092248 1c3093e5
    mov      r2, #4                   @ 0209224C 0420a0e3
    add      r3, r3, #0x2c4           @ 02092250 b13f83e2
    asr      r1, r0, #0x1f            @ 02092254 c01fa0e1
    add      r3, r3, #0x800           @ 02092258 023b83e2
    bl       sub_020A51B8             @ 0209225C d54b00eb
    ldr      r3, [r5]                 @ 02092260 003095e5
    mov      r0, #0xa8                @ 02092264 a800a0e3
    ldr      r3, [r3, #0x1c]          @ 02092268 1c3093e5
    mov      r1, sl                   @ 0209226C 0a10a0e1
    add      r3, r3, #0x2c4           @ 02092270 b13f83e2
    mov      r2, r7                   @ 02092274 0720a0e1
    add      r3, r3, #0x800           @ 02092278 023b83e2
    bl       sub_0208F448             @ 0209227C 71f4ffeb
    .thumb
loc_02092280:
    asrs     r0, r0, #0x20            @ 02092280 0010
    b        loc_02091DB0             @ 02092282 95e5
    .word    0xE3A00015          @ 02092284
    .word    0xE591101C          @ 02092288
    .word    0xE2811FB1          @ 0209228C
    .word    0xE2811B02          @ 02092290
    .word    0xEBFFF4BA          @ 02092294
    .word    0xE5953000          @ 02092298
    .word    0xE1A0100A          @ 0209229C
    .word    0xE593301C          @ 020922A0
    .word    0xE3A000C8          @ 020922A4
    .word    0xE2833FB1          @ 020922A8
    .word    0xE1A02007          @ 020922AC
    .word    0xE2833B02          @ 020922B0
    .word    0xEBFFF463          @ 020922B4
loc_020922B8:
    movs     r6, r4                   @ 020922B8 2600
    and.w    ip, r0, sl               @ 020922BA 00ea0a0c
    b        loc_020927C2             @ 020922BE 80e2
    .arm
    bl       sub_02106474             @ 020922C0 6bd001eb
    mov      r3, r0                   @ 020922C4 0030a0e1
    mov      r0, #0x10                @ 020922C8 1000a0e3
    mov      r1, sl                   @ 020922CC 0a10a0e1
    mov      r2, #2                   @ 020922D0 0220a0e3
    bl       sub_0208F448             @ 020922D4 5bf4ffeb
    str      r6, [sp]                 @ 020922D8 00608de5
    ldr      r3, [r5]                 @ 020922DC 003095e5
    add      r0, sb, r4, lsl #1       @ 020922E0 840089e0
    ldrsh    r0, [r0, #0x34]          @ 020922E4 f403d0e1
    ldr      r3, [r3, #0x1c]          @ 020922E8 1c3093e5
    mov      r2, #4                   @ 020922EC 0420a0e3
    add      r3, r3, #0x2c4           @ 020922F0 b13f83e2
    asr      r1, r0, #0x1f            @ 020922F4 c01fa0e1
    add      r3, r3, #0x800           @ 020922F8 023b83e2
    bl       sub_020A51B8             @ 020922FC ad4b00eb
    ldr      r3, [r5]                 @ 02092300 003095e5
    mov      r0, #0x38                @ 02092304 3800a0e3
    ldr      r3, [r3, #0x1c]          @ 02092308 1c3093e5
    mov      r1, sl                   @ 0209230C 0a10a0e1
    add      r3, r3, #0x2c4           @ 02092310 b13f83e2
    mov      r2, r6                   @ 02092314 0620a0e1
    add      r3, r3, #0x800           @ 02092318 023b83e2
    bl       sub_0208F448             @ 0209231C 49f4ffeb
    ldr      r1, [r5]                 @ 02092320 001095e5
    mov      r0, #0x15                @ 02092324 1500a0e3
    ldr      r1, [r1, #0x1c]          @ 02092328 1c1091e5
    add      r1, r1, #0x2c4           @ 0209232C b11f81e2
    add      r1, r1, #0x800           @ 02092330 021b81e2
    bl       sub_0208F584             @ 02092334 92f4ffeb
    ldr      r3, [r5]                 @ 02092338 003095e5
    mov      r1, sl                   @ 0209233C 0a10a0e1
    ldr      r3, [r3, #0x1c]          @ 02092340 1c3093e5
    mov      r0, #0x58                @ 02092344 5800a0e3
    add      r3, r3, #0x2c4           @ 02092348 b13f83e2
    mov      r2, r6                   @ 0209234C 0620a0e1
    add      r3, r3, #0x800           @ 02092350 023b83e2
    bl       sub_0208F448             @ 02092354 3bf4ffeb
    add      r0, r4, #1               @ 02092358 010084e2
    lsl      r0, r0, #0x10            @ 0209235C 0008a0e1
    asr      r4, r0, #0x10            @ 02092360 4048a0e1
    cmp      r4, #9                   @ 02092364 090054e3
    blt      sub_02092204             @ 02092368 a5ffffba
    ldr      r4, [pc, #0x90]          @ 0209236C 90409fe5
    mov      r0, #0x16                @ 02092370 1600a0e3
    ldr      r1, [r4]                 @ 02092374 001094e5
    ldr      r1, [r1, #0x1c]          @ 02092378 1c1091e5
    add      r1, r1, #0x2c4           @ 0209237C b11f81e2
    add      r1, r1, #0x800           @ 02092380 021b81e2
    bl       sub_0208F584             @ 02092384 7ef4ffeb
    ldr      r1, [r4]                 @ 02092388 001094e5
    mov      r0, #0x78                @ 0209238C 7800a0e3
    ldr      r2, [r1, #0x1c]          @ 02092390 1c2091e5
    mov      r1, #0x40                @ 02092394 4010a0e3
    add      r2, r2, #0x2c4           @ 02092398 b12f82e2
    add      r3, r2, #0x800           @ 0209239C 023b82e2
    mov      r2, #2                   @ 020923A0 0220a0e3
    bl       sub_0208F448             @ 020923A4 27f4ffeb
    ldr      r0, [r4]                 @ 020923A8 000094e5
    mov      r1, #0x80                @ 020923AC 8010a0e3
    ldr      r0, [r0, #0x1c]          @ 020923B0 1c0090e5
    str      r1, [r0, #0x14]          @ 020923B4 141080e5
    ldr      r0, [r4]                 @ 020923B8 000094e5
    ldr      r1, [r0, #0x1c]          @ 020923BC 1c1090e5
    ldr      r0, [r1, #0x14]          @ 020923C0 140091e5
    orr      r0, r0, #0x2000          @ 020923C4 020a80e3
    str      r0, [r1, #0x14]          @ 020923C8 140081e5
    ldr      r0, [r4]                 @ 020923CC 000094e5
    ldrsh    r0, [r0, #0x20]          @ 020923D0 f002d0e1
    cmp      r0, #0                   @ 020923D4 000050e3
    add      r0, sp, #4               @ 020923D8 04008de2
    bne      loc_020923E8             @ 020923DC 0100001a
    bl       sub_0208F194             @ 020923E0 6bf3ffeb
    b        loc_020923EC             @ 020923E4 000000ea
loc_020923E8:
    bl       sub_0208F32C             @ 020923E8 cff3ffeb
loc_020923EC:
    ldr      r0, [pc, #0x10]          @ 020923EC 10009fe5
    ldr      r0, [r0]                 @ 020923F0 000090e5
    ldr      r0, [r0, #0x24]          @ 020923F4 240090e5
    bl       msg_free_slot            @ 020923F8 7cd001eb
    add      sp, sp, #0x7c            @ 020923FC 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02092400 f08fbde8
    .word    0x02232738          @ 02092404

@ ======================================================================
@ sub_02092408  [arm]  addr=0x02092408 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_0208F35C, msg_setup_pack4, sub_0208F584, sub_020AC8E4, sub_02106474, sub_0208F448, format_0210659C ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02092408:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02092408 f8402de9
    sub      sp, sp, #0x78            @ 0209240C 78d04de2
    movs     r7, r0                   @ 02092410 0070b0e1
    addmi    sp, sp, #0x78            @ 02092414 78d08d42
    popmi    {r3, r4, r5, r6, r7, pc} @ 02092418 f880bd48
    add      r4, sp, #0               @ 0209241C 00408de2
    mov      r6, #0                   @ 02092420 0060a0e3
    mov      r0, r4                   @ 02092424 0400a0e1
    mov      r1, r6                   @ 02092428 0610a0e1
    mov      r2, #0x78                @ 0209242C 7820a0e3
    bl       mi_cpu_fill8             @ 02092430 d4d6fdeb
    bl       sub_0208F35C             @ 02092434 c8f3ffeb
    ldr      r5, [pc, #0xd4]          @ 02092438 d4509fe5
    mov      r1, r6                   @ 0209243C 0610a0e1
    ldr      r0, [r5]                 @ 02092440 000095e5
    ldr      r0, [r0, #0x24]          @ 02092444 240090e5
    bl       msg_setup_pack4          @ 02092448 41d001eb
    ldr      r1, [r5]                 @ 0209244C 001095e5
    mov      r0, #0x2d                @ 02092450 2d00a0e3
    ldr      r1, [r1, #0x1c]          @ 02092454 1c1091e5
    add      r1, r1, #0x98            @ 02092458 981081e2
    bl       sub_0208F584             @ 0209245C 48f4ffeb
    mov      r0, r7                   @ 02092460 0700a0e1
    bl       sub_020AC8E4             @ 02092464 1e6900eb
    ldrsh    r0, [r0, #4]             @ 02092468 f400d0e1
    bl       sub_02106474             @ 0209246C 00d001eb
    mov      r3, r0                   @ 02092470 0030a0e1
    mov      r0, #0x10                @ 02092474 1000a0e3
    mov      r1, r6                   @ 02092478 0610a0e1
    mov      r2, r6                   @ 0209247C 0620a0e1
    bl       sub_0208F448             @ 02092480 f0f3ffeb
    mov      r0, r7                   @ 02092484 0700a0e1
    bl       sub_020AC8E4             @ 02092488 156900eb
    ldrsh    r1, [r0, #6]             @ 0209248C f610d0e1
    ldr      r0, [r5]                 @ 02092490 000095e5
    ldr      r0, [r0, #0x24]          @ 02092494 240090e5
    bl       format_0210659C          @ 02092498 3fd001eb
    mov      r3, r0                   @ 0209249C 0030a0e1
    mov      r0, r6                   @ 020924A0 0600a0e1
    mov      r2, r6                   @ 020924A4 0620a0e1
    mov      r1, #0x20                @ 020924A8 2010a0e3
    bl       sub_0208F4E4             @ 020924AC 0cf4ffeb
    mov      r0, #0x12                @ 020924B0 1200a0e3
    strb     r0, [sp, #0x58]          @ 020924B4 5800cde5
    ldr      r0, [r5]                 @ 020924B8 000095e5
    mov      r1, #1                   @ 020924BC 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020924C0 1c0090e5
    str      r1, [r0, #0x14]          @ 020924C4 141080e5
    ldr      r0, [r5]                 @ 020924C8 000095e5
    ldr      r1, [r0, #0x1c]          @ 020924CC 1c1090e5
    ldr      r0, [r1, #0x14]          @ 020924D0 140091e5
    orr      r0, r0, #0x2000          @ 020924D4 020a80e3
    str      r0, [r1, #0x14]          @ 020924D8 140081e5
    ldr      r0, [r5]                 @ 020924DC 000095e5
    ldrsh    r0, [r0, #0x20]          @ 020924E0 f002d0e1
    cmp      r0, #0                   @ 020924E4 000050e3
    mov      r0, r4                   @ 020924E8 0400a0e1
    bne      loc_020924F8             @ 020924EC 0100001a
    bl       sub_0208F194             @ 020924F0 27f3ffeb
    b        loc_020924FC             @ 020924F4 000000ea
loc_020924F8:
    bl       sub_0208F32C             @ 020924F8 8bf3ffeb
loc_020924FC:
    ldr      r0, [pc, #0x10]          @ 020924FC 10009fe5
    ldr      r0, [r0]                 @ 02092500 000090e5
    ldr      r0, [r0, #0x24]          @ 02092504 240090e5
    bl       msg_free_slot            @ 02092508 38d001eb
    add      sp, sp, #0x78            @ 0209250C 78d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02092510 f880bde8
    .word    0x02232738          @ 02092514

@ ======================================================================
@ sub_02092518  [arm]  addr=0x02092518 size=0x4B4  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_0208F35C, msg_setup_pack4, sub_0208F584, sub_020AE97C, sub_020AEB70, sub_020CBC38, sub_020AEBE4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02092518:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02092518 f04f2de9
    sub      sp, sp, #0x7c            @ 0209251C 7cd04de2
    movs     sl, r0                   @ 02092520 00a0b0e1
    add      r4, sp, #4               @ 02092524 04408de2
    addmi    sp, sp, #0x7c            @ 02092528 7cd08d42
    popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0209252C f08fbd48
    mov      r5, #0                   @ 02092530 0050a0e3
    mov      r0, r4                   @ 02092534 0400a0e1
    mov      r1, r5                   @ 02092538 0510a0e1
    mov      r2, #0x78                @ 0209253C 7820a0e3
    bl       mi_cpu_fill8             @ 02092540 90d6fdeb
    bl       sub_0208F35C             @ 02092544 84f3ffeb
    ldr      r6, [pc, #0x478]         @ 02092548 78649fe5
    mov      r1, r5                   @ 0209254C 0510a0e1
    ldr      r0, [r6]                 @ 02092550 000096e5
    ldr      r0, [r0, #0x24]          @ 02092554 240090e5
    bl       msg_setup_pack4          @ 02092558 fdcf01eb
    ldr      r1, [r6]                 @ 0209255C 001096e5
    mov      r0, #0x2e                @ 02092560 2e00a0e3
    ldr      r1, [r1, #0x1c]          @ 02092564 1c1091e5
    add      r1, r1, #0x98            @ 02092568 981081e2
    bl       sub_0208F584             @ 0209256C 04f4ffeb
    mov      r0, sl                   @ 02092570 0a00a0e1
    bl       sub_020AE97C             @ 02092574 007100eb
    strb     r0, [sp, #0x67]          @ 02092578 6700cde5
    mov      r0, sl                   @ 0209257C 0a00a0e1
    strb     r5, [sp, #0x68]          @ 02092580 6850cde5
    bl       sub_020AEB70             @ 02092584 797100eb
    strb     r0, [sp, #0x69]          @ 02092588 6900cde5
    ldrsb    r2, [sp, #0x69]          @ 0209258C d926dde1
    mov      r0, sl                   @ 02092590 0a00a0e1
    mov      r1, r5                   @ 02092594 0510a0e1
    bl       sub_020CBC38             @ 02092598 a6e500eb
    strb     r0, [sp, #0x6a]          @ 0209259C 6a00cde5
    mov      r0, sl                   @ 020925A0 0a00a0e1
    bl       sub_020AEBE4             @ 020925A4 8e7100eb
    strb     r0, [sp, #0x6b]          @ 020925A8 6b00cde5
    ldrsb    r2, [sp, #0x6b]          @ 020925AC db26dde1
    mov      r0, sl                   @ 020925B0 0a00a0e1
    mov      r1, #1                   @ 020925B4 0110a0e3
    bl       sub_020CBC38             @ 020925B8 9ee500eb
    strb     r0, [sp, #0x6c]          @ 020925BC 6c00cde5
    mov      r3, r5                   @ 020925C0 0530a0e1
    .thumb
loc_020925C4:
    movs     r0, #0                   @ 020925C4 0020
    b        loc_02092D8A             @ 020925C6 e0e3
    .word    0xE2830001          @ 020925C8
    .word    0xE1A00800          @ 020925CC
    .word    0xE0841003          @ 020925D0
    .word    0xE1A03840          @ 020925D4
    .word    0xE5C12069          @ 020925D8
    .word    0xE3530004          @ 020925DC
    .word    0xBAFFFFF8          @ 020925E0
    .word    0xE3A06000          @ 020925E4
    .word    0xE1DD06D9          @ 020925E8
    .word    0xE1A01006          @ 020925EC
    .word    0xEB00E586          @ 020925F0
    .word    0xE2861001          @ 020925F4
    .word    0xE1A02801          @ 020925F8
    .word    0xE2853001          @ 020925FC
    .word    0xE1A01803          @ 02092600
    .word    0xE0843005          @ 02092604
    .word    0xE1A06842          @ 02092608
    .word    0xE5C30069          @ 0209260C
    .word    0xE3560003          @ 02092610
    .word    0xE1A05841          @ 02092614
    .word    0xBAFFFFF2          @ 02092618
    .word    0xE1DD06DB          @ 0209261C
    .word    0xEB00E580          @ 02092620
    .word    0xE3A02000          @ 02092624
    .word    0xE1A03002          @ 02092628
    .word    0xE0841003          @ 0209262C
    .word    0xE1D116D9          @ 02092630
    .word    0xE1500001          @ 02092634
    .word    0x02821001          @ 02092638
    .word    0x01A01801          @ 0209263C
    .word    0x01A02841          @ 02092640
    .word    0xE2831001          @ 02092644
    .word    0xE1A01801          @ 02092648
    .word    0xE1A03841          @ 0209264C
    .word    0xE3530003          @ 02092650
    .word    0xBAFFFFF4          @ 02092654
    .word    0xE59F4368          @ 02092658
    .word    0xE3520000          @ 0209265C
    .word    0x028D106D          @ 02092660
    .word    0x07C10005          @ 02092664
    .word    0xE5941000          @ 02092668
    .word    0xE3A00017          @ 0209266C
    .word    0xE591101C          @ 02092670
    .word    0xE2811FB1          @ 02092674
    .word    0xE2811B02          @ 02092678
    .word    0xEBFFF3C0          @ 0209267C
    .word    0xE5940000          @ 02092680
loc_02092684:
    strh     r0, [r0]                 @ 02092684 0080
    b        loc_02092DCA             @ 02092686 a0e3
    .word    0xE590001C          @ 02092688
    .word    0xE3A07002          @ 0209268C
    .word    0xE2803FB1          @ 02092690
    .word    0xE3A09008          @ 02092694
    .word    0xE1A00009          @ 02092698
    .word    0xE1A01008          @ 0209269C
    .word    0xE1A02007          @ 020926A0
    .word    0xE2833B02          @ 020926A4
    .word    0xEBFFF366          @ 020926A8
    .word    0xE58D8000          @ 020926AC
    .word    0xE5941000          @ 020926B0
    .word    0xE3A06003          @ 020926B4
    .word    0xE591101C          @ 020926B8
    .word    0xE1DD06D7          @ 020926BC
    .word    0xE2811FB1          @ 020926C0
    .word    0xE2813B02          @ 020926C4
    .word    0xE1A01FC0          @ 020926C8
    .word    0xE1A02006          @ 020926CC
    .word    0xEB004AB8          @ 020926D0
    .word    0xE5943000          @ 020926D4
    .word    0xE3A050B0          @ 020926D8
    .word    0xE593301C          @ 020926DC
    .word    0xE1A00005          @ 020926E0
    .word    0xE2833FB1          @ 020926E4
    .word    0xE1A01008          @ 020926E8
    .word    0xE1A02008          @ 020926EC
    .word    0xE2833B02          @ 020926F0
    .word    0xEBFFF353          @ 020926F4
    .word    0xE5941000          @ 020926F8
    .word    0xE3A0001B          @ 020926FC
    .word    0xE591101C          @ 02092700
    .word    0xE2811FB1          @ 02092704
    .word    0xE2811B02          @ 02092708
    .word    0xEBFFF39C          @ 0209270C
    .word    0xE5943000          @ 02092710
    .word    0xE3A0B0C8          @ 02092714
    .word    0xE593301C          @ 02092718
    .word    0xE1A0000B          @ 0209271C
    .hword   0x3FB1              @ 02092720
loc_02092722:
    b        loc_02092C2C             @ 02092722 83e2
    .word    0xE1A01008          @ 02092724
    .word    0xE1A02008          @ 02092728
    .word    0xE2833B02          @ 0209272C
    .word    0xEBFFF344          @ 02092730
    .word    0xE5941000          @ 02092734
    .word    0xE3A00018          @ 02092738
    .word    0xE591101C          @ 0209273C
    .word    0xE2811FB1          @ 02092740
    .word    0xE2811B02          @ 02092744
    .word    0xEBFFF38D          @ 02092748
    .word    0xE5943000          @ 0209274C
    .word    0xE1A00009          @ 02092750
loc_02092754:
    adds     r0, #0x1c                @ 02092754 1c30
    b        loc_02092280             @ 02092756 93e5
    .word    0xE3A01010          @ 02092758
    .word    0xE2833FB1          @ 0209275C
    .word    0xE1A02007          @ 02092760
    .word    0xE2833B02          @ 02092764
    .word    0xEBFFF336          @ 02092768
    .word    0xE1A0000A          @ 0209276C
    .word    0xEB007180          @ 02092770
    .word    0xE58D8000          @ 02092774
    .word    0xE5943000          @ 02092778
    .word    0xE1A02006          @ 0209277C
    .word    0xE593301C          @ 02092780
    .word    0xE1A01FC0          @ 02092784
    .word    0xE2833FB1          @ 02092788
    .word    0xE2833B02          @ 0209278C
    .word    0xEB004A88          @ 02092790
    .word    0xE5943000          @ 02092794
    .word    0xE1A00005          @ 02092798
    .word    0xE593301C          @ 0209279C
    .word    0xE3A01010          @ 020927A0
    .word    0xE2833FB1          @ 020927A4
    .word    0xE1A02008          @ 020927A8
    .word    0xE2833B02          @ 020927AC
    .word    0xEBFFF324          @ 020927B0
    .word    0xE5941000          @ 020927B4
    .word    0xE3A0001C          @ 020927B8
    .word    0xE591101C          @ 020927BC
    .hword   0x1FB1              @ 020927C0
loc_020927C2:
    b        loc_02092CC8             @ 020927C2 81e2
    .word    0xE2811B02          @ 020927C4
    .word    0xEBFFF36D          @ 020927C8
    .word    0xE5941000          @ 020927CC
    .word    0xE1A0000B          @ 020927D0
    .word    0xE591201C          @ 020927D4
    .word    0xE3A01010          @ 020927D8
    .word    0xE2823FB1          @ 020927DC
    .word    0xE1A02008          @ 020927E0
    .word    0xE2833B02          @ 020927E4
    .word    0xEBFFF316          @ 020927E8
    .word    0xE5941000          @ 020927EC
    .word    0xE3A00019          @ 020927F0
    .word    0xE591101C          @ 020927F4
loc_020927F8:
    subs     r1, r6, #6               @ 020927F8 b11f
    b        loc_02092D00             @ 020927FA 81e2
    .word    0xE2811B02          @ 020927FC
    .word    0xEBFFF35F          @ 02092800
    .word    0xE5943000          @ 02092804
    .word    0xE3A05020          @ 02092808
    .word    0xE593301C          @ 0209280C
    .word    0xE1A00009          @ 02092810
    .word    0xE2833FB1          @ 02092814
    .word    0xE1A01005          @ 02092818
    .word    0xE1A02007          @ 0209281C
    .word    0xE2833B02          @ 02092820
    .word    0xEBFFF307          @ 02092824
    .word    0xE1DD06D9          @ 02092828
    .word    0xE2800067          @ 0209282C
    .word    0xE2800C0A          @ 02092830
    .word    0xEB01CF0E          @ 02092834
    .word    0xE3A0A068          @ 02092838
    .word    0xE1A03000          @ 0209283C
    .word    0xE1A0000A          @ 02092840
    .word    0xE1A01005          @ 02092844
    .word    0xE1A02008          @ 02092848
    .word    0xEBFFF2FD          @ 0209284C
    .word    0xE5941000          @ 02092850
    .word    0xE1DD06DA          @ 02092854
    .word    0xE591101C          @ 02092858
    .word    0xE1A02007          @ 0209285C
    .word    0xE2811FB1          @ 02092860
    .word    0xE2800038          @ 02092864
    .word    0xE2811B02          @ 02092868
    .word    0xEB00E340          @ 0209286C
    .word    0xE5943000          @ 02092870
    .word    0xE3A060B8          @ 02092874
    .word    0xE593301C          @ 02092878
    .word    0xE1A01005          @ 0209287C
    .word    0xE2833FB1          @ 02092880
    .word    0xE1A00006          @ 02092884
    .word    0xE1A02008          @ 02092888
    .word    0xE2833B02          @ 0209288C
    .word    0xEBFFF2EC          @ 02092890
    .word    0xE5941000          @ 02092894
    .word    0xE3A0001A          @ 02092898
    .word    0xE591101C          @ 0209289C
    .word    0xE2811FB1          @ 020928A0
    .word    0xE2811B02          @ 020928A4
    .word    0xEBFFF335          @ 020928A8
    .word    0xE5943000          @ 020928AC
    .word    0xE3A05030          @ 020928B0
    .word    0xE593301C          @ 020928B4
    .word    0xE1A00009          @ 020928B8
    .word    0xE2833FB1          @ 020928BC
    .word    0xE1A01005          @ 020928C0
    .word    0xE1A02007          @ 020928C4
    .word    0xE2833B02          @ 020928C8
    .word    0xEBFFF2DD          @ 020928CC
    .word    0xE1DD06DB          @ 020928D0
    .word    0xE280005E          @ 020928D4
    .word    0xE2800C0A          @ 020928D8
    .word    0xEB01CEE4          @ 020928DC
    .word    0xE1A03000          @ 020928E0
    .word    0xE1A0000A          @ 020928E4
    .word    0xE1A01005          @ 020928E8
    .word    0xE1A02008          @ 020928EC
    .word    0xEBFFF2D4          @ 020928F0
    .word    0xE5940000          @ 020928F4
    .word    0xE1DD36DC          @ 020928F8
    .word    0xE590001C          @ 020928FC
    .word    0xE1A02007          @ 02092900
    .word    0xE2801FB1          @ 02092904
    .word    0xE2830038          @ 02092908
    .word    0xE2811B02          @ 0209290C
    .word    0xEB00E317          @ 02092910
    .word    0xE5941000          @ 02092914
    .word    0xE1A00006          @ 02092918
    .word    0xE591201C          @ 0209291C
    .word    0xE1A01005          @ 02092920
    .word    0xE2823FB1          @ 02092924
    .word    0xE1A02008          @ 02092928
    .word    0xE2833B02          @ 0209292C
    .word    0xEBFFF2C4          @ 02092930
    .word    0xE5941000          @ 02092934
    .word    0xE3A00016          @ 02092938
    .word    0xE591101C          @ 0209293C
    .word    0xE2811FB1          @ 02092940
    .word    0xE2811B02          @ 02092944
    .word    0xEBFFF30D          @ 02092948
    .word    0xE5943000          @ 0209294C
    .word    0xE1A00009          @ 02092950
    .word    0xE593301C          @ 02092954
    .word    0xE1A02007          @ 02092958
    .word    0xE2833FB1          @ 0209295C
    .hword   0x1040              @ 02092960
loc_02092962:
    b        loc_020930A6             @ 02092962 a0e3
    .word    0xE2833B02          @ 02092964
    .word    0xEBFFF2B6          @ 02092968
    .word    0xE5940000          @ 0209296C
    .word    0xE3A01C02          @ 02092970
    .word    0xE590001C          @ 02092974
    .word    0xE5801014          @ 02092978
    .word    0xE5940000          @ 0209297C
    .word    0xE590101C          @ 02092980
    .word    0xE5910014          @ 02092984
    .word    0xE3800A02          @ 02092988
    .word    0xE5810014          @ 0209298C
    .word    0xE5940000          @ 02092990
    .word    0xE1D002F0          @ 02092994
    .word    0xE3500000          @ 02092998
    .word    0xE28D0004          @ 0209299C
    .word    0x1A000001          @ 020929A0
    .word    0xEBFFF1FA          @ 020929A4
    .word    0xEA000000          @ 020929A8
    .word    0xEBFFF25E          @ 020929AC
    .word    0xE59F0010          @ 020929B0
    .word    0xE5900000          @ 020929B4
    .word    0xE5900024          @ 020929B8
    .word    0xEB01CF0B          @ 020929BC
    .word    0xE28DD07C          @ 020929C0
    .word    0xE8BD8FF0          @ 020929C4
    .word    0x02232738          @ 020929C8

@ ======================================================================
@ sub_020929CC  [arm]  addr=0x020929CC size=0x4BC  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_0208F35C, msg_setup_pack4, sub_0208F584, sub_020AC828
@   - Called from 1 known site(s)
@ ======================================================================
sub_020929CC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020929CC f8472de9
    sub      sp, sp, #0x9c            @ 020929D0 9cd04de2
    movs     r6, r0                   @ 020929D4 0060b0e1
    addmi    sp, sp, #0x9c            @ 020929D8 9cd08d42
    popmi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020929DC f887bd48
    mov      r4, #0                   @ 020929E0 0040a0e3
    add      r0, sp, #4               @ 020929E4 04008de2
    mov      r1, r4                   @ 020929E8 0410a0e1
    mov      r2, #0x20                @ 020929EC 2020a0e3
    bl       mi_cpu_fill8             @ 020929F0 64d5fdeb
    add      r0, sp, #0x24            @ 020929F4 24008de2
    mov      r1, r4                   @ 020929F8 0410a0e1
    mov      r2, #0x78                @ 020929FC 7820a0e3
    bl       mi_cpu_fill8             @ 02092A00 60d5fdeb
    bl       sub_0208F35C             @ 02092A04 54f2ffeb
    ldr      r5, [pc, #0x474]         @ 02092A08 74549fe5
    mov      r1, r4                   @ 02092A0C 0410a0e1
    ldr      r0, [r5]                 @ 02092A10 000095e5
    ldr      r0, [r0, #0x24]          @ 02092A14 240090e5
    bl       msg_setup_pack4          @ 02092A18 cdce01eb
    ldr      r1, [r5]                 @ 02092A1C 001095e5
    mov      r0, #0x2f                @ 02092A20 2f00a0e3
    ldr      r1, [r1, #0x1c]          @ 02092A24 1c1091e5
    add      r1, r1, #0x98            @ 02092A28 981081e2
    bl       sub_0208F584             @ 02092A2C d4f2ffeb
    mov      r0, r6                   @ 02092A30 0600a0e1
    bl       sub_020AC828             @ 02092A34 7b6700eb
    mov      r5, r0                   @ 02092A38 0050a0e1
    strb     r4, [sp, #0x7e]          @ 02092A3C 7e40cde5
    ldr      r0, [r5]                 @ 02092A40 000095e5
    ldrh     r0, [r0, #0xe]           @ 02092A44 be00d0e1
    lsl      r0, r0, #0x10            @ 02092A48 0008a0e1
    lsrs     r0, r0, #0x1f            @ 02092A4C a00fb0e1
    andne    r0, r4, #0xff            @ 02092A50 ff000412
    orrne    r0, r0, #1               @ 02092A54 01008013
    strbne   r0, [sp, #0x7e]          @ 02092A58 7e00cd15
    ldr      r0, [r5]                 @ 02092A5C 000095e5
    ldrh     r0, [r0, #0xe]           @ 02092A60 be00d0e1
    lsl      r0, r0, #0x11            @ 02092A64 8008a0e1
    lsrs     r0, r0, #0x1f            @ 02092A68 a00fb0e1
    ldrbne   r0, [sp, #0x7e]          @ 02092A6C 7e00dd15
    orrne    r0, r0, #2               @ 02092A70 02008013
    strbne   r0, [sp, #0x7e]          @ 02092A74 7e00cd15
    ldr      r0, [r5]                 @ 02092A78 000095e5
    ldrh     r0, [r0, #0xe]           @ 02092A7C be00d0e1
    .thumb
loc_02092A80:
    lsrs     r0, r0, #4               @ 02092A80 0009
    b        loc_02092DC6             @ 02092A82 a0e1
    .word    0xE1B00FA0          @ 02092A84
    .word    0x15DD007E          @ 02092A88
    .word    0x13800004          @ 02092A8C
    .hword   0x007E              @ 02092A90
loc_02092A92:
    asrs     r5, r1, #0x17            @ 02092A92 cd15
    movs     r0, r0                   @ 02092A94 0000
    b        loc_020925C4             @ 02092A96 95e5
    .word    0xE1D000BE          @ 02092A98
    .word    0xE1A00980          @ 02092A9C
    .word    0xE1B00FA0          @ 02092AA0
    .word    0x15DD007E          @ 02092AA4
    .word    0x13800008          @ 02092AA8
    .word    0x15CD007E          @ 02092AAC
    .word    0xE5950000          @ 02092AB0
    .word    0xE1D000BE          @ 02092AB4
    .word    0xE1A00A00          @ 02092AB8
    .word    0xE1B00FA0          @ 02092ABC
    .word    0x15DD007E          @ 02092AC0
    .word    0x13800010          @ 02092AC4
    .word    0x15CD007E          @ 02092AC8
    .word    0xE5950000          @ 02092ACC
    .word    0xE1D000BE          @ 02092AD0
    .word    0xE1A00C00          @ 02092AD4
    .word    0xE1A00E20          @ 02092AD8
    .word    0xE5CD007F          @ 02092ADC
    .word    0xE5950000          @ 02092AE0
    .word    0xE1D000D4          @ 02092AE4
    .word    0xE5CD0080          @ 02092AE8
    .word    0xE5950000          @ 02092AEC
    .word    0xE1D001FA          @ 02092AF0
    .word    0xEB01CE5E          @ 02092AF4
    .word    0xE3A04000          @ 02092AF8
    .word    0xE3A08008          @ 02092AFC
    .word    0xE1A03000          @ 02092B00
    .word    0xE1A00008          @ 02092B04
    .word    0xE1A01004          @ 02092B08
    .word    0xE1A02004          @ 02092B0C
    .word    0xEBFFF24C          @ 02092B10
    .word    0xE59F6368          @ 02092B14
    .word    0xE3A0001E          @ 02092B18
    .word    0xE5961000          @ 02092B1C
    .word    0xE591101C          @ 02092B20
    .word    0xE2811FB1          @ 02092B24
    .word    0xE2811B02          @ 02092B28
    .word    0xEBFFF294          @ 02092B2C
    .word    0xE5963000          @ 02092B30
    .word    0xE3A07010          @ 02092B34
    .word    0xE593301C          @ 02092B38
    .word    0xE3A0A002          @ 02092B3C
    .word    0xE2833FB1          @ 02092B40
    .word    0xE1A00008          @ 02092B44
    .word    0xE1A01007          @ 02092B48
    .word    0xE1A0200A          @ 02092B4C
    .word    0xE2833B02          @ 02092B50
    .word    0xEBFFF23B          @ 02092B54
    .word    0xE5961000          @ 02092B58
    .word    0xE3A0001F          @ 02092B5C
    .word    0xE591101C          @ 02092B60
    .word    0xE2811FB1          @ 02092B64
    .word    0xE2811B02          @ 02092B68
    .word    0xEBFFF284          @ 02092B6C
    .word    0xE5963000          @ 02092B70
    .word    0xE3A09020          @ 02092B74
    .word    0xE593301C          @ 02092B78
    .word    0xE1A00008          @ 02092B7C
    .word    0xE2833FB1          @ 02092B80
    .word    0xE1A01009          @ 02092B84
    .word    0xE1A0200A          @ 02092B88
    .word    0xE2833B02          @ 02092B8C
    .word    0xEBFFF22C          @ 02092B90
    .word    0xE5961000          @ 02092B94
    .word    0xE1A00009          @ 02092B98
    .word    0xE591101C          @ 02092B9C
    .word    0xE2811FB1          @ 02092BA0
    .word    0xE2811B02          @ 02092BA4
    .word    0xEBFFF275          @ 02092BA8
    .word    0xE5963000          @ 02092BAC
    .word    0xE1A00008          @ 02092BB0
    .word    0xE593301C          @ 02092BB4
    .word    0xE3A08030          @ 02092BB8
    .word    0xE2833FB1          @ 02092BBC
    .word    0xE1A01008          @ 02092BC0
    .word    0xE1A0200A          @ 02092BC4
    .word    0xE2833B02          @ 02092BC8
    .word    0xEBFFF21D          @ 02092BCC
    .word    0xE5961000          @ 02092BD0
    .word    0xE3A00021          @ 02092BD4
    .word    0xE591101C          @ 02092BD8
    .word    0xE2811FB1          @ 02092BDC
    .word    0xE2811B02          @ 02092BE0
    .word    0xEBFFF266          @ 02092BE4
    .word    0xE5963000          @ 02092BE8
loc_02092BEC:
    asrs     r7, r0, #0x20            @ 02092BEC 0710
    b        loc_02092F32             @ 02092BEE a0e1
    .word    0xE593301C          @ 02092BF0
    .word    0xE3A07080          @ 02092BF4
    .word    0xE2833FB1          @ 02092BF8
    .word    0xE1A00007          @ 02092BFC
    .word    0xE1A0200A          @ 02092C00
    .word    0xE2833B02          @ 02092C04
    .word    0xEBFFF20E          @ 02092C08
    .word    0xE5961000          @ 02092C0C
    .word    0xE3A00022          @ 02092C10
    .word    0xE591101C          @ 02092C14
    .word    0xE2811FB1          @ 02092C18
    .word    0xE2811B02          @ 02092C1C
    .word    0xEBFFF257          @ 02092C20
    .word    0xE5961000          @ 02092C24
loc_02092C28:
    movs     r7, r0                   @ 02092C28 0700
    b        loc_02092F6E             @ 02092C2A a0e1
loc_02092C2C:
    movs     r0, #0x1c                @ 02092C2C 1c20
    b        loc_02092754             @ 02092C2E 91e5
    .word    0xE1A01009          @ 02092C30
    .word    0xE2823FB1          @ 02092C34
    .word    0xE1A0200A          @ 02092C38
    .word    0xE2833B02          @ 02092C3C
    .word    0xEBFFF200          @ 02092C40
    .word    0xE5961000          @ 02092C44
    .word    0xE3A00023          @ 02092C48
    .word    0xE591101C          @ 02092C4C
    .word    0xE2811FB1          @ 02092C50
    .word    0xE2811B02          @ 02092C54
    .word    0xEBFFF249          @ 02092C58
    .word    0xE1A00007          @ 02092C5C
    .word    0xE1A01008          @ 02092C60
    .word    0xE1A0200A          @ 02092C64
    .word    0xE5963000          @ 02092C68
    .word    0xE593301C          @ 02092C6C
    .word    0xE2833FB1          @ 02092C70
    .word    0xE2833B02          @ 02092C74
    .word    0xEBFFF1F2          @ 02092C78
    .word    0xE58D4000          @ 02092C7C
    .word    0xE5950000          @ 02092C80
    .word    0xE3A02004          @ 02092C84
    .word    0xE1D000F8          @ 02092C88
    .word    0xE5961000          @ 02092C8C
    .word    0xE591301C          @ 02092C90
    .word    0xE1A01FC0          @ 02092C94
    .word    0xE2833FB1          @ 02092C98
    .word    0xE2833B02          @ 02092C9C
    .word    0xEB004944          @ 02092CA0
    .word    0xE3A00038          @ 02092CA4
    .word    0xE1A01009          @ 02092CA8
    .word    0xE1A02004          @ 02092CAC
    .word    0xE5963000          @ 02092CB0
    .word    0xE593301C          @ 02092CB4
    .word    0xE2833FB1          @ 02092CB8
    .word    0xE2833B02          @ 02092CBC
    .word    0xEBFFF1E0          @ 02092CC0
    .word    0xE58D4000          @ 02092CC4
loc_02092CC8:
    movs     r0, r0                   @ 02092CC8 0000
    b        loc_020927F8             @ 02092CCA 95e5
    .word    0xE3A02003          @ 02092CCC
    .word    0xE1D000F2          @ 02092CD0
    .word    0xE5961000          @ 02092CD4
    .word    0xE591301C          @ 02092CD8
    .word    0xE1A01FC0          @ 02092CDC
    .word    0xE2833FB1          @ 02092CE0
    .word    0xE2833B02          @ 02092CE4
    .word    0xEB004932          @ 02092CE8
    .word    0xE1A01009          @ 02092CEC
    .word    0xE1A02004          @ 02092CF0
    .word    0xE3A000C0          @ 02092CF4
    .word    0xE5963000          @ 02092CF8
    .word    0xE593301C          @ 02092CFC
loc_02092D00:
    subs     r7, #0xb1                @ 02092D00 b13f
    b        thunk_0209320C           @ 02092D02 83e2
    .word    0xE2833B02          @ 02092D04
    .word    0xEBFFF1CE          @ 02092D08
    .word    0xE5950000          @ 02092D0C
    .word    0xE1D000D5          @ 02092D10
    .word    0xE3500000          @ 02092D14
    .word    0x0A000004          @ 02092D18
    .word    0xE3500001          @ 02092D1C
    .word    0x0A000005          @ 02092D20
    .word    0xE3500002          @ 02092D24
    .word    0x0A000006          @ 02092D28
    .word    0xEA00000B          @ 02092D2C
    .word    0xE5961000          @ 02092D30
    .word    0xE3A00024          @ 02092D34
    .word    0xEA000004          @ 02092D38
    .word    0xE5961000          @ 02092D3C
    .word    0xE3A00025          @ 02092D40
    .word    0xEA000001          @ 02092D44
    .word    0xE5961000          @ 02092D48
    .word    0xE3A00026          @ 02092D4C
    .word    0xE591101C          @ 02092D50
    .word    0xE2811FB1          @ 02092D54
    .word    0xE2811B02          @ 02092D58
    .word    0xEBFFF208          @ 02092D5C
    .word    0xE59F411C          @ 02092D60
    .word    0xE3A08030          @ 02092D64
    .word    0xE5940000          @ 02092D68
    .word    0xE3A07000          @ 02092D6C
    .word    0xE590001C          @ 02092D70
    .word    0xE1A01008          @ 02092D74
    .word    0xE2800FB1          @ 02092D78
    .word    0xE2803B02          @ 02092D7C
    .word    0xE1A02007          @ 02092D80
    .word    0xE3A00038          @ 02092D84
    .word    0xEBFFF1AE          @ 02092D88
    .word    0xE58D7000          @ 02092D8C
    .word    0xE5950000          @ 02092D90
    .word    0xE5941000          @ 02092D94
    .word    0xE3A06002          @ 02092D98
    .word    0xE591101C          @ 02092D9C
    .word    0xE1D000D0          @ 02092DA0
    .word    0xE2813FB1          @ 02092DA4
    .word    0xE1A02006          @ 02092DA8
    .word    0xE1A01FC0          @ 02092DAC
    .word    0xE2833B02          @ 02092DB0
    .word    0xEB0048FF          @ 02092DB4
    .word    0xE5940000          @ 02092DB8
    .word    0xE1A01008          @ 02092DBC
    .word    0xE590201C          @ 02092DC0
    .hword   0x00C8              @ 02092DC4
loc_02092DC6:
    b        loc_0209350A             @ 02092DC6 a0e3
    .hword   0x2FB1              @ 02092DC8
loc_02092DCA:
    b        loc_020932D2             @ 02092DCA 82e2
    .word    0xE2823B02          @ 02092DCC
    .word    0xE1A02007          @ 02092DD0
    .word    0xEBFFF19B          @ 02092DD4
    .word    0xE5950000          @ 02092DD8
    .word    0xE5942000          @ 02092DDC
    .word    0xE1D011FC          @ 02092DE0
    .word    0xE5920024          @ 02092DE4
    .word    0xEB01CDEB          @ 02092DE8
    .word    0xE3A05040          @ 02092DEC
    .word    0xE1A03000          @ 02092DF0
    .word    0xE3A00008          @ 02092DF4
    .word    0xE1A01005          @ 02092DF8
    .word    0xE1A02007          @ 02092DFC
    .word    0xEBFFF1B7          @ 02092E00
    .word    0xE3A00001          @ 02092E04
    .word    0xE58D0004          @ 02092E08
    .word    0xE58D0008          @ 02092E0C
    .word    0xE3A00004          @ 02092E10
loc_02092E14:
    lsls     r6, r6, #6               @ 02092E14 b601
    b        loc_020931B4             @ 02092E16 cde1
    .word    0xE3A00B01          @ 02092E18
    .word    0xE58D0018          @ 02092E1C
    .word    0xE28D0004          @ 02092E20
    .word    0xE1CD61B0          @ 02092E24
    .word    0xE1CD51B4          @ 02092E28
    .word    0xE58D700C          @ 02092E2C
    .word    0xE1CD71B2          @ 02092E30
    .word    0xEBFFF0CE          @ 02092E34
    .word    0xE5940000          @ 02092E38
loc_02092E3C:
    asrs     r4, r3, #0x20            @ 02092E3C 1c10
    b        loc_02092962             @ 02092E3E 90e5
    .word    0xE5910014          @ 02092E40
    .word    0xE3800A02          @ 02092E44
    .word    0xE5810014          @ 02092E48
    .word    0xE5940000          @ 02092E4C
    .word    0xE1D002F0          @ 02092E50
    .word    0xE3500000          @ 02092E54
    .word    0xE28D0024          @ 02092E58
    .word    0x1A000001          @ 02092E5C
    .word    0xEBFFF0CB          @ 02092E60
    .word    0xEA000000          @ 02092E64
    .word    0xEBFFF12F          @ 02092E68
    .word    0xE59F0010          @ 02092E6C
    .word    0xE5900000          @ 02092E70
    .word    0xE5900024          @ 02092E74
    .word    0xEB01CDDC          @ 02092E78
    .word    0xE28DD09C          @ 02092E7C
    .word    0xE8BD87F8          @ 02092E80
    .word    0x02232738          @ 02092E84

@ ======================================================================
@ sub_02092E88  [arm]  addr=0x02092E88 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, sub_0209407C
@   - Called from 9 known site(s)
@ ======================================================================
sub_02092E88:
    .arm
    push     {r3, r4, r5, lr}         @ 02092E88 38402de9
    mov      r5, r0                   @ 02092E8C 0050a0e1
    ldr      r0, [pc, #0x28]          @ 02092E90 28009fe5 | func pointer
    mov      r1, r5                   @ 02092E94 0510a0e1
    bl       task_create              @ 02092E98 6398ffeb
    ldr      r1, [pc, #0x20]          @ 02092E9C 20109fe5 | func pointer
    ldr      r4, [pc, #0x20]          @ 02092EA0 20409fe5
    str      r1, [r0, #0x10]          @ 02092EA4 101080e5
    str      r0, [r4, #4]             @ 02092EA8 040084e5
    bl       sub_0209407C             @ 02092EAC 720400eb
    ldr      r0, [r4, #4]             @ 02092EB0 040094e5
    ldr      r0, [r0, #0x1c]          @ 02092EB4 1c0090e5
    strh     r5, [r0, #0xb0]          @ 02092EB8 b05bc0e1
    pop      {r3, r4, r5, pc}         @ 02092EBC 3880bde8
    .word    0x02095820          @ 02092EC0 | func pointer -> sub_02095820
    .word    0x02094268          @ 02092EC4 | func pointer -> sub_02094268
    .word    0x0223275C          @ 02092EC8

@ ======================================================================
@ sub_02092ECC  [arm]  addr=0x02092ECC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8
@   - Called from 9 known site(s)
@ ======================================================================
sub_02092ECC:
    .arm
    push     {r3, lr}                 @ 02092ECC 08402de9
    ldr      r1, [pc, #0x1c]          @ 02092ED0 1c109fe5
    ldr      r1, [r1, #4]             @ 02092ED4 041091e5
    cmp      r1, #0                   @ 02092ED8 000051e3
    popeq    {r3, pc}                 @ 02092EDC 0880bd08
    ldr      r1, [r1, #0x1c]          @ 02092EE0 1c1091e5
    mov      r2, #0x48                @ 02092EE4 4820a0e3
    add      r1, r1, #0x98            @ 02092EE8 981081e2
    bl       mi_cpu_copy8             @ 02092EEC 83d4fdeb
    pop      {r3, pc}                 @ 02092EF0 0880bde8
    .word    0x0223275C          @ 02092EF4

@ ======================================================================
@ sub_02092EF8  [arm]  addr=0x02092EF8 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_02092EF8:
    .arm
    ldr      r1, [pc, #0x38]          @ 02092EF8 38109fe5
    ldr      r0, [r1, #4]             @ 02092EFC 040091e5
    cmp      r0, #0                   @ 02092F00 000050e3
    bxeq     lr                       @ 02092F04 1eff2f01
    ldr      r0, [r0, #0x1c]          @ 02092F08 1c0090e5
    mov      r2, #0x64                @ 02092F0C 6420a0e3
    add      r0, r0, #0x700           @ 02092F10 070c80e2
    strh     r2, [r0, #0xba]          @ 02092F14 ba2bc0e1
    ldr      r0, [r1, #4]             @ 02092F18 040091e5
    ldr      r1, [r0, #0x1c]          @ 02092F1C 1c1090e5
    ldrsh    r0, [r1, #0xbc]          @ 02092F20 fc0bd1e1
    cmp      r0, #1                   @ 02092F24 010050e3
    addeq    r0, r1, #0x700           @ 02092F28 070c8102
    moveq    r1, #0xc8                @ 02092F2C c810a003
    strheq   r1, [r0, #0xba]          @ 02092F30 ba1bc001
    .thumb
    vrhadd.u16 d14, d14, d31            @ 02092F34 1eff2fe1
    movs     r7, #0x5c                @ 02092F38 5c27
    lsls     r3, r4, #8               @ 02092F3A 2302

@ ======================================================================
@ thunk_02092F3C  [thumb]  addr=0x02092F3C size=0x50  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 13 known site(s)
@ ======================================================================
thunk_02092F3C:
    .thumb
    asrs     r4, r0, #1               @ 02092F3C 4410
    b        loc_02092A80             @ 02092F3E 9fe5
    .word    0xE5910004          @ 02092F40
    .word    0xE3500000          @ 02092F44
    .word    0x012FFF1E          @ 02092F48
    .word    0xE590001C          @ 02092F4C
    .word    0xE2800C07          @ 02092F50
    .word    0xE1D02BFA          @ 02092F54
    .word    0xE3520F4B          @ 02092F58
    .word    0x112FFF1E          @ 02092F5C
    .word    0xE3A02E19          @ 02092F60
    .word    0xE1C02BBA          @ 02092F64
    .word    0xE5910004          @ 02092F68
    .hword   0x101C              @ 02092F6C
loc_02092F6E:
    b        loc_02092A92             @ 02092F6E 90e5
    .word    0xE1D10BFC          @ 02092F70
    .word    0xE3500001          @ 02092F74
    .word    0x02810C07          @ 02092F78
    .word    0x03A01F7D          @ 02092F7C
    .word    0x01C01BBA          @ 02092F80
    .word    0xE12FFF1E          @ 02092F84
    .word    0x0223275C          @ 02092F88

@ ======================================================================
@ sub_02092F8C  [arm]  addr=0x02092F8C size=0xE0  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 16 known site(s)
@ ======================================================================
sub_02092F8C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02092F8C f8402de9
    cmp      r0, #0                   @ 02092F90 000050e3
    ldrge    r1, [pc, #0xcc]          @ 02092F94 cc109fa5
    ldr      r3, [pc, #0xc8]          @ 02092F98 c8309fe5
    ldrge    r1, [r1, #4]             @ 02092F9C 041091a5
    ldrge    r1, [r1, #0x1c]          @ 02092FA0 1c1091a5
    strhge   r0, [r1, #0xba]          @ 02092FA4 ba0bc1a1
    ldr      r0, [r3, #4]             @ 02092FA8 040093e5
    ldr      r0, [r0, #0x1c]          @ 02092FAC 1c0090e5
    add      r0, r0, #0x700           @ 02092FB0 070c80e2
    ldrsh    r1, [r0, #0xc4]          @ 02092FB4 f41cd0e1
    add      r1, r1, #1               @ 02092FB8 011081e2
    strh     r1, [r0, #0xc4]          @ 02092FBC b41cc0e1
    ldr      r0, [r3, #4]             @ 02092FC0 040093e5
    ldr      r2, [r0, #0x1c]          @ 02092FC4 1c2090e5
    ldrsh    r7, [r2, #0xc0]          @ 02092FC8 f07cd2e1
    ldrsh    r6, [r2, #0xc2]          @ 02092FCC f26cd2e1
    ldrsh    r0, [r2, #0xba]          @ 02092FD0 fa0bd2e1
    add      r1, r6, r7               @ 02092FD4 071086e0
    cmp      r1, r0                   @ 02092FD8 000051e1
    poplt    {r3, r4, r5, r6, r7, pc} @ 02092FDC f880bdb8
    mov      ip, #0                   @ 02092FE0 00c0a0e3
    mov      r5, ip                   @ 02092FE4 0c50a0e1
    mov      r0, #1                   @ 02092FE8 0100a0e3
loc_02092FEC:
    mov      r1, r0                   @ 02092FEC 0010a0e1
    cmp      r6, #0                   @ 02092FF0 000056e3
    beq      loc_02093028             @ 02092FF4 0b00000a
    ldrsh    r4, [r2, #0xc2]          @ 02092FF8 f24cd2e1
    sub      r4, r4, #1               @ 02092FFC 014044e2
    strh     r4, [r2, #0xc2]          @ 02093000 b24cc2e1
    ldr      r2, [r3, #4]             @ 02093004 042093e5
    ldr      r2, [r2, #0x1c]          @ 02093008 1c2092e5
    ldrsh    r7, [r2, #0xc0]          @ 0209300C f07cd2e1
    ldrsh    r6, [r2, #0xc2]          @ 02093010 f26cd2e1
    ldrsh    r4, [r2, #0xba]          @ 02093014 fa4bd2e1
    add      lr, r6, r7               @ 02093018 07e086e0
    cmp      lr, r4                   @ 0209301C 04005ee1
    movge    r1, r5                   @ 02093020 0510a0a1
    b        loc_0209305C             @ 02093024 0c0000ea
loc_02093028:
    cmp      r7, #0                   @ 02093028 000057e3
    beq      loc_0209305C             @ 0209302C 0a00000a
    ldrsh    r4, [r2, #0xc0]          @ 02093030 f04cd2e1
    sub      r4, r4, #1               @ 02093034 014044e2
    strh     r4, [r2, #0xc0]          @ 02093038 b04cc2e1
    ldr      r2, [r3, #4]             @ 0209303C 042093e5
    ldr      r2, [r2, #0x1c]          @ 02093040 1c2092e5
    ldrsh    r7, [r2, #0xc0]          @ 02093044 f07cd2e1
    ldrsh    r6, [r2, #0xc2]          @ 02093048 f26cd2e1
    ldrsh    lr, [r2, #0xba]          @ 0209304C faebd2e1
    add      r4, r6, r7               @ 02093050 074086e0
    cmp      r4, lr                   @ 02093054 0e0054e1
    movge    r1, ip                   @ 02093058 0c10a0a1
loc_0209305C:
    cmp      r1, #0                   @ 0209305C 000051e3
    beq      loc_02092FEC             @ 02093060 e1ffff0a
    pop      {r3, r4, r5, r6, r7, pc} @ 02093064 f880bde8
    .word    0x0223275C          @ 02093068

@ ======================================================================
@ sub_0209306C  [arm]  addr=0x0209306C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079118
@   - Called from 0 known site(s)
@ ======================================================================
sub_0209306C:
    .arm
    push     {r3, lr}                 @ 0209306C 08402de9
    ldr      r0, [pc, #0x14]          @ 02093070 14009fe5
    ldrsh    r1, [r0]                 @ 02093074 f010d0e1
    cmp      r1, #0                   @ 02093078 000051e3
    popeq    {r3, pc}                 @ 0209307C 0880bd08
    ldr      r0, [r0, #4]             @ 02093080 040090e5
    bl       sub_02079118             @ 02093084 2398ffeb
    pop      {r3, pc}                 @ 02093088 0880bde8
    .word    0x0223275C          @ 0209308C

@ ======================================================================
@ sub_02093090  [arm]  addr=0x02093090 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02093090:
    .arm
    ldr      r0, [pc, #0xc]           @ 02093090 0c009fe5
    ldr      r0, [r0, #4]             @ 02093094 040090e5
    ldr      r0, [r0, #0x1c]          @ 02093098 1c0090e5
    add      r0, r0, #0x6d0           @ 0209309C 6d0e80e2
    bx       lr                       @ 020930A0 1eff2fe1
    .hword   0x275C              @ 020930A4
    .thumb
loc_020930A6:
    lsls     r3, r4, #8               @ 020930A6 2302

@ ======================================================================
@ thunk_020930A8  [thumb]  addr=0x020930A8 size=0x3C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 28 known site(s)
@ ======================================================================
thunk_020930A8:
    .thumb
    movs     r0, #0x30                @ 020930A8 3020
    b        loc_02092BEC             @ 020930AA 9fe5
    .word    0xE5921004          @ 020930AC
    .word    0xE3510000          @ 020930B0
    .word    0x012FFF1E          @ 020930B4
    .word    0xE591101C          @ 020930B8
    .word    0xE2811C07          @ 020930BC
    .word    0xE1C10BB6          @ 020930C0
    .word    0xE5920004          @ 020930C4
    .word    0xE590001C          @ 020930C8
    .word    0xE2800C07          @ 020930CC
    .word    0xE1D01CF4          @ 020930D0
    .word    0xE2811001          @ 020930D4
    .word    0xE1C01CB4          @ 020930D8
    .word    0xE12FFF1E          @ 020930DC
    .word    0x0223275C          @ 020930E0

@ ======================================================================
@ thunk_020930E4  [arm]  addr=0x020930E4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020930E4:
    .arm
    ldr      r0, [pc, #4]             @ 020930E4 04009fe5
    ldrsh    r0, [r0]                 @ 020930E8 f000d0e1
    bx       lr                       @ 020930EC 1eff2fe1
    .word    0x0223275C          @ 020930F0

@ ======================================================================
@ sub_020930F4  [arm]  addr=0x020930F4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020930F4:
    .arm
    ldr      r0, [pc, #0xc]           @ 020930F4 0c009fe5
    ldr      r0, [r0, #4]             @ 020930F8 040090e5
    ldr      r0, [r0, #0x1c]          @ 020930FC 1c0090e5
    ldrsh    r0, [r0, #0xba]          @ 02093100 fa0bd0e1
    bx       lr                       @ 02093104 1eff2fe1
    .word    0x0223275C          @ 02093108

@ ======================================================================
@ sub_0209310C  [arm]  addr=0x0209310C size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 25 known site(s)
@ ======================================================================
sub_0209310C:
    .arm
    cmp      r1, #0                   @ 0209310C 000051e3
    ldrne    r3, [pc, #0x50]          @ 02093110 50309f15
    ldrne    r3, [r3, #4]             @ 02093114 04309315
    ldrne    r3, [r3, #0x1c]          @ 02093118 1c309315
    ldrshne  r3, [r3, #0xc2]          @ 0209311C f23cd311
    strhne   r3, [r1]                 @ 02093120 b030c111
    cmp      r0, #0                   @ 02093124 000050e3
    beq      loc_0209314C             @ 02093128 0700000a
    ldr      r1, [pc, #0x34]          @ 0209312C 34109fe5
    ldr      r1, [r1, #4]             @ 02093130 041091e5
    ldr      r1, [r1, #0x1c]          @ 02093134 1c1091e5
    ldrsh    r1, [r1, #0xba]          @ 02093138 fa1bd1e1
    cmp      r1, #6                   @ 0209313C 060051e3
    strhlt   r1, [r0]                 @ 02093140 b010c0b1
    movge    r1, #6                   @ 02093144 0610a0a3
    strhge   r1, [r0]                 @ 02093148 b010c0a1
loc_0209314C:
    cmp      r2, #0                   @ 0209314C 000052e3
    ldrne    r0, [pc, #0x10]          @ 02093150 10009f15
    ldrne    r0, [r0, #4]             @ 02093154 04009015
    ldrne    r0, [r0, #0x1c]          @ 02093158 1c009015
    ldrshne  r0, [r0, #0xc0]          @ 0209315C f00cd011
    strhne   r0, [r2]                 @ 02093160 b000c211
    bx       lr                       @ 02093164 1eff2fe1
    .word    0x0223275C          @ 02093168

@ ======================================================================
@ sub_0209316C  [arm]  addr=0x0209316C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0209316C:
    .arm
    ldr      r2, [pc, #0x20]          @ 0209316C 20209fe5
    ldrsh    r3, [r0]                 @ 02093170 f030d0e1
    ldr      r0, [r2, #4]             @ 02093174 040092e5
    ldr      r0, [r0, #0x1c]          @ 02093178 1c0090e5
    strh     r3, [r0, #0xc2]          @ 0209317C b23cc0e1
    ldr      r0, [r2, #4]             @ 02093180 040092e5
    ldrsh    r1, [r1]                 @ 02093184 f010d1e1
    ldr      r0, [r0, #0x1c]          @ 02093188 1c0090e5
    strh     r1, [r0, #0xc0]          @ 0209318C b01cc0e1
    bx       lr                       @ 02093190 1eff2fe1
    .word    0x0223275C          @ 02093194

@ ======================================================================
@ sub_02093198  [arm]  addr=0x02093198 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02093198:
    .arm
    ldr      r0, [pc, #0x1c]          @ 02093198 1c009fe5
    mov      r2, #0                   @ 0209319C 0020a0e3
    ldr      r1, [r0, #4]             @ 020931A0 041090e5
    ldr      r1, [r1, #0x1c]          @ 020931A4 1c1091e5
    strh     r2, [r1, #0xc2]          @ 020931A8 b22cc1e1
    ldr      r0, [r0, #4]             @ 020931AC 040090e5
    ldr      r0, [r0, #0x1c]          @ 020931B0 1c0090e5
    .thumb
loc_020931B4:
    cmp      r4, #0xb0                @ 020931B4 b02c
    b        loc_0209353A             @ 020931B6 c0e1
    .word    0xE12FFF1E          @ 020931B8
    .word    0x0223275C          @ 020931BC

@ ======================================================================
@ sub_020931C0  [arm]  addr=0x020931C0 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_020931C0:
    .arm
    ldr      r0, [pc, #0x24]          @ 020931C0 24009fe5
    ldr      r0, [r0, #4]             @ 020931C4 040090e5
    ldr      r0, [r0, #0x1c]          @ 020931C8 1c0090e5
    add      r1, r0, #0x700           @ 020931CC 071c80e2
    ldrsh    r0, [r1, #0xba]          @ 020931D0 fa0bd1e1
    cmp      r0, #0                   @ 020931D4 000050e3
    mvneq    r0, #0                   @ 020931D8 0000e003
    ldrshne  r0, [r1, #0xb8]          @ 020931DC f80bd111
    mvnne    r2, #2                   @ 020931E0 0220e013
    strhne   r2, [r1, #0xb8]          @ 020931E4 b82bc111
    bx       lr                       @ 020931E8 1eff2fe1
    .word    0x0223275C          @ 020931EC

@ ======================================================================
@ sub_020931F0  [arm]  addr=0x020931F0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020931F0:
    .arm
    ldr      r0, [pc, #0x10]          @ 020931F0 10009fe5
    ldr      r0, [r0, #4]             @ 020931F4 040090e5
    ldr      r0, [r0, #0x1c]          @ 020931F8 1c0090e5
    add      r0, r0, #0x700           @ 020931FC 070c80e2
    ldrsh    r0, [r0, #0xc6]          @ 02093200 f60cd0e1
    bx       lr                       @ 02093204 1eff2fe1
    .word    0x0223275C          @ 02093208

@ ======================================================================
@ thunk_0209320C  [thumb]  addr=0x0209320C size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 12 known site(s)
@ ======================================================================
thunk_0209320C:
    .thumb
    ands     r0, r7                   @ 0209320C 3840
    push.w   {ip, lr}                 @ 0209320E 2de90050
    b        loc_02093556             @ 02093212 a0e1
    .word    0xE1A04001          @ 02093214
    .word    0xEBFFFF9C          @ 02093218
    .word    0xE0800285          @ 0209321C
    .word    0xE5C0401C          @ 02093220
    .word    0xE8BD8038          @ 02093224

@ ======================================================================
@ sub_02093228  [arm]  addr=0x02093228 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02093090
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093228:
    .arm
    push     {r3, r4, r5, lr}         @ 02093228 38402de9
    mov      r5, r0                   @ 0209322C 0050a0e1
    mov      r4, r1                   @ 02093230 0140a0e1
    bl       sub_02093090             @ 02093234 95ffffeb
    add      r0, r0, r5, lsl #5       @ 02093238 850280e0
    strb     r4, [r0, #0x1d]          @ 0209323C 1d40c0e5
    pop      {r3, r4, r5, pc}         @ 02093240 3880bde8

@ ======================================================================
@ sub_02093244  [arm]  addr=0x02093244 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02093090
@   - Called from 2 known site(s)
@ ======================================================================
sub_02093244:
    .arm
    push     {r3, r4, r5, lr}         @ 02093244 38402de9
    mov      r5, r0                   @ 02093248 0050a0e1
    mov      r4, r1                   @ 0209324C 0140a0e1
    bl       sub_02093090             @ 02093250 8effffeb
    add      r0, r0, r5, lsl #5       @ 02093254 850280e0
    strb     r4, [r0, #0x1e]          @ 02093258 1e40c0e5
    pop      {r3, r4, r5, pc}         @ 0209325C 3880bde8

@ ======================================================================
@ sub_02093260  [arm]  addr=0x02093260 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02093090
@   - Called from 0 known site(s)
@ ======================================================================
sub_02093260:
    .arm
    push     {r3, r4, r5, lr}         @ 02093260 38402de9
    mov      r5, r0                   @ 02093264 0050a0e1
    mov      r4, r1                   @ 02093268 0140a0e1
    bl       sub_02093090             @ 0209326C 87ffffeb
    add      r0, r0, r5, lsl #5       @ 02093270 850280e0
    strb     r4, [r0, #0x1f]          @ 02093274 1f40c0e5
    pop      {r3, r4, r5, pc}         @ 02093278 3880bde8

@ ======================================================================
@ sub_0209327C  [arm]  addr=0x0209327C size=0xB4  category=unknown
@   - Contains a loop
@   - Calls: sub_020CA908, sub_020CA8EC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0209327C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0209327C f84f2de9
    sub      sp, sp, #8               @ 02093280 08d04de2
    ldr      r2, [pc, #0xa0]          @ 02093284 a0209fe5
    mov      sl, r1                   @ 02093288 01a0a0e1
    ldr      r1, [r2, #4]             @ 0209328C 041092e5
    mov      r7, #0                   @ 02093290 0070a0e3
    ldr      r1, [r1, #0x1c]          @ 02093294 1c1091e5
    ldrsh    r8, [r1, #0xba]          @ 02093298 fa8bd1e1
    cmp      r8, #6                   @ 0209329C 060058e3
    movgt    r8, #6                   @ 020932A0 0680a0c3
    cmp      r0, #0                   @ 020932A4 000050e3
    moveq    sb, #3                   @ 020932A8 0390a003
    cmp      r0, #1                   @ 020932AC 010050e3
    moveq    sb, #9                   @ 020932B0 0990a003
    cmp      r0, #2                   @ 020932B4 020050e3
    moveq    sb, #0xf                 @ 020932B8 0f90a003
    cmp      r0, #3                   @ 020932BC 030050e3
    moveq    sb, #0x15                @ 020932C0 1590a003
    cmp      r8, #0                   @ 020932C4 000058e3
    addle    sp, sp, #8               @ 020932C8 08d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020932CC f88fbdd8
    ldr      r4, [pc, #0x54]          @ 020932D0 54409fe5
    add      r5, sp, #4               @ 020932D4 04508de2
    add      fp, sp, #0               @ 020932D8 00b08de2
loc_020932DC:
    ldr      r0, [r4, #4]             @ 020932DC 040094e5
    add      r6, sb, r7               @ 020932E0 076089e0
    ldr      r0, [r0, #0x1c]          @ 020932E4 1c0090e5
    mov      r1, r5                   @ 020932E8 0510a0e1
    mov      r2, fp                   @ 020932EC 0b20a0e1
    add      r0, r0, r6, lsl #2       @ 020932F0 060180e0
    bl       sub_020CA908             @ 020932F4 83dd00eb
    ldr      r0, [r4, #4]             @ 020932F8 040094e5
    ldr      r2, [sp]                 @ 020932FC 00209de5
    ldr      r0, [r0, #0x1c]          @ 02093300 1c0090e5
    mov      r1, sl                   @ 02093304 0a10a0e1
    add      r0, r0, r6, lsl #2       @ 02093308 060180e0
    bl       sub_020CA8EC             @ 0209330C 76dd00eb
    add      r0, r7, #1               @ 02093310 010087e2
    lsl      r0, r0, #0x10            @ 02093314 0008a0e1
    cmp      r8, r0, asr #16          @ 02093318 400858e1
    asr      r7, r0, #0x10            @ 0209331C 4078a0e1
    bgt      loc_020932DC             @ 02093320 edffffca
    add      sp, sp, #8               @ 02093324 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02093328 f88fbde8
    .word    0x0223275C          @ 0209332C

@ ======================================================================
@ sub_02093330  [arm]  addr=0x02093330 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02093330:
    .arm
    ldr      r2, [pc, #0x28]          @ 02093330 28209fe5
    ldr      r1, [r2, #4]             @ 02093334 041092e5
    ldr      r1, [r1, #0x1c]          @ 02093338 1c1091e5
    add      r1, r1, #0x700           @ 0209333C 071c81e2
    strh     r0, [r1, #0xca]          @ 02093340 ba0cc1e1
    ldr      r0, [r2, #4]             @ 02093344 040092e5
    ldr      r0, [r0, #0x1c]          @ 02093348 1c0090e5
    add      r0, r0, #0x700           @ 0209334C 070c80e2
    ldrsh    r1, [r0, #0xc4]          @ 02093350 f41cd0e1
    add      r1, r1, #1               @ 02093354 011081e2
    strh     r1, [r0, #0xc4]          @ 02093358 b41cc0e1
    bx       lr                       @ 0209335C 1eff2fe1
    .word    0x0223275C          @ 02093360

@ ======================================================================
@ sub_02093364  [arm]  addr=0x02093364 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02093364:
    .arm
    ldr      r2, [pc, #0x28]          @ 02093364 28209fe5
    ldr      r1, [r2, #4]             @ 02093368 041092e5
    ldr      r1, [r1, #0x1c]          @ 0209336C 1c1091e5
    add      r1, r1, #0x700           @ 02093370 071c81e2
    strh     r0, [r1, #0xcc]          @ 02093374 bc0cc1e1
    ldr      r0, [r2, #4]             @ 02093378 040092e5
    ldr      r0, [r0, #0x1c]          @ 0209337C 1c0090e5
    add      r0, r0, #0x700           @ 02093380 070c80e2
    ldrsh    r1, [r0, #0xc4]          @ 02093384 f41cd0e1
    add      r1, r1, #1               @ 02093388 011081e2
    strh     r1, [r0, #0xc4]          @ 0209338C b41cc0e1
    bx       lr                       @ 02093390 1eff2fe1
    .word    0x0223275C          @ 02093394

@ ======================================================================
@ sub_02093398  [arm]  addr=0x02093398 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02093090
@   - Called from 17 known site(s)
@ ======================================================================
sub_02093398:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02093398 f8402de9
    mov      r7, r0                   @ 0209339C 0070a0e1
    mov      r6, r1                   @ 020933A0 0160a0e1
    mov      r5, r2                   @ 020933A4 0250a0e1
    mov      r4, r3                   @ 020933A8 0340a0e1
    bl       sub_02093090             @ 020933AC 37ffffeb
    lsl      r2, r6, #1               @ 020933B0 8620a0e1
    add      r1, r0, r7, lsl #5       @ 020933B4 871280e0
    ldr      r3, [pc, #0x5c]          @ 020933B8 5c309fe5
    strh     r5, [r2, r1]             @ 020933BC b15082e1
    ldr      r3, [r3, #4]             @ 020933C0 043093e5
    ldr      lr, [r3, #0x1c]          @ 020933C4 1ce093e5
    ldr      r3, [lr, #0xc8]          @ 020933C8 c8309ee5
    tst      r3, #0x8000              @ 020933CC 020913e3
    beq      loc_02093400             @ 020933D0 0a00000a
    cmp      r6, #1                   @ 020933D4 010056e3
    ldrsheq  r3, [lr, #0xce]          @ 020933D8 fe3cde01
    subeq    r3, r5, r3, lsl #3       @ 020933DC 83314500
    strheq   r3, [r2, r1]             @ 020933E0 b1308201
    beq      loc_02093400             @ 020933E4 0500000a
    cmp      r6, #2                   @ 020933E8 020056e3
    ldrshge  ip, [lr, #0xce]          @ 020933EC feccdea1
    .thumb
loc_020933F0:
    subs     r5, #0xf0                @ 020933F0 f03d
    adr      r1, #0x378               @ 020933F2 dea1
    adds     r0, #3                   @ 020933F4 0330
    adr      r0, #0x230               @ 020933F6 8ca0
    adds     r1, #0x83                @ 020933F8 8331
    adr      r0, #0x114               @ 020933FA 45a0
    adds     r0, #0xb1                @ 020933FC b130
    adr      r1, #0x208               @ 020933FE 82a1
loc_02093400:
    movs     r2, #0x87                @ 02093400 8722
    b        loc_02093506             @ 02093402 80e0
    .word    0xE0820006          @ 02093404
    .word    0xE59D1018          @ 02093408
    .word    0xE5C04008          @ 0209340C
    .word    0xE0820106          @ 02093410
    .word    0xE580100C          @ 02093414
    .word    0xE8BD80F8          @ 02093418
    .word    0x0223275C          @ 0209341C

@ ======================================================================
@ memcpy_02093420  [arm]  addr=0x02093420 size=0x114  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_02093420:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02093420 f04f2de9
    sub      sp, sp, #0x1c            @ 02093424 1cd04de2
    ldr      r4, [pc, #0xf4]          @ 02093428 f4409fe5 | ptr 0x02121E40
    add      r3, sp, #0               @ 0209342C 00308de2
    mov      sl, r0                   @ 02093430 00a0a0e1
    mov      sb, r1                   @ 02093434 0190a0e1
    mov      r2, #0xc                 @ 02093438 0c20a0e3
loc_0209343C:
    ldrb     r0, [r4, #1]             @ 0209343C 0100d4e5
    ldrb     r1, [r4], #2             @ 02093440 0210d4e4
    subs     r2, r2, #1               @ 02093444 012052e2
    strb     r0, [r3, #1]             @ 02093448 0100c3e5
    strb     r1, [r3], #2             @ 0209344C 0210c3e4
    bne      loc_0209343C             @ 02093450 f9ffff1a
    ldrb     r1, [r4]                 @ 02093454 0010d4e5
    ldr      r0, [pc, #0xc8]          @ 02093458 c8009fe5
    ldr      r6, [pc, #0xc8]          @ 0209345C c8609fe5
    strb     r1, [r3]                 @ 02093460 0010c3e5
    ldrsb    r7, [sp, #0x14]          @ 02093464 d471dde1
    cmp      sl, r0                   @ 02093468 00005ae1
    movgt    sl, r0                   @ 0209346C 00a0a0c1
    ldrsb    r8, [sp, #0x15]          @ 02093470 d581dde1
    mov      r5, sl                   @ 02093474 0a50a0e1
    mov      r4, #0                   @ 02093478 0040a0e3
    add      fp, sp, #0               @ 0209347C 00b08de2
    cmp      sl, r6                   @ 02093480 06005ae1
    strblt   r7, [sb, r4, lsl #1]     @ 02093484 8470c9b7
    addlt    r0, sb, r4, lsl #1       @ 02093488 840089b0
    strblt   r8, [r0, #1]             @ 0209348C 0180c0b5
    .thumb
    movs     r3, r1                   @ 02093490 0b00
    rev      r0, r0                   @ 02093492 00ba
    movs     r5, r0                   @ 02093494 0500
    b        loc_020937DA             @ 02093496 a0e1
    .word    0xE1A01006          @ 02093498
    .word    0xEBFE42B1          @ 0209349C
    .word    0xE0010690          @ 020934A0
    .word    0xE1A02080          @ 020934A4
    .word    0xE08B0080          @ 020934A8
    .word    0xE19B20D2          @ 020934AC
    .word    0xE1D000D1          @ 020934B0
    .word    0xE0893084          @ 020934B4
    .word    0xE7C92084          @ 020934B8
    .word    0xE5C30001          @ 020934BC
    .word    0xE0455001          @ 020934C0
    .word    0xE59F0064          @ 020934C4
    .word    0xE1A02006          @ 020934C8
    .word    0xE0C61290          @ 020934CC
    .word    0xE2840001          @ 020934D0
    .word    0xE1A01800          @ 020934D4
    .word    0xE1A00FA2          @ 020934D8
    .word    0xE1A04841          @ 020934DC
    .word    0xE3540006          @ 020934E0
    .word    0xE0806146          @ 020934E4
    .word    0xBAFFFFE4          @ 020934E8
    .word    0xE35A0000          @ 020934EC
    .word    0x01DD10D0          @ 020934F0
    .word    0x01DD00D1          @ 020934F4
    .word    0xE1DD21D6          @ 020934F8
    .word    0x05C9100A          @ 020934FC
    .word    0xE1DD11D7          @ 02093500
    .hword   0x000B              @ 02093504
loc_02093506:
    lsls     r1, r1, #0x17            @ 02093506 c905
    movs     r0, r0                   @ 02093508 0000
loc_0209350A:
    b        loc_02093C4E             @ 0209350A a0e3
    .word    0xE5C9200C          @ 0209350C
    .word    0xE5C9100D          @ 02093510
    .word    0xE5C9000E          @ 02093514
    .word    0xE5C9000F          @ 02093518
    .word    0xE28DD01C          @ 0209351C
    .word    0xE8BD8FF0          @ 02093520
    .word    0x02121E40          @ 02093524
    .word    0x000F423F          @ 02093528
    .word    0x000186A0          @ 0209352C
    .word    0x66666667          @ 02093530

@ ======================================================================
@ sub_02093534  [arm]  addr=0x02093534 size=0xCC  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02093600
@   - Called from 6 known site(s)
@ ======================================================================
sub_02093534:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02093534 f0402de9
    sub      sp, sp, #0x1c            @ 02093538 1cd04de2
    ldr      r7, [pc, #0x194]         @ 0209353C 94719fe5 | ptr 0x02121E24
    add      r6, sp, #0               @ 02093540 00608de2
    mov      r5, #0xc                 @ 02093544 0c50a0e3
loc_02093548:
    ldrb     r3, [r7, #1]             @ 02093548 0130d7e5
    ldrb     r4, [r7], #2             @ 0209354C 0240d7e4
    subs     r5, r5, #1               @ 02093550 015055e2
    strb     r3, [r6, #1]             @ 02093554 0130c6e5
    strb     r4, [r6], #2             @ 02093558 0240c6e4
    bne      loc_02093548             @ 0209355C f9ffff1a
    ldrb     r4, [r7]                 @ 02093560 0040d7e5
    mov      r3, r0                   @ 02093564 0030a0e1
    cmp      r2, #0                   @ 02093568 000052e3
    strb     r4, [r6]                 @ 0209356C 0040c6e5
    mov      r5, #0                   @ 02093570 0050a0e3
    beq      loc_02093598             @ 02093574 0700000a
    add      r2, r5, #1               @ 02093578 012085e2
    lsl      ip, r2, #0x10            @ 0209357C 02c8a0e1
    ldrsb    r5, [sp, #0x16]          @ 02093580 d651dde1
    asr      r2, ip, #0x10            @ 02093584 4c28a0e1
    add      r2, r2, #1               @ 02093588 012082e2
    lsl      r2, r2, #0x10            @ 0209358C 0228a0e1
    ldrsb    r4, [sp, #0x17]          @ 02093590 d741dde1
    b        loc_0209361C             @ 02093594 200000ea
loc_02093598:
    cmp      r0, #0x63                @ 02093598 630050e3
    ble      sub_02093600             @ 0209359C 170000da
    ldr      lr, [pc, #0x134]         @ 020935A0 34e19fe5
    lsr      r2, r0, #0x1f            @ 020935A4 a02fa0e1
    smull    ip, r4, lr, r0           @ 020935A8 9ec0c4e0
    add      r4, r2, r4, asr #5       @ 020935AC c44282e0
    add      r6, r5, #1               @ 020935B0 016085e2
    mov      r2, #0x64                @ 020935B4 6420a0e3
    mul      r2, r4, r2               @ 020935B8 940202e0
    lsl      r5, r4, #1               @ 020935BC 8450a0e1
    lsl      r2, r2, #0x10            @ 020935C0 0228a0e1
    sub      r2, r0, r2, asr #16      @ 020935C4 422840e0
    add      r7, sp, #0               @ 020935C8 00708de2
    lsl      ip, r6, #0x10            @ 020935CC 06c8a0e1
    add      r4, r5, #1               @ 020935D0 014085e2
    .thumb
loc_020935D4:
    str      r5, [r2, #0xc]           @ 020935D4 d560
    b        loc_02093908             @ 020935D6 97e1
    .word    0xE1A0584C          @ 020935D8
    .word    0xE2855001          @ 020935DC
    .word    0xE19740D4          @ 020935E0
    .word    0xE5C16000          @ 020935E4
    .word    0xE1A00805          @ 020935E8
    .word    0xE1A0E802          @ 020935EC
    .word    0xE1A02840          @ 020935F0
    .word    0xE7C1484C          @ 020935F4
    .word    0xE1A0084E          @ 020935F8
    .word    0xEA000009          @ 020935FC

@ ======================================================================
@ sub_02093600  [arm]  addr=0x02093600 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02093668
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093600:
    .arm
    add      r2, r5, #1               @ 02093600 012085e2
    lsl      ip, r2, #0x10            @ 02093604 02c8a0e1
    ldrsb    r5, [sp, #0x14]          @ 02093608 d451dde1
    asr      r2, ip, #0x10            @ 0209360C 4c28a0e1
    add      r2, r2, #1               @ 02093610 012082e2
    lsl      r2, r2, #0x10            @ 02093614 0228a0e1
    ldrsb    r4, [sp, #0x15]          @ 02093618 d541dde1
loc_0209361C:
    strb     r5, [r1]                 @ 0209361C 0050c1e5
    asr      r2, r2, #0x10            @ 02093620 4228a0e1
    strb     r4, [r1, ip, asr #16]    @ 02093624 4c48c1e7
    cmp      r3, #9                   @ 02093628 090053e3
    ble      sub_02093668             @ 0209362C 0d0000da
    ldr      lr, [pc, #0xa8]          @ 02093630 a8e09fe5
    lsr      r3, r0, #0x1f            @ 02093634 a03fa0e1
    smull    ip, r4, lr, r0           @ 02093638 9ec0c4e0
    add      r4, r3, r4, asr #2       @ 0209363C 444183e0
    add      r3, r2, #1               @ 02093640 013082e2
    lsl      ip, r4, #1               @ 02093644 84c0a0e1
    add      r5, sp, #0               @ 02093648 00508de2
    add      r4, ip, #1               @ 0209364C 01408ce2
    lsl      r3, r3, #0x10            @ 02093650 0338a0e1
    ldrsb    lr, [r5, ip]             @ 02093654 dce095e1
    asr      ip, r3, #0x10            @ 02093658 43c8a0e1
    add      ip, ip, #1               @ 0209365C 01c08ce2
    ldrsb    r4, [r5, r4]             @ 02093660 d44095e1
    b        loc_02093680             @ 02093664 050000ea

@ ======================================================================
@ sub_02093668  [arm]  addr=0x02093668 size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093668:
    .arm
    add      r3, r2, #1               @ 02093668 013082e2
    lsl      r3, r3, #0x10            @ 0209366C 0338a0e1
    asr      r4, r3, #0x10            @ 02093670 4348a0e1
    add      ip, r4, #1               @ 02093674 01c084e2
    ldrsb    lr, [sp, #0x14]          @ 02093678 d4e1dde1
    ldrsb    r4, [sp, #0x15]          @ 0209367C d541dde1
loc_02093680:
    strb     lr, [r1, r2]             @ 02093680 02e0c1e7
    ldr      lr, [pc, #0x54]          @ 02093684 54e09fe5
    lsl      r2, ip, #0x10            @ 02093688 0c28a0e1
    strb     r4, [r1, r3, asr #16]    @ 0209368C 4348c1e7
    smull    ip, r4, lr, r0           @ 02093690 9ec0c4e0
    lsr      r3, r0, #0x1f            @ 02093694 a03fa0e1
    add      r4, r3, r4, asr #2       @ 02093698 444183e0
    mov      lr, #0xa                 @ 0209369C 0ae0a0e3
    smull    r3, ip, lr, r4           @ 020936A0 9e34cce0
    sub      r4, r0, r3               @ 020936A4 034040e0
    lsl      r0, r4, #1               @ 020936A8 8400a0e1
    add      lr, sp, #0               @ 020936AC 00e08de2
    add      r3, r0, #1               @ 020936B0 013080e2
    ldrsb    ip, [lr, r0]             @ 020936B4 d0c09ee1
    asr      r2, r2, #0x10            @ 020936B8 4228a0e1
    add      r0, r2, #1               @ 020936BC 010082e2
    ldrsb    r3, [lr, r3]             @ 020936C0 d3309ee1
    strb     ip, [r1, r2]             @ 020936C4 02c0c1e7
    lsl      r0, r0, #0x10            @ 020936C8 0008a0e1
    strb     r3, [r1, r0, asr #16]    @ 020936CC 4038c1e7
    add      sp, sp, #0x1c            @ 020936D0 1cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 020936D4 f080bde8
    .word    0x02121E24          @ 020936D8
    .word    0x51EB851F          @ 020936DC
    .word    0x66666667          @ 020936E0

@ ======================================================================
@ sub_020936E4  [arm]  addr=0x020936E4 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 15 known site(s)
@ ======================================================================
sub_020936E4:
    .arm
    ldr      r1, [pc, #0x20]          @ 020936E4 20109fe5
    mov      r0, #0                   @ 020936E8 0000a0e3
    ldr      r1, [r1, #4]             @ 020936EC 041091e5
    ldr      r1, [r1, #0x1c]          @ 020936F0 1c1091e5
    add      r1, r1, #0x700           @ 020936F4 071c81e2
    ldrsh    r2, [r1, #0xc2]          @ 020936F8 f22cd1e1
    strh     r0, [r1, #0xc2]          @ 020936FC b20cc1e1
    cmp      r2, #0                   @ 02093700 000052e3
    movne    r0, #1                   @ 02093704 0100a013
    bx       lr                       @ 02093708 1eff2fe1
    .word    0x0223275C          @ 0209370C

@ ======================================================================
@ sub_02093710  [arm]  addr=0x02093710 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02093710:
    .arm
    ldr      r0, [pc, #0x1c]          @ 02093710 1c009fe5
    ldr      r0, [r0, #4]             @ 02093714 040090e5
    ldr      r0, [r0, #0x1c]          @ 02093718 1c0090e5
    ldrsh    r1, [r0, #0xc2]          @ 0209371C f21cd0e1
    ldrsh    r0, [r0, #0xc0]          @ 02093720 f00cd0e1
    add      r0, r1, r0               @ 02093724 000081e0
    lsl      r0, r0, #0x10            @ 02093728 0008a0e1
    asr      r0, r0, #0x10            @ 0209372C 4008a0e1
    bx       lr                       @ 02093730 1eff2fe1
    .word    0x0223275C          @ 02093734

@ ======================================================================
@ sub_02093738  [arm]  addr=0x02093738 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02093738:
    .arm
    ldr      r1, [pc, #0x10]          @ 02093738 10109fe5
    ldr      r1, [r1, #4]             @ 0209373C 041091e5
    ldr      r1, [r1, #0x1c]          @ 02093740 1c1091e5
    add      r1, r1, #0x700           @ 02093744 071c81e2
    strh     r0, [r1, #0xce]          @ 02093748 be0cc1e1
    bx       lr                       @ 0209374C 1eff2fe1
    .word    0x0223275C          @ 02093750

@ ======================================================================
@ sub_02093754  [arm]  addr=0x02093754 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02093754:
    .arm
    ldr      r0, [pc, #0xc]           @ 02093754 0c009fe5
    ldr      r0, [r0, #4]             @ 02093758 040090e5
    ldr      r0, [r0, #0x1c]          @ 0209375C 1c0090e5
    ldr      r0, [r0, #0xa4]          @ 02093760 a40090e5
    bx       lr                       @ 02093764 1eff2fe1
    .word    0x0223275C          @ 02093768

@ ======================================================================
@ sub_0209376C  [arm]  addr=0x0209376C size=0x1CC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA8EC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0209376C:
    .arm
    push     {r4, r5, r6, lr}         @ 0209376C 70402de9
    mov      r5, r0                   @ 02093770 0050a0e1
    mov      r4, r1                   @ 02093774 0140a0e1
    tst      r5, #1                   @ 02093778 010015e3
    ldr      r6, [pc, #0x1b0]         @ 0209377C b0619fe5
    beq      loc_020937A0             @ 02093780 0600000a
    ldr      r0, [r6, #4]             @ 02093784 040096e5
    ldr      r0, [r0, #0x1c]          @ 02093788 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 0209378C fe2bd0e1
    add      r0, r0, #0x6c            @ 02093790 6c0080e2
    lsl      r2, r2, #3               @ 02093794 8221a0e1
    add      r2, r2, #0xa             @ 02093798 0a2082e2
    bl       sub_020CA8EC             @ 0209379C 52dc00eb
loc_020937A0:
    tst      r5, #2                   @ 020937A0 020015e3
    beq      loc_020937C8             @ 020937A4 0700000a
    ldr      r0, [r6, #4]             @ 020937A8 040096e5
    mov      r1, r4                   @ 020937AC 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020937B0 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 020937B4 fe2bd0e1
    add      r0, r0, #0x70            @ 020937B8 700080e2
    lsl      r2, r2, #3               @ 020937BC 8221a0e1
    add      r2, r2, #0xa             @ 020937C0 0a2082e2
    bl       sub_020CA8EC             @ 020937C4 48dc00eb
loc_020937C8:
    tst      r5, #4                   @ 020937C8 040015e3
    beq      loc_020937F0             @ 020937CC 0700000a
    ldr      r0, [r6, #4]             @ 020937D0 040096e5
    mov      r1, r4                   @ 020937D4 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020937D8 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 020937DC fe2bd0e1
    add      r0, r0, #0x74            @ 020937E0 740080e2
    lsl      r2, r2, #3               @ 020937E4 8221a0e1
    add      r2, r2, #0xa             @ 020937E8 0a2082e2
    bl       sub_020CA8EC             @ 020937EC 3edc00eb
loc_020937F0:
    tst      r5, #8                   @ 020937F0 080015e3
    beq      loc_02093818             @ 020937F4 0700000a
    ldr      r0, [r6, #4]             @ 020937F8 040096e5
    mov      r1, r4                   @ 020937FC 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093800 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 02093804 fe2bd0e1
    add      r0, r0, #0x78            @ 02093808 780080e2
    lsl      r2, r2, #3               @ 0209380C 8221a0e1
    add      r2, r2, #0xa             @ 02093810 0a2082e2
    bl       sub_020CA8EC             @ 02093814 34dc00eb
loc_02093818:
    tst      r5, #0x10                @ 02093818 100015e3
    beq      loc_02093840             @ 0209381C 0700000a
    ldr      r0, [r6, #4]             @ 02093820 040096e5
    mov      r1, r4                   @ 02093824 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093828 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 0209382C fe2bd0e1
    add      r0, r0, #0x7c            @ 02093830 7c0080e2
    lsl      r2, r2, #3               @ 02093834 8221a0e1
    add      r2, r2, #0xa             @ 02093838 0a2082e2
    bl       sub_020CA8EC             @ 0209383C 2adc00eb
loc_02093840:
    tst      r5, #0x20                @ 02093840 200015e3
    beq      loc_02093868             @ 02093844 0700000a
    ldr      r0, [r6, #4]             @ 02093848 040096e5
    mov      r1, r4                   @ 0209384C 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093850 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 02093854 fe2bd0e1
    add      r0, r0, #0x80            @ 02093858 800080e2
    lsl      r2, r2, #3               @ 0209385C 8221a0e1
    add      r2, r2, #0xa             @ 02093860 0a2082e2
    bl       sub_020CA8EC             @ 02093864 20dc00eb
loc_02093868:
    tst      r5, #0x40                @ 02093868 400015e3
    beq      loc_02093890             @ 0209386C 0700000a
    ldr      r0, [r6, #4]             @ 02093870 040096e5
    mov      r1, r4                   @ 02093874 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093878 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 0209387C fe2bd0e1
    add      r0, r0, #0x84            @ 02093880 840080e2
    lsl      r2, r2, #3               @ 02093884 8221a0e1
    add      r2, r2, #0xa             @ 02093888 0a2082e2
    bl       sub_020CA8EC             @ 0209388C 16dc00eb
loc_02093890:
    tst      r5, #0x80                @ 02093890 800015e3
    beq      loc_020938B8             @ 02093894 0700000a
    ldr      r0, [r6, #4]             @ 02093898 040096e5
    mov      r1, r4                   @ 0209389C 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020938A0 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 020938A4 fe2bd0e1
    add      r0, r0, #0x88            @ 020938A8 880080e2
    lsl      r2, r2, #3               @ 020938AC 8221a0e1
    add      r2, r2, #0xa             @ 020938B0 0a2082e2
    bl       sub_020CA8EC             @ 020938B4 0cdc00eb
loc_020938B8:
    tst      r5, #0x100               @ 020938B8 010c15e3
    beq      loc_020938E0             @ 020938BC 0700000a
    ldr      r0, [r6, #4]             @ 020938C0 040096e5
    mov      r1, r4                   @ 020938C4 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020938C8 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 020938CC fe2bd0e1
    add      r0, r0, #0x8c            @ 020938D0 8c0080e2
    lsl      r2, r2, #3               @ 020938D4 8221a0e1
    add      r2, r2, #0xa             @ 020938D8 0a2082e2
    bl       sub_020CA8EC             @ 020938DC 02dc00eb
loc_020938E0:
    tst      r5, #0x200               @ 020938E0 020c15e3
    beq      loc_02093908             @ 020938E4 0700000a
    ldr      r0, [r6, #4]             @ 020938E8 040096e5
    mov      r1, r4                   @ 020938EC 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020938F0 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 020938F4 fe2bd0e1
    add      r0, r0, #0x90            @ 020938F8 900080e2
    lsl      r2, r2, #3               @ 020938FC 8221a0e1
    add      r2, r2, #0xa             @ 02093900 0a2082e2
    bl       sub_020CA8EC             @ 02093904 f8db00eb
    .thumb
loc_02093908:
    lsrs     r1, r0, #0xc             @ 02093908 010b
    b        loc_02093F38             @ 0209390A 15e3
    .word    0x08BD8070          @ 0209390C
    .word    0xE5960004          @ 02093910
    .word    0xE1A01004          @ 02093914
    .word    0xE590001C          @ 02093918
    .word    0xE1D02BFE          @ 0209391C
    .word    0xE2800094          @ 02093920
    .word    0xE1A02182          @ 02093924
    .word    0xE282200A          @ 02093928
    .word    0xEB00DBEE          @ 0209392C
    .word    0xE8BD8070          @ 02093930
    .word    0x0223275C          @ 02093934

@ ======================================================================
@ sub_02093938  [arm]  addr=0x02093938 size=0x148  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA964
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093938:
    .arm
    push     {r4, r5, r6, lr}         @ 02093938 70402de9
    mov      r5, r0                   @ 0209393C 0050a0e1
    mov      r4, r1                   @ 02093940 0140a0e1
    tst      r5, #1                   @ 02093944 010015e3
    ldr      r6, [pc, #0x12c]         @ 02093948 2c619fe5
    beq      loc_02093960             @ 0209394C 0300000a
    ldr      r0, [r6, #4]             @ 02093950 040096e5
    ldr      r0, [r0, #0x1c]          @ 02093954 1c0090e5
    add      r0, r0, #0x6c            @ 02093958 6c0080e2
    bl       sub_020CA964             @ 0209395C 00dc00eb
loc_02093960:
    tst      r5, #2                   @ 02093960 020015e3
    beq      loc_0209397C             @ 02093964 0400000a
    ldr      r0, [r6, #4]             @ 02093968 040096e5
    mov      r1, r4                   @ 0209396C 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093970 1c0090e5
    add      r0, r0, #0x70            @ 02093974 700080e2
    bl       sub_020CA964             @ 02093978 f9db00eb
loc_0209397C:
    tst      r5, #4                   @ 0209397C 040015e3
    beq      loc_02093998             @ 02093980 0400000a
    ldr      r0, [r6, #4]             @ 02093984 040096e5
    mov      r1, r4                   @ 02093988 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 0209398C 1c0090e5
    add      r0, r0, #0x74            @ 02093990 740080e2
    bl       sub_020CA964             @ 02093994 f2db00eb
loc_02093998:
    tst      r5, #8                   @ 02093998 080015e3
    beq      loc_020939B4             @ 0209399C 0400000a
    ldr      r0, [r6, #4]             @ 020939A0 040096e5
    mov      r1, r4                   @ 020939A4 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020939A8 1c0090e5
    add      r0, r0, #0x78            @ 020939AC 780080e2
    bl       sub_020CA964             @ 020939B0 ebdb00eb
loc_020939B4:
    tst      r5, #0x10                @ 020939B4 100015e3
    beq      loc_020939D0             @ 020939B8 0400000a
    ldr      r0, [r6, #4]             @ 020939BC 040096e5
    mov      r1, r4                   @ 020939C0 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020939C4 1c0090e5
    add      r0, r0, #0x7c            @ 020939C8 7c0080e2
    bl       sub_020CA964             @ 020939CC e4db00eb
loc_020939D0:
    tst      r5, #0x20                @ 020939D0 200015e3
    beq      loc_020939EC             @ 020939D4 0400000a
    .thumb
loc_020939D8:
    movs     r4, r0                   @ 020939D8 0400
    b        loc_0209350A             @ 020939DA 96e5
    .word    0xE1A01004          @ 020939DC
    .word    0xE590001C          @ 020939E0
    .word    0xE2800080          @ 020939E4
    .word    0xEB00DBDD          @ 020939E8
    .arm
loc_020939EC:
    tst      r5, #0x40                @ 020939EC 400015e3
    beq      loc_02093A08             @ 020939F0 0400000a
    ldr      r0, [r6, #4]             @ 020939F4 040096e5
    mov      r1, r4                   @ 020939F8 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 020939FC 1c0090e5
    add      r0, r0, #0x84            @ 02093A00 840080e2
    bl       sub_020CA964             @ 02093A04 d6db00eb
loc_02093A08:
    tst      r5, #0x80                @ 02093A08 800015e3
    beq      loc_02093A24             @ 02093A0C 0400000a
    ldr      r0, [r6, #4]             @ 02093A10 040096e5
    mov      r1, r4                   @ 02093A14 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093A18 1c0090e5
    add      r0, r0, #0x88            @ 02093A1C 880080e2
    bl       sub_020CA964             @ 02093A20 cfdb00eb
loc_02093A24:
    tst      r5, #0x100               @ 02093A24 010c15e3
    beq      loc_02093A40             @ 02093A28 0400000a
    ldr      r0, [r6, #4]             @ 02093A2C 040096e5
    mov      r1, r4                   @ 02093A30 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093A34 1c0090e5
    add      r0, r0, #0x8c            @ 02093A38 8c0080e2
    bl       sub_020CA964             @ 02093A3C c8db00eb
loc_02093A40:
    tst      r5, #0x200               @ 02093A40 020c15e3
    beq      loc_02093A5C             @ 02093A44 0400000a
    ldr      r0, [r6, #4]             @ 02093A48 040096e5
    mov      r1, r4                   @ 02093A4C 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093A50 1c0090e5
    add      r0, r0, #0x90            @ 02093A54 900080e2
    bl       sub_020CA964             @ 02093A58 c1db00eb
loc_02093A5C:
    tst      r5, #0x400               @ 02093A5C 010b15e3
    popeq    {r4, r5, r6, pc}         @ 02093A60 7080bd08
    ldr      r0, [r6, #4]             @ 02093A64 040096e5
    mov      r1, r4                   @ 02093A68 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 02093A6C 1c0090e5
    add      r0, r0, #0x94            @ 02093A70 940080e2
    bl       sub_020CA964             @ 02093A74 badb00eb
    pop      {r4, r5, r6, pc}         @ 02093A78 7080bde8
    .word    0x0223275C          @ 02093A7C

@ ======================================================================
@ sub_02093A80  [arm]  addr=0x02093A80 size=0x13C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02093FBC, thunk_02088E5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093A80:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02093A80 f84f2de9
    sub      sp, sp, #0x30            @ 02093A84 30d04de2
    mov      fp, #2                   @ 02093A88 02b0a0e3
    mov      r6, #1                   @ 02093A8C 0160a0e3
    mov      r7, #0                   @ 02093A90 0070a0e3
    bl       sub_02093FBC             @ 02093A94 480100eb
    ldr      r4, [pc, #0x518]         @ 02093A98 18459fe5
    ldr      r0, [r4, #4]             @ 02093A9C 040094e5
    ldr      r1, [r0, #0x1c]          @ 02093AA0 1c1090e5
    ldr      r1, [r1, #0xa8]          @ 02093AA4 a81091e5
    str      r1, [sp]                 @ 02093AA8 00108de5
    ldr      r1, [r0, #0x1c]          @ 02093AAC 1c1090e5
    ldr      r1, [r1, #0xac]          @ 02093AB0 ac1091e5
    str      r1, [sp, #4]             @ 02093AB4 04108de5
    ldr      r1, [r0, #0x1c]          @ 02093AB8 1c1090e5
    ldr      r1, [r1, #0xc8]          @ 02093ABC c81091e5
    tst      r1, #0x6000              @ 02093AC0 060a11e3
    beq      loc_02093B8C             @ 02093AC4 3000000a
    tst      r1, #0x2000              @ 02093AC8 020a11e3
    movne    r1, #5                   @ 02093ACC 0510a013
    strhne   r1, [sp, #0x20]          @ 02093AD0 b012cd11
    moveq    r1, #7                   @ 02093AD4 0710a003
    strheq   r1, [sp, #0x20]          @ 02093AD8 b012cd01
    sub      r1, r7, #1               @ 02093ADC 011047e2
    ldr      r3, [r4, #4]             @ 02093AE0 043094e5
    str      r7, [sp, #8]             @ 02093AE4 08708de5
    str      r1, [sp, #0xc]           @ 02093AE8 0c108de5
    ldr      r1, [r3, #0x1c]          @ 02093AEC 1c1093e5
    ldrsh    r2, [r1, #0xb2]          @ 02093AF0 f22bd1e1
    mov      r1, #7                   @ 02093AF4 0710a0e3
    add      r2, r2, #1               @ 02093AF8 012082e2
    and      r2, r2, #0xff            @ 02093AFC ff2002e2
    str      r2, [sp, #0x10]          @ 02093B00 10208de5
    str      r6, [sp, #0x18]          @ 02093B04 18608de5
    str      r1, [sp, #0x14]          @ 02093B08 14108de5
    ldr      r1, [r3, #0x1c]          @ 02093B0C 1c1093e5
    ldr      r3, [r4, #4]             @ 02093B10 043094e5
    ldr      r1, [r1, #0xc8]          @ 02093B14 c81091e5
    tst      r1, #0x40000             @ 02093B18 010711e3
    movne    r1, #6                   @ 02093B1C 0610a013
    strne    r1, [sp, #0x18]          @ 02093B20 18108d15
    ldr      r2, [r3, #0x1c]          @ 02093B24 1c2093e5
    mov      r1, #0xc                 @ 02093B28 0c10a0e3
    ldrh     r2, [r2, #0xcc]          @ 02093B2C bc2cd2e1
    add      r2, r2, #0x24            @ 02093B30 242082e2
    str      r2, [sp, #0x1c]          @ 02093B34 1c208de5
    strh     fp, [sp, #0x22]          @ 02093B38 b2b2cde1
    strh     r1, [sp, #0x24]          @ 02093B3C b412cde1
    ldr      r1, [r3, #0x1c]          @ 02093B40 1c1093e5
    ldrsh    r1, [r1, #0xbe]          @ 02093B44 fe1bd1e1
    add      r1, r1, #0x12            @ 02093B48 121081e2
    strh     r1, [sp, #0x26]          @ 02093B4C b612cde1
    ldr      r1, [r3, #0x1c]          @ 02093B50 1c1093e5
    ldr      r1, [r1, #0xc8]          @ 02093B54 c81091e5
    tst      r1, #0x20000             @ 02093B58 020811e3
    ldrshne  r1, [sp, #0x26]          @ 02093B5C f612dd11
    strh     r7, [sp, #0x28]          @ 02093B60 b872cde1
    subne    r1, r1, #1               @ 02093B64 01104112
    strhne   r1, [sp, #0x26]          @ 02093B68 b612cd11
    ldr      r0, [r0, #0x1c]          @ 02093B6C 1c0090e5
    add      r1, sp, #0               @ 02093B70 00108de2
    add      r0, r0, #0x680           @ 02093B74 1a0d80e2
    bl       thunk_02088E5C           @ 02093B78 b7d4ffeb
    ldr      r0, [r4, #4]             @ 02093B7C 040094e5
    ldr      r0, [r0, #0x1c]          @ 02093B80 1c0090e5
    add      r0, r0, #0x700           @ 02093B84 070c80e2
    strh     r6, [r0, #0xb4]          @ 02093B88 b46bc0e1
loc_02093B8C:
    ldr      r0, [r4, #4]             @ 02093B8C 040094e5
    ldr      r2, [r0, #0x1c]          @ 02093B90 1c2090e5
    ldrsh    r0, [r2, #0xba]          @ 02093B94 fa0bd2e1
    cmp      r0, #0                   @ 02093B98 000050e3
    beq      loc_02093BAC             @ 02093B9C 0200000a
    ldr      r0, [r2, #0xc8]          @ 02093BA0 c80092e5
    tst      r0, #0x8000              @ 02093BA4 020910e3
    bne      loc_02093C90             @ 02093BA8 3800001a
loc_02093BAC:
    mov      sb, #0                   @ 02093BAC 0090a0e3
    mvn      r8, #0                   @ 02093BB0 0080e0e3
    mov      r5, #7                   @ 02093BB4 0750a0e3
    mov      sl, #3                   @ 02093BB8 03a0a0e3

@ ======================================================================
@ sub_02093BBC  [arm]  addr=0x02093BBC size=0xF8  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_02088E5C, sub_02093BBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093BBC:
    .arm
    ldr      r0, [r4, #4]             @ 02093BBC 040094e5
    ldr      r1, [r0, #0x1c]          @ 02093BC0 1c1090e5
    add      r1, r1, sb, lsl #1       @ 02093BC4 891081e0
    add      r1, r1, #0x700           @ 02093BC8 071c81e2
    ldrsh    r1, [r1, #0x90]          @ 02093BCC f019d1e1
    cmp      r1, #0                   @ 02093BD0 000051e3
    bne      loc_02093C74             @ 02093BD4 2600001a
    str      r7, [sp, #8]             @ 02093BD8 08708de5
    str      r8, [sp, #0xc]           @ 02093BDC 0c808de5
    ldr      r1, [r0, #0x1c]          @ 02093BE0 1c1090e5
    tst      sb, #1                   @ 02093BE4 010019e3
    ldrsh    r1, [r1, #0xb2]          @ 02093BE8 f21bd1e1
    add      r1, r1, #1               @ 02093BEC 011081e2
    and      r1, r1, #0xff            @ 02093BF0 ff1001e2
    str      r1, [sp, #0x10]          @ 02093BF4 10108de5
    str      r5, [sp, #0x14]          @ 02093BF8 14508de5
    ldr      r0, [r0, #0x1c]          @ 02093BFC 1c0090e5
    ldrh     r0, [r0, #0xcc]          @ 02093C00 bc0cd0e1
    add      r1, r0, #0x34            @ 02093C04 341080e2
    mov      r0, #0x38                @ 02093C08 3800a0e3
    mla      r0, sb, r0, r1           @ 02093C0C 991020e0
    str      r0, [sp, #0x1c]          @ 02093C10 1c008de5
    mov      r0, #0x1c                @ 02093C14 1c00a0e3
    strne    sl, [sp, #0x18]          @ 02093C18 18a08d15
    strh     r0, [sp, #0x20]          @ 02093C1C b002cde1
    ldr      r0, [r4, #4]             @ 02093C20 040094e5
    streq    r6, [sp, #0x18]          @ 02093C24 18608d05
    strh     fp, [sp, #0x22]          @ 02093C28 b2b2cde1
    strh     r6, [sp, #0x24]          @ 02093C2C b462cde1
    ldr      r2, [r0, #0x1c]          @ 02093C30 1c2090e5
    add      r1, sp, #0               @ 02093C34 00108de2
    ldrsh    r2, [r2, #0xbe]          @ 02093C38 fe2bd2e1
    add      r2, r2, #4               @ 02093C3C 042082e2
    add      r2, r2, sb, lsl #1       @ 02093C40 892082e0
    strh     r2, [sp, #0x26]          @ 02093C44 b622cde1
    strh     r7, [sp, #0x28]          @ 02093C48 b872cde1
    ldr      r0, [r0, #0x1c]          @ 02093C4C 1c0090e5
    add      r2, r0, #0xe0            @ 02093C50 e02080e2
    mov      r0, #0x50                @ 02093C54 5000a0e3
    mla      r0, sb, r0, r2           @ 02093C58 992020e0
    bl       thunk_02088E5C           @ 02093C5C 7ed4ffeb
    ldr      r0, [r4, #4]             @ 02093C60 040094e5
    ldr      r0, [r0, #0x1c]          @ 02093C64 1c0090e5
    add      r0, r0, sb, lsl #1       @ 02093C68 890080e0
    add      r0, r0, #0x700           @ 02093C6C 070c80e2
    strh     r6, [r0, #0x90]          @ 02093C70 b069c0e1
loc_02093C74:
    add      r0, sb, #1               @ 02093C74 010089e2
    lsl      r0, r0, #0x10            @ 02093C78 0008a0e1
    asr      sb, r0, #0x10            @ 02093C7C 4098a0e1
    cmp      sb, #6                   @ 02093C80 060059e3
    blt      sub_02093BBC             @ 02093C84 ccffffba
    add      sp, sp, #0x30            @ 02093C88 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02093C8C f88fbde8
loc_02093C90:
    ldrsh    r1, [r2, #0xce]          @ 02093C90 fe1cd2e1
    ldrsh    r0, [r2, #0xd0]          @ 02093C94 f00dd2e1
    mov      sl, #0                   @ 02093C98 00a0a0e3
    mvn      r5, #0                   @ 02093C9C 0050e0e3
    add      r0, r1, r0               @ 02093CA0 000081e0
    rsb      r0, r0, #0x1c            @ 02093CA4 1c0060e2
    lsl      r0, r0, #0x10            @ 02093CA8 0008a0e1
    asr      sb, r0, #0x10            @ 02093CAC 4098a0e1
    lsl      r8, sb, #1               @ 02093CB0 8980a0e1

@ ======================================================================
@ sub_02093CB4  [arm]  addr=0x02093CB4 size=0x100  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_02088E5C, sub_02093CB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093CB4:
    .arm
    ldr      r1, [r4, #4]             @ 02093CB4 041094e5
    ldr      r0, [r1, #0x1c]          @ 02093CB8 1c0091e5
    add      r0, r0, sl, lsl #1       @ 02093CBC 8a0080e0
    add      r0, r0, #0x700           @ 02093CC0 070c80e2
    ldrsh    r0, [r0, #0x90]          @ 02093CC4 f009d0e1
    cmp      r0, #0                   @ 02093CC8 000050e3
    bne      loc_02093D80             @ 02093CCC 2b00001a
    str      r7, [sp, #8]             @ 02093CD0 08708de5
    str      r5, [sp, #0xc]           @ 02093CD4 0c508de5
    ldr      r0, [r1, #0x1c]          @ 02093CD8 1c0091e5
    tst      sl, #1                   @ 02093CDC 01001ae3
    ldrsh    r0, [r0, #0xb2]          @ 02093CE0 f20bd0e1
    add      r1, sp, #0               @ 02093CE4 00108de2
    add      r0, r0, #1               @ 02093CE8 010080e2
    and      r0, r0, #0xff            @ 02093CEC ff0000e2
    str      r0, [sp, #0x10]          @ 02093CF0 10008de5
    mov      r0, #7                   @ 02093CF4 0700a0e3
    str      r0, [sp, #0x14]          @ 02093CF8 14008de5
    movne    r0, #3                   @ 02093CFC 0300a013
    strne    r0, [sp, #0x18]          @ 02093D00 18008d15
    ldr      r0, [r4, #4]             @ 02093D04 040094e5
    streq    r6, [sp, #0x18]          @ 02093D08 18608d05
    ldr      r2, [r0, #0x1c]          @ 02093D0C 1c2090e5
    ldrh     r2, [r2, #0xcc]          @ 02093D10 bc2cd2e1
    add      r2, r2, #0x34            @ 02093D14 342082e2
    mla      r2, sl, r8, r2           @ 02093D18 9a2822e0
    strh     sb, [sp, #0x20]          @ 02093D1C b092cde1
    strh     fp, [sp, #0x22]          @ 02093D20 b2b2cde1
    str      r2, [sp, #0x1c]          @ 02093D24 1c208de5
    ldr      r2, [r0, #0x1c]          @ 02093D28 1c2090e5
    ldrsh    r3, [r2, #0xce]          @ 02093D2C fe3cd2e1
    ldrsh    r2, [r2, #0xd0]          @ 02093D30 f02dd2e1
    add      r2, r3, r2               @ 02093D34 022083e0
    add      r2, r2, #1               @ 02093D38 012082e2
    strh     r2, [sp, #0x24]          @ 02093D3C b422cde1
    ldr      r2, [r0, #0x1c]          @ 02093D40 1c2090e5
    ldrsh    r2, [r2, #0xbe]          @ 02093D44 fe2bd2e1
    add      r2, r2, #4               @ 02093D48 042082e2
    add      r2, r2, sl, lsl #1       @ 02093D4C 8a2082e0
    strh     r2, [sp, #0x26]          @ 02093D50 b622cde1
    strh     r7, [sp, #0x28]          @ 02093D54 b872cde1
    ldr      r0, [r0, #0x1c]          @ 02093D58 1c0090e5
    add      r2, r0, #0xe0            @ 02093D5C e02080e2
    mov      r0, #0x50                @ 02093D60 5000a0e3
    mla      r0, sl, r0, r2           @ 02093D64 9a2020e0
    bl       thunk_02088E5C           @ 02093D68 3bd4ffeb
    ldr      r0, [r4, #4]             @ 02093D6C 040094e5
    ldr      r0, [r0, #0x1c]          @ 02093D70 1c0090e5
    add      r0, r0, sl, lsl #1       @ 02093D74 8a0080e0
    add      r0, r0, #0x700           @ 02093D78 070c80e2
    strh     r6, [r0, #0x90]          @ 02093D7C b069c0e1
loc_02093D80:
    add      r0, sl, #1               @ 02093D80 01008ae2
    lsl      r0, r0, #0x10            @ 02093D84 0008a0e1
    asr      sl, r0, #0x10            @ 02093D88 40a8a0e1
    cmp      sl, #6                   @ 02093D8C 06005ae3
    blt      sub_02093CB4             @ 02093D90 c7ffffba
    mov      r0, #0xc                 @ 02093D94 0c00a0e3
    mul      r8, sb, r0               @ 02093D98 990008e0
    ldr      r4, [pc, #0x214]         @ 02093D9C 14429fe5
    mov      r5, #1                   @ 02093DA0 0150a0e3
    mov      sl, #0                   @ 02093DA4 00a0a0e3
    mov      r7, #3                   @ 02093DA8 0370a0e3
    mvn      r6, #0                   @ 02093DAC 0060e0e3
    mov      fp, #4                   @ 02093DB0 04b0a0e3

@ ======================================================================
@ sub_02093DB4  [arm]  addr=0x02093DB4 size=0xF8  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_02088E5C, sub_02093DB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093DB4:
    .arm
    ldr      r1, [r4, #4]             @ 02093DB4 041094e5
    ldr      r0, [r1, #0x1c]          @ 02093DB8 1c0091e5
    add      r0, r0, sl, lsl #1       @ 02093DBC 8a0080e0
    add      r0, r0, #0x700           @ 02093DC0 070c80e2
    ldrsh    r0, [r0, #0x9c]          @ 02093DC4 fc09d0e1
    cmp      r0, #0                   @ 02093DC8 000050e3
    bne      loc_02093E84             @ 02093DCC 2c00001a
    str      r7, [sp, #8]             @ 02093DD0 08708de5
    str      r6, [sp, #0xc]           @ 02093DD4 0c608de5
    ldr      r0, [r1, #0x1c]          @ 02093DD8 1c0091e5
    tst      sl, #1                   @ 02093DDC 01001ae3
    ldrsh    r0, [r0, #0xb2]          @ 02093DE0 f20bd0e1
    add      r2, sl, #6               @ 02093DE4 06208ae2
    add      r1, sp, #0               @ 02093DE8 00108de2
    add      r0, r0, #2               @ 02093DEC 020080e2
    and      r0, r0, #0xff            @ 02093DF0 ff0000e2
    strne    r7, [sp, #0x18]          @ 02093DF4 18708d15
    str      r0, [sp, #0x10]          @ 02093DF8 10008de5
    str      fp, [sp, #0x14]          @ 02093DFC 14b08de5
    streq    r5, [sp, #0x18]          @ 02093E00 18508d05
    ldr      r3, [r4, #4]             @ 02093E04 043094e5
    ldr      ip, [r3, #0x1c]          @ 02093E08 1cc093e5
    ldrh     r0, [ip, #0xcc]          @ 02093E0C bc0cdce1
    ldrsh    ip, [ip, #0xce]          @ 02093E10 feccdce1
    add      r0, r0, #0x34            @ 02093E14 340080e2
    add      r0, r0, r8               @ 02093E18 080080e0
    lsl      ip, ip, #1               @ 02093E1C 8cc0a0e1
    mla      r0, sl, ip, r0           @ 02093E20 9a0c20e0
    str      r0, [sp, #0x1c]          @ 02093E24 1c008de5
    ldr      r0, [r3, #0x1c]          @ 02093E28 1c0093e5
    ldrsh    r0, [r0, #0xce]          @ 02093E2C fe0cd0e1
    strh     r0, [sp, #0x20]          @ 02093E30 b002cde1
    mov      r0, #2                   @ 02093E34 0200a0e3
    strh     r5, [sp, #0x24]          @ 02093E38 b452cde1
    strh     r0, [sp, #0x22]          @ 02093E3C b202cde1
    ldr      r0, [r3, #0x1c]          @ 02093E40 1c0093e5
    ldrsh    r0, [r0, #0xbe]          @ 02093E44 fe0bd0e1
    add      r0, r0, #4               @ 02093E48 040080e2
    add      r0, r0, sl, lsl #1       @ 02093E4C 8a0080e0
    strh     r0, [sp, #0x26]          @ 02093E50 b602cde1
    mov      r0, #0                   @ 02093E54 0000a0e3
    strh     r0, [sp, #0x28]          @ 02093E58 b802cde1
    ldr      r0, [r3, #0x1c]          @ 02093E5C 1c0093e5
    add      r3, r0, #0xe0            @ 02093E60 e03080e2
    mov      r0, #0x50                @ 02093E64 5000a0e3
    mla      r0, r2, r0, r3           @ 02093E68 923020e0
    bl       thunk_02088E5C           @ 02093E6C fad3ffeb
    ldr      r0, [r4, #4]             @ 02093E70 040094e5
    ldr      r0, [r0, #0x1c]          @ 02093E74 1c0090e5
    add      r0, r0, sl, lsl #1       @ 02093E78 8a0080e0
    add      r0, r0, #0x700           @ 02093E7C 070c80e2
    strh     r5, [r0, #0x9c]          @ 02093E80 bc59c0e1
loc_02093E84:
    add      r0, sl, #1               @ 02093E84 01008ae2
    lsl      r0, r0, #0x10            @ 02093E88 0008a0e1
    asr      sl, r0, #0x10            @ 02093E8C 40a8a0e1
    cmp      sl, #6                   @ 02093E90 06005ae3
    blt      sub_02093DB4             @ 02093E94 c6ffffba
    ldr      r8, [pc, #0x118]         @ 02093E98 18819fe5
    mov      r6, #1                   @ 02093E9C 0160a0e3
    mov      r7, #0                   @ 02093EA0 0070a0e3
    mvn      r5, #0                   @ 02093EA4 0050e0e3
    mov      r4, #4                   @ 02093EA8 0440a0e3

@ ======================================================================
@ sub_02093EAC  [arm]  addr=0x02093EAC size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02093EAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093EAC:
    .arm
    ldr      r1, [r8, #4]             @ 02093EAC 041098e5
    ldr      r0, [r1, #0x1c]          @ 02093EB0 1c0091e5
    add      r0, r0, r7, lsl #1       @ 02093EB4 870080e0
    add      r0, r0, #0x700           @ 02093EB8 070c80e2
    ldrsh    r0, [r0, #0xa8]          @ 02093EBC f80ad0e1
    cmp      r0, #0                   @ 02093EC0 000050e3
    bne      loc_02093F9C             @ 02093EC4 3400001a
    str      r6, [sp, #8]             @ 02093EC8 08608de5
    str      r5, [sp, #0xc]           @ 02093ECC 0c508de5
    ldr      r0, [r1, #0x1c]          @ 02093ED0 1c0091e5
    tst      r7, #1                   @ 02093ED4 010017e3
    ldrsh    r0, [r0, #0xb2]          @ 02093ED8 f20bd0e1
    add      r2, r7, #0xc             @ 02093EDC 0c2087e2
    add      r1, sp, #0               @ 02093EE0 00108de2
    add      r0, r0, #2               @ 02093EE4 020080e2
    and      r0, r0, #0xff            @ 02093EE8 ff0000e2
    str      r0, [sp, #0x10]          @ 02093EEC 10008de5
    movne    r0, #3                   @ 02093EF0 0300a013
    strne    r0, [sp, #0x18]          @ 02093EF4 18008d15
    str      r4, [sp, #0x14]          @ 02093EF8 14408de5
    streq    r6, [sp, #0x18]          @ 02093EFC 18608d05
    .thumb
loc_02093F00:
    movs     r4, r0                   @ 02093F00 0400
    b        loc_02093A36             @ 02093F02 98e5
    .word    0xE590A01C          @ 02093F04
    .word    0xE1DA3CFE          @ 02093F08
    .word    0xE1DABCBC          @ 02093F0C
    .word    0xE1DAADF0          @ 02093F10
    .word    0xE089C003          @ 02093F14
    .word    0xE3A0300C          @ 02093F18
    .word    0xE003039C          @ 02093F1C
    .word    0xE2833034          @ 02093F20
    .word    0xE083B00B          @ 02093F24
    .word    0xE1A0308A          @ 02093F28
    .word    0xE023B397          @ 02093F2C
    .word    0xE58D301C          @ 02093F30
    .word    0xE590301C          @ 02093F34
loc_02093F38:
    subs     r5, #0xf0                @ 02093F38 f03d
    b        loc_020942E4             @ 02093F3A d3e1
    .word    0xE1CD32B0          @ 02093F3C
    .word    0xE3A03002          @ 02093F40
    .word    0xE1CD32B2          @ 02093F44
    .word    0xE590301C          @ 02093F48
    .word    0xE1D33CFE          @ 02093F4C
    .word    0xE2833001          @ 02093F50
    .word    0xE1CD32B4          @ 02093F54
    .word    0xE590301C          @ 02093F58
    .word    0xE1D33BFE          @ 02093F5C
    .word    0xE2833004          @ 02093F60
    .word    0xE0833087          @ 02093F64
    .word    0xE1CD32B6          @ 02093F68
    .word    0xE3A03000          @ 02093F6C
    .word    0xE1CD32B8          @ 02093F70
    .word    0xE590001C          @ 02093F74
    .word    0xE28030E0          @ 02093F78
    .word    0xE3A00050          @ 02093F7C
    .word    0xE0203092          @ 02093F80
    .word    0xEBFFD3B4          @ 02093F84
    .word    0xE5980004          @ 02093F88
    .word    0xE590001C          @ 02093F8C
    .word    0xE0800087          @ 02093F90
    .word    0xE2800C07          @ 02093F94
    .word    0xE1C06AB8          @ 02093F98
    .arm
loc_02093F9C:
    add      r0, r7, #1               @ 02093F9C 010087e2
    lsl      r0, r0, #0x10            @ 02093FA0 0008a0e1
    asr      r7, r0, #0x10            @ 02093FA4 4078a0e1
    cmp      r7, #6                   @ 02093FA8 060057e3
    blt      sub_02093EAC             @ 02093FAC beffffba
    add      sp, sp, #0x30            @ 02093FB0 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02093FB4 f88fbde8
    .word    0x0223275C          @ 02093FB8

@ ======================================================================
@ sub_02093FBC  [arm]  addr=0x02093FBC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093FBC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02093FBC f0412de9
    mov      r5, #0                   @ 02093FC0 0050a0e3
    ldr      r8, [pc, #0xac]          @ 02093FC4 ac809fe5
    mov      r4, r5                   @ 02093FC8 0540a0e1
    mov      r7, #0x50                @ 02093FCC 5070a0e3

@ ======================================================================
@ sub_02093FD0  [arm]  addr=0x02093FD0 size=0xAC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020892D0, sub_02089218, sub_02093FD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02093FD0:
    .arm
    ldr      r0, [r8, #4]             @ 02093FD0 040098e5
    ldr      r0, [r0, #0x1c]          @ 02093FD4 1c0090e5
    add      r0, r0, r5, lsl #1       @ 02093FD8 850080e0
    add      r0, r0, #0x700           @ 02093FDC 070c80e2
    ldrsh    r1, [r0, #0x90]          @ 02093FE0 f019d0e1
    cmp      r1, #0                   @ 02093FE4 000051e3
    beq      loc_0209401C             @ 02093FE8 0b00000a
    strh     r4, [r0, #0x90]          @ 02093FEC b049c0e1
    ldr      r0, [r8, #4]             @ 02093FF0 040098e5
    mul      r6, r5, r7               @ 02093FF4 950706e0
    ldr      r0, [r0, #0x1c]          @ 02093FF8 1c0090e5
    add      r0, r0, #0xe0            @ 02093FFC e00080e2
    add      r0, r0, r6               @ 02094000 060080e0
    bl       sub_020892D0             @ 02094004 b1d4ffeb
    ldr      r0, [r8, #4]             @ 02094008 040098e5
    ldr      r0, [r0, #0x1c]          @ 0209400C 1c0090e5
    add      r0, r0, #0xe0            @ 02094010 e00080e2
    add      r0, r0, r6               @ 02094014 060080e0
    bl       sub_02089218             @ 02094018 7ed4ffeb
loc_0209401C:
    add      r0, r5, #1               @ 0209401C 010085e2
    lsl      r0, r0, #0x10            @ 02094020 0008a0e1
    asr      r5, r0, #0x10            @ 02094024 4058a0e1
    cmp      r5, #0x12                @ 02094028 120055e3
    blt      sub_02093FD0             @ 0209402C e7ffffba
    ldr      r4, [pc, #0x40]          @ 02094030 40409fe5
    .thumb
loc_02094034:
    movs     r4, r0                   @ 02094034 0400
    b        loc_02093B62             @ 02094036 94e5
    .word    0xE590001C          @ 02094038
    .word    0xE2800C07          @ 0209403C
    .word    0xE1D01BF4          @ 02094040
    .word    0xE3510000          @ 02094044
    .word    0x08BD81F0          @ 02094048
    .word    0xE3A01000          @ 0209404C
    .word    0xE1C01BB4          @ 02094050
    .word    0xE5940004          @ 02094054
    .word    0xE590001C          @ 02094058
    .word    0xE2800D1A          @ 0209405C
    .word    0xEBFFD49A          @ 02094060
    .word    0xE5940004          @ 02094064
    .word    0xE590001C          @ 02094068
    .word    0xE2800D1A          @ 0209406C
    .word    0xEBFFD468          @ 02094070
    .word    0xE8BD81F0          @ 02094074
    .word    0x0223275C          @ 02094078

@ ======================================================================
@ sub_0209407C  [arm]  addr=0x0209407C size=0x1EC  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_020CA784, mi_cpu_fill8, resource_ref_acquire
@   - Called from 1 known site(s)
@ ======================================================================
sub_0209407C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0209407C f8402de9
    ldr      r0, [pc, #0x1d8]         @ 02094080 d8019fe5
    mov      r1, #0x7d0               @ 02094084 7d1ea0e3
    ldr      r0, [r0]                 @ 02094088 000090e5
    mov      r2, #4                   @ 0209408C 0420a0e3
    bl       heap_alloc               @ 02094090 8d51feeb
    movs     r7, r0                   @ 02094094 0070b0e1
    beq      loc_020940A0             @ 02094098 0000000a
    bl       alloc_count_inc          @ 0209409C 1d98ffeb
loc_020940A0:
    ldr      r4, [pc, #0x1bc]         @ 020940A0 bc419fe5
    mov      r5, #0                   @ 020940A4 0050a0e3
    ldr      r0, [r4, #4]             @ 020940A8 040094e5
    sub      r6, r5, #3               @ 020940AC 036045e2
    str      r7, [r0, #0x1c]          @ 020940B0 1c7080e5
    ldr      r0, [r4, #4]             @ 020940B4 040094e5
    sub      r2, r5, #1               @ 020940B8 012045e2
    ldr      r1, [r0, #0x1c]          @ 020940BC 1c1090e5
    mov      r0, r5                   @ 020940C0 0500a0e1
    strh     r5, [r1, #0xc0]          @ 020940C4 b05cc1e1
    ldr      r3, [r4, #4]             @ 020940C8 043094e5
    mov      r1, #0x25                @ 020940CC 2510a0e3
    ldr      r3, [r3, #0x1c]          @ 020940D0 1c3093e5
    strh     r5, [r3, #0xc2]          @ 020940D4 b25cc3e1
    ldr      r3, [r4, #4]             @ 020940D8 043094e5
    ldr      r3, [r3, #0x1c]          @ 020940DC 1c3093e5
    add      r3, r3, #0x700           @ 020940E0 073c83e2
    strh     r5, [r3, #0xb6]          @ 020940E4 b65bc3e1
    ldr      r3, [r4, #4]             @ 020940E8 043094e5
    ldr      r3, [r3, #0x1c]          @ 020940EC 1c3093e5
    add      r3, r3, #0x700           @ 020940F0 073c83e2
    strh     r5, [r3, #0xba]          @ 020940F4 ba5bc3e1
    ldr      r3, [r4, #4]             @ 020940F8 043094e5
    ldr      r3, [r3, #0x1c]          @ 020940FC 1c3093e5
    add      r3, r3, #0x700           @ 02094100 073c83e2
    strh     r5, [r3, #0xbc]          @ 02094104 bc5bc3e1
    ldr      r3, [r4, #4]             @ 02094108 043094e5
    ldr      r3, [r3, #0x1c]          @ 0209410C 1c3093e5
    add      r3, r3, #0x700           @ 02094110 073c83e2
    strh     r6, [r3, #0xb8]          @ 02094114 b86bc3e1
    ldr      r3, [r4, #4]             @ 02094118 043094e5
    ldr      r3, [r3, #0x1c]          @ 0209411C 1c3093e5
    add      r3, r3, #0x700           @ 02094120 073c83e2
    strh     r5, [r3, #0xbe]          @ 02094124 be5bc3e1
    ldr      r3, [r4, #4]             @ 02094128 043094e5
    ldr      r3, [r3, #0x1c]          @ 0209412C 1c3093e5
    add      r3, r3, #0x700           @ 02094130 073c83e2
    strh     r5, [r3, #0xc2]          @ 02094134 b25cc3e1
    ldr      r3, [r4, #4]             @ 02094138 043094e5
    ldr      r3, [r3, #0x1c]          @ 0209413C 1c3093e5
    add      r3, r3, #0x700           @ 02094140 073c83e2
    strh     r5, [r3, #0xc4]          @ 02094144 b45cc3e1
    ldr      r3, [r4, #4]             @ 02094148 043094e5
    ldr      r3, [r3, #0x1c]          @ 0209414C 1c3093e5
    add      r3, r3, #0x700           @ 02094150 073c83e2
    strh     r2, [r3, #0xca]          @ 02094154 ba2cc3e1
    ldr      r3, [r4, #4]             @ 02094158 043094e5
    ldr      r3, [r3, #0x1c]          @ 0209415C 1c3093e5
    add      r3, r3, #0x700           @ 02094160 073c83e2
    strh     r2, [r3, #0xcc]          @ 02094164 bc2cc3e1
    ldr      r2, [r4, #4]             @ 02094168 042094e5
    ldr      r2, [r2, #0x1c]          @ 0209416C 1c2092e5
    bl       sub_020CA784             @ 02094170 83d900eb
    ldr      r0, [r4, #4]             @ 02094174 040094e5
    mov      r1, r5                   @ 02094178 0510a0e1
    ldr      r0, [r0, #0x1c]          @ 0209417C 1c0090e5
    mov      r2, #0xc0                @ 02094180 c020a0e3
    add      r0, r0, #0x6d0           @ 02094184 6d0e80e2
    bl       mi_cpu_fill8             @ 02094188 7ecffdeb
    mov      r0, r5                   @ 0209418C 0500a0e1
    bl       resource_ref_acquire     @ 02094190 e5d2ffeb
    mov      r0, #3                   @ 02094194 0300a0e3
    bl       resource_ref_acquire     @ 02094198 e3d2ffeb
    mov      r6, #1                   @ 0209419C 0160a0e3
    mov      r0, r6                   @ 020941A0 0600a0e1
    bl       resource_ref_acquire     @ 020941A4 e0d2ffeb
    strh     r6, [r4]                 @ 020941A8 b060c4e1
    .thumb
loc_020941AC:
    movs     r5, r0                   @ 020941AC 0500
    b        loc_020944F2             @ 020941AE a0e1
    .word    0xE5942004          @ 020941B0
    .word    0xE2851001          @ 020941B4
    .word    0xE592301C          @ 020941B8
    .word    0xE1A02801          @ 020941BC
    .word    0xE0831085          @ 020941C0
    .word    0xE2811C07          @ 020941C4
    .word    0xE1A05842          @ 020941C8
    .word    0xE1C109B0          @ 020941CC
    .word    0xE3550012          @ 020941D0
    .word    0xBAFFFFF5          @ 020941D4
    .word    0xE59F2084          @ 020941D8
    .word    0xE3E04000          @ 020941DC
    .word    0xE5923004          @ 020941E0
    .word    0xE2801001          @ 020941E4
    .word    0xE593301C          @ 020941E8
    .word    0xE1A01801          @ 020941EC
    .word    0xE0833280          @ 020941F0
    .word    0xE5C346EC          @ 020941F4
    .word    0xE5923004          @ 020941F8
    .word    0xE593301C          @ 020941FC
    .word    0xE0833280          @ 02094200
    .word    0xE5C346ED          @ 02094204
    .word    0xE5923004          @ 02094208
    .word    0xE593301C          @ 0209420C
    .word    0xE0833280          @ 02094210
    .word    0xE1A00841          @ 02094214
    .word    0xE5C346EE          @ 02094218
    .word    0xE3500006          @ 0209421C
    .word    0xBAFFFFEE          @ 02094220
    .word    0xE59F1038          @ 02094224
    .word    0xE3A02000          @ 02094228
    .word    0xE5910004          @ 0209422C
    .word    0xE590001C          @ 02094230
    .word    0xE2800C07          @ 02094234
    .word    0xE1C02BB4          @ 02094238
    .word    0xE5910004          @ 0209423C
    .word    0xE590001C          @ 02094240
    .word    0xE2800C07          @ 02094244
    .word    0xE1C02CB6          @ 02094248
    .word    0xE5910004          @ 0209424C
    .word    0xE590001C          @ 02094250
    .word    0xE2800C07          @ 02094254
    .word    0xE1C02CBE          @ 02094258
    .word    0xE8BD80F8          @ 0209425C
    .word    0x02173614          @ 02094260
    .word    0x0223275C          @ 02094264

@ ======================================================================
@ sub_02094268  [arm]  addr=0x02094268 size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888, gfx_draw_clipped
@   - Called from 0 known site(s)
@ ======================================================================
sub_02094268:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02094268 f0402de9
    sub      sp, sp, #0xc             @ 0209426C 0cd04de2
    ldr      r5, [pc, #0x128]         @ 02094270 28519fe5
    ldrsh    r0, [r5]                 @ 02094274 f000d5e1
    cmp      r0, #0                   @ 02094278 000050e3
    addeq    sp, sp, #0xc             @ 0209427C 0cd08d02
    popeq    {r4, r5, r6, r7, pc}     @ 02094280 f080bd08
    ldr      r0, [r5, #4]             @ 02094284 040095e5
    mov      r4, #0                   @ 02094288 0040a0e3
    ldr      r2, [r0, #0x1c]          @ 0209428C 1c2090e5
    mov      r0, r4                   @ 02094290 0400a0e1
    mov      r1, #0x25                @ 02094294 2510a0e3
    bl       sub_020CA888             @ 02094298 7ad900eb
    ldr      r0, [r5, #4]             @ 0209429C 040095e5
    mov      r7, #0x20                @ 020942A0 2070a0e3
    ldr      r1, [r0, #0x1c]          @ 020942A4 1c1090e5
    mov      r6, #0x15                @ 020942A8 1560a0e3
    str      r7, [sp]                 @ 020942AC 00708de5
    str      r6, [sp, #4]             @ 020942B0 04608de5
    str      r4, [sp, #8]             @ 020942B4 08408de5
    ldrsh    r3, [r1, #0xbe]          @ 020942B8 fe3bd1e1
    ldr      r0, [r1, #0xa8]          @ 020942BC a80091e5
    ldr      r1, [r1, #0xac]          @ 020942C0 ac1091e5
    mov      r2, r4                   @ 020942C4 0420a0e1
    bl       gfx_draw_clipped         @ 020942C8 89a4ffeb
    ldr      r0, [r5, #4]             @ 020942CC 040095e5
    mov      r2, r7                   @ 020942D0 0720a0e1
    ldr      r1, [r0, #0x1c]          @ 020942D4 1c1090e5
    str      r7, [sp]                 @ 020942D8 00708de5
    str      r6, [sp, #4]             @ 020942DC 04608de5
    str      r4, [sp, #8]             @ 020942E0 08408de5
    .thumb
loc_020942E4:
    subs     r3, #0xfe                @ 020942E4 fe3b
    b        loc_0209468C             @ 020942E6 d1e1
    .word    0xE59100A8          @ 020942E8
    .word    0xE59110AC          @ 020942EC
    .word    0xEBFFA47F          @ 020942F0
    .word    0xE5950004          @ 020942F4
    .word    0xE1A02004          @ 020942F8
    .word    0xE590101C          @ 020942FC
    .word    0xE1A03004          @ 02094300
    .word    0xE59100A8          @ 02094304
    .word    0xE59110AC          @ 02094308
    .word    0xEBFFAE0F          @ 0209430C
    .word    0xE5950004          @ 02094310
    .word    0xE590001C          @ 02094314
    .word    0xE59000A0          @ 02094318
    .word    0xE3500000          @ 0209431C
    .word    0x0A000000          @ 02094320
    .word    0xE12FFF30          @ 02094324
    .word    0xEBFFFF23          @ 02094328
    .word    0xE3A00001          @ 0209432C
    .word    0xEBFFD29B          @ 02094330
    .word    0xE3A00003          @ 02094334
    .word    0xEBFFD299          @ 02094338
    .word    0xE3A00000          @ 0209433C
    .word    0xEBFFD297          @ 02094340
    .word    0xE59F0054          @ 02094344
    .word    0xE5900004          @ 02094348
    .word    0xE590001C          @ 0209434C
    .word    0xE1D00BB0          @ 02094350
    .word    0xE3500000          @ 02094354
    .word    0x1A000000          @ 02094358
    .word    0xEBFFBDFC          @ 0209435C
    .word    0xE59F0038          @ 02094360
    .word    0xE5900004          @ 02094364
    .word    0xE590401C          @ 02094368
    .word    0xE3540000          @ 0209436C
    .word    0x0A000000          @ 02094370
    .word    0xEBFF976D          @ 02094374
    .word    0xE59F0024          @ 02094378
    .word    0xE1A01004          @ 0209437C
    .word    0xE5900000          @ 02094380
    .word    0xEBFE50DC          @ 02094384
    .word    0xE59F0010          @ 02094388
    .word    0xE3A01000          @ 0209438C
    .word    0xE5801004          @ 02094390
    .word    0xE1C010B0          @ 02094394
    .word    0xE28DD00C          @ 02094398
    .word    0xE8BD80F0          @ 0209439C
    .word    0x0223275C          @ 020943A0
    .word    0x02173614          @ 020943A4

@ ======================================================================
@ sub_020943A8  [arm]  addr=0x020943A8 size=0xA40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02088128, sub_02087A48, sub_020881FC, sub_020CA7AC, sub_020CA7D4, sub_020CA964
@   - Called from 2 known site(s)
@ ======================================================================
sub_020943A8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020943A8 f04f2de9
    sub      sp, sp, #0x54            @ 020943AC 54d04de2
    ldr      r6, [pc, #0xa2c]         @ 020943B0 2c6a9fe5
    mov      sl, r0                   @ 020943B4 00a0a0e1
    ldr      r1, [r6, #4]             @ 020943B8 041096e5
    mov      r7, #0                   @ 020943BC 0070a0e3
    ldr      r0, [r1, #0x1c]          @ 020943C0 1c0091e5
    mov      r5, #0x11                @ 020943C4 1150a0e3
    ldrsh    r0, [r0, #0xba]          @ 020943C8 fa0bd0e1
    mov      r4, #0x67                @ 020943CC 6740a0e3
    str      r0, [sp, #0xc]           @ 020943D0 0c008de5
    cmp      r0, #6                   @ 020943D4 060050e3
    movgt    r0, #6                   @ 020943D8 0600a0c3
    strgt    r0, [sp, #0xc]           @ 020943DC 0c008dc5
    mov      r0, #0x20                @ 020943E0 2000a0e3
    strh     r0, [sp, #0x2c]          @ 020943E4 bc02cde1
    strh     r7, [sp, #0x28]          @ 020943E8 b872cde1
    strh     r7, [sp, #0x2a]          @ 020943EC ba72cde1
    strh     r5, [sp, #0x2e]          @ 020943F0 be52cde1
    strh     r7, [sp, #0x24]          @ 020943F4 b472cde1
    ldr      r1, [r1, #0x1c]          @ 020943F8 1c1091e5
    mov      r0, r4                   @ 020943FC 0400a0e1
    ldrsh    r1, [r1, #0xbe]          @ 02094400 fe1bd1e1
    strh     r1, [sp, #0x26]          @ 02094404 b612cde1
    bl       thunk_02088128           @ 02094408 46cfffeb
    ldr      r0, [r6, #4]             @ 0209440C 040096e5
    add      r1, sp, #0x28            @ 02094410 28108de2
    ldr      r8, [r0, #0x1c]          @ 02094414 1c8090e5
    add      r0, sp, #0x24            @ 02094418 24008de2
    ldrsh    r3, [r8, #0xb2]          @ 0209441C f23bd8e1
    mov      r2, r4                   @ 02094420 0420a0e1
    and      r3, r3, #0xff            @ 02094424 ff3003e2
    str      r3, [sp]                 @ 02094428 00308de5
    str      r1, [sp, #4]             @ 0209442C 04108de5
    str      r0, [sp, #8]             @ 02094430 08008de5
    ldrh     r3, [r8, #0xcc]          @ 02094434 bc3cd8e1
    ldr      r0, [r8, #0xa8]          @ 02094438 a80098e5
    ldr      r1, [r8, #0xac]          @ 0209443C ac1098e5
    bl       sub_02087A48             @ 02094440 80cdffeb
    ldr      r0, [r6, #4]             @ 02094444 040096e5
    ldr      r1, [r0, #0x1c]          @ 02094448 1c1090e5
    ldr      r1, [r1, #0xc8]          @ 0209444C c81091e5
    tst      r1, #0x2000              @ 02094450 020a11e3
    beq      loc_020944F0             @ 02094454 2500000a
    mov      r3, #7                   @ 02094458 0730a0e3
    mov      r2, #4                   @ 0209445C 0420a0e3
    mov      r1, #0xb                 @ 02094460 0b10a0e3
    strh     r7, [sp, #0x28]          @ 02094464 b872cde1
    strh     r5, [sp, #0x2a]          @ 02094468 ba52cde1
    strh     r3, [sp, #0x2c]          @ 0209446C bc32cde1
    strh     r2, [sp, #0x2e]          @ 02094470 be22cde1
    strh     r1, [sp, #0x24]          @ 02094474 b412cde1
    ldr      r1, [r0, #0x1c]          @ 02094478 1c1090e5
    ldrsh    r1, [r1, #0xbe]          @ 0209447C fe1bd1e1
    add      r1, r1, #0x11            @ 02094480 111081e2
    strh     r1, [sp, #0x26]          @ 02094484 b612cde1
    ldr      r1, [r0, #0x1c]          @ 02094488 1c1090e5
    ldr      r1, [r1, #0xc8]          @ 0209448C c81091e5
    tst      r1, #0x20000             @ 02094490 020811e3
    beq      loc_020944BC             @ 02094494 0800000a
    mov      r1, #0x12                @ 02094498 1210a0e3
    strh     r1, [sp, #0x2a]          @ 0209449C ba12cde1
    ldr      r1, [r0, #0x1c]          @ 020944A0 1c1090e5
    ldr      r1, [r1, #0xc8]          @ 020944A4 c81091e5
    tst      r1, #0x40000             @ 020944A8 010711e3
    movne    r1, #0x16                @ 020944AC 1610a013
    strhne   r1, [sp, #0x2a]          @ 020944B0 ba12cd11
    mov      r1, #3                   @ 020944B4 0310a0e3
    strh     r1, [sp, #0x2e]          @ 020944B8 be12cde1
loc_020944BC:
    ldr      r4, [r0, #0x1c]          @ 020944BC 1c4090e5
    add      r1, sp, #0x28            @ 020944C0 28108de2
    ldrsh    r3, [r4, #0xb2]          @ 020944C4 f23bd4e1
    add      r0, sp, #0x24            @ 020944C8 24008de2
    mov      r2, #0x67                @ 020944CC 6720a0e3
    and      r3, r3, #0xff            @ 020944D0 ff3003e2
    str      r3, [sp]                 @ 020944D4 00308de5
    str      r1, [sp, #4]             @ 020944D8 04108de5
    str      r0, [sp, #8]             @ 020944DC 08008de5
    ldrh     r3, [r4, #0xcc]          @ 020944E0 bc3cd4e1
    ldr      r0, [r4, #0xa8]          @ 020944E4 a80094e5
    ldr      r1, [r4, #0xac]          @ 020944E8 ac1094e5
    bl       sub_02087A48             @ 020944EC 55cdffeb
loc_020944F0:
    ldr      sb, [pc, #0x8ec]         @ 020944F0 ec989fe5
    add      r6, sp, #0x30            @ 020944F4 30608de2
    ldr      r0, [sb, #4]             @ 020944F8 040099e5
    ldr      r1, [r0, #0x1c]          @ 020944FC 1c1090e5
    ldr      r1, [r1, #0xc8]          @ 02094500 c81091e5
    tst      r1, #0x4000              @ 02094504 010911e3
    beq      loc_020945AC             @ 02094508 2700000a
    mov      r5, #8                   @ 0209450C 0850a0e3
    mov      r4, #0x11                @ 02094510 1140a0e3
    mov      r3, #9                   @ 02094514 0930a0e3
    mov      r2, #4                   @ 02094518 0420a0e3
    mov      r1, #0xb                 @ 0209451C 0b10a0e3
    strh     r5, [sp, #0x28]          @ 02094520 b852cde1
    strh     r4, [sp, #0x2a]          @ 02094524 ba42cde1
    strh     r3, [sp, #0x2c]          @ 02094528 bc32cde1
    strh     r2, [sp, #0x2e]          @ 0209452C be22cde1
    strh     r1, [sp, #0x24]          @ 02094530 b412cde1
    ldr      r1, [r0, #0x1c]          @ 02094534 1c1090e5
    ldrsh    r1, [r1, #0xbe]          @ 02094538 fe1bd1e1
    add      r1, r1, #0x11            @ 0209453C 111081e2
    strh     r1, [sp, #0x26]          @ 02094540 b612cde1
    ldr      r1, [r0, #0x1c]          @ 02094544 1c1090e5
    ldr      r1, [r1, #0xc8]          @ 02094548 c81091e5
    tst      r1, #0x20000             @ 0209454C 020811e3
    beq      loc_02094578             @ 02094550 0800000a
    mov      r1, #0x12                @ 02094554 1210a0e3
    strh     r1, [sp, #0x2a]          @ 02094558 ba12cde1
    ldr      r1, [r0, #0x1c]          @ 0209455C 1c1090e5
    ldr      r1, [r1, #0xc8]          @ 02094560 c81091e5
    tst      r1, #0x40000             @ 02094564 010711e3
    movne    r1, #0x16                @ 02094568 1610a013
    strhne   r1, [sp, #0x2a]          @ 0209456C ba12cd11
    mov      r1, #3                   @ 02094570 0310a0e3
    strh     r1, [sp, #0x2e]          @ 02094574 be12cde1
loc_02094578:
    ldr      r4, [r0, #0x1c]          @ 02094578 1c4090e5
    add      r1, sp, #0x28            @ 0209457C 28108de2
    ldrsh    r3, [r4, #0xb2]          @ 02094580 f23bd4e1
    add      r0, sp, #0x24            @ 02094584 24008de2
    mov      r2, #0x67                @ 02094588 6720a0e3
    and      r3, r3, #0xff            @ 0209458C ff3003e2
    str      r3, [sp]                 @ 02094590 00308de5
    str      r1, [sp, #4]             @ 02094594 04108de5
    str      r0, [sp, #8]             @ 02094598 08008de5
    ldrh     r3, [r4, #0xcc]          @ 0209459C bc3cd4e1
    ldr      r0, [r4, #0xa8]          @ 020945A0 a80094e5
    ldr      r1, [r4, #0xac]          @ 020945A4 ac1094e5
    bl       sub_02087A48             @ 020945A8 26cdffeb
loc_020945AC:
    mov      r0, #0x67                @ 020945AC 6700a0e3
    bl       sub_020881FC             @ 020945B0 11cfffeb
    ldr      r1, [sb, #4]             @ 020945B4 041099e5
    mov      r8, #0                   @ 020945B8 0080a0e3
    ldr      r0, [r1, #0x1c]          @ 020945BC 1c0091e5
    mov      r3, r7                   @ 020945C0 0730a0e1
    ldr      r0, [r0, #0xa8]          @ 020945C4 a80090e5
    cmp      r0, #1                   @ 020945C8 010050e3
    mov      r0, #0x61                @ 020945CC 6100a0e3
    str      r0, [sp, #0x30]          @ 020945D0 30008de5
    ldr      r2, [r1, #0x1c]          @ 020945D4 1c2091e5
    mov      r0, #0xe9                @ 020945D8 e900a0e3
    str      r0, [sp]                 @ 020945DC 00008de5
    ldrsh    r0, [r2, #0xbe]          @ 020945E0 fe0bd2e1
    moveq    r8, #1                   @ 020945E4 0180a003
    lsl      r0, r0, #3               @ 020945E8 8001a0e1
    str      r0, [sp, #4]             @ 020945EC 04008de5
    ldrsh    r1, [r2, #0xb6]          @ 020945F0 f61bd2e1
    ldrsh    r2, [r2, #0xb8]          @ 020945F4 f82bd2e1
    mov      r0, r6                   @ 020945F8 0600a0e1
    and      r1, r1, #0xff            @ 020945FC ff1001e2
    and      r2, r2, #0xff            @ 02094600 ff2002e2
    bl       sub_020CA7AC             @ 02094604 68d800eb
    ldr      r0, [sb, #4]             @ 02094608 040099e5
    mov      r5, #0xb40               @ 0209460C 2d5da0e3
    ldr      r0, [r0, #0x1c]          @ 02094610 1c0090e5
    mov      r1, r5                   @ 02094614 0510a0e1
    str      r7, [sp]                 @ 02094618 00708de5
    str      r6, [sp, #4]             @ 0209461C 04608de5
    ldrsh    r3, [r0, #0xb4]          @ 02094620 f43bd0e1
    mov      r2, r8                   @ 02094624 0820a0e1
    and      r3, r3, #0xff            @ 02094628 ff3003e2
    bl       sub_020CA7D4             @ 0209462C 68d800eb
    ldr      r0, [sb, #4]             @ 02094630 040099e5
    mov      r1, r7                   @ 02094634 0710a0e1
    ldr      r0, [r0, #0x1c]          @ 02094638 1c0090e5
    bl       sub_020CA964             @ 0209463C c8d800eb
    ldr      r0, [sb, #4]             @ 02094640 040099e5
    mov      r4, #0x48                @ 02094644 4840a0e3
    ldr      r1, [r0, #0x1c]          @ 02094648 1c1090e5
    mov      r0, r6                   @ 0209464C 0600a0e1
    str      r4, [sp]                 @ 02094650 00408de5
    ldrsh    r2, [r1, #0xbe]          @ 02094654 fe2bd1e1
    mov      r3, r7                   @ 02094658 0730a0e1
    lsl      r2, r2, #3               @ 0209465C 8221a0e1
    add      r2, r2, #0x18            @ 02094660 182082e2
    str      r2, [sp, #4]             @ 02094664 04208de5
    ldrsh    r2, [r1, #0xb8]          @ 02094668 f82bd1e1
    ldrsh    fp, [r1, #0xb6]          @ 0209466C f6bbd1e1
    and      r2, r2, #0xff            @ 02094670 ff2002e2
    and      r1, fp, #0xff            @ 02094674 ff100be2
    bl       sub_020CA7AC             @ 02094678 4bd800eb
    ldr      r0, [sb, #4]             @ 0209467C 040099e5
    add      r1, r5, #3               @ 02094680 031085e2
    ldr      r3, [r0, #0x1c]          @ 02094684 1c3090e5
    mov      r2, r8                   @ 02094688 0820a0e1
    .thumb
loc_0209468C:
    strb     r0, [r0]                 @ 0209468C 0070
    b        loc_020941AC             @ 0209468E 8de5
    .word    0xE58D6004          @ 02094690
    .word    0xE2830004          @ 02094694
    .word    0xE1D33BF4          @ 02094698
    .word    0xE20330FF          @ 0209469C
    .word    0xEB00D84B          @ 020946A0
    .word    0xE5990004          @ 020946A4
    .word    0xE1A01007          @ 020946A8
    .word    0xE590001C          @ 020946AC
    .word    0xE2800004          @ 020946B0
    .word    0xEB00D8AA          @ 020946B4
    .word    0xE5991004          @ 020946B8
    .word    0xE1A00006          @ 020946BC
    .word    0xE591101C          @ 020946C0
    .word    0xE3A03001          @ 020946C4
    .word    0xE58D4000          @ 020946C8
    .word    0xE1D12BFE          @ 020946CC
    .word    0xE1A02182          @ 020946D0
    .word    0xE282207C          @ 020946D4
    .word    0xE58D2004          @ 020946D8
    .word    0xE1D12BF8          @ 020946DC
    .word    0xE1D14BF6          @ 020946E0
    .word    0xE20220FF          @ 020946E4
    .word    0xE20410FF          @ 020946E8
    .word    0xEB00D82E          @ 020946EC
    .word    0xE5990004          @ 020946F0
    .word    0xE1A02008          @ 020946F4
    .word    0xE590001C          @ 020946F8
    .word    0xE2851003          @ 020946FC
    .word    0xE58D7000          @ 02094700
    .word    0xE58D6004          @ 02094704
    .word    0xE1D03BF4          @ 02094708
    .word    0xE2800008          @ 0209470C
    .word    0xE20330FF          @ 02094710
    .word    0xEB00D82E          @ 02094714
    .word    0xE5990004          @ 02094718
    .word    0xE1A01007          @ 0209471C
    .word    0xE590001C          @ 02094720
    .word    0xE2800008          @ 02094724
    .word    0xEB00D88D          @ 02094728
    .word    0xE5990004          @ 0209472C
    .word    0xE590001C          @ 02094730
    .word    0xE5900098          @ 02094734
    .word    0xE3500000          @ 02094738
    .word    0x0A000000          @ 0209473C
    .word    0xE12FFF30          @ 02094740
    .word    0xE59D000C          @ 02094744
    .word    0xE3A0B000          @ 02094748
    .word    0xE3500000          @ 0209474C
    .word    0xE28D7030          @ 02094750
    .word    0xE59F4688          @ 02094754
    .word    0xE1A0900B          @ 02094758
    .word    0xDA000241          @ 0209475C
    .word    0xE3E00000          @ 02094760
    .word    0xE58D0020          @ 02094764
    .word    0xE5940004          @ 02094768
    .word    0xE590101C          @ 0209476C
    .word    0xE1D10CF4          @ 02094770
    .word    0xE3500000          @ 02094774
    .word    0x1A00006E          @ 02094778
    .word    0xE3A00010          @ 0209477C
    .word    0xE58D0000          @ 02094780
    .word    0xE1D12BFE          @ 02094784
    .word    0xE1A00007          @ 02094788
    .word    0xE3A03000          @ 0209478C
    .word    0xE1A02182          @ 02094790
    .word    0xE2822020          @ 02094794
    .word    0xE0822209          @ 02094798
    .word    0xE58D2004          @ 0209479C
    .word    0xE1D12BF8          @ 020947A0
    .word    0xE1D15BF6          @ 020947A4
    .word    0xE20220FF          @ 020947A8
    .word    0xE20510FF          @ 020947AC
    .word    0xEB00D7FD          @ 020947B0
    .word    0xE5940004          @ 020947B4
    .word    0xE2896003          @ 020947B8
    .word    0xE590201C          @ 020947BC
    .word    0xE3A00000          @ 020947C0
    .word    0xE88D0081          @ 020947C4
    .word    0xE1D23BF4          @ 020947C8
    .word    0xE0820106          @ 020947CC
    .word    0xE59F1610          @ 020947D0
    .word    0xE2833001          @ 020947D4
    .word    0xE1A02008          @ 020947D8
    .word    0xE20330FF          @ 020947DC
    .word    0xEB00D7FB          @ 020947E0
    .word    0xE5940004          @ 020947E4
    .word    0xE2895009          @ 020947E8
    .word    0xE590201C          @ 020947EC
    .word    0xE59F05F0          @ 020947F0
    .word    0xE2801001          @ 020947F4
    .word    0xE3A00000          @ 020947F8
    .word    0xE88D0081          @ 020947FC
    .word    0xE1D23BF4          @ 02094800
    .word    0xE0820105          @ 02094804
    .word    0xE1A02008          @ 02094808
    .word    0xE2833002          @ 0209480C
    .word    0xE20330FF          @ 02094810
    .word    0xEB00D7EE          @ 02094814
    .word    0xE35A0000          @ 02094818
    .word    0xE5940004          @ 0209481C
    .word    0x1A000009          @ 02094820
    .word    0xE590001C          @ 02094824
    .word    0xE3A01000          @ 02094828
    .word    0xE0800106          @ 0209482C
    .word    0xEB00D84B          @ 02094830
    .word    0xE5940004          @ 02094834
    .word    0xE3A01000          @ 02094838
    .word    0xE590001C          @ 0209483C
    .word    0xE0800105          @ 02094840
    .word    0xEB00D846          @ 02094844
    .word    0xEA00002A          @ 02094848
    .word    0xE590001C          @ 0209484C
    .word    0xE0801289          @ 02094850
    .word    0xE2811C06          @ 02094854
    .word    0xE1D11EDC          @ 02094858
    .word    0xE351000C          @ 0209485C
    .word    0xAA000011          @ 02094860
    .word    0xE1A01006          @ 02094864
    .word    0xE58D1010          @ 02094868
    .word    0xE0800101          @ 0209486C
    .word    0xE3A01001          @ 02094870
    .word    0xEB00D83A          @ 02094874
    .word    0xE5940004          @ 02094878
    .word    0xE3A01000          @ 0209487C
    .word    0xE590001C          @ 02094880
    .word    0xE0800105          @ 02094884
    .word    0xEB00D835          @ 02094888
    .word    0xE5940004          @ 0209488C
    .word    0xE590101C          @ 02094890
    .word    0xE59D0010          @ 02094894
    .word    0xE0810100          @ 02094898
    .word    0xE0811289          @ 0209489C
    .word    0xE2811C06          @ 020948A0
    .word    0xE1D11EDC          @ 020948A4
    .word    0xEA000011          @ 020948A8
    .word    0xE1A01005          @ 020948AC
    .word    0xE58D1014          @ 020948B0
    .word    0xE0800101          @ 020948B4
    .word    0xE3A01001          @ 020948B8
    .word    0xEB00D828          @ 020948BC
    .word    0xE5940004          @ 020948C0
    .word    0xE3A01000          @ 020948C4
    .word    0xE590001C          @ 020948C8
    .word    0xE0800106          @ 020948CC
    .word    0xEB00D823          @ 020948D0
    .word    0xE5940004          @ 020948D4
    .word    0xE590101C          @ 020948D8
    .word    0xE59D0014          @ 020948DC
    .word    0xE0810100          @ 020948E0
    .word    0xE0811289          @ 020948E4
    .word    0xE2811C06          @ 020948E8
    .word    0xE1D11EDC          @ 020948EC
    .word    0xE241100C          @ 020948F0
    .word    0xEB00D80D          @ 020948F4
    .word    0xE5940004          @ 020948F8
    .word    0xE590201C          @ 020948FC
    .word    0xE0820289          @ 02094900
    .word    0xE2800C06          @ 02094904
    .word    0xE1D01EDC          @ 02094908
    .word    0xE59D0020          @ 0209490C
    .word    0xE1510000          @ 02094910
    .word    0xDA0001AE          @ 02094914
    .word    0xE351000C          @ 02094918
    .word    0xAA000002          @ 0209491C
    .word    0xE0820106          @ 02094920
    .word    0xEB00D801          @ 02094924
    .word    0xEA0001A9          @ 02094928
    .word    0xE0820105          @ 0209492C
    .word    0xE241100C          @ 02094930
    .word    0xEAFFFFFA          @ 02094934
    .word    0xE3500001          @ 02094938
    .word    0x1A000021          @ 0209493C
    .word    0xE3A00010          @ 02094940
    .word    0xE58D0000          @ 02094944
    .word    0xE1D12BFE          @ 02094948
    .word    0xE1A00007          @ 0209494C
    .word    0xE3A03000          @ 02094950
    .word    0xE1A02182          @ 02094954
    .word    0xE2822030          @ 02094958
    .word    0xE0822209          @ 0209495C
    .word    0xE58D2004          @ 02094960
    .word    0xE1D12BF8          @ 02094964
    .word    0xE1D15BF6          @ 02094968
    .word    0xE20220FF          @ 0209496C
    .word    0xE20510FF          @ 02094970
    .word    0xEB00D78C          @ 02094974
    .word    0xE5940004          @ 02094978
    .word    0xE2895003          @ 0209497C
    .word    0xE590201C          @ 02094980
    .word    0xE3A00000          @ 02094984
    .word    0xE88D0081          @ 02094988
    .word    0xE1D23BF4          @ 0209498C
    .word    0xE0820105          @ 02094990
    .word    0xE3A01037          @ 02094994
    .word    0xE2833001          @ 02094998
    .word    0xE1A02008          @ 0209499C
    .word    0xE20330FF          @ 020949A0
    .word    0xEB00D78A          @ 020949A4
    .word    0xE35A0000          @ 020949A8
    .word    0x1A000188          @ 020949AC
    .word    0xE5940004          @ 020949B0
    .word    0xE3A01000          @ 020949B4
    .word    0xE590001C          @ 020949B8
    .word    0xE0800105          @ 020949BC
    .word    0xEB00D7E7          @ 020949C0
    .word    0xEA000182          @ 020949C4
    .word    0xE3500002          @ 020949C8
    .word    0x1A000056          @ 020949CC
    .word    0xE3A00070          @ 020949D0
    .word    0xE58D0000          @ 020949D4
    .word    0xE1D12BFE          @ 020949D8
    .word    0xE1A00007          @ 020949DC
    .word    0xE3A03000          @ 020949E0
    .word    0xE1A02182          @ 020949E4
    .word    0xE2822020          @ 020949E8
    .word    0xE0822209          @ 020949EC
    .word    0xE58D2004          @ 020949F0
    .word    0xE1D12BF8          @ 020949F4
    .word    0xE1D15BF6          @ 020949F8
    .word    0xE20220FF          @ 020949FC
    .word    0xE20510FF          @ 02094A00
    .word    0xEB00D768          @ 02094A04
    .word    0xE5940004          @ 02094A08
    .word    0xE2895003          @ 02094A0C
    .word    0xE590201C          @ 02094A10
    .word    0xE3A00000          @ 02094A14
    .word    0xE88D0081          @ 02094A18
    .word    0xE1D23BF4          @ 02094A1C
    .word    0xE0820105          @ 02094A20
    .word    0xE59F13BC          @ 02094A24
    .word    0xE2833001          @ 02094A28
    .word    0xE1A02008          @ 02094A2C
    .word    0xE20330FF          @ 02094A30
    .word    0xEB00D766          @ 02094A34
    .word    0xE5940004          @ 02094A38
    .word    0xE2896009          @ 02094A3C
    .word    0xE590201C          @ 02094A40
    .word    0xE59F039C          @ 02094A44
    .word    0xE2801001          @ 02094A48
    .word    0xE3A00000          @ 02094A4C
    .word    0xE88D0081          @ 02094A50
    .word    0xE1D23BF4          @ 02094A54
    .word    0xE0820106          @ 02094A58
    .word    0xE1A02008          @ 02094A5C
    .word    0xE2833002          @ 02094A60
    .word    0xE20330FF          @ 02094A64
    .word    0xEB00D759          @ 02094A68
    .word    0xE5941004          @ 02094A6C
    .word    0xE3A02070          @ 02094A70
    .word    0xE591101C          @ 02094A74
    .word    0xE1A00007          @ 02094A78
    .word    0xE58D2000          @ 02094A7C
    .word    0xE1D12BFE          @ 02094A80
    .word    0xE3A03000          @ 02094A84
    .word    0xE1A02182          @ 02094A88
    .word    0xE2822030          @ 02094A8C
    .word    0xE0822209          @ 02094A90
    .word    0xE58D2004          @ 02094A94
    .word    0xE1D12BF8          @ 02094A98
    .word    0xE1D1CBF6          @ 02094A9C
    .word    0xE20220FF          @ 02094AA0
    .word    0xE20C10FF          @ 02094AA4
    .word    0xEB00D73F          @ 02094AA8
    .word    0xE5941004          @ 02094AAC
    .word    0xE289000F          @ 02094AB0
    .word    0xE591201C          @ 02094AB4
    .word    0xE58D0018          @ 02094AB8
    .word    0xE3A00000          @ 02094ABC
    .word    0xE88D0081          @ 02094AC0
    .word    0xE1D23BF4          @ 02094AC4
    .word    0xE59D0018          @ 02094AC8
    .word    0xE3A01037          @ 02094ACC
    .word    0xE2833003          @ 02094AD0
    .word    0xE0820100          @ 02094AD4
    .word    0xE1A02008          @ 02094AD8
    .word    0xE20330FF          @ 02094ADC
    .word    0xEB00D73B          @ 02094AE0
    .word    0xE35A0000          @ 02094AE4
    .word    0x1A000139          @ 02094AE8
    .word    0xE5940004          @ 02094AEC
    .word    0xE3A01000          @ 02094AF0
    .word    0xE590001C          @ 02094AF4
    .word    0xE0800105          @ 02094AF8
    .word    0xEB00D798          @ 02094AFC
    .word    0xE5940004          @ 02094B00
    .word    0xE3A01000          @ 02094B04
    .word    0xE590001C          @ 02094B08
    .word    0xE0800106          @ 02094B0C
    .word    0xEB00D793          @ 02094B10
    .word    0xE5940004          @ 02094B14
    .word    0xE3A01000          @ 02094B18
    .word    0xE590201C          @ 02094B1C
    .word    0xE59D0018          @ 02094B20
    .word    0xE0820100          @ 02094B24
    .word    0xEAFFFFA4          @ 02094B28
    .word    0xE3500003          @ 02094B2C
    .word    0x1A000063          @ 02094B30
    .word    0xE3A00060          @ 02094B34
    .word    0xE58D0000          @ 02094B38
    .word    0xE1D12BFE          @ 02094B3C
    .word    0xE1A00007          @ 02094B40
    .word    0xE1A0300B          @ 02094B44
    .word    0xE1A02182          @ 02094B48
    .word    0xE2822030          @ 02094B4C
    .word    0xE0822209          @ 02094B50
    .word    0xE58D2004          @ 02094B54
    .word    0xE1D12BF8          @ 02094B58
    .word    0xE1D15BF6          @ 02094B5C
    .word    0xE20220FF          @ 02094B60
    .word    0xE20510FF          @ 02094B64
    .word    0xEB00D70F          @ 02094B68
    .word    0xE5940004          @ 02094B6C
    .word    0xE2895003          @ 02094B70
    .word    0xE590201C          @ 02094B74
    .word    0xE3A01037          @ 02094B78
    .word    0xE58DB000          @ 02094B7C
    .word    0xE58D7004          @ 02094B80
    .word    0xE1D23BF4          @ 02094B84
    .word    0xE0820105          @ 02094B88
    .word    0xE1A02008          @ 02094B8C
    .word    0xE2833001          @ 02094B90
    .word    0xE20330FF          @ 02094B94
    .word    0xEB00D70D          @ 02094B98
    .word    0xE5941004          @ 02094B9C
    .word    0xE3A02050          @ 02094BA0
    .word    0xE591101C          @ 02094BA4
    .word    0xE1A00007          @ 02094BA8
    .word    0xE58D2000          @ 02094BAC
    .word    0xE1D12BFE          @ 02094BB0
    .word    0xE1A0300B          @ 02094BB4
    .word    0xE1A02182          @ 02094BB8
    .word    0xE2822030          @ 02094BBC
    .word    0xE0822209          @ 02094BC0
    .word    0xE58D2004          @ 02094BC4
    .word    0xE1D12BF8          @ 02094BC8
    .word    0xE1D16BF6          @ 02094BCC
    .word    0xE20220FF          @ 02094BD0
    .word    0xE20610FF          @ 02094BD4
    .word    0xEB00D6F3          @ 02094BD8
    .word    0xE5940004          @ 02094BDC
    .word    0xE2896009          @ 02094BE0
    .word    0xE590201C          @ 02094BE4
    .word    0xE3A01037          @ 02094BE8
    .word    0xE58DB000          @ 02094BEC
    .word    0xE58D7004          @ 02094BF0
    .word    0xE1D23BF4          @ 02094BF4
    .word    0xE0820106          @ 02094BF8
    .word    0xE1A02008          @ 02094BFC
    .word    0xE2833001          @ 02094C00
    .word    0xE20330FF          @ 02094C04
    .word    0xEB00D6F1          @ 02094C08
    .word    0xE5941004          @ 02094C0C
    .word    0xE3A02060          @ 02094C10
    .word    0xE591101C          @ 02094C14
    .word    0xE1A00007          @ 02094C18
    .word    0xE58D2000          @ 02094C1C
    .word    0xE1D12BFE          @ 02094C20
    .word    0xE1A0300B          @ 02094C24
    .word    0xE1A02182          @ 02094C28
    .word    0xE2822030          @ 02094C2C
    .word    0xE0822209          @ 02094C30
    .word    0xE58D2004          @ 02094C34
    .word    0xE1D12BF8          @ 02094C38
    .word    0xE1D1CBF6          @ 02094C3C
    .word    0xE20220FF          @ 02094C40
    .word    0xE20C10FF          @ 02094C44
    .word    0xEB00D6D7          @ 02094C48
    .word    0xE5941004          @ 02094C4C
    .word    0xE289000F          @ 02094C50
    .word    0xE591201C          @ 02094C54
    .word    0xE58D001C          @ 02094C58
    .word    0xE58DB000          @ 02094C5C
    .word    0xE58D7004          @ 02094C60
    .word    0xE1D23BF4          @ 02094C64
    .word    0xE0820100          @ 02094C68
    .word    0xE3A0102D          @ 02094C6C
    .word    0xE2833002          @ 02094C70
    .word    0xE1A02008          @ 02094C74
    .word    0xE20330FF          @ 02094C78
    .word    0xEB00D6D4          @ 02094C7C
    .word    0xE35A0000          @ 02094C80
    .word    0x1A0000D2          @ 02094C84
    .word    0xE5940004          @ 02094C88
    .word    0xE1A0100B          @ 02094C8C
    .word    0xE590001C          @ 02094C90
    .word    0xE0800105          @ 02094C94
    .word    0xEB00D731          @ 02094C98
    .word    0xE5940004          @ 02094C9C
    .word    0xE1A0100B          @ 02094CA0
    .word    0xE590001C          @ 02094CA4
    .word    0xE0800106          @ 02094CA8
    .word    0xEB00D72C          @ 02094CAC
    .word    0xE5940004          @ 02094CB0
    .word    0xE1A0100B          @ 02094CB4
    .word    0xE590201C          @ 02094CB8
    .word    0xE59D001C          @ 02094CBC
    .word    0xEAFFFF97          @ 02094CC0
    .word    0xE3500004          @ 02094CC4
    .word    0x1A00001D          @ 02094CC8
    .word    0xE3A00058          @ 02094CCC
    .word    0xE58D0000          @ 02094CD0
    .word    0xE1D12BFE          @ 02094CD4
    .word    0xE1A00007          @ 02094CD8
    .word    0xE3A03000          @ 02094CDC
    .word    0xE1A02182          @ 02094CE0
    .word    0xE2822030          @ 02094CE4
    .word    0xE0822209          @ 02094CE8
    .word    0xE58D2004          @ 02094CEC
    .word    0xE1D12BF8          @ 02094CF0
    .word    0xE1D15BF6          @ 02094CF4
    .word    0xE20220FF          @ 02094CF8
    .word    0xE20510FF          @ 02094CFC
    .word    0xEB00D6A9          @ 02094D00
    .word    0xE5940004          @ 02094D04
    .word    0xE2895003          @ 02094D08
    .word    0xE590201C          @ 02094D0C
    .word    0xE59F00D0          @ 02094D10
    .word    0xE2801069          @ 02094D14
    .word    0xE3A00000          @ 02094D18
    .word    0xE88D0081          @ 02094D1C
    .word    0xE1D23BF4          @ 02094D20
    .word    0xE0820105          @ 02094D24
    .word    0xE1A02008          @ 02094D28
    .word    0xE2833001          @ 02094D2C
    .word    0xE20330FF          @ 02094D30
    .word    0xEB00D6A6          @ 02094D34
    .word    0xE35A0000          @ 02094D38
    .word    0x1A0000A4          @ 02094D3C
    .word    0xEAFFFF1A          @ 02094D40
    .word    0xE3500005          @ 02094D44
    .word    0x1A000028          @ 02094D48
    .word    0xE3A00080          @ 02094D4C
    .word    0xE58D0000          @ 02094D50
    .word    0xE1D12BFE          @ 02094D54
    .word    0xE1A00007          @ 02094D58
    .word    0xE3A03000          @ 02094D5C
    .word    0xE1A02182          @ 02094D60
    .word    0xE2822020          @ 02094D64
    .word    0xE0822209          @ 02094D68
    .word    0xE58D2004          @ 02094D6C
    .word    0xE1D12BF8          @ 02094D70
    .word    0xE1D15BF6          @ 02094D74
    .word    0xE20220FF          @ 02094D78
    .word    0xE20510FF          @ 02094D7C
    .word    0xEB00D689          @ 02094D80
    .word    0xE5940004          @ 02094D84
    .word    0xE2895003          @ 02094D88
    .word    0xE590201C          @ 02094D8C
    .word    0xE3A00000          @ 02094D90
    .word    0xE88D0081          @ 02094D94
    .word    0xE1D23BF4          @ 02094D98
    .word    0xE0820105          @ 02094D9C
    .word    0xE59F1040          @ 02094DA0
    .word    0xE2833001          @ 02094DA4
    .word    0xE1A02008          @ 02094DA8
    .word    0xE20330FF          @ 02094DAC
    .word    0xEB00D687          @ 02094DB0
    .word    0xE5940004          @ 02094DB4
    .word    0xE3A01001          @ 02094DB8
    .word    0xE590001C          @ 02094DBC
    .word    0xE0800105          @ 02094DC0
    .word    0xEB00D6E6          @ 02094DC4
    .word    0xE5940004          @ 02094DC8
    .word    0xE590101C          @ 02094DCC
    .word    0xE0810105          @ 02094DD0
    .word    0xE0811289          @ 02094DD4
    .word    0xE2811C06          @ 02094DD8
    .word    0xE1D11EDC          @ 02094DDC
    .word    0xEAFFFECF          @ 02094DE0
    .word    0x0223275C          @ 02094DE4

