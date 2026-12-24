@ FILE 062_math_020A8260.s  addr=0x020A8260-0x020AB5A8  category=math
@ Mostly: Math helpers (hardware divider/sqrt, BIOS Div/Sqrt, multiply routines). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ math_020A8260  [arm]  addr=0x020A8260 size=0x1D0  category=math (inferred)
@   - Uses multiply instructions
@   - Calls: sub_020791F4, sub_020A65E4, math_0200144C, math_020011E8
@   - Called from 1 known site(s)
@ ======================================================================
math_020A8260:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A8260 f04f2de9
    sub      sp, sp, #0xc             @ 020A8264 0cd04de2
    mov      sl, r0                   @ 020A8268 00a0a0e1
    ldr      r0, [sl, #0x84]          @ 020A826C 84009ae5
    subs     r0, r0, #1               @ 020A8270 010050e2
    str      r0, [sl, #0x84]          @ 020A8274 84008ae5
    addpl    sp, sp, #0xc             @ 020A8278 0cd08d52
    movpl    r0, #1                   @ 020A827C 0100a053
    poppl    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8280 f08fbd58
    mov      sb, #0                   @ 020A8284 0090a0e3
    mov      r6, #0x50                @ 020A8288 5060a0e3
    mov      r5, #0xa000              @ 020A828C 0a5aa0e3
    mov      fp, #1                   @ 020A8290 01b0a0e3
    mov      r8, #8                   @ 020A8294 0880a0e3
    add      r7, sp, #0               @ 020A8298 00708de2
    mov      r0, r8                   @ 020A829C 0800a0e1
    bl       sub_020791F4             @ 020A82A0 d343ffeb
    mov      r1, r7                   @ 020A82A4 0710a0e1
    bl       sub_020A65E4             @ 020A82A8 cdf8ffeb
    mov      r0, r7                   @ 020A82AC 0700a0e1
    mov      r1, r7                   @ 020A82B0 0710a0e1
    bl       math_0200144C            @ 020A82B4 6464fdeb
    ldr      r3, [sp]                 @ 020A82B8 00309de5
    ldr      r1, [sp, #4]             @ 020A82BC 04109de5
    asr      r0, r3, #0x1f            @ 020A82C0 c30fa0e1
    lsl      r4, r0, #0xd             @ 020A82C4 8046a0e1
    asr      r0, r1, #0x1f            @ 020A82C8 c10fa0e1
    lsl      r2, r0, #0xd             @ 020A82CC 8026a0e1
    lsl      r0, r3, #0xd             @ 020A82D0 8306a0e1
    adds     r0, r0, #0x800           @ 020A82D4 020b90e2
    orr      r4, r4, r3, lsr #19      @ 020A82D8 a34984e1
    orr      r2, r2, r1, lsr #19      @ 020A82DC a12982e1
    adc      r3, r4, #0               @ 020A82E0 0030a4e2
    lsr      r0, r0, #0xc             @ 020A82E4 2006a0e1
    orr      r0, r0, r3, lsl #20      @ 020A82E8 030a80e1
    lsl      r1, r1, #0xd             @ 020A82EC 8116a0e1
    adds     r3, r1, #0x800           @ 020A82F0 023b91e2
    adc      r1, r2, #0               @ 020A82F4 0010a2e2
    lsr      r2, r3, #0xc             @ 020A82F8 2326a0e1
    orr      r2, r2, r1, lsl #20      @ 020A82FC 012a82e1
    cmp      r0, #0                   @ 020A8300 000050e3
    str      r0, [sp]                 @ 020A8304 00008de5
    str      r2, [sp, #4]             @ 020A8308 04208de5
    cmpne    r2, #0                   @ 020A830C 00005213
    beq      loc_020A8338             @ 020A8310 0800000a
    asr      r0, r2, #0x1f            @ 020A8314 c20fa0e1
    lsl      r0, r0, #0xb             @ 020A8318 8005a0e1
    lsl      r1, r2, #0xb             @ 020A831C 8215a0e1
    adds     r1, r1, #0x800           @ 020A8320 021b91e2
    orr      r0, r0, r2, lsr #21      @ 020A8324 a20a80e1
    adc      r0, r0, #0               @ 020A8328 0000a0e2
    lsr      r1, r1, #0xc             @ 020A832C 2116a0e1
    orr      r1, r1, r0, lsl #20      @ 020A8330 001a81e1
    str      r1, [sp, #4]             @ 020A8334 04108de5
loc_020A8338:
    mov      r0, r6                   @ 020A8338 0600a0e1
    bl       sub_020791F4             @ 020A833C ac43ffeb
    add      r0, r0, #0x50            @ 020A8340 500080e2
    mov      r1, r5                   @ 020A8344 0510a0e1
    lsl      r0, r0, #0xc             @ 020A8348 0006a0e1
    bl       math_020011E8            @ 020A834C a563fdeb
    mov      r4, r0                   @ 020A8350 0040a0e1
    mov      r0, r6                   @ 020A8354 0600a0e1
    bl       sub_020791F4             @ 020A8358 a543ffeb
    add      r0, r0, #0x50            @ 020A835C 500080e2
    lsl      r0, r0, #0xc             @ 020A8360 0006a0e1
    mov      r1, r5                   @ 020A8364 0510a0e1
    bl       math_020011E8            @ 020A8368 9e63fdeb
    ldr      ip, [sp]                 @ 020A836C 00c09de5
    ldr      r3, [sp, #4]             @ 020A8370 04309de5
    smull    r2, r1, ip, r4           @ 020A8374 9c24c1e0
    smull    r4, r0, r3, r0           @ 020A8378 9340c0e0
    adds     r3, r2, #0x800           @ 020A837C 023b92e2
    adc      r2, r1, #0               @ 020A8380 0020a1e2
    lsr      r1, r3, #0xc             @ 020A8384 2316a0e1
    orr      r1, r1, r2, lsl #20      @ 020A8388 021a81e1
    adds     r3, r4, #0x800           @ 020A838C 023b94e2
    adc      r2, r0, #0               @ 020A8390 0020a0e2
    lsr      r0, r3, #0xc             @ 020A8394 2306a0e1
    orr      r0, r0, r2, lsl #20      @ 020A8398 020a80e1
    str      r1, [sp]                 @ 020A839C 00108de5
    str      r0, [sp, #4]             @ 020A83A0 04008de5
    ldr      r2, [sl, #0x28]          @ 020A83A4 28209ae5
    ldr      r3, [sl, #0x20]          @ 020A83A8 20309ae5
    add      r1, r2, r1               @ 020A83AC 011082e0
    sub      r4, r1, r3               @ 020A83B0 034041e0
    ldr      r3, [sl, #0x2c]          @ 020A83B4 2c309ae5
    cmp      r4, #0                   @ 020A83B8 000054e3
    ldr      r1, [sl, #0x24]          @ 020A83BC 24109ae5
    add      r0, r3, r0               @ 020A83C0 000083e0
    sub      r0, r0, r1               @ 020A83C4 010040e0
    rsble    r4, r4, #0               @ 020A83C8 004064d2
    cmp      r0, #0                   @ 020A83CC 000050e3
    rsble    r0, r0, #0               @ 020A83D0 000060d2
    .thumb
    lsls     r1, r0, #0x1c            @ 020A83D4 0107
    b        loc_020A8A82             @ 020A83D6 54e3
    .word    0xB3500803          @ 020A83D8
    .word    0xB1A0900B          @ 020A83DC
    .word    0xE3590000          @ 020A83E0
    .word    0x0AFFFFAC          @ 020A83E4
    .word    0xE59D0000          @ 020A83E8
    .word    0xE59D3004          @ 020A83EC
    .word    0xE0802002          @ 020A83F0
    .word    0xE58D2000          @ 020A83F4
    .word    0xE59A102C          @ 020A83F8
    .word    0xE1A0000A          @ 020A83FC
    .word    0xE0834001          @ 020A8400
    .word    0xE1A01642          @ 020A8404
    .word    0xE1A02644          @ 020A8408
    .word    0xE3A03A01          @ 020A840C
    .word    0xE58D4004          @ 020A8410
    .word    0xEBFFFBE7          @ 020A8414
    .word    0xE3A00F4B          @ 020A8418
    .word    0xEBFF4374          @ 020A841C
    .word    0xE58A0084          @ 020A8420
    .word    0xE3A00001          @ 020A8424
    .word    0xE28DD00C          @ 020A8428
    .word    0xE8BD8FF0          @ 020A842C

@ ======================================================================
@ sub_020A8430  [arm]  addr=0x020A8430 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8430:
    .arm
    push     {r3, lr}                 @ 020A8430 08402de9
    ldr      r0, [pc, #0x10]          @ 020A8434 10009fe5
    mov      r1, #0                   @ 020A8438 0010a0e3
    mov      r2, #0x18                @ 020A843C 1820a0e3
    bl       mi_cpu_fill8             @ 020A8440 d07efdeb
    mov      r0, #1                   @ 020A8444 0100a0e3
    pop      {r3, pc}                 @ 020A8448 0880bde8
    .word    0x02236150          @ 020A844C

@ ======================================================================
@ sub_020A8450  [arm]  addr=0x020A8450 size=0x158  category=unknown
@   - Uses multiply instructions
@   - Calls: heap_alloc, alloc_count_inc, mi_cpu_copy8, mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8450:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020A8450 f8432de9
    mov      r4, #0xc                 @ 020A8454 0c40a0e3
    mul      r4, r0, r4               @ 020A8458 900404e0
    ldr      r6, [pc, #0x13c]         @ 020A845C 3c619fe5
    movs     r5, r3                   @ 020A8460 0350b0e1
    str      r0, [r6, r4]             @ 020A8464 040086e7
    mov      r8, r1                   @ 020A8468 0180a0e1
    mov      r7, r2                   @ 020A846C 0270a0e1
    add      r4, r6, r4               @ 020A8470 044086e0
    beq      loc_020A84CC             @ 020A8474 1400000a
    ldr      r0, [r5]                 @ 020A8478 000095e5
    cmp      r0, r8                   @ 020A847C 080050e1
    ldreq    r0, [r5, #4]             @ 020A8480 04009505
    cmpeq    r0, r7                   @ 020A8484 07005001
    movne    r0, #0                   @ 020A8488 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020A848C f883bd18
    ldr      r0, [pc, #0x10c]         @ 020A8490 0c019fe5
    ldr      r6, [r5, #0xc]           @ 020A8494 0c6095e5
    ldr      r0, [r0]                 @ 020A8498 000090e5
    add      r1, r6, #0x10            @ 020A849C 101086e2
    mov      r2, #4                   @ 020A84A0 0420a0e3
    bl       heap_alloc               @ 020A84A4 8800feeb
    movs     sb, r0                   @ 020A84A8 0090b0e1
    beq      loc_020A84B4             @ 020A84AC 0000000a
    bl       alloc_count_inc          @ 020A84B0 1847ffeb
loc_020A84B4:
    mov      r0, r5                   @ 020A84B4 0500a0e1
    mov      r1, sb                   @ 020A84B8 0910a0e1
    add      r2, r6, #0x10            @ 020A84BC 102086e2
    str      sb, [r4, #4]             @ 020A84C0 049084e5
    bl       mi_cpu_copy8             @ 020A84C4 0d7ffdeb
    b        loc_020A84D4             @ 020A84C8 010000ea
loc_020A84CC:
    mov      r0, #0                   @ 020A84CC 0000a0e3
    str      r0, [r4, #4]             @ 020A84D0 040084e5
loc_020A84D4:
    cmp      r5, #0                   @ 020A84D4 000055e3
    mov      r2, #4                   @ 020A84D8 0420a0e3
    beq      loc_020A8538             @ 020A84DC 1500000a
    ldr      r0, [pc, #0xbc]          @ 020A84E0 bc009fe5
    ldr      r1, [r5, #0xc]           @ 020A84E4 0c1095e5
    ldr      r0, [r0]                 @ 020A84E8 000090e5
    add      r1, r1, #0x10            @ 020A84EC 101081e2
    bl       heap_alloc               @ 020A84F0 7500feeb
    movs     r6, r0                   @ 020A84F4 0060b0e1
    beq      loc_020A8500             @ 020A84F8 0000000a
    bl       alloc_count_inc          @ 020A84FC 0547ffeb
loc_020A8500:
    ldr      r0, [r5]                 @ 020A8500 000095e5
    str      r6, [r4, #8]             @ 020A8504 086084e5
    str      r0, [r6]                 @ 020A8508 000086e5
    ldr      r2, [r5, #4]             @ 020A850C 042095e5
    ldr      r0, [r4, #8]             @ 020A8510 080094e5
    ldr      r1, [r5, #8]             @ 020A8514 081095e5
    str      r2, [r0, #4]             @ 020A8518 042080e5
    ldr      r0, [r4, #8]             @ 020A851C 080094e5
    ldr      r2, [r5, #0xc]           @ 020A8520 0c2095e5
    str      r1, [r0, #8]             @ 020A8524 081080e5
    ldr      r0, [r4, #8]             @ 020A8528 080094e5
    mov      r1, #0                   @ 020A852C 0010a0e3
    str      r2, [r0, #0xc]           @ 020A8530 0c2080e5
    b        loc_020A8588             @ 020A8534 130000ea
loc_020A8538:
    add      r0, r8, #0x7f            @ 020A8538 7f0088e2
    bic      r5, r0, #0x7f            @ 020A853C 7f50c0e3
    lsr      r0, r5, #3               @ 020A8540 a501a0e1
    mul      r6, r0, r7               @ 020A8544 900706e0
    ldr      r0, [pc, #0x54]          @ 020A8548 54009fe5
    add      r1, r6, #0x10            @ 020A854C 101086e2
    ldr      r0, [r0]                 @ 020A8550 000090e5
    bl       heap_alloc               @ 020A8554 5c00feeb
    movs     sb, r0                   @ 020A8558 0090b0e1
    beq      loc_020A8564             @ 020A855C 0000000a
    bl       alloc_count_inc          @ 020A8560 ec46ffeb
loc_020A8564:
    str      sb, [r4, #8]             @ 020A8564 089084e5
    str      r8, [sb]                 @ 020A8568 008089e5
    ldr      r0, [r4, #8]             @ 020A856C 080094e5
    mov      r1, #0                   @ 020A8570 0010a0e3
    str      r7, [r0, #4]             @ 020A8574 047080e5
    ldr      r0, [r4, #8]             @ 020A8578 080094e5
    str      r5, [r0, #8]             @ 020A857C 085080e5
    ldr      r0, [r4, #8]             @ 020A8580 080094e5
    str      r6, [r0, #0xc]           @ 020A8584 0c6080e5
loc_020A8588:
    ldr      r0, [r4, #8]             @ 020A8588 080094e5
    ldr      r2, [r0, #0xc]           @ 020A858C 0c2090e5
    add      r0, r0, #0x10            @ 020A8590 100080e2
    bl       mi_cpu_fill8             @ 020A8594 7b7efdeb
    mov      r0, r4                   @ 020A8598 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020A859C f883bde8
    .word    0x02236150          @ 020A85A0
    .word    0x02173614          @ 020A85A4

@ ======================================================================
@ sub_020A85A8  [arm]  addr=0x020A85A8 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free, mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A85A8:
    .arm
    push     {r3, r4, r5, lr}         @ 020A85A8 38402de9
    mov      r5, r0                   @ 020A85AC 0050a0e1
    ldr      r4, [r5, #4]             @ 020A85B0 044095e5
    cmp      r4, #0                   @ 020A85B4 000054e3
    beq      loc_020A85D4             @ 020A85B8 0500000a
    beq      loc_020A85C4             @ 020A85BC 0000000a
    bl       alloc_count_dec          @ 020A85C0 da46ffeb
loc_020A85C4:
    ldr      r0, [pc, #0x44]          @ 020A85C4 44009fe5
    mov      r1, r4                   @ 020A85C8 0410a0e1
    ldr      r0, [r0]                 @ 020A85CC 000090e5
    bl       heap_free                @ 020A85D0 4900feeb
loc_020A85D4:
    ldr      r4, [r5, #8]             @ 020A85D4 084095e5
    cmp      r4, #0                   @ 020A85D8 000054e3
    beq      loc_020A85F8             @ 020A85DC 0500000a
    beq      loc_020A85E8             @ 020A85E0 0000000a
    bl       alloc_count_dec          @ 020A85E4 d146ffeb
loc_020A85E8:
    ldr      r0, [pc, #0x20]          @ 020A85E8 20009fe5
    mov      r1, r4                   @ 020A85EC 0410a0e1
    ldr      r0, [r0]                 @ 020A85F0 000090e5
    bl       heap_free                @ 020A85F4 4000feeb
loc_020A85F8:
    mov      r0, r5                   @ 020A85F8 0500a0e1
    mov      r1, #0                   @ 020A85FC 0010a0e3
    mov      r2, #0xc                 @ 020A8600 0c20a0e3
    bl       mi_cpu_fill8             @ 020A8604 5f7efdeb
    mov      r0, #1                   @ 020A8608 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A860C 3880bde8
    .word    0x02173614          @ 020A8610

@ ======================================================================
@ sub_020A8614  [arm]  addr=0x020A8614 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A8614:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020A8614 f8412de9
    sub      sp, sp, #0x14            @ 020A8618 14d04de2
    cmp      r3, #0                   @ 020A861C 000053e3
    mov      r8, r0                   @ 020A8620 0080a0e1
    mov      r7, r1                   @ 020A8624 0170a0e1
    mov      r6, r2                   @ 020A8628 0260a0e1
    addeq    sp, sp, #0x14            @ 020A862C 14d08d02
    moveq    r0, #1                   @ 020A8630 0100a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020A8634 f881bd08
    cmp      r8, #0                   @ 020A8638 000058e3
    addeq    sp, sp, #0x14            @ 020A863C 14d08d02
    moveq    r0, #0                   @ 020A8640 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020A8644 f881bd08
    add      r5, sp, #4               @ 020A8648 04508de2
    .thumb
loc_020A864C:
    asrs     r3, r0, #0x20            @ 020A864C 0310
    b        loc_020A8992             @ 020A864E a0e1
    .word    0xE1A00005          @ 020A8650
    .word    0xEB0000CF          @ 020A8654
    .word    0xE3500000          @ 020A8658
    .word    0x028DD014          @ 020A865C
    .word    0x03A00000          @ 020A8660
    .word    0x08BD81F8          @ 020A8664
    .word    0xE3A04001          @ 020A8668
    .word    0xE58D4000          @ 020A866C
    .word    0xE5980008          @ 020A8670
    .word    0xE1A01007          @ 020A8674
    .word    0xE1A02006          @ 020A8678
    .word    0xE1A03005          @ 020A867C
    .word    0xEB000094          @ 020A8680
    .word    0xE1A00004          @ 020A8684
    .word    0xE28DD014          @ 020A8688
    .word    0xE8BD81F8          @ 020A868C

@ ======================================================================
@ sub_020A8690  [arm]  addr=0x020A8690 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8998, sub_020A88D8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A8690:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020A8690 f0402de9
    sub      sp, sp, #0x14            @ 020A8694 14d04de2
    cmp      r3, #0                   @ 020A8698 000053e3
    mov      r7, r0                   @ 020A869C 0070a0e1
    mov      r6, r1                   @ 020A86A0 0160a0e1
    mov      r5, r2                   @ 020A86A4 0250a0e1
    addeq    sp, sp, #0x14            @ 020A86A8 14d08d02
    moveq    r0, #1                   @ 020A86AC 0100a003
    popeq    {r4, r5, r6, r7, pc}     @ 020A86B0 f080bd08
    cmp      r7, #0                   @ 020A86B4 000057e3
    addeq    sp, sp, #0x14            @ 020A86B8 14d08d02
    moveq    r0, #0                   @ 020A86BC 0000a003
    popeq    {r4, r5, r6, r7, pc}     @ 020A86C0 f080bd08
    add      r4, sp, #4               @ 020A86C4 04408de2
    mov      r1, r3                   @ 020A86C8 0310a0e1
    mov      r0, r4                   @ 020A86CC 0400a0e1
    bl       sub_020A8998             @ 020A86D0 b00000eb
    cmp      r0, #0                   @ 020A86D4 000050e3
    addeq    sp, sp, #0x14            @ 020A86D8 14d08d02
    mov      r0, #0                   @ 020A86DC 0000a0e3
    popeq    {r4, r5, r6, r7, pc}     @ 020A86E0 f080bd08
    str      r0, [sp]                 @ 020A86E4 00008de5
    ldr      r0, [r7, #8]             @ 020A86E8 080097e5
    mov      r1, r6                   @ 020A86EC 0610a0e1
    mov      r2, r5                   @ 020A86F0 0520a0e1
    mov      r3, r4                   @ 020A86F4 0430a0e1
    bl       sub_020A88D8             @ 020A86F8 760000eb
    mov      r0, #1                   @ 020A86FC 0100a0e3
    add      sp, sp, #0x14            @ 020A8700 14d08de2
    pop      {r4, r5, r6, r7, pc}     @ 020A8704 f080bde8

@ ======================================================================
@ sub_020A8708  [arm]  addr=0x020A8708 size=0x12C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8708:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020A8708 f8412de9
    sub      sp, sp, #0x2c            @ 020A870C 2cd04de2
    ldr      r4, [sp, #0x48]          @ 020A8710 48409de5
    mov      r6, r2                   @ 020A8714 0260a0e1
    mov      r5, r3                   @ 020A8718 0350a0e1
    cmp      r4, #4                   @ 020A871C 040054e3
    addls    pc, pc, r4, lsl #2       @ 020A8720 04f18f90
    b        loc_020A876C             @ 020A8724 100000ea
    .word    0xEA00000F          @ 020A8728
    .word    0xEA000002          @ 020A872C
    .word    0xEA000004          @ 020A8730
    .word    0xEA000006          @ 020A8734
    .word    0xEA000008          @ 020A8738
    .word    0xE3A03010          @ 020A873C
    .word    0xE3A02008          @ 020A8740
    .word    0xEA00000B          @ 020A8744
    .word    0xE3A03020          @ 020A8748
    .word    0xE3A02010          @ 020A874C
    .word    0xEA000008          @ 020A8750
    .word    0xE3A03030          @ 020A8754
    .word    0xE3A02018          @ 020A8758
    .word    0xEA000005          @ 020A875C
    .word    0xE3A03040          @ 020A8760
    .word    0xE3A02020          @ 020A8764
    .word    0xEA000002          @ 020A8768
loc_020A876C:
    add      sp, sp, #0x2c            @ 020A876C 2cd08de2
    mov      r0, #1                   @ 020A8770 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020A8774 f881bde8
    .word    0xE59FC0B0          @ 020A8778
    .word    0xE083EFA3          @ 020A877C
    .word    0xE0C4329C          @ 020A8780
    .word    0xE0827FA2          @ 020A8784
    .word    0xE1A0C0CE          @ 020A8788
    .word    0xE1A030C7          @ 020A878C
    .word    0xE1A0760C          @ 020A8790
    .word    0xE596E000          @ 020A8794
    .word    0xE1A03603          @ 020A8798
    .word    0xE596C004          @ 020A879C
    .word    0xE0844FA2          @ 020A87A0
    .word    0xE04CC604          @ 020A87A4
    .word    0xE58DE00C          @ 020A87A8
    .word    0xE58DC010          @ 020A87AC
    .word    0xE58D7014          @ 020A87B0
    .word    0xE58D3018          @ 020A87B4
    .word    0xE5958000          @ 020A87B8
    .word    0xE08E2008          @ 020A87BC
    .word    0xE58D201C          @ 020A87C0
    .word    0xE595E004          @ 020A87C4
    .word    0xE3580000          @ 020A87C8
    .word    0xE08C200E          @ 020A87CC
    .word    0x035E0000          @ 020A87D0
    .word    0xE58D2020          @ 020A87D4
    .word    0xE58D7024          @ 020A87D8
    .word    0xE58D3028          @ 020A87DC
    .word    0x028DD02C          @ 020A87E0
    .word    0x03A00001          @ 020A87E4
    .word    0x08BD81F8          @ 020A87E8
    .word    0xE59D704C          @ 020A87EC
    .word    0xE88D4100          @ 020A87F0
    .word    0xE28D201C          @ 020A87F4
    .word    0xE28D300C          @ 020A87F8
    .word    0xE58D7008          @ 020A87FC
    .word    0xEB0000D1          @ 020A8800
    .word    0xE59D201C          @ 020A8804
    .word    0xE8960003          @ 020A8808
    .word    0xE0420000          @ 020A880C
    .word    0xE5850000          @ 020A8810
    .word    0xE59D2020          @ 020A8814
    .word    0xE3A00001          @ 020A8818
    .word    0xE0421001          @ 020A881C
    .word    0xE0811604          @ 020A8820
    .word    0xE5851004          @ 020A8824
    .word    0xE28DD02C          @ 020A8828
    .word    0xE8BD81F8          @ 020A882C
    .word    0x55555556          @ 020A8830

@ ======================================================================
@ sub_020A8834  [arm]  addr=0x020A8834 size=0xA4  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8834:
    .arm
    push     {r4, lr}                 @ 020A8834 10402de9
    cmp      r0, #0                   @ 020A8838 000050e3
    popeq    {r4, pc}                 @ 020A883C 1080bd08
    cmp      r1, #0                   @ 020A8840 000051e3
    poplt    {r4, pc}                 @ 020A8844 1080bdb8
    ldr      r4, [r0]                 @ 020A8848 004090e5
    cmp      r1, r4                   @ 020A884C 040051e1
    pophs    {r4, pc}                 @ 020A8850 1080bd28
    cmp      r2, #0                   @ 020A8854 000052e3
    poplt    {r4, pc}                 @ 020A8858 1080bdb8
    ldr      r4, [r0, #4]             @ 020A885C 044090e5
    cmp      r2, r4                   @ 020A8860 040052e1
    pophs    {r4, pc}                 @ 020A8864 1080bd28
    ldr      lr, [r0, #8]             @ 020A8868 08e090e5
    cmp      r3, #0                   @ 020A886C 000053e3
    lsr      lr, lr, #5               @ 020A8870 aee2a0e1
    mul      r4, lr, r2               @ 020A8874 9e0204e0
    asr      ip, r1, #4               @ 020A8878 41c2a0e1
    add      r2, r1, ip, lsr #27      @ 020A887C ac2d81e0
    add      r2, r4, r2, asr #5       @ 020A8880 c22284e0
    lsr      r3, r1, #0x1f            @ 020A8884 a13fa0e1
    beq      loc_020A88B0             @ 020A8888 0800000a
    add      ip, r0, #0x10            @ 020A888C 10c080e2
    rsb      r0, r3, r1, lsl #27      @ 020A8890 810d63e0
    add      r0, r3, r0, ror #27      @ 020A8894 e00d83e0
    ldr      r3, [ip, r2, lsl #2]     @ 020A8898 02319ce7
    rsb      r0, r0, #0x1f            @ 020A889C 1f0060e2
    mov      r1, #1                   @ 020A88A0 0110a0e3
    orr      r0, r3, r1, lsl r0       @ 020A88A4 110083e1
    str      r0, [ip, r2, lsl #2]     @ 020A88A8 02018ce7
    pop      {r4, pc}                 @ 020A88AC 1080bde8
loc_020A88B0:
    rsb      r1, r3, r1, lsl #27      @ 020A88B0 811d63e0
    add      r1, r3, r1, ror #27      @ 020A88B4 e11d83e0
    add      r3, r0, #0x10            @ 020A88B8 103080e2
    rsb      r0, r1, #0x1f            @ 020A88BC 1f0061e2
    mov      r1, #1                   @ 020A88C0 0110a0e3
    mvn      r0, r1, lsl r0           @ 020A88C4 1100e0e1
    ldr      r1, [r3, r2, lsl #2]     @ 020A88C8 021193e7
    and      r0, r1, r0               @ 020A88CC 000001e0
    str      r0, [r3, r2, lsl #2]     @ 020A88D0 020183e7
    pop      {r4, pc}                 @ 020A88D4 1080bde8

@ ======================================================================
@ sub_020A88D8  [arm]  addr=0x020A88D8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079E6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A88D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A88D8 f84f2de9
    sub      sp, sp, #8               @ 020A88DC 08d04de2
    add      fp, sp, #0               @ 020A88E0 00b08de2
    mov      sb, r1                   @ 020A88E4 0190a0e1
    mov      r7, r3                   @ 020A88E8 0370a0e1
    mov      sl, r0                   @ 020A88EC 00a0a0e1
    mov      r0, r7                   @ 020A88F0 0700a0e1
    mov      r1, fp                   @ 020A88F4 0b10a0e1
    mov      r8, r2                   @ 020A88F8 0280a0e1
    ldr      r6, [sp, #0x30]          @ 020A88FC 30609de5
    bl       sub_02079E6C             @ 020A8900 5945ffeb
    ldrsh    r5, [sp, #2]             @ 020A8904 f250dde1
    ldrsh    r0, [sp, #6]             @ 020A8908 f600dde1
    add      r0, r5, r0               @ 020A890C 000085e0
    cmp      r5, r0                   @ 020A8910 000055e1
    addge    sp, sp, #8               @ 020A8914 08d08da2
    popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8918 f88fbda8

@ ======================================================================
@ sub_020A891C  [arm]  addr=0x020A891C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A891C:
    .arm
    ldrsh    r4, [sp]                 @ 020A891C f040dde1
    ldrsh    r0, [sp, #4]             @ 020A8920 f400dde1
    add      r0, r4, r0               @ 020A8924 000084e0
    cmp      r4, r0                   @ 020A8928 000054e1
    bge      loc_020A8978             @ 020A892C 110000aa

@ ======================================================================
@ sub_020A8930  [arm]  addr=0x020A8930 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079EE4, sub_020A8834, sub_020A8930, sub_020A891C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8930:
    .arm
    mov      r0, r7                   @ 020A8930 0700a0e1
    mov      r1, fp                   @ 020A8934 0b10a0e1
    mov      r2, r4                   @ 020A8938 0420a0e1
    mov      r3, r5                   @ 020A893C 0530a0e1
    bl       sub_02079EE4             @ 020A8940 6745ffeb
    cmp      r0, #0                   @ 020A8944 000050e3
    beq      loc_020A8960             @ 020A8948 0400000a
    mov      r0, sl                   @ 020A894C 0a00a0e1
    mov      r3, r6                   @ 020A8950 0630a0e1
    add      r1, sb, r4               @ 020A8954 041089e0
    add      r2, r8, r5               @ 020A8958 052088e0
    bl       sub_020A8834             @ 020A895C b4ffffeb
loc_020A8960:
    ldrsh    r1, [sp]                 @ 020A8960 f010dde1
    ldrsh    r0, [sp, #4]             @ 020A8964 f400dde1
    add      r4, r4, #1               @ 020A8968 014084e2
    add      r0, r1, r0               @ 020A896C 000081e0
    cmp      r4, r0                   @ 020A8970 000054e1
    blt      sub_020A8930             @ 020A8974 edffffba
loc_020A8978:
    ldrsh    r1, [sp, #2]             @ 020A8978 f210dde1
    ldrsh    r0, [sp, #6]             @ 020A897C f600dde1
    add      r5, r5, #1               @ 020A8980 015085e2
    add      r0, r1, r0               @ 020A8984 000081e0
    cmp      r5, r0                   @ 020A8988 000055e1
    blt      sub_020A891C             @ 020A898C e2ffffba
    add      sp, sp, #8               @ 020A8990 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8994 f88fbde8

@ ======================================================================
@ sub_020A8998  [arm]  addr=0x020A8998 size=0x134  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8998:
    .arm
    push     {r4, r5, r6, lr}         @ 020A8998 70402de9
    cmp      r1, #5                   @ 020A899C 050051e3
    bne      loc_020A89E8             @ 020A89A0 1000001a
    mov      r6, #0x18                @ 020A89A4 1860a0e3
    mov      lr, #8                   @ 020A89A8 08e0a0e3
    mov      r3, #0xc                 @ 020A89AC 0c30a0e3
    sub      ip, lr, #0x14            @ 020A89B0 14c04ee2
    sub      r5, r6, #0x1c            @ 020A89B4 1c5046e2
    sub      r4, r6, #0x20            @ 020A89B8 204046e2
    sub      r2, r3, #0x24            @ 020A89BC 242043e2
    mov      r1, #4                   @ 020A89C0 0410a0e3
    strh     lr, [r0]                 @ 020A89C4 b0e0c0e1
    strh     ip, [r0, #8]             @ 020A89C8 b8c0c0e1
    strh     r6, [r0, #2]             @ 020A89CC b260c0e1
loc_020A89D0:
    strh     r5, [r0, #0xa]           @ 020A89D0 ba50c0e1
    strh     r4, [r0, #4]             @ 020A89D4 b440c0e1
    strh     r3, [r0, #0xc]           @ 020A89D8 bc30c0e1
    strh     r2, [r0, #6]             @ 020A89DC b620c0e1
    strh     r1, [r0, #0xe]           @ 020A89E0 be10c0e1
    b        loc_020A8AC4             @ 020A89E4 360000ea
loc_020A89E8:
    cmp      r1, #6                   @ 020A89E8 060051e3
    bne      loc_020A8A20             @ 020A89EC 0b00001a
    mov      r3, #0xc                 @ 020A89F0 0c30a0e3
    mvn      r6, #7                   @ 020A89F4 0760e0e3
    sub      lr, r6, #4               @ 020A89F8 04e046e2
    sub      r2, r3, #0x24            @ 020A89FC 242043e2
    sub      r1, r3, #0x10            @ 020A8A00 101043e2
    mov      ip, #0x18                @ 020A8A04 18c0a0e3
    mov      r5, #4                   @ 020A8A08 0450a0e3
    mov      r4, #8                   @ 020A8A0C 0840a0e3
    strh     r6, [r0]                 @ 020A8A10 b060c0e1
    strh     lr, [r0, #8]             @ 020A8A14 b8e0c0e1
    strh     ip, [r0, #2]             @ 020A8A18 b2c0c0e1
    b        loc_020A89D0             @ 020A8A1C ebffffea
loc_020A8A20:
    cmp      r1, #4                   @ 020A8A20 040051e3
    addls    pc, pc, r1, lsl #2       @ 020A8A24 01f18f90
    b        loc_020A8A70             @ 020A8A28 100000ea
    .word    0xEA00000F          @ 020A8A2C
    .word    0xEA000002          @ 020A8A30
    .word    0xEA000004          @ 020A8A34
    .word    0xEA000006          @ 020A8A38
    .word    0xEA000008          @ 020A8A3C
    .word    0xE3A02010          @ 020A8A40
    .word    0xE3A03008          @ 020A8A44
    .word    0xEA00000A          @ 020A8A48
    .word    0xE3A02010          @ 020A8A4C
    .word    0xE1A03002          @ 020A8A50
    .word    0xEA000007          @ 020A8A54
    .word    0xE3A02030          @ 020A8A58
    .word    0xE3A03018          @ 020A8A5C
    .word    0xEA000004          @ 020A8A60
    .word    0xE3A02040          @ 020A8A64
    .word    0xE3A03020          @ 020A8A68
    .word    0xEA000001          @ 020A8A6C
loc_020A8A70:
    mov      r0, #0                   @ 020A8A70 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020A8A74 7080bde8
    .word    0xE2631000          @ 020A8A78
    .word    0xE262C000          @ 020A8A7C
    .hword   0x5000              @ 020A8A80
    .thumb
loc_020A8A82:
    b        loc_020A91C6             @ 020A8A82 a0e3
    .word    0xE0811FA1          @ 020A8A84
    .word    0xE0822FA2          @ 020A8A88
    .word    0xE0833FA3          @ 020A8A8C
    .word    0xE08CCFAC          @ 020A8A90
    .word    0xE1A040C1          @ 020A8A94
    .word    0xE1A0E0C2          @ 020A8A98
    .word    0xE1A020C3          @ 020A8A9C
    .word    0xE1A010CC          @ 020A8AA0
    .word    0xE1C050B0          @ 020A8AA4
    .word    0xE1C040B8          @ 020A8AA8
    .word    0xE1C0E0B2          @ 020A8AAC
    .word    0xE1C050BA          @ 020A8AB0
    .word    0xE1C050B4          @ 020A8AB4
    .word    0xE1C020BC          @ 020A8AB8
    .word    0xE1C010B6          @ 020A8ABC
    .word    0xE1C050BE          @ 020A8AC0
    .arm
loc_020A8AC4:
    mov      r0, #1                   @ 020A8AC4 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020A8AC8 7080bde8

@ ======================================================================
@ sub_020A8ACC  [arm]  addr=0x020A8ACC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020A8AEC, sub_020A8AF4
@   - Called from 4 known site(s)
@ ======================================================================
sub_020A8ACC:
    .arm
    cmp      r0, #0                   @ 020A8ACC 000050e3
    moveq    r0, #0                   @ 020A8AD0 0000a003
    bxeq     lr                       @ 020A8AD4 1eff2f01
    cmp      r1, #0                   @ 020A8AD8 000051e3
    blt      thunk_020A8AEC           @ 020A8ADC 020000ba
    ldr      ip, [r0]                 @ 020A8AE0 00c090e5
    cmp      r1, ip                   @ 020A8AE4 0c0051e1
    blo      sub_020A8AF4             @ 020A8AE8 0100003a

@ ======================================================================
@ thunk_020A8AEC  [arm]  addr=0x020A8AEC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A8AEC:
    .arm
    mov      r0, #1                   @ 020A8AEC 0100a0e3
    bx       lr                       @ 020A8AF0 1eff2fe1

@ ======================================================================
@ sub_020A8AF4  [arm]  addr=0x020A8AF4 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020A8B08, sub_020A8B10
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8AF4:
    .arm
    cmp      r2, #0                   @ 020A8AF4 000052e3
    blt      thunk_020A8B08           @ 020A8AF8 020000ba
    ldr      r3, [r0, #4]             @ 020A8AFC 043090e5
    cmp      r2, r3                   @ 020A8B00 030052e1
    blo      sub_020A8B10             @ 020A8B04 0100003a

@ ======================================================================
@ thunk_020A8B08  [arm]  addr=0x020A8B08 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A8B08:
    .arm
    mov      r0, #1                   @ 020A8B08 0100a0e3
    bx       lr                       @ 020A8B0C 1eff2fe1

@ ======================================================================
@ sub_020A8B10  [arm]  addr=0x020A8B10 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8B10:
    .arm
    lsr      r3, ip, #5               @ 020A8B10 ac32a0e1
    mul      ip, r3, r2               @ 020A8B14 93020ce0
    asr      r2, r1, #4               @ 020A8B18 4122a0e1
    add      r3, r1, r2, lsr #27      @ 020A8B1C a23d81e0
    lsr      r2, r1, #0x1f            @ 020A8B20 a12fa0e1
    add      r3, ip, r3, asr #5       @ 020A8B24 c3328ce0
    rsb      r1, r2, r1, lsl #27      @ 020A8B28 811d62e0
    add      r2, r2, r1, ror #27      @ 020A8B2C e12d82e0
    add      r0, r0, r3, lsl #2       @ 020A8B30 030180e0
    ldr      r1, [r0, #0x10]          @ 020A8B34 101090e5
    rsb      r2, r2, #0x1f            @ 020A8B38 1f2062e2
    mov      r0, #1                   @ 020A8B3C 0100a0e3
    tst      r1, r0, lsl r2           @ 020A8B40 100211e1
    moveq    r0, #0                   @ 020A8B44 0000a003
    bx       lr                       @ 020A8B48 1eff2fe1

@ ======================================================================
@ sub_020A8B4C  [arm]  addr=0x020A8B4C size=0xF4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A8B4C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A8B4C f04f2de9
    sub      sp, sp, #0xc             @ 020A8B50 0cd04de2
    mov      fp, r1                   @ 020A8B54 01b0a0e1
    mov      sb, r2                   @ 020A8B58 0290a0e1
    mov      r8, r3                   @ 020A8B5C 0380a0e1
    movs     sl, r0                   @ 020A8B60 00a0b0e1
    ldr      r2, [sp, #0x30]          @ 020A8B64 30209de5
    ldr      r1, [sp, #0x34]          @ 020A8B68 34109de5
    mov      r3, #0                   @ 020A8B6C 0030a0e3
    bne      loc_020A8B80             @ 020A8B70 0200001a
    cmp      fp, #0                   @ 020A8B74 00005be3
    addeq    sp, sp, #0xc             @ 020A8B78 0cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8B7C f08fbd08
loc_020A8B80:
    cmp      r1, #0                   @ 020A8B80 000051e3
    beq      loc_020A8B98             @ 020A8B84 0300000a
    cmp      r2, #0                   @ 020A8B88 000052e3
    movne    r5, #8                   @ 020A8B8C 0850a013
    moveq    r5, #0                   @ 020A8B90 0050a003
    b        loc_020A8BA8             @ 020A8B94 030000ea
loc_020A8B98:
    cmp      r2, #0                   @ 020A8B98 000052e3
    addeq    sp, sp, #0xc             @ 020A8B9C 0cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8BA0 f08fbd08
    mov      r5, #1                   @ 020A8BA4 0150a0e3
loc_020A8BA8:
    ldr      r0, [sp, #0x38]          @ 020A8BA8 38009de5
    cmp      r0, #0                   @ 020A8BAC 000050e3
    beq      loc_020A8C2C             @ 020A8BB0 1d00000a
    mov      r7, r2                   @ 020A8BB4 0270a0e1
    cmp      r2, #0                   @ 020A8BB8 000052e3
    rsble    r7, r2, #0               @ 020A8BBC 007062d2
    asr      r4, r7, #0x1f            @ 020A8BC0 c74fa0e1
    lsl      r6, r4, #0xb             @ 020A8BC4 8465a0e1
    mov      r0, r1                   @ 020A8BC8 0100a0e1
    cmp      r1, #0                   @ 020A8BCC 000051e3
    rsble    r0, r1, #0               @ 020A8BD0 000061d2
    mov      lr, #0x800               @ 020A8BD4 02eba0e3
    asr      r4, r0, #0x1f            @ 020A8BD8 c04fa0e1
    lsl      r4, r4, #0xb             @ 020A8BDC 8445a0e1
    adds     ip, lr, r7, lsl #11      @ 020A8BE0 87c59ee0
    orr      r6, r6, r7, lsr #21      @ 020A8BE4 a76a86e1
    adc      r7, r6, r3               @ 020A8BE8 0370a6e0
    lsr      r6, ip, #0xc             @ 020A8BEC 2c66a0e1
    orr      r6, r6, r7, lsl #20      @ 020A8BF0 076a86e1
    adds     r7, lr, r0, lsl #11      @ 020A8BF4 80759ee0
    orr      r4, r4, r0, lsr #21      @ 020A8BF8 a04a84e1
    adc      r0, r4, r3               @ 020A8BFC 0300a4e0
    lsr      r7, r7, #0xc             @ 020A8C00 2776a0e1
    orr      r7, r7, r0, lsl #20      @ 020A8C04 007a87e1
    cmp      r6, r7                   @ 020A8C08 070056e1
    movlt    r6, r7                   @ 020A8C0C 0760a0b1
    cmp      r7, r6                   @ 020A8C10 060057e1
    movlt    r7, r6                   @ 020A8C14 0670a0b1
    cmp      r2, #0                   @ 020A8C18 000052e3
    bne      loc_020A8C34             @ 020A8C1C 0400001a
    cmp      r1, #0                   @ 020A8C20 000051e3
    addne    r6, r6, #0x1000          @ 020A8C24 016a8612
    b        loc_020A8C34             @ 020A8C28 010000ea
loc_020A8C2C:
    mov      r6, #0                   @ 020A8C2C 0060a0e3
    mov      r7, r6                   @ 020A8C30 0670a0e1
loc_020A8C34:
    cmp      sl, #0                   @ 020A8C34 00005ae3
    beq      loc_020A8C70             @ 020A8C38 0c00000a
    mov      r4, #0                   @ 020A8C3C 0040a0e3

@ ======================================================================
@ sub_020A8C40  [arm]  addr=0x020A8C40 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8CBC, sub_020A8C40
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8C40:
    .arm
    mov      r0, sl                   @ 020A8C40 0a00a0e1
    mov      r1, sb                   @ 020A8C44 0910a0e1
    mov      r2, r8                   @ 020A8C48 0820a0e1
    mov      r3, r5                   @ 020A8C4C 0530a0e1
    stm      sp, {r4, r6, r7}         @ 020A8C50 d0008de8
    bl       sub_020A8CBC             @ 020A8C54 180000eb
    cmp      r0, #0                   @ 020A8C58 000050e3
    beq      loc_020A8C70             @ 020A8C5C 0300000a
    add      r4, r4, #1               @ 020A8C60 014084e2
    cmp      r4, #8                   @ 020A8C64 080054e3
    add      r5, r5, #1               @ 020A8C68 015085e2
    blt      sub_020A8C40             @ 020A8C6C f3ffffba
loc_020A8C70:
    cmp      fp, #0                   @ 020A8C70 00005be3
    addeq    sp, sp, #0xc             @ 020A8C74 0cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8C78 f08fbd08
    mov      r4, #0                   @ 020A8C7C 0040a0e3

@ ======================================================================
@ sub_020A8C80  [arm]  addr=0x020A8C80 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8CBC, sub_020A8C80
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8C80:
    .arm
    mov      r0, fp                   @ 020A8C80 0b00a0e1
    mov      r1, sb                   @ 020A8C84 0910a0e1
    mov      r2, r8                   @ 020A8C88 0820a0e1
    mov      r3, r5                   @ 020A8C8C 0530a0e1
    stm      sp, {r4, r6, r7}         @ 020A8C90 d0008de8
    bl       sub_020A8CBC             @ 020A8C94 080000eb
    cmp      r0, #0                   @ 020A8C98 000050e3
    addeq    sp, sp, #0xc             @ 020A8C9C 0cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8CA0 f08fbd08
    add      r4, r4, #1               @ 020A8CA4 014084e2
    cmp      r4, #8                   @ 020A8CA8 080054e3
    add      r5, r5, #1               @ 020A8CAC 015085e2
    blt      sub_020A8C80             @ 020A8CB0 f2ffffba
    add      sp, sp, #0xc             @ 020A8CB4 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8CB8 f08fbde8

@ ======================================================================
@ sub_020A8CBC  [arm]  addr=0x020A8CBC size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8D48, sub_020A8D6C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A8CBC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A8CBC f04f2de9
    sub      sp, sp, #0x1c            @ 020A8CC0 1cd04de2
    mov      r8, r1                   @ 020A8CC4 0180a0e1
    ldr      r4, [r8]                 @ 020A8CC8 004098e5
    str      r2, [sp]                 @ 020A8CCC 00208de5
    ldr      r2, [sp, #0x44]          @ 020A8CD0 44209de5
    ldmib    r8, {r1, r6}             @ 020A8CD4 420098e9
    sub      r6, r4, r6               @ 020A8CD8 066044e0
    ldr      r5, [r8, #0xc]           @ 020A8CDC 0c5098e5
    str      r3, [sp, #4]             @ 020A8CE0 04308de5
    sub      r5, r1, r5               @ 020A8CE4 055041e0
    and      r3, r3, #1               @ 020A8CE8 013003e2
    str      r2, [sp, #0x44]          @ 020A8CEC 44208de5
    ldr      r2, [sp, #0x48]          @ 020A8CF0 48209de5
    lsl      r4, r4, #4               @ 020A8CF4 0442a0e1
    asr      r6, r6, #0xc             @ 020A8CF8 4666a0e1
    str      r3, [sp, #0x18]          @ 020A8CFC 18308de5
    lsl      r3, r6, #0x10            @ 020A8D00 0638a0e1
    lsl      r6, r1, #4               @ 020A8D04 0162a0e1
    lsl      r5, r5, #4               @ 020A8D08 0552a0e1
    mov      sb, r0                   @ 020A8D0C 0090a0e1
    asr      r0, r5, #0x10            @ 020A8D10 4508a0e1
    asrs     r1, r3, #0x10            @ 020A8D14 4318b0e1
    asr      fp, r4, #0x10            @ 020A8D18 44b8a0e1
    asr      r7, r6, #0x10            @ 020A8D1C 4678a0e1
    str      r2, [sp, #0x48]          @ 020A8D20 48208de5
    mov      r5, #0                   @ 020A8D24 0050a0e3
    bmi      sub_020A8D48             @ 020A8D28 0600004a
    cmp      r0, #0                   @ 020A8D2C 000050e3
    blt      sub_020A8D48             @ 020A8D30 040000ba
    ldr      r2, [sb]                 @ 020A8D34 002099e5
    cmp      fp, r2                   @ 020A8D38 02005be1
    ldrls    r2, [sb, #4]             @ 020A8D3C 04209995
    cmpls    r7, r2                   @ 020A8D40 02005791
    bls      sub_020A8D6C             @ 020A8D44 0800009a

@ ======================================================================
@ sub_020A8D48  [arm]  addr=0x020A8D48 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8D48:
    .arm
    ldr      r0, [sp]                 @ 020A8D48 00009de5
    ldr      r1, [r0]                 @ 020A8D4C 001090e5
    mov      r0, #0                   @ 020A8D50 0000a0e3
    str      r1, [r8, #4]             @ 020A8D54 041088e5
    ldr      r1, [sp]                 @ 020A8D58 00109de5
    add      sp, sp, #0x1c            @ 020A8D5C 1cd08de2
    ldr      r1, [r1, #4]             @ 020A8D60 041091e5
    str      r1, [r8, #4]             @ 020A8D64 041088e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8D68 f08fbde8

@ ======================================================================
@ sub_020A8D6C  [arm]  addr=0x020A8D6C size=0x80  category=unknown
@   - Contains a loop
@   - Calls: sub_020A8DEC, sub_020A8ACC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8D6C:
    .arm
    lsl      r1, r1, #0x10            @ 020A8D6C 0118a0e1
    cmp      fp, r1, lsr #16          @ 020A8D70 21085be1
    lsr      r6, r1, #0x10            @ 020A8D74 2168a0e1
    ble      sub_020A8DEC             @ 020A8D78 1b0000da
    lsl      r0, r0, #0x10            @ 020A8D7C 0008a0e1
    lsr      r0, r0, #0x10            @ 020A8D80 2008a0e1
    str      r0, [sp, #8]             @ 020A8D84 08008de5
loc_020A8D88:
    ldr      r0, [sp, #8]             @ 020A8D88 08009de5
    mov      sl, #0                   @ 020A8D8C 00a0a0e3
    cmp      r0, r7                   @ 020A8D90 070050e1
    mov      r4, r0                   @ 020A8D94 0040a0e1
    bge      loc_020A8DD0             @ 020A8D98 0c0000aa
loc_020A8D9C:
    mov      r0, sb                   @ 020A8D9C 0900a0e1
    mov      r1, r6                   @ 020A8DA0 0610a0e1
    mov      r2, r4                   @ 020A8DA4 0420a0e1
    bl       sub_020A8ACC             @ 020A8DA8 47ffffeb
    cmp      r0, #0                   @ 020A8DAC 000050e3
    orrne    r5, r5, #1               @ 020A8DB0 01508513
    movne    sl, #1                   @ 020A8DB4 01a0a013
    bne      loc_020A8DD0             @ 020A8DB8 0400001a
    add      r0, r4, #1               @ 020A8DBC 010084e2
    lsl      r0, r0, #0x10            @ 020A8DC0 0008a0e1
    cmp      r7, r0, lsr #16          @ 020A8DC4 200857e1
    lsr      r4, r0, #0x10            @ 020A8DC8 2048a0e1
    bgt      loc_020A8D9C             @ 020A8DCC f2ffffca
loc_020A8DD0:
    cmp      sl, #0                   @ 020A8DD0 00005ae3
    bne      sub_020A8DEC             @ 020A8DD4 0400001a
    add      r0, r6, #1               @ 020A8DD8 010086e2
    lsl      r0, r0, #0x10            @ 020A8DDC 0008a0e1
    cmp      fp, r0, lsr #16          @ 020A8DE0 20085be1
    lsr      r6, r0, #0x10            @ 020A8DE4 2068a0e1
    bgt      loc_020A8D88             @ 020A8DE8 e6ffffca

@ ======================================================================
@ sub_020A8DEC  [arm]  addr=0x020A8DEC size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8E44, sub_020A8E68
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8DEC:
    .arm
    ldr      r1, [r8, #0xc]           @ 020A8DEC 0c1098e5
    ldm      r8, {r0, r2, r3}         @ 020A8DF0 0d0098e8
    sub      r3, r0, r3               @ 020A8DF4 033040e0
    add      r1, r2, r1               @ 020A8DF8 011082e0
    asr      r4, r3, #0xc             @ 020A8DFC 4346a0e1
    sub      r3, r1, #0x1000          @ 020A8E00 013a41e2
    lsl      r1, r4, #0x10            @ 020A8E04 0418a0e1
    lsl      r2, r2, #4               @ 020A8E08 0222a0e1
    lsl      r0, r0, #4               @ 020A8E0C 0002a0e1
    lsl      r3, r3, #4               @ 020A8E10 0332a0e1
    asrs     r6, r1, #0x10            @ 020A8E14 4168b0e1
    asr      r4, r2, #0x10            @ 020A8E18 4248a0e1
    asr      fp, r0, #0x10            @ 020A8E1C 40b8a0e1
    asr      r1, r3, #0x10            @ 020A8E20 4318a0e1
    bmi      sub_020A8E44             @ 020A8E24 0600004a
    cmp      r4, #0                   @ 020A8E28 000054e3
    blt      sub_020A8E44             @ 020A8E2C 040000ba
    ldr      r0, [sb]                 @ 020A8E30 000099e5
    cmp      fp, r0                   @ 020A8E34 00005be1
    ldrls    r0, [sb, #4]             @ 020A8E38 04009995
    cmpls    r1, r0                   @ 020A8E3C 00005191
    bls      sub_020A8E68             @ 020A8E40 0800009a

@ ======================================================================
@ sub_020A8E44  [arm]  addr=0x020A8E44 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8E44:
    .arm
    ldr      r0, [sp]                 @ 020A8E44 00009de5
    ldr      r1, [r0]                 @ 020A8E48 001090e5
    mov      r0, #0                   @ 020A8E4C 0000a0e3
    str      r1, [r8, #4]             @ 020A8E50 041088e5
    ldr      r1, [sp]                 @ 020A8E54 00109de5
    add      sp, sp, #0x1c            @ 020A8E58 1cd08de2
    ldr      r1, [r1, #4]             @ 020A8E5C 041091e5
    str      r1, [r8, #4]             @ 020A8E60 041088e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8E64 f08fbde8

@ ======================================================================
@ sub_020A8E68  [arm]  addr=0x020A8E68 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8EE8, sub_020A8ECC, sub_020A8ACC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8E68:
    .arm
    lsl      r0, r6, #0x10            @ 020A8E68 0608a0e1
    cmp      fp, r0, lsr #16          @ 020A8E6C 20085be1
    lsr      r6, r0, #0x10            @ 020A8E70 2068a0e1
    ble      sub_020A8EE8             @ 020A8E74 1b0000da
    lsl      r0, r1, #0x10            @ 020A8E78 0108a0e1
    lsr      r0, r0, #0x10            @ 020A8E7C 2008a0e1
    str      r0, [sp, #0xc]           @ 020A8E80 0c008de5
loc_020A8E84:
    ldr      r0, [sp, #0xc]           @ 020A8E84 0c009de5
    mov      sl, #0                   @ 020A8E88 00a0a0e3
    cmp      r0, r4                   @ 020A8E8C 040050e1
    mov      r7, r0                   @ 020A8E90 0070a0e1
    blt      sub_020A8ECC             @ 020A8E94 0c0000ba
    mov      r0, sb                   @ 020A8E98 0900a0e1
    mov      r1, r6                   @ 020A8E9C 0610a0e1
    mov      r2, r7                   @ 020A8EA0 0720a0e1
    bl       sub_020A8ACC             @ 020A8EA4 08ffffeb
    cmp      r0, #0                   @ 020A8EA8 000050e3
    orrne    r5, r5, #2               @ 020A8EAC 02508513
    .thumb
loc_020A8EB0:
    adr      r0, #4                   @ 020A8EB0 01a0
    asrs     r0, r4, #0xe             @ 020A8EB2 a013
    movs     r4, r0                   @ 020A8EB4 0400
    subs     r0, r0, r0               @ 020A8EB6 001a
    movs     r1, r0                   @ 020A8EB8 0100
    b        loc_020A934C             @ 020A8EBA 47e2
    .word    0xE1A00800          @ 020A8EBC
    .word    0xE1540820          @ 020A8EC0
    .word    0xE1A07820          @ 020A8EC4
    .word    0xDAFFFFF2          @ 020A8EC8

@ ======================================================================
@ sub_020A8ECC  [arm]  addr=0x020A8ECC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8ECC:
    .arm
    cmp      sl, #0                   @ 020A8ECC 00005ae3
    bne      sub_020A8EE8             @ 020A8ED0 0400001a
    add      r0, r6, #1               @ 020A8ED4 010086e2
    lsl      r0, r0, #0x10            @ 020A8ED8 0008a0e1
    cmp      fp, r0, lsr #16          @ 020A8EDC 20085be1
    lsr      r6, r0, #0x10            @ 020A8EE0 2068a0e1
    bgt      loc_020A8E84             @ 020A8EE4 e6ffffca

@ ======================================================================
@ sub_020A8EE8  [arm]  addr=0x020A8EE8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8F44, sub_020A8F68
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8EE8:
    .arm
    ldr      r0, [r8, #8]             @ 020A8EE8 080098e5
    ldr      r1, [r8, #0xc]           @ 020A8EEC 0c1098e5
    ldm      r8, {r2, r3}             @ 020A8EF0 0c0098e8
    sub      r1, r3, r1               @ 020A8EF4 011043e0
    add      r0, r2, r0               @ 020A8EF8 000082e0
    asr      r4, r2, #0xc             @ 020A8EFC 4246a0e1
    sub      r2, r0, #0x1000          @ 020A8F00 012a40e2
    lsl      r0, r4, #0x10            @ 020A8F04 0408a0e1
    lsl      r2, r2, #4               @ 020A8F08 0222a0e1
    lsl      r3, r3, #4               @ 020A8F0C 0332a0e1
    lsl      r1, r1, #4               @ 020A8F10 0112a0e1
    asrs     fp, r0, #0x10            @ 020A8F14 40b8b0e1
    asr      r0, r1, #0x10            @ 020A8F18 4108a0e1
    asr      r2, r2, #0x10            @ 020A8F1C 4228a0e1
    asr      r4, r3, #0x10            @ 020A8F20 4348a0e1
    bmi      sub_020A8F44             @ 020A8F24 0600004a
    cmp      r0, #0                   @ 020A8F28 000050e3
    blt      sub_020A8F44             @ 020A8F2C 040000ba
    ldr      r1, [sb]                 @ 020A8F30 001099e5
    cmp      r2, r1                   @ 020A8F34 010052e1
    ldrls    r1, [sb, #4]             @ 020A8F38 04109995
    cmpls    r4, r1                   @ 020A8F3C 01005491
    bls      sub_020A8F68             @ 020A8F40 0800009a

@ ======================================================================
@ sub_020A8F44  [arm]  addr=0x020A8F44 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8F44:
    .arm
    ldr      r0, [sp]                 @ 020A8F44 00009de5
    ldr      r1, [r0]                 @ 020A8F48 001090e5
    mov      r0, #0                   @ 020A8F4C 0000a0e3
    str      r1, [r8, #4]             @ 020A8F50 041088e5
    ldr      r1, [sp]                 @ 020A8F54 00109de5
    add      sp, sp, #0x1c            @ 020A8F58 1cd08de2
    ldr      r1, [r1, #4]             @ 020A8F5C 041091e5
    str      r1, [r8, #4]             @ 020A8F60 041088e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A8F64 f08fbde8

@ ======================================================================
@ sub_020A8F68  [arm]  addr=0x020A8F68 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8F68:
    .arm
    lsl      r1, r2, #0x10            @ 020A8F68 0218a0e1
    cmp      fp, r1, lsr #16          @ 020A8F6C 21085be1
    lsr      r6, r1, #0x10            @ 020A8F70 2168a0e1
    bgt      loc_020A8FE8             @ 020A8F74 1b0000ca
    lsl      r0, r0, #0x10            @ 020A8F78 0008a0e1
    lsr      r0, r0, #0x10            @ 020A8F7C 2008a0e1
    str      r0, [sp, #0x10]          @ 020A8F80 10008de5

@ ======================================================================
@ sub_020A8F84  [arm]  addr=0x020A8F84 size=0xC4  category=unknown
@   - Contains a loop
@   - Calls: sub_020A8ACC, sub_020A8F84, sub_020A9048, sub_020A906C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A8F84:
    .arm
    ldr      r0, [sp, #0x10]          @ 020A8F84 10009de5
    mov      sl, #0                   @ 020A8F88 00a0a0e3
    cmp      r0, r4                   @ 020A8F8C 040050e1
    mov      r7, r0                   @ 020A8F90 0070a0e1
    bge      loc_020A8FCC             @ 020A8F94 0c0000aa
loc_020A8F98:
    mov      r0, sb                   @ 020A8F98 0900a0e1
    mov      r1, r6                   @ 020A8F9C 0610a0e1
    mov      r2, r7                   @ 020A8FA0 0720a0e1
    bl       sub_020A8ACC             @ 020A8FA4 c8feffeb
    cmp      r0, #0                   @ 020A8FA8 000050e3
    orrne    r5, r5, #4               @ 020A8FAC 04508513
    movne    sl, #1                   @ 020A8FB0 01a0a013
    bne      loc_020A8FCC             @ 020A8FB4 0400001a
    add      r0, r7, #1               @ 020A8FB8 010087e2
    lsl      r0, r0, #0x10            @ 020A8FBC 0008a0e1
    cmp      r4, r0, lsr #16          @ 020A8FC0 200854e1
    lsr      r7, r0, #0x10            @ 020A8FC4 2078a0e1
    bgt      loc_020A8F98             @ 020A8FC8 f2ffffca
loc_020A8FCC:
    cmp      sl, #0                   @ 020A8FCC 00005ae3
    bne      loc_020A8FE8             @ 020A8FD0 0400001a
    sub      r0, r6, #1               @ 020A8FD4 010046e2
    lsl      r0, r0, #0x10            @ 020A8FD8 0008a0e1
    cmp      fp, r0, lsr #16          @ 020A8FDC 20085be1
    lsr      r6, r0, #0x10            @ 020A8FE0 2068a0e1
    ble      sub_020A8F84             @ 020A8FE4 e6ffffda
loc_020A8FE8:
    ldr      r1, [r8, #8]             @ 020A8FE8 081098e5
    ldr      r0, [r8, #0xc]           @ 020A8FEC 0c0098e5
    ldm      r8, {r2, r4}             @ 020A8FF0 140098e8
    add      r0, r4, r0               @ 020A8FF4 000084e0
    sub      r3, r0, #0x1000          @ 020A8FF8 013a40e2
    asr      r6, r2, #0xc             @ 020A8FFC 4266a0e1
    add      r1, r2, r1               @ 020A9000 011082e0
    sub      r2, r1, #0x1000          @ 020A9004 012a41e2
    lsl      r0, r6, #0x10            @ 020A9008 0608a0e1
    lsl      r1, r4, #4               @ 020A900C 0412a0e1
    lsl      r2, r2, #4               @ 020A9010 0222a0e1
    lsl      r3, r3, #4               @ 020A9014 0332a0e1
    asr      r4, r1, #0x10            @ 020A9018 4148a0e1
    asrs     fp, r0, #0x10            @ 020A901C 40b8b0e1
    asr      r2, r2, #0x10            @ 020A9020 4228a0e1
    asr      r1, r3, #0x10            @ 020A9024 4318a0e1
    bmi      sub_020A9048             @ 020A9028 0600004a
    cmp      r4, #0                   @ 020A902C 000054e3
    blt      sub_020A9048             @ 020A9030 040000ba
    ldr      r0, [sb]                 @ 020A9034 000099e5
    cmp      r2, r0                   @ 020A9038 000052e1
    ldrls    r0, [sb, #4]             @ 020A903C 04009995
    cmpls    r1, r0                   @ 020A9040 00005191
    bls      sub_020A906C             @ 020A9044 0800009a

@ ======================================================================
@ sub_020A9048  [arm]  addr=0x020A9048 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9048:
    .arm
    ldr      r0, [sp]                 @ 020A9048 00009de5
    ldr      r1, [r0]                 @ 020A904C 001090e5
    mov      r0, #0                   @ 020A9050 0000a0e3
    str      r1, [r8, #4]             @ 020A9054 041088e5
    ldr      r1, [sp]                 @ 020A9058 00109de5
    add      sp, sp, #0x1c            @ 020A905C 1cd08de2
    ldr      r1, [r1, #4]             @ 020A9060 041091e5
    str      r1, [r8, #4]             @ 020A9064 041088e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A9068 f08fbde8

@ ======================================================================
@ sub_020A906C  [arm]  addr=0x020A906C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A906C:
    .arm
    lsl      r0, r2, #0x10            @ 020A906C 0208a0e1
    cmp      fp, r0, lsr #16          @ 020A9070 20085be1
    lsr      r6, r0, #0x10            @ 020A9074 2068a0e1
    bgt      loc_020A90EC             @ 020A9078 1b0000ca
    lsl      r0, r1, #0x10            @ 020A907C 0108a0e1
    lsr      r0, r0, #0x10            @ 020A9080 2008a0e1
    str      r0, [sp, #0x14]          @ 020A9084 14008de5

@ ======================================================================
@ sub_020A9088  [arm]  addr=0x020A9088 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A90D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9088:
    .arm
    ldr      r0, [sp, #0x14]          @ 020A9088 14009de5
    mov      sl, #0                   @ 020A908C 00a0a0e3
    cmp      r0, r4                   @ 020A9090 040050e1
    mov      r7, r0                   @ 020A9094 0070a0e1
    blt      sub_020A90D0             @ 020A9098 0c0000ba

@ ======================================================================
@ sub_020A909C  [arm]  addr=0x020A909C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8ACC, sub_020A909C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A909C:
    .arm
    mov      r0, sb                   @ 020A909C 0900a0e1
    mov      r1, r6                   @ 020A90A0 0610a0e1
    mov      r2, r7                   @ 020A90A4 0720a0e1
    bl       sub_020A8ACC             @ 020A90A8 87feffeb
    cmp      r0, #0                   @ 020A90AC 000050e3
    orrne    r5, r5, #8               @ 020A90B0 08508513
    movne    sl, #1                   @ 020A90B4 01a0a013
    bne      sub_020A90D0             @ 020A90B8 0400001a
    sub      r0, r7, #1               @ 020A90BC 010047e2
    lsl      r0, r0, #0x10            @ 020A90C0 0008a0e1
    cmp      r4, r0, lsr #16          @ 020A90C4 200854e1
    lsr      r7, r0, #0x10            @ 020A90C8 2078a0e1
    ble      sub_020A909C             @ 020A90CC f2ffffda

@ ======================================================================
@ sub_020A90D0  [arm]  addr=0x020A90D0 size=0x340  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A9088
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A90D0:
    .arm
    cmp      sl, #0                   @ 020A90D0 00005ae3
    bne      loc_020A90EC             @ 020A90D4 0400001a
    sub      r0, r6, #1               @ 020A90D8 010046e2
    lsl      r0, r0, #0x10            @ 020A90DC 0008a0e1
    cmp      fp, r0, lsr #16          @ 020A90E0 20085be1
    lsr      r6, r0, #0x10            @ 020A90E4 2068a0e1
    ble      sub_020A9088             @ 020A90E8 e6ffffda
loc_020A90EC:
    ldr      r0, [sp, #0x40]          @ 020A90EC 40009de5
    cmp      r0, #7                   @ 020A90F0 070050e3
    bne      loc_020A9124             @ 020A90F4 0a00001a
    cmp      r5, #0                   @ 020A90F8 000055e3
    beq      loc_020A9124             @ 020A90FC 0800000a
    ldr      r0, [sp]                 @ 020A9100 00009de5
    ldr      r1, [r0]                 @ 020A9104 001090e5
    mov      r0, #0                   @ 020A9108 0000a0e3
    str      r1, [r8]                 @ 020A910C 001088e5
    ldr      r1, [sp]                 @ 020A9110 00109de5
    add      sp, sp, #0x1c            @ 020A9114 1cd08de2
    ldr      r1, [r1, #4]             @ 020A9118 041091e5
    str      r1, [r8, #4]             @ 020A911C 041088e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A9120 f08fbde8
loc_020A9124:
    ldr      r0, [sp, #0x44]          @ 020A9124 44009de5
    cmp      r0, #0                   @ 020A9128 000050e3
    ldreq    r0, [sp, #0x48]          @ 020A912C 48009d05
    cmpeq    r0, #0                   @ 020A9130 00005003
    .thumb
    movs     r2, r1                   @ 020A9134 0a00
    subs     r0, r0, r0               @ 020A9136 001a
    movs     r0, r0                   @ 020A9138 0000
    b        sub_020A97E8             @ 020A913A 55e3
    .word    0x0A000008          @ 020A913C
    .word    0xE59D0000          @ 020A9140
    .word    0xE5901000          @ 020A9144
    .word    0xE3A00000          @ 020A9148
    .word    0xE5881000          @ 020A914C
    .word    0xE59D1000          @ 020A9150
    .word    0xE28DD01C          @ 020A9154
    .word    0xE5911004          @ 020A9158
    .word    0xE5881004          @ 020A915C
    .word    0xE8BD8FF0          @ 020A9160
    .word    0xE355000F          @ 020A9164
    .word    0x908FF105          @ 020A9168
    .word    0xEA000037          @ 020A916C
    .word    0xEA00000E          @ 020A9170
    .word    0xEA000035          @ 020A9174
    .word    0xEA000034          @ 020A9178
    .word    0xEA00000E          @ 020A917C
    .word    0xEA000032          @ 020A9180
    .word    0xEA000013          @ 020A9184
    .word    0xEA000027          @ 020A9188
    .word    0xEA00002F          @ 020A918C
    .word    0xEA00002E          @ 020A9190
    .word    0xEA000024          @ 020A9194
    .word    0xEA00001C          @ 020A9198
    .word    0xEA00002B          @ 020A919C
    .word    0xEA000013          @ 020A91A0
    .word    0xEA000029          @ 020A91A4
    .word    0xEA000028          @ 020A91A8
    .word    0xEA00001E          @ 020A91AC
    .word    0xE28DD01C          @ 020A91B0
    .word    0xE3A00000          @ 020A91B4
    .word    0xE8BD8FF0          @ 020A91B8
    .word    0xE59D1044          @ 020A91BC
    .word    0xE5982000          @ 020A91C0
    .hword   0xD01C              @ 020A91C4
loc_020A91C6:
    b        loc_020A96E4             @ 020A91C6 8de2
    .word    0xE0821001          @ 020A91C8
    .word    0xE3A00001          @ 020A91CC
    .word    0xE5881000          @ 020A91D0
    .word    0xE8BD8FF0          @ 020A91D4
    .word    0xE59D1048          @ 020A91D8
    .word    0xE5982004          @ 020A91DC
    .word    0xE28DD01C          @ 020A91E0
    .word    0xE0821001          @ 020A91E4
    .word    0xE3A00001          @ 020A91E8
    .word    0xE5881004          @ 020A91EC
    .word    0xE8BD8FF0          @ 020A91F0
    .word    0xE59D1044          @ 020A91F4
    .word    0xE5982000          @ 020A91F8
    .word    0xE28DD01C          @ 020A91FC
    .word    0xE0421001          @ 020A9200
    .hword   0x0001              @ 020A9204
loc_020A9206:
    b        loc_020A994A             @ 020A9206 a0e3
    .word    0xE5881000          @ 020A9208
    .word    0xE8BD8FF0          @ 020A920C
    .word    0xE59D1048          @ 020A9210
    .word    0xE5982004          @ 020A9214
    .word    0xE28DD01C          @ 020A9218
    .word    0xE0421001          @ 020A921C
    .word    0xE3A00001          @ 020A9220
    .word    0xE5881004          @ 020A9224
    .word    0xE8BD8FF0          @ 020A9228
    .word    0xE59D0000          @ 020A922C
    .word    0xE5901000          @ 020A9230
    .word    0xE3A00000          @ 020A9234
    .word    0xE5881000          @ 020A9238
    .word    0xE59D1000          @ 020A923C
    .word    0xE28DD01C          @ 020A9240
    .word    0xE5911004          @ 020A9244
    .word    0xE5881004          @ 020A9248
    .word    0xE8BD8FF0          @ 020A924C
    .word    0xE3150001          @ 020A9250
    .word    0xE3A00000          @ 020A9254
    .word    0x0A000018          @ 020A9258
    .word    0xE59D0004          @ 020A925C
    .word    0xE3500008          @ 020A9260
    .word    0xBA00000A          @ 020A9264
    .word    0xE59D0018          @ 020A9268
    .word    0xE3500000          @ 020A926C
    .word    0x05981000          @ 020A9270
    .word    0x059D0044          @ 020A9274
    .word    0x00810000          @ 020A9278
    .word    0x05880000          @ 020A927C
    .word    0xE5981004          @ 020A9280
    .word    0xE59D0048          @ 020A9284
    .word    0xE0810000          @ 020A9288
    .word    0xE5880004          @ 020A928C
    .word    0xEA000009          @ 020A9290
    .word    0xE59D0018          @ 020A9294
    .word    0xE3500000          @ 020A9298
    .word    0x05981000          @ 020A929C
    .word    0x059D0044          @ 020A92A0
    .word    0x00810000          @ 020A92A4
    .word    0x05880000          @ 020A92A8
    .word    0x15981004          @ 020A92AC
    .word    0x159D0048          @ 020A92B0
    .word    0x10810000          @ 020A92B4
    .word    0x15880004          @ 020A92B8
    .word    0xE3A00001          @ 020A92BC
    .word    0xE3150002          @ 020A92C0
    .word    0x0A000018          @ 020A92C4
    .word    0xE59D0004          @ 020A92C8
    .word    0xE3500008          @ 020A92CC
    .word    0xBA00000A          @ 020A92D0
    .word    0xE59D0018          @ 020A92D4
    .word    0xE3500000          @ 020A92D8
    .word    0x05981000          @ 020A92DC
    .word    0x059D0044          @ 020A92E0
    .word    0x00810000          @ 020A92E4
    .word    0x05880000          @ 020A92E8
    .word    0xE5981004          @ 020A92EC
    .word    0xE59D0048          @ 020A92F0
    .word    0xE0410000          @ 020A92F4
    .word    0xE5880004          @ 020A92F8
    .word    0xEA000009          @ 020A92FC
    .word    0xE59D0018          @ 020A9300
    .word    0xE3500000          @ 020A9304
    .word    0x05981000          @ 020A9308
    .word    0x059D0044          @ 020A930C
    .word    0x00810000          @ 020A9310
    .word    0x05880000          @ 020A9314
    .word    0x15981004          @ 020A9318
    .word    0x159D0048          @ 020A931C
    .word    0x10410000          @ 020A9320
    .word    0x15880004          @ 020A9324
    .word    0xE3A00001          @ 020A9328
    .word    0xE3150004          @ 020A932C
    .word    0x0A000018          @ 020A9330
    .word    0xE59D0004          @ 020A9334
    .word    0xE3500008          @ 020A9338
    .word    0xBA00000A          @ 020A933C
    .word    0xE59D0018          @ 020A9340
    .word    0xE3500000          @ 020A9344
    .word    0x05981000          @ 020A9348
loc_020A934C:
    lsls     r4, r0, #1               @ 020A934C 4400
    lsls     r5, r3, #0x16            @ 020A934E 9d05
    movs     r0, r0                   @ 020A9350 0000
    lsls     r1, r0, #1               @ 020A9352 4100
    movs     r0, r0                   @ 020A9354 0000
    lsls     r0, r1, #0x16            @ 020A9356 8805
    asrs     r4, r0, #0x20            @ 020A9358 0410
    b        loc_020A8E8E             @ 020A935A 98e5
    .word    0xE59D0048          @ 020A935C
    .word    0xE0810000          @ 020A9360
    .word    0xE5880004          @ 020A9364
    .word    0xEA000009          @ 020A9368
    .word    0xE59D0018          @ 020A936C
    .word    0xE3500000          @ 020A9370
    .word    0x05981000          @ 020A9374
    .word    0x059D0044          @ 020A9378
    .word    0x00410000          @ 020A937C
    .word    0x05880000          @ 020A9380
    .word    0x15981004          @ 020A9384
    .word    0x159D0048          @ 020A9388
    .word    0x10810000          @ 020A938C
    .word    0x15880004          @ 020A9390
    .word    0xE3A00001          @ 020A9394
    .word    0xE3150008          @ 020A9398
    .word    0x028DD01C          @ 020A939C
    .word    0x08BD8FF0          @ 020A93A0
    .word    0xE59D0004          @ 020A93A4
    .word    0xE3500008          @ 020A93A8
    .word    0xBA00000A          @ 020A93AC
    .word    0xE59D0018          @ 020A93B0
    .word    0xE3500000          @ 020A93B4
    .word    0x05981000          @ 020A93B8
    .word    0x059D0044          @ 020A93BC
    .word    0x00410000          @ 020A93C0
    .word    0x05880000          @ 020A93C4
    .word    0xE5981004          @ 020A93C8
    .word    0xE59D0048          @ 020A93CC
    .word    0xE0410000          @ 020A93D0
    .word    0xE5880004          @ 020A93D4
    .word    0xEA000009          @ 020A93D8
    .word    0xE59D0018          @ 020A93DC
    .word    0xE3500000          @ 020A93E0
    .word    0x05981000          @ 020A93E4
    .word    0x059D0044          @ 020A93E8
    .word    0x00410000          @ 020A93EC
    .word    0x05880000          @ 020A93F0
    .word    0x15981004          @ 020A93F4
    .word    0x159D0048          @ 020A93F8
    .word    0x10410000          @ 020A93FC
    .word    0x15880004          @ 020A9400
    .word    0xE3A00001          @ 020A9404
    .word    0xE28DD01C          @ 020A9408
    .word    0xE8BD8FF0          @ 020A940C

@ ======================================================================
@ sub_020A9410  [arm]  addr=0x020A9410 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A9410:
    .arm
    ldr      r0, [pc, #0xc]           @ 020A9410 0c009fe5
    ldr      ip, [pc, #0xc]           @ 020A9414 0cc09fe5 | func pointer
    mov      r1, #0                   @ 020A9418 0010a0e3
    mov      r2, #0x88                @ 020A941C 8820a0e3
    bx       ip                       @ 020A9420 1cff2fe1
    .word    0x02236168          @ 020A9424
    .word    0x02007F88          @ 020A9428 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_020A942C  [arm]  addr=0x020A942C size=0x268  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0207D218, sub_0207D258, heap_alloc, alloc_count_inc, sub_0207B55C, sub_0207EF00, sub_0207FC98, sub_0207FE74 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A942C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020A942C f0412de9
    sub      sp, sp, #0x10            @ 020A9430 10d04de2
    ldr      r4, [pc, #0x250]         @ 020A9434 50429fe5
    mov      r3, #0x44                @ 020A9438 4430a0e3
    mla      r5, r0, r3, r4           @ 020A943C 904325e0
    ldr      r3, [r5, #0x18]          @ 020A9440 183095e5
    mov      r7, r1                   @ 020A9444 0170a0e1
    cmp      r3, #0                   @ 020A9448 000053e3
    mov      r4, #0                   @ 020A944C 0040a0e3
    mov      r6, r2                   @ 020A9450 0260a0e1
    addne    sp, sp, #0x10            @ 020A9454 10d08d12
    movne    r0, r4                   @ 020A9458 0400a011
    popne    {r4, r5, r6, r7, r8, pc} @ 020A945C f081bd18
    ldr      r1, [r6, #0x2c]          @ 020A9460 2c1096e5
    str      r0, [r5]                 @ 020A9464 000085e5
    ldr      r0, [r6, #0x30]          @ 020A9468 300096e5
    strh     r1, [r5, #4]             @ 020A946C b410c5e1
    strh     r0, [r5, #6]             @ 020A9470 b600c5e1
    ldrsh    r2, [r5, #4]             @ 020A9474 f420d5e1
    ldrsh    r3, [r5, #6]             @ 020A9478 f630d5e1
    strh     r4, [sp, #8]             @ 020A947C b840cde1
    asr      r1, r2, #2               @ 020A9480 4211a0e1
    asr      r0, r3, #2               @ 020A9484 4301a0e1
    add      r1, r2, r1, lsr #29      @ 020A9488 a11e82e0
    ldr      r2, [r6, #4]             @ 020A948C 042096e5
    add      r0, r3, r0, lsr #29      @ 020A9490 a00e83e0
    asr      r3, r0, #3               @ 020A9494 c031a0e1
    asr      r0, r1, #3               @ 020A9498 c101a0e1
    cmp      r2, #0                   @ 020A949C 000052e3
    streq    r4, [r5, #8]             @ 020A94A0 08408505
    strh     r4, [sp, #0xa]           @ 020A94A4 ba40cde1
    strh     r0, [sp, #0xc]           @ 020A94A8 bc00cde1
    strh     r3, [sp, #0xe]           @ 020A94AC be30cde1
    streq    r4, [r5, #0x10]          @ 020A94B0 10408505
    beq      loc_020A953C             @ 020A94B4 2000000a
    ldrh     r0, [sp, #0xc]           @ 020A94B8 bc00dde1
    ldrh     r1, [sp, #0xe]           @ 020A94BC be10dde1
    mov      r2, r4                   @ 020A94C0 0420a0e1
    mov      r3, r4                   @ 020A94C4 0430a0e1
    bl       sub_0207D218             @ 020A94C8 524fffeb
    str      r0, [r5, #8]             @ 020A94CC 080085e5
    str      r4, [sp]                 @ 020A94D0 00408de5
    str      r4, [sp, #4]             @ 020A94D4 04408de5
    ldr      r0, [r6, #4]             @ 020A94D8 040096e5
    ldr      r2, [r5, #8]             @ 020A94DC 082095e5
    add      r1, sp, #8               @ 020A94E0 08108de2
    mov      r3, r4                   @ 020A94E4 0430a0e1
    bl       sub_0207D258             @ 020A94E8 5a4fffeb
    ldr      r0, [pc, #0x19c]         @ 020A94EC 9c019fe5
    mov      r1, #0x1000              @ 020A94F0 011aa0e3
    ldr      r0, [r0]                 @ 020A94F4 000090e5
    mov      r2, #4                   @ 020A94F8 0420a0e3
    bl       heap_alloc               @ 020A94FC 72fcfdeb
    movs     r8, r0                   @ 020A9500 0080b0e1
    beq      loc_020A950C             @ 020A9504 0000000a
    bl       alloc_count_inc          @ 020A9508 0243ffeb
loc_020A950C:
    ldr      r2, [r6, #0xc]           @ 020A950C 0c2096e5
    str      r8, [r5, #0x10]          @ 020A9510 108085e5
    ldr      r0, [r2, #0x10]          @ 020A9514 100092e5
    mov      r1, #2                   @ 020A9518 0210a0e3
    str      r0, [sp]                 @ 020A951C 00008de5
    ldr      r0, [r5]                 @ 020A9520 000095e5
    ldr      r3, [r2, #0x14]          @ 020A9524 143092e5
    mov      r2, #0                   @ 020A9528 0020a0e3
    bl       sub_0207B55C             @ 020A952C 0a48ffeb
    ldr      r0, [r5, #0x18]          @ 020A9530 180095e5
    orr      r0, r0, #4               @ 020A9534 040080e3
    str      r0, [r5, #0x18]          @ 020A9538 180085e5
loc_020A953C:
    ldr      r0, [r6, #0x14]          @ 020A953C 140096e5
    cmp      r0, #0                   @ 020A9540 000050e3
    streq    r4, [r5, #0xc]           @ 020A9544 0c408505
    streq    r4, [r5, #0x14]          @ 020A9548 14408505
    beq      loc_020A95D4             @ 020A954C 2000000a
    ldrh     r0, [sp, #0xc]           @ 020A9550 bc00dde1
    ldrh     r1, [sp, #0xe]           @ 020A9554 be10dde1
    mov      r2, r4                   @ 020A9558 0420a0e1
    mov      r3, r4                   @ 020A955C 0430a0e1
    bl       sub_0207D218             @ 020A9560 2c4fffeb
    str      r0, [r5, #0xc]           @ 020A9564 0c0085e5
    str      r4, [sp]                 @ 020A9568 00408de5
    str      r4, [sp, #4]             @ 020A956C 04408de5
    ldr      r0, [r6, #0x14]          @ 020A9570 140096e5
    ldr      r2, [r5, #0xc]           @ 020A9574 0c2095e5
    add      r1, sp, #8               @ 020A9578 08108de2
    mov      r3, r4                   @ 020A957C 0430a0e1
    bl       sub_0207D258             @ 020A9580 344fffeb
    ldr      r0, [pc, #0x104]         @ 020A9584 04019fe5
    mov      r1, #0x1000              @ 020A9588 011aa0e3
    ldr      r0, [r0]                 @ 020A958C 000090e5
    mov      r2, #4                   @ 020A9590 0420a0e3
    bl       heap_alloc               @ 020A9594 4cfcfdeb
    movs     r8, r0                   @ 020A9598 0080b0e1
    beq      loc_020A95A4             @ 020A959C 0000000a
    bl       alloc_count_inc          @ 020A95A0 dc42ffeb
loc_020A95A4:
    ldr      r2, [r6, #0x1c]          @ 020A95A4 1c2096e5
    str      r8, [r5, #0x14]          @ 020A95A8 148085e5
    ldr      r0, [r2, #0x10]          @ 020A95AC 100092e5
    mov      r1, #3                   @ 020A95B0 0310a0e3
    str      r0, [sp]                 @ 020A95B4 00008de5
    ldr      r0, [r5]                 @ 020A95B8 000095e5
    ldr      r3, [r2, #0x14]          @ 020A95BC 143092e5
    mov      r2, #0                   @ 020A95C0 0020a0e3
    bl       sub_0207B55C             @ 020A95C4 e447ffeb
    ldr      r0, [r5, #0x18]          @ 020A95C8 180095e5
    orr      r0, r0, #8               @ 020A95CC 080080e3
    str      r0, [r5, #0x18]          @ 020A95D0 180085e5
loc_020A95D4:
    ldr      r0, [r5]                 @ 020A95D4 000095e5
    ldr      r2, [r6, #0x24]          @ 020A95D8 242096e5
    ldr      r3, [r6, #0x28]          @ 020A95DC 283096e5
    mov      r1, r4                   @ 020A95E0 0410a0e1
    bl       sub_0207EF00             @ 020A95E4 4556ffeb
    ldrsb    r0, [r7, #8]             @ 020A95E8 d800d7e1
    mov      r2, #1                   @ 020A95EC 0120a0e3
    cmp      r0, #0                   @ 020A95F0 000050e3
    bne      loc_020A9610             @ 020A95F4 0500001a
    mov      r0, #3                   @ 020A95F8 0300a0e3
    str      r0, [sp]                 @ 020A95FC 00008de5
    ldr      r0, [r5]                 @ 020A9600 000095e5
    mov      r1, r4                   @ 020A9604 0410a0e1
    mov      r3, #2                   @ 020A9608 0230a0e3
    b        loc_020A9624             @ 020A960C 040000ea
loc_020A9610:
    mov      r0, #2                   @ 020A9610 0200a0e3
    str      r0, [sp]                 @ 020A9614 00008de5
    ldr      r0, [r5]                 @ 020A9618 000095e5
    mov      r1, r4                   @ 020A961C 0410a0e1
    mov      r3, #3                   @ 020A9620 0330a0e3
loc_020A9624:
    bl       sub_0207FC98             @ 020A9624 9b59ffeb
    ldrsh    r2, [r7, #0xa]           @ 020A9628 fa20d7e1
    cmp      r2, #0x64                @ 020A962C 640052e3
    bge      loc_020A9658             @ 020A9630 080000aa
    ldrsb    r0, [r7, #8]             @ 020A9634 d800d7e1
    cmp      r0, #0                   @ 020A9638 000050e3
    ldr      r0, [r5]                 @ 020A963C 000095e5
    bne      loc_020A9650             @ 020A9640 0200001a
    mov      r1, #4                   @ 020A9644 0410a0e3
loc_020A9648:
    bl       sub_0207FE74             @ 020A9648 095affeb
    b        loc_020A9660             @ 020A964C 030000ea
loc_020A9650:
    mov      r1, #8                   @ 020A9650 0810a0e3
    b        loc_020A9648             @ 020A9654 fbffffea
loc_020A9658:
    ldr      r0, [r5]                 @ 020A9658 000095e5
    bl       sub_0207FF4C             @ 020A965C 3a5affeb
loc_020A9660:
    strh     r4, [r5, #0x1c]          @ 020A9660 bc41c5e1
    strh     r4, [r5, #0x1e]          @ 020A9664 be41c5e1
    ldr      r1, [r5, #0x18]          @ 020A9668 181095e5
    mov      r0, r5                   @ 020A966C 0500a0e1
    orr      r2, r1, #1               @ 020A9670 012081e3
    mov      r1, r7                   @ 020A9674 0710a0e1
    str      r2, [r5, #0x18]          @ 020A9678 182085e5
    bl       sub_020A9BA8             @ 020A967C 490100eb
    mov      r0, r5                   @ 020A9680 0500a0e1
    add      sp, sp, #0x10            @ 020A9684 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020A9688 f081bde8
    .word    0x02236168          @ 020A968C
    .word    0x02173614          @ 020A9690

@ ======================================================================
@ sub_020A9694  [arm]  addr=0x020A9694 size=0x154  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A9694:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020A9694 f8402de9
    ldr      r4, [pc, #0x140]         @ 020A9698 40419fe5
    mov      r3, #0x44                @ 020A969C 4430a0e3
    mla      r4, r0, r3, r4           @ 020A96A0 904324e0
    ldr      r3, [r4, #0x18]          @ 020A96A4 183094e5
    mov      r5, r1                   @ 020A96A8 0150a0e1
    mov      r6, #0                   @ 020A96AC 0060a0e3
    cmp      r3, #0                   @ 020A96B0 000053e3
    movne    r0, r6                   @ 020A96B4 0600a011
    popne    {r3, r4, r5, r6, r7, pc} @ 020A96B8 f880bd18
    cmp      r5, #0                   @ 020A96BC 000055e3
    cmpeq    r2, #0                   @ 020A96C0 00005203
    moveq    r0, r6                   @ 020A96C4 0600a001
    popeq    {r3, r4, r5, r6, r7, pc} @ 020A96C8 f880bd08
    cmp      r5, #0                   @ 020A96CC 000055e3
    cmpne    r2, #0                   @ 020A96D0 00005213
    beq      loc_020A96F8             @ 020A96D4 0700000a
    ldrh     r3, [r5]                 @ 020A96D8 b030d5e1
    ldrh     r1, [r2]                 @ 020A96DC b010d2e1
    cmp      r3, r1                   @ 020A96E0 010053e1
    .thumb
loc_020A96E4:
    adds     r0, #0xb2                @ 020A96E4 b230
    lsls     r5, r2, #7               @ 020A96E6 d501
    asrs     r2, r6, #2               @ 020A96E8 b210
    lsls     r2, r2, #7               @ 020A96EA d201
    movs     r1, r0                   @ 020A96EC 0100
    lsls     r3, r2, #5               @ 020A96EE 5301
    movs     r0, r0                   @ 020A96F0 0000
    asrs     r0, r4, #0xe             @ 020A96F2 a013
    strh     r0, [r7, #6]             @ 020A96F4 f880
    adds     r5, r7, r2               @ 020A96F6 bd18
loc_020A96F8:
    movs     r0, r0                   @ 020A96F8 0000
    b        loc_020A9206             @ 020A96FA 84e5
    .word    0xE3550000          @ 020A96FC
    .word    0x11D500B0          @ 020A9700
    .word    0x11A00180          @ 020A9704
    .word    0x11C400B4          @ 020A9708
    .word    0x11D500B2          @ 020A970C
    .word    0x01D200B0          @ 020A9710
    .word    0x01A00180          @ 020A9714
    .word    0x01C400B4          @ 020A9718
    .word    0x01D200B2          @ 020A971C
    .word    0xE3520000          @ 020A9720
    .word    0xE1A00180          @ 020A9724
    .word    0xE1C400B6          @ 020A9728
    .word    0xE5846008          @ 020A972C
    .word    0xE5846010          @ 020A9730
    .word    0x0A00000C          @ 020A9734
    .word    0xE59F00A4          @ 020A9738
    .word    0xE5842008          @ 020A973C
    .word    0xE5900000          @ 020A9740
    .word    0xE3A01A01          @ 020A9744
    .word    0xE3A02004          @ 020A9748
    .word    0xEBFDFBDE          @ 020A974C
    .word    0xE1B07000          @ 020A9750
    .word    0x0A000000          @ 020A9754
    .word    0xEBFF426E          @ 020A9758
    .word    0xE5847010          @ 020A975C
    .word    0xE5940018          @ 020A9760
    .word    0xE3800004          @ 020A9764
    .word    0xE5840018          @ 020A9768
    .word    0xE584600C          @ 020A976C
    .word    0xE5846014          @ 020A9770
    .word    0xE3550000          @ 020A9774
    .word    0x0A00000C          @ 020A9778
    .word    0xE59F0060          @ 020A977C
    .word    0xE3A01A01          @ 020A9780
    .word    0xE5900000          @ 020A9784
    .word    0xE3A02004          @ 020A9788
    .word    0xE584500C          @ 020A978C
    .word    0xEBFDFBCD          @ 020A9790
loc_020A9794:
    str      r0, [r0, r0]             @ 020A9794 0050
    b        loc_020A9AFA             @ 020A9796 b0e1
    .word    0x0A000000          @ 020A9798
    .word    0xEBFF425D          @ 020A979C
    .word    0xE5845014          @ 020A97A0
    .word    0xE5940018          @ 020A97A4
    .word    0xE3800008          @ 020A97A8
    .word    0xE5840018          @ 020A97AC
    .word    0xE5940000          @ 020A97B0
    .word    0xEBFF59E4          @ 020A97B4
    .word    0xE3A01000          @ 020A97B8
    .word    0xE1C411BC          @ 020A97BC
    .word    0xE1A00004          @ 020A97C0
    .word    0xE1C411BE          @ 020A97C4
    .word    0xEB0000F6          @ 020A97C8
    .word    0xE5941018          @ 020A97CC
    .word    0xE1A00004          @ 020A97D0
    .word    0xE3811212          @ 020A97D4
    .word    0xE5841018          @ 020A97D8
    .word    0xE8BD80F8          @ 020A97DC
    .word    0x02236168          @ 020A97E0
    .word    0x02173614          @ 020A97E4

@ ======================================================================
@ sub_020A97E8  [thumb]  addr=0x020A97E8 size=0x188  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A97E8:
    .thumb
    lsrs     r0, r6                   @ 020A97E8 f040
    .hword   0xE92D              @ 020A97EA
    .word    0xE24DD00C          @ 020A97EC
    .word    0xE1A05000          @ 020A97F0
    .word    0xE5951018          @ 020A97F4
    .word    0xE3A04000          @ 020A97F8
    .word    0xE3510000          @ 020A97FC
    .word    0x028DD00C          @ 020A9800
    .word    0x08BD80F0          @ 020A9804
    .word    0xEB000130          @ 020A9808
    .word    0xE5951018          @ 020A980C
    .word    0xE3110004          @ 020A9810
    .word    0x0A000025          @ 020A9814
    .word    0xE5950008          @ 020A9818
    .word    0xE3500000          @ 020A981C
    .word    0x0A000003          @ 020A9820
    .word    0xE3110202          @ 020A9824
    .word    0x1A000001          @ 020A9828
    .word    0xEBFF4E7E          @ 020A982C
    .word    0xE5854008          @ 020A9830
    .word    0xE5956010          @ 020A9834
    .word    0xE3560000          @ 020A9838
    .word    0x0A000006          @ 020A983C
    .word    0x0A000000          @ 020A9840
    .word    0xEBFF4239          @ 020A9844
    .word    0xE59F011C          @ 020A9848
    .word    0xE1A01006          @ 020A984C
    .word    0xE5900000          @ 020A9850
    .word    0xEBFDFBA8          @ 020A9854
    .word    0xE5854010          @ 020A9858
    .word    0xE3A07020          @ 020A985C
    .word    0xE58D7000          @ 020A9860
    .word    0xE3A06002          @ 020A9864
    .word    0xE5950000          @ 020A9868
    .word    0xE1A01006          @ 020A986C
    .word    0xE1A02004          @ 020A9870
    .word    0xE1A03004          @ 020A9874
    .word    0xEBFF47CC          @ 020A9878
    .word    0xE3A00040          @ 020A987C
    .word    0xE88D0081          @ 020A9880
    .word    0xE58D4008          @ 020A9884
    .word    0xE5950000          @ 020A9888
    .word    0xE1A01006          @ 020A988C
    .word    0xE1A02004          @ 020A9890
    .word    0xE1A03004          @ 020A9894
    .word    0xEBFF4F15          @ 020A9898
    .word    0xE5950000          @ 020A989C
    .word    0xE1A01006          @ 020A98A0
    .word    0xE1A02004          @ 020A98A4
    .word    0xE1A03004          @ 020A98A8
    .word    0xEBFF58A7          @ 020A98AC
    .word    0xE5951018          @ 020A98B0
    .word    0xE3110008          @ 020A98B4
    .word    0x0A000025          @ 020A98B8
    .word    0xE595000C          @ 020A98BC
    .word    0xE3500000          @ 020A98C0
    .word    0x0A000003          @ 020A98C4
    .word    0xE3110202          @ 020A98C8
    .word    0x1A000001          @ 020A98CC
    .word    0xEBFF4E55          @ 020A98D0
    .word    0xE585400C          @ 020A98D4
    .word    0xE5956014          @ 020A98D8
    .word    0xE3560000          @ 020A98DC
    .word    0x0A000006          @ 020A98E0
    .word    0x0A000000          @ 020A98E4
    .word    0xEBFF4210          @ 020A98E8
    .word    0xE59F0078          @ 020A98EC
    .word    0xE1A01006          @ 020A98F0
    .word    0xE5900000          @ 020A98F4
    .word    0xEBFDFB7F          @ 020A98F8
    .word    0xE5854014          @ 020A98FC
loc_020A9900:
    strb     r0, [r4]                 @ 020A9900 2070
    b        loc_020AA046             @ 020A9902 a0e3
    .word    0xE58D7000          @ 020A9904
    .word    0xE3A06003          @ 020A9908
    .word    0xE5950000          @ 020A990C
    .word    0xE1A01006          @ 020A9910
    .word    0xE1A02004          @ 020A9914
    .word    0xE1A03004          @ 020A9918
    .word    0xEBFF47A3          @ 020A991C
    .word    0xE3A00040          @ 020A9920
    .word    0xE88D0081          @ 020A9924
    .word    0xE58D4008          @ 020A9928
    .word    0xE5950000          @ 020A992C
    .word    0xE1A01006          @ 020A9930
    .word    0xE1A02004          @ 020A9934
    .word    0xE1A03004          @ 020A9938
    .word    0xEBFF4EEC          @ 020A993C
    .word    0xE5950000          @ 020A9940
    .word    0xE1A02004          @ 020A9944
    .hword   0x3004              @ 020A9948
loc_020A994A:
    b        loc_020A9C8E             @ 020A994A a0e1
    .word    0xE3A01002          @ 020A994C
    .word    0xEBFF587E          @ 020A9950
    .word    0xE1A00005          @ 020A9954
    .word    0xE3A01000          @ 020A9958
    .word    0xE3A02044          @ 020A995C
    .word    0xEBFD7988          @ 020A9960
    .word    0xE28DD00C          @ 020A9964
    .word    0xE8BD80F0          @ 020A9968
    .word    0x02173614          @ 020A996C

@ ======================================================================
@ sub_020A9970  [arm]  addr=0x020A9970 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A99A4
@   - Called from 4 known site(s)
@ ======================================================================
sub_020A9970:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020A9970 f8412de9
    sub      sp, sp, #0xc             @ 020A9974 0cd04de2
    mov      r8, r0                   @ 020A9978 0080a0e1
    ldrsh    r1, [r8, #0x1c]          @ 020A997C fc11d8e1
    cmp      r1, #0                   @ 020A9980 000051e3
    blt      sub_020A99A4             @ 020A9984 060000ba
    asr      r0, r1, #2               @ 020A9988 4101a0e1
    lsr      r2, r1, #0x1f            @ 020A998C a12fa0e1
    add      r0, r1, r0, lsr #29      @ 020A9990 a00e81e0
    rsb      r1, r2, r1, lsl #29      @ 020A9994 811e62e0
    asr      r4, r0, #3               @ 020A9998 c041a0e1
    add      r6, r2, r1, ror #29      @ 020A999C e16e82e0
    b        loc_020A99CC             @ 020A99A0 090000ea

@ ======================================================================
@ sub_020A99A4  [arm]  addr=0x020A99A4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A99F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A99A4:
    .arm
    rsb      r3, r1, #0               @ 020A99A4 003061e2
    asr      r0, r3, #2               @ 020A99A8 4301a0e1
    add      r0, r3, r0, lsr #29      @ 020A99AC a00e83e0
    lsr      r1, r3, #0x1f            @ 020A99B0 a31fa0e1
    asr      r2, r0, #3               @ 020A99B4 c021a0e1
    rsb      r0, r1, r3, lsl #29      @ 020A99B8 830e61e0
    add      r2, r2, #1               @ 020A99BC 012082e2
    add      r0, r1, r0, ror #29      @ 020A99C0 e00e81e0
    rsb      r4, r2, #0               @ 020A99C4 004062e2
    rsb      r6, r0, #7               @ 020A99C8 076060e2
loc_020A99CC:
    ldrsh    r1, [r8, #0x1e]          @ 020A99CC fe11d8e1
    cmp      r1, #0                   @ 020A99D0 000051e3
    blt      sub_020A99F4             @ 020A99D4 060000ba
    asr      r0, r1, #2               @ 020A99D8 4101a0e1
    lsr      r2, r1, #0x1f            @ 020A99DC a12fa0e1
    add      r0, r1, r0, lsr #29      @ 020A99E0 a00e81e0
    rsb      r1, r2, r1, lsl #29      @ 020A99E4 811e62e0
    asr      r5, r0, #3               @ 020A99E8 c051a0e1
    add      r7, r2, r1, ror #29      @ 020A99EC e17e82e0
    b        loc_020A9A1C             @ 020A99F0 090000ea

@ ======================================================================
@ sub_020A99F4  [arm]  addr=0x020A99F4 size=0x1B4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A9D0C, sub_0207B604, gfx_draw_clipped, sub_0207FB50
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A99F4:
    .arm
    rsb      r3, r1, #0               @ 020A99F4 003061e2
    asr      r0, r3, #2               @ 020A99F8 4301a0e1
    add      r0, r3, r0, lsr #29      @ 020A99FC a00e83e0
    lsr      r1, r3, #0x1f            @ 020A9A00 a31fa0e1
    asr      r2, r0, #3               @ 020A9A04 c021a0e1
    rsb      r0, r1, r3, lsl #29      @ 020A9A08 830e61e0
    add      r2, r2, #1               @ 020A9A0C 012082e2
    add      r0, r1, r0, ror #29      @ 020A9A10 e00e81e0
    rsb      r5, r2, #0               @ 020A9A14 005062e2
    rsb      r7, r0, #7               @ 020A9A18 077060e2
loc_020A9A1C:
    ldr      r0, [r8, #8]             @ 020A9A1C 080098e5
    cmp      r0, #0                   @ 020A9A20 000050e3
    beq      loc_020A9AD8             @ 020A9A24 2b00000a
    ldr      r1, [r8, #0x18]          @ 020A9A28 181098e5
    tst      r1, #0x40000000          @ 020A9A2C 010111e3
    bne      loc_020A9AA0             @ 020A9A30 1a00001a
    ldrsh    ip, [r8, #4]             @ 020A9A34 f4c0d8e1
    lsl      r2, r4, #0x10            @ 020A9A38 0428a0e1
    lsl      r3, r5, #0x10            @ 020A9A3C 0538a0e1
    asr      r1, ip, #2               @ 020A9A40 4c11a0e1
    add      r1, ip, r1, lsr #29      @ 020A9A44 a11e8ce0
    lsl      r1, r1, #0xd             @ 020A9A48 8116a0e1
    lsr      r1, r1, #0x10            @ 020A9A4C 2118a0e1
    str      r1, [sp]                 @ 020A9A50 00108de5
    ldrsh    ip, [r8, #6]             @ 020A9A54 f6c0d8e1
    add      r0, r0, #0xc             @ 020A9A58 0c0080e2
    asr      r2, r2, #0x10            @ 020A9A5C 4228a0e1
    asr      r1, ip, #2               @ 020A9A60 4c11a0e1
    add      r1, ip, r1, lsr #29      @ 020A9A64 a11e8ce0
    lsl      r1, r1, #0xd             @ 020A9A68 8116a0e1
    lsr      r1, r1, #0x10            @ 020A9A6C 2118a0e1
    str      r1, [sp, #4]             @ 020A9A70 04108de5
    ldr      r1, [r8, #0x10]          @ 020A9A74 101098e5
    asr      r3, r3, #0x10            @ 020A9A78 4338a0e1
    bl       sub_020A9D0C             @ 020A9A7C a20000eb
    mov      r0, #0x1000              @ 020A9A80 010aa0e3
    str      r0, [sp]                 @ 020A9A84 00008de5
    ldr      r0, [r8]                 @ 020A9A88 000098e5
    ldr      r3, [r8, #0x10]          @ 020A9A8C 103098e5
    mov      r1, #2                   @ 020A9A90 0210a0e3
    mov      r2, #0                   @ 020A9A94 0020a0e3
    bl       sub_0207B604             @ 020A9A98 d946ffeb
    b        loc_020A9AC4             @ 020A9A9C 080000ea
loc_020A9AA0:
    mov      r0, #0x40                @ 020A9AA0 4000a0e3
    str      r0, [sp]                 @ 020A9AA4 00008de5
    mov      r2, #0                   @ 020A9AA8 0020a0e3
    mov      r0, #0x20                @ 020A9AAC 2000a0e3
    stmib    sp, {r0, r2}             @ 020A9AB0 05008de9
    ldr      r0, [r8]                 @ 020A9AB4 000098e5
    mov      r3, r2                   @ 020A9AB8 0230a0e1
    mov      r1, #2                   @ 020A9ABC 0210a0e3
    bl       gfx_draw_clipped         @ 020A9AC0 8b4effeb
loc_020A9AC4:
    ldr      r0, [r8]                 @ 020A9AC4 000098e5
    mov      r2, r6                   @ 020A9AC8 0620a0e1
    mov      r3, r7                   @ 020A9ACC 0730a0e1
    mov      r1, #2                   @ 020A9AD0 0210a0e3
    bl       sub_0207FB50             @ 020A9AD4 1d58ffeb
loc_020A9AD8:
    ldr      r0, [r8, #0xc]           @ 020A9AD8 0c0098e5
    cmp      r0, #0                   @ 020A9ADC 000050e3
    beq      loc_020A9B94             @ 020A9AE0 2b00000a
    ldr      r1, [r8, #0x18]          @ 020A9AE4 181098e5
    tst      r1, #0x80000000          @ 020A9AE8 020111e3
    bne      loc_020A9B5C             @ 020A9AEC 1a00001a
    ldrsh    ip, [r8, #4]             @ 020A9AF0 f4c0d8e1
    lsl      r2, r4, #0x10            @ 020A9AF4 0428a0e1
    lsl      r3, r5, #0x10            @ 020A9AF8 0538a0e1
    asr      r1, ip, #2               @ 020A9AFC 4c11a0e1
    add      r1, ip, r1, lsr #29      @ 020A9B00 a11e8ce0
    lsl      r1, r1, #0xd             @ 020A9B04 8116a0e1
    lsr      r1, r1, #0x10            @ 020A9B08 2118a0e1
    str      r1, [sp]                 @ 020A9B0C 00108de5
    ldrsh    r4, [r8, #6]             @ 020A9B10 f640d8e1
    add      r0, r0, #0xc             @ 020A9B14 0c0080e2
    asr      r2, r2, #0x10            @ 020A9B18 4228a0e1
    asr      r1, r4, #2               @ 020A9B1C 4411a0e1
    add      r1, r4, r1, lsr #29      @ 020A9B20 a11e84e0
    lsl      r1, r1, #0xd             @ 020A9B24 8116a0e1
    lsr      r1, r1, #0x10            @ 020A9B28 2118a0e1
    str      r1, [sp, #4]             @ 020A9B2C 04108de5
    ldr      r1, [r8, #0x14]          @ 020A9B30 141098e5
    asr      r3, r3, #0x10            @ 020A9B34 4338a0e1
    bl       sub_020A9D0C             @ 020A9B38 730000eb
    mov      r0, #0x1000              @ 020A9B3C 010aa0e3
    str      r0, [sp]                 @ 020A9B40 00008de5
    ldr      r0, [r8]                 @ 020A9B44 000098e5
    ldr      r3, [r8, #0x14]          @ 020A9B48 143098e5
    mov      r1, #3                   @ 020A9B4C 0310a0e3
    mov      r2, #0                   @ 020A9B50 0020a0e3
    bl       sub_0207B604             @ 020A9B54 aa46ffeb
    b        loc_020A9B80             @ 020A9B58 080000ea
loc_020A9B5C:
    mov      r0, #0x40                @ 020A9B5C 4000a0e3
    str      r0, [sp]                 @ 020A9B60 00008de5
    mov      r2, #0                   @ 020A9B64 0020a0e3
    mov      r0, #0x20                @ 020A9B68 2000a0e3
    stmib    sp, {r0, r2}             @ 020A9B6C 05008de9
    ldr      r0, [r8]                 @ 020A9B70 000098e5
    mov      r3, r2                   @ 020A9B74 0230a0e1
    mov      r1, #3                   @ 020A9B78 0310a0e3
    bl       gfx_draw_clipped         @ 020A9B7C 5c4effeb
loc_020A9B80:
    ldr      r0, [r8]                 @ 020A9B80 000098e5
    mov      r2, r6                   @ 020A9B84 0620a0e1
    mov      r3, r7                   @ 020A9B88 0730a0e1
    mov      r1, #3                   @ 020A9B8C 0310a0e3
    bl       sub_0207FB50             @ 020A9B90 ee57ffeb
loc_020A9B94:
    ldr      r0, [r8, #0x18]          @ 020A9B94 180098e5
    orr      r0, r0, #2               @ 020A9B98 020080e3
    str      r0, [r8, #0x18]          @ 020A9B9C 180088e5
    add      sp, sp, #0xc             @ 020A9BA0 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020A9BA4 f881bde8

@ ======================================================================
@ sub_020A9BA8  [arm]  addr=0x020A9BA8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A9CA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9BA8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A9BA8 f84f2de9
    sub      sp, sp, #8               @ 020A9BAC 08d04de2
    movs     sb, r1                   @ 020A9BB0 0190b0e1
    ldrne    r8, [sb, #0x10]          @ 020A9BB4 10809915
    mov      r7, #0                   @ 020A9BB8 0070a0e3
    moveq    r8, r7                   @ 020A9BBC 0780a001
    mov      sl, r0                   @ 020A9BC0 00a0a0e1
    cmp      r8, #0                   @ 020A9BC4 000058e3
    mov      r6, #0                   @ 020A9BC8 0060a0e3
    ble      sub_020A9CA0             @ 020A9BCC 330000da
    mov      r0, #4                   @ 020A9BD0 0400a0e3
    orr      r5, r0, #2               @ 020A9BD4 025080e3
    mov      r4, r5                   @ 020A9BD8 0540a0e1
    mov      fp, r6                   @ 020A9BDC 06b0a0e1

@ ======================================================================
@ sub_020A9BE0  [arm]  addr=0x020A9BE0 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208AC90, sub_020A9BE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9BE0:
    .arm
    ldr      r1, [sb, #0x14]          @ 020A9BE0 141099e5
    lsl      r0, r6, #4               @ 020A9BE4 0602a0e1
    ldrsb    r0, [r1, r0]             @ 020A9BE8 d00091e1
    add      r1, r1, r6, lsl #4       @ 020A9BEC 061281e0
    cmp      r0, #0                   @ 020A9BF0 000050e3
    bne      loc_020A9C3C             @ 020A9BF4 1000001a
    ldr      r2, [sl]                 @ 020A9BF8 00209ae5
    ldrsb    r3, [r1, #4]             @ 020A9BFC d430d1e1
    cmp      r2, #1                   @ 020A9C00 010052e3
    ldrsb    r2, [r1, #2]             @ 020A9C04 d220d1e1
    lsl      r3, r3, #0xc             @ 020A9C08 0336a0e1
    mov      r0, #4                   @ 020A9C0C 0400a0e3
    str      r3, [sp]                 @ 020A9C10 00308de5
    ldrsb    lr, [r1, #1]             @ 020A9C14 d1e0d1e1
    ldrsb    ip, [r1, #3]             @ 020A9C18 d3c0d1e1
    ldrsb    r3, [r1, #8]             @ 020A9C1C d830d1e1
    lsl      r1, lr, #0x14            @ 020A9C20 0e1aa0e1
    add      r1, r2, r1, lsr #16      @ 020A9C24 211882e0
    sub      r2, ip, r2               @ 020A9C28 02204ce0
    moveq    r0, r5                   @ 020A9C2C 0500a001
    add      r2, r2, #1               @ 020A9C30 012082e2
    bl       sub_0208AC90             @ 020A9C34 1584ffeb
    b        loc_020A9C88             @ 020A9C38 120000ea
loc_020A9C3C:
    cmp      r0, #1                   @ 020A9C3C 010050e3
    bne      loc_020A9C94             @ 020A9C40 1300001a
    ldr      r2, [sl]                 @ 020A9C44 00209ae5
    mov      r0, #4                   @ 020A9C48 0400a0e3
    cmp      r2, #1                   @ 020A9C4C 010052e3
    ldrsb    r2, [r1, #2]             @ 020A9C50 d220d1e1
    moveq    r0, r4                   @ 020A9C54 0400a001
    str      fp, [sp]                 @ 020A9C58 00b08de5
    ldrsb    r3, [r1, #4]             @ 020A9C5C d430d1e1
    lsl      r3, r3, #0xc             @ 020A9C60 0336a0e1
    str      r3, [sp, #4]             @ 020A9C64 04308de5
    ldrsb    lr, [r1, #1]             @ 020A9C68 d1e0d1e1
    ldrsb    ip, [r1, #3]             @ 020A9C6C d3c0d1e1
    ldrsb    r3, [r1, #8]             @ 020A9C70 d830d1e1
    lsl      r1, lr, #0x14            @ 020A9C74 0e1aa0e1
    add      r1, r2, r1, lsr #16      @ 020A9C78 211882e0
    sub      r2, ip, r2               @ 020A9C7C 02204ce0
    add      r2, r2, #1               @ 020A9C80 012082e2
    .thumb
loc_020A9C84:
    strh     r5, [r5, #0x20]          @ 020A9C84 2d84
    .hword   0xEBFF              @ 020A9C86
    .arm
loc_020A9C88:
    add      r1, sl, r7, lsl #2       @ 020A9C88 07118ae0
    str      r0, [r1, #0x20]          @ 020A9C8C 200081e5
    add      r7, r7, #1               @ 020A9C90 017087e2
loc_020A9C94:
    add      r6, r6, #1               @ 020A9C94 016086e2
    cmp      r6, r8                   @ 020A9C98 080056e1
    blt      sub_020A9BE0             @ 020A9C9C cfffffba

@ ======================================================================
@ sub_020A9CA0  [arm]  addr=0x020A9CA0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9CA0:
    .arm
    cmp      r7, #8                   @ 020A9CA0 080057e3
    addge    sp, sp, #8               @ 020A9CA4 08d08da2
    str      r7, [sl, #0x40]          @ 020A9CA8 40708ae5
    popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A9CAC f88fbda8
    mov      r1, #0                   @ 020A9CB0 0010a0e3

@ ======================================================================
@ sub_020A9CB4  [arm]  addr=0x020A9CB4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A9CB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9CB4:
    .arm
    add      r0, sl, r7, lsl #2       @ 020A9CB4 07018ae0
    add      r7, r7, #1               @ 020A9CB8 017087e2
    str      r1, [r0, #0x20]          @ 020A9CBC 201080e5
    cmp      r7, #8                   @ 020A9CC0 080057e3
    blt      sub_020A9CB4             @ 020A9CC4 faffffba
    add      sp, sp, #8               @ 020A9CC8 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A9CCC f88fbde8

@ ======================================================================
@ sub_020A9CD0  [arm]  addr=0x020A9CD0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A9CD0:
    .arm
    push     {r4, r5, r6, lr}         @ 020A9CD0 70402de9
    mov      r5, #0                   @ 020A9CD4 0050a0e3
    mov      r6, r0                   @ 020A9CD8 0060a0e1
    mov      r4, r5                   @ 020A9CDC 0540a0e1

@ ======================================================================
@ sub_020A9CE0  [arm]  addr=0x020A9CE0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208AFC0, sub_020A9CE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9CE0:
    .arm
    add      r0, r6, r5, lsl #2       @ 020A9CE0 050186e0
    ldr      r0, [r0, #0x20]          @ 020A9CE4 200090e5
    cmp      r0, #0                   @ 020A9CE8 000050e3
    beq      loc_020A9CFC             @ 020A9CEC 0200000a
    bl       sub_0208AFC0             @ 020A9CF0 b284ffeb
    add      r0, r6, r5, lsl #2       @ 020A9CF4 050186e0
    str      r4, [r0, #0x20]          @ 020A9CF8 204080e5
loc_020A9CFC:
    add      r5, r5, #1               @ 020A9CFC 015085e2
    cmp      r5, #8                   @ 020A9D00 080055e3
    blt      sub_020A9CE0             @ 020A9D04 f5ffffba
    pop      {r4, r5, r6, pc}         @ 020A9D08 7080bde8

@ ======================================================================
@ sub_020A9D0C  [arm]  addr=0x020A9D0C size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9D0C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A9D0C f84f2de9
    sub      sp, sp, #0x10            @ 020A9D10 10d04de2
    add      r4, r2, #0x20            @ 020A9D14 204082e2
    str      r4, [sp, #4]             @ 020A9D18 04408de5
    lsl      r4, r4, #0x10            @ 020A9D1C 0448a0e1
    asr      r7, r4, #0x10            @ 020A9D20 4478a0e1
    add      r5, r3, #0x20            @ 020A9D24 205083e2
    lsl      r5, r5, #0x10            @ 020A9D28 0558a0e1
    mov      sb, #0                   @ 020A9D2C 0090a0e3
    str      r5, [sp, #0xc]           @ 020A9D30 0c508de5
    add      r4, r1, #0x800           @ 020A9D34 024b81e2
    add      r8, r7, #0x20            @ 020A9D38 208087e2
    ldrh     r5, [sp, #0x3c]          @ 020A9D3C bc53dde1
    ldrh     r6, [sp, #0x38]          @ 020A9D40 b863dde1
    str      sb, [sp, #8]             @ 020A9D44 08908de5
    b        loc_020A9E38             @ 020A9D48 3a0000ea

@ ======================================================================
@ sub_020A9D4C  [arm]  addr=0x020A9D4C size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9D4C:
    .arm
    mul      sb, r3, r6               @ 020A9D4C 930609e0
    mov      ip, #0                   @ 020A9D50 00c0a0e3
    str      sb, [sp]                 @ 020A9D54 00908de5
    mov      lr, r2                   @ 020A9D58 02e0a0e1
    add      sl, r0, sb, lsl #1       @ 020A9D5C 89a080e0
    mov      fp, ip                   @ 020A9D60 0cb0a0e1
    b        loc_020A9DA8             @ 020A9D64 0f0000ea

@ ======================================================================
@ sub_020A9D68  [arm]  addr=0x020A9D68 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020A9D88, sub_020A9D90
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9D68:
    .arm
    cmp      r3, #0                   @ 020A9D68 000053e3
    blt      thunk_020A9D88           @ 020A9D6C 050000ba
    cmp      r3, r5                   @ 020A9D70 050053e1
    bge      thunk_020A9D88           @ 020A9D74 030000aa
    cmp      lr, #0                   @ 020A9D78 00005ee3
    blt      thunk_020A9D88           @ 020A9D7C 010000ba
    cmp      lr, r6                   @ 020A9D80 06005ee1
    blt      sub_020A9D90             @ 020A9D84 010000ba

@ ======================================================================
@ thunk_020A9D88  [arm]  addr=0x020A9D88 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A9D88:
    .arm
    strh     fp, [r1]                 @ 020A9D88 b0b0c1e1
    b        loc_020A9D9C             @ 020A9D8C 020000ea

@ ======================================================================
@ sub_020A9D90  [arm]  addr=0x020A9D90 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A9D68
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9D90:
    .arm
    lsl      sb, lr, #1               @ 020A9D90 8e90a0e1
    ldrh     sb, [sb, sl]             @ 020A9D94 ba9099e1
    strh     sb, [r1]                 @ 020A9D98 b090c1e1
loc_020A9D9C:
    add      r1, r1, #2               @ 020A9D9C 021081e2
    add      ip, ip, #1               @ 020A9DA0 01c08ce2
    add      lr, lr, #1               @ 020A9DA4 01e08ee2
loc_020A9DA8:
    cmp      ip, #0x20                @ 020A9DA8 20005ce3
    bge      loc_020A9DB8             @ 020A9DAC 010000aa
    cmp      lr, r7                   @ 020A9DB0 07005ee1
    blt      sub_020A9D68             @ 020A9DB4 ebffffba
loc_020A9DB8:
    ldr      fp, [sp]                 @ 020A9DB8 00b09de5
    mov      sb, #0                   @ 020A9DBC 0090a0e3
    ldr      sl, [sp, #4]             @ 020A9DC0 04a09de5
    add      ip, r0, fp, lsl #1       @ 020A9DC4 8bc080e0
    mov      lr, sb                   @ 020A9DC8 09e0a0e1
    b        loc_020A9E10             @ 020A9DCC 0f0000ea

@ ======================================================================
@ sub_020A9DD0  [arm]  addr=0x020A9DD0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020A9DF0, sub_020A9DF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9DD0:
    .arm
    cmp      r3, #0                   @ 020A9DD0 000053e3
    blt      thunk_020A9DF0           @ 020A9DD4 050000ba
    cmp      r3, r5                   @ 020A9DD8 050053e1
    bge      thunk_020A9DF0           @ 020A9DDC 030000aa
    cmp      sl, #0                   @ 020A9DE0 00005ae3
    blt      thunk_020A9DF0           @ 020A9DE4 010000ba
    cmp      sl, r6                   @ 020A9DE8 06005ae1
    blt      sub_020A9DF8             @ 020A9DEC 010000ba

@ ======================================================================
@ thunk_020A9DF0  [arm]  addr=0x020A9DF0 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A9DF0:
    .arm
    strh     lr, [r4]                 @ 020A9DF0 b0e0c4e1
    b        loc_020A9E04             @ 020A9DF4 020000ea

@ ======================================================================
@ sub_020A9DF8  [arm]  addr=0x020A9DF8 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A9DD0, sub_020A9D4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9DF8:
    .arm
    lsl      fp, sl, #1               @ 020A9DF8 8ab0a0e1
    ldrh     fp, [fp, ip]             @ 020A9DFC bcb09be1
    strh     fp, [r4]                 @ 020A9E00 b0b0c4e1
loc_020A9E04:
    add      r4, r4, #2               @ 020A9E04 024084e2
    add      sb, sb, #1               @ 020A9E08 019089e2
    add      sl, sl, #1               @ 020A9E0C 01a08ae2
loc_020A9E10:
    cmp      sb, #0x1f                @ 020A9E10 1f0059e3
    bge      loc_020A9E20             @ 020A9E14 010000aa
    cmp      sl, r8                   @ 020A9E18 08005ae1
    blt      sub_020A9DD0             @ 020A9E1C ebffffba
loc_020A9E20:
    rsb      sb, sb, #0x20            @ 020A9E20 209069e2
    add      r4, r4, sb, lsl #1       @ 020A9E24 894084e0
    ldr      sb, [sp, #8]             @ 020A9E28 08909de5
    add      r3, r3, #1               @ 020A9E2C 013083e2
    add      sb, sb, #1               @ 020A9E30 019089e2
    str      sb, [sp, #8]             @ 020A9E34 08908de5
loc_020A9E38:
    ldr      sb, [sp, #8]             @ 020A9E38 08909de5
    cmp      sb, #0x1f                @ 020A9E3C 1f0059e3
    addge    sp, sp, #0x10            @ 020A9E40 10d08da2
    popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A9E44 f88fbda8
    ldr      sb, [sp, #0xc]           @ 020A9E48 0c909de5
    cmp      r3, sb, asr #16          @ 020A9E4C 490853e1
    blt      sub_020A9D4C             @ 020A9E50 bdffffba
    add      sp, sp, #0x10            @ 020A9E54 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A9E58 f88fbde8

@ ======================================================================
@ sub_020A9E5C  [arm]  addr=0x020A9E5C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9E5C:
    .arm
    push     {r3, r4, r5, lr}         @ 020A9E5C 38402de9
    ldr      r4, [pc, #0x38]          @ 020A9E60 38409fe5
    mov      r5, #0                   @ 020A9E64 0050a0e3
    mov      r0, r4                   @ 020A9E68 0400a0e1
    mov      r1, r5                   @ 020A9E6C 0510a0e1
    mov      r2, #0x440               @ 020A9E70 112da0e3
    bl       mi_cpu_fill8             @ 020A9E74 4378fdeb
    mvn      r1, #0                   @ 020A9E78 0010e0e3
    mov      r0, #0x1c                @ 020A9E7C 1c00a0e3

@ ======================================================================
@ sub_020A9E80  [arm]  addr=0x020A9E80 size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A9E80
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9E80:
    .arm
    mla      r2, r5, r0, r4           @ 020A9E80 954022e0
    str      r1, [r2, #0x24]          @ 020A9E84 241082e5
    add      r5, r5, #1               @ 020A9E88 015085e2
    str      r1, [r2, #0x244]         @ 020A9E8C 441282e5
    cmp      r5, #0x12                @ 020A9E90 120055e3
    blt      sub_020A9E80             @ 020A9E94 f9ffffba
    mov      r0, #1                   @ 020A9E98 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A9E9C 3880bde8
    .word    0x022361F0          @ 020A9EA0

@ ======================================================================
@ sub_020A9EA4  [arm]  addr=0x020A9EA4 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_fill8, sub_020A9FE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9EA4:
    .arm
    push     {r4, r5, r6, lr}         @ 020A9EA4 70402de9
    mov      r2, #0x220               @ 020A9EA8 222ea0e3
    mul      r2, r0, r2               @ 020A9EAC 900202e0
    ldr      r3, [pc, #0x44]          @ 020A9EB0 44309fe5
    mov      r4, #0                   @ 020A9EB4 0040a0e3
    mov      r6, r1                   @ 020A9EB8 0160a0e1
    add      r5, r3, r2               @ 020A9EBC 025083e0
    str      r0, [r3, r2]             @ 020A9EC0 020083e7
    mov      r1, r4                   @ 020A9EC4 0410a0e1
    add      r0, r5, #0xc             @ 020A9EC8 0c0085e2
    mov      r2, #0x1f8               @ 020A9ECC 7e2fa0e3
    str      r4, [r5, #8]             @ 020A9ED0 084085e5
    bl       mi_cpu_fill8             @ 020A9ED4 2b78fdeb
    mov      r0, r5                   @ 020A9ED8 0500a0e1
    mov      r1, r4                   @ 020A9EDC 0410a0e1
    mov      r2, r4                   @ 020A9EE0 0420a0e1
    mov      r3, r4                   @ 020A9EE4 0430a0e1
    bl       sub_020A9FE8             @ 020A9EE8 3e0000eb
    str      r4, [r5, #0x21c]         @ 020A9EEC 1c4285e5
    mov      r0, r5                   @ 020A9EF0 0500a0e1
    str      r6, [r5, #4]             @ 020A9EF4 046085e5
    pop      {r4, r5, r6, pc}         @ 020A9EF8 7080bde8
    .word    0x022361F0          @ 020A9EFC

@ ======================================================================
@ sub_020A9F00  [arm]  addr=0x020A9F00 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9F00:
    .arm
    push     {r3, r4, r5, lr}         @ 020A9F00 38402de9
    mov      r4, #0                   @ 020A9F04 0040a0e3
    mov      r1, r4                   @ 020A9F08 0410a0e1
    mov      r2, #0x220               @ 020A9F0C 222ea0e3
    mov      r5, r0                   @ 020A9F10 0050a0e1
    bl       mi_cpu_fill8             @ 020A9F14 1b78fdeb
    mvn      r2, #0                   @ 020A9F18 0020e0e3
    mov      r0, #0x1c                @ 020A9F1C 1c00a0e3

@ ======================================================================
@ sub_020A9F20  [arm]  addr=0x020A9F20 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A9F20
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9F20:
    .arm
    mla      r1, r4, r0, r5           @ 020A9F20 945021e0
    add      r4, r4, #1               @ 020A9F24 014084e2
    str      r2, [r1, #0x24]          @ 020A9F28 242081e5
    cmp      r4, #0x12                @ 020A9F2C 120054e3
    blt      sub_020A9F20             @ 020A9F30 faffffba
    mov      r0, #1                   @ 020A9F34 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A9F38 3880bde8

@ ======================================================================
@ sub_020A9F3C  [arm]  addr=0x020A9F3C size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9F3C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020A9F3C f8402de9
    movs     r4, r2                   @ 020A9F40 0240b0e1
    mov      r6, r0                   @ 020A9F44 0060a0e1
    mov      r5, r1                   @ 020A9F48 0150a0e1
    moveq    r0, #0                   @ 020A9F4C 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020A9F50 f880bd08
    ldr      r2, [r6, #8]             @ 020A9F54 082096e5
    cmp      r2, #0x12                @ 020A9F58 120052e3
    movge    r0, #0                   @ 020A9F5C 0000a0a3
    popge    {r3, r4, r5, r6, r7, pc} @ 020A9F60 f880bda8
    add      r1, r6, #0xc             @ 020A9F64 0c1086e2
    mov      r0, #0x1c                @ 020A9F68 1c00a0e3
    mla      r7, r2, r0, r1           @ 020A9F6C 921027e0
    mov      r0, r3                   @ 020A9F70 0300a0e1
    mov      r1, r7                   @ 020A9F74 0710a0e1
    mov      r2, #0x10                @ 020A9F78 1020a0e3
    bl       mi_cpu_copy8             @ 020A9F7C 5f78fdeb
    ldr      r1, [sp, #0x18]          @ 020A9F80 18109de5
    mov      r0, #1                   @ 020A9F84 0100a0e3
    str      r1, [r7, #0x10]          @ 020A9F88 101087e5
    str      r4, [r7, #0x14]          @ 020A9F8C 144087e5
    str      r5, [r7, #0x18]          @ 020A9F90 185087e5
    ldr      r1, [r6, #8]             @ 020A9F94 081096e5
    add      r1, r1, #1               @ 020A9F98 011081e2
    str      r1, [r6, #8]             @ 020A9F9C 081086e5
    pop      {r3, r4, r5, r6, r7, pc} @ 020A9FA0 f880bde8

@ ======================================================================
@ sub_020A9FA4  [arm]  addr=0x020A9FA4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A9FE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9FA4:
    .arm
    push     {r3, r4, r5, lr}         @ 020A9FA4 38402de9
    ldr      r5, [r0, #8]             @ 020A9FA8 085090e5
    mov      r4, #0                   @ 020A9FAC 0040a0e3
    cmp      r5, #0                   @ 020A9FB0 000055e3
    ble      sub_020A9FE0             @ 020A9FB4 090000da
    mov      r3, #0x1c                @ 020A9FB8 1c30a0e3

@ ======================================================================
@ sub_020A9FBC  [arm]  addr=0x020A9FBC size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A9FBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9FBC:
    .arm
    mla      lr, r4, r3, r0           @ 020A9FBC 94032ee0
    ldr      ip, [lr, #0x24]          @ 020A9FC0 24c09ee5
    cmp      r1, ip                   @ 020A9FC4 0c0051e1
    streq    r2, [lr, #0x20]          @ 020A9FC8 20208e05
    moveq    r0, #1                   @ 020A9FCC 0100a003
    popeq    {r3, r4, r5, pc}         @ 020A9FD0 3880bd08
    add      r4, r4, #1               @ 020A9FD4 014084e2
    cmp      r4, r5                   @ 020A9FD8 050054e1
    blt      sub_020A9FBC             @ 020A9FDC f6ffffba

@ ======================================================================
@ sub_020A9FE0  [arm]  addr=0x020A9FE0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A9FE0:
    .arm
    mov      r0, #0                   @ 020A9FE0 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020A9FE4 3880bde8

@ ======================================================================
@ sub_020A9FE8  [arm]  addr=0x020A9FE8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020AA030, sub_020AA038
@   - Called from 3 known site(s)
@ ======================================================================
sub_020A9FE8:
    .arm
    push     {r3, lr}                 @ 020A9FE8 08402de9
    cmp      r1, #0                   @ 020A9FEC 000051e3
    bne      loc_020AA01C             @ 020A9FF0 0900001a
    mov      r2, #0                   @ 020A9FF4 0020a0e3
    sub      r1, r2, #1               @ 020A9FF8 011042e2
    str      r2, [r0, #0x20c]         @ 020A9FFC 0c2280e5
    str      r1, [r0, #0x210]         @ 020AA000 101280e5
    str      r2, [r0, #0x214]         @ 020AA004 142280e5
    str      r2, [r0, #0x218]         @ 020AA008 182280e5
    str      r2, [r0, #0x204]         @ 020AA00C 042280e5
    str      r2, [r0, #0x208]         @ 020AA010 082280e5
    mov      r0, #1                   @ 020AA014 0100a0e3
    pop      {r3, pc}                 @ 020AA018 0880bde8
loc_020AA01C:
    cmp      r2, #0                   @ 020AA01C 000052e3
    cmpge    r3, #0                   @ 020AA020 000053a3
    blt      thunk_020AA030           @ 020AA024 010000ba
    cmp      r2, r3                   @ 020AA028 030052e1
    blt      sub_020AA038             @ 020AA02C 010000ba

@ ======================================================================
@ thunk_020AA030  [thumb]  addr=0x020AA030 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020AA030:
    .thumb
    movs     r0, r0                   @ 020AA030 0000
    b        loc_020AA776             @ 020AA032 a0e3
    .word    0xE8BD8008          @ 020AA034

@ ======================================================================
@ sub_020AA038  [arm]  addr=0x020AA038 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AA060
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA038:
    .arm
    mov      ip, #0                   @ 020AA038 00c0a0e3
    str      r1, [r0, #0x20c]         @ 020AA03C 0c1280e5
    str      r2, [r0, #0x204]         @ 020AA040 042280e5
    str      r3, [r0, #0x208]         @ 020AA044 083280e5
    str      ip, [r0, #0x210]         @ 020AA048 10c280e5
    str      ip, [r0, #0x214]         @ 020AA04C 14c280e5
    str      ip, [r0, #0x218]         @ 020AA050 18c280e5
    bl       sub_020AA060             @ 020AA054 010000eb
    mov      r0, #1                   @ 020AA058 0100a0e3
    pop      {r3, pc}                 @ 020AA05C 0880bde8

@ ======================================================================
@ sub_020AA060  [arm]  addr=0x020AA060 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020AA060:
    .arm
    ldr      r1, [r0, #0x20c]         @ 020AA060 0c1290e5
    cmp      r1, #0                   @ 020AA064 000051e3
    movne    r1, #0                   @ 020AA068 0010a013
    ldrne    r2, [pc, #0x10]          @ 020AA06C 10209f15
    strne    r1, [r0, #0x218]         @ 020AA070 18128015
    strne    r2, [r0, #0x210]         @ 020AA074 10228015
    strne    r1, [r0, #0x214]         @ 020AA078 14128015
    mov      r0, #1                   @ 020AA07C 0100a0e3
    bx       lr                       @ 020AA080 1eff2fe1
    .word    0x0000C350          @ 020AA084

@ ======================================================================
@ thunk_020AA088  [arm]  addr=0x020AA088 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020AA088:
    .arm
    str      r1, [r0, #0x21c]         @ 020AA088 1c1280e5
    mov      r0, #1                   @ 020AA08C 0100a0e3
    bx       lr                       @ 020AA090 1eff2fe1

@ ======================================================================
@ sub_020AA094  [arm]  addr=0x020AA094 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6920, sub_020AA2B4, sub_020AA3F0, sub_020AA4CC, sub_020AA5AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA094:
    .arm
    push     {r3, r4, r5, lr}         @ 020AA094 38402de9
    movs     r5, r0                   @ 020AA098 0050b0e1
    moveq    r0, #0                   @ 020AA09C 0000a003
    popeq    {r3, r4, r5, pc}         @ 020AA0A0 3880bd08
    ldr      r0, [r5, #4]             @ 020AA0A4 040095e5
    bl       sub_020A6920             @ 020AA0A8 1cf2ffeb
    movs     r4, r0                   @ 020AA0AC 0040b0e1
    moveq    r0, #0                   @ 020AA0B0 0000a003
    popeq    {r3, r4, r5, pc}         @ 020AA0B4 3880bd08
    ldr      r0, [r4, #8]             @ 020AA0B8 080094e5
    tst      r0, #0x2000              @ 020AA0BC 020a10e3
    moveq    r0, #0                   @ 020AA0C0 0000a003
    popeq    {r3, r4, r5, pc}         @ 020AA0C4 3880bd08
    mov      r0, r5                   @ 020AA0C8 0500a0e1
    mov      r1, r4                   @ 020AA0CC 0410a0e1
    bl       sub_020AA2B4             @ 020AA0D0 770000eb
    cmp      r0, #0                   @ 020AA0D4 000050e3
    popne    {r3, r4, r5, pc}         @ 020AA0D8 3880bd18
    mov      r0, r5                   @ 020AA0DC 0500a0e1
    mov      r1, r4                   @ 020AA0E0 0410a0e1
    bl       sub_020AA3F0             @ 020AA0E4 c10000eb
    cmp      r0, #0                   @ 020AA0E8 000050e3
    popne    {r3, r4, r5, pc}         @ 020AA0EC 3880bd18
    mov      r0, r5                   @ 020AA0F0 0500a0e1
    mov      r1, r4                   @ 020AA0F4 0410a0e1
    bl       sub_020AA4CC             @ 020AA0F8 f30000eb
    cmp      r0, #0                   @ 020AA0FC 000050e3
    popne    {r3, r4, r5, pc}         @ 020AA100 3880bd18
    mov      r0, r5                   @ 020AA104 0500a0e1
    mov      r1, r4                   @ 020AA108 0410a0e1
    bl       sub_020AA5AC             @ 020AA10C 260100eb
    cmp      r0, #0                   @ 020AA110 000050e3
    moveq    r0, #0                   @ 020AA114 0000a003
    pop      {r3, r4, r5, pc}         @ 020AA118 3880bde8

@ ======================================================================
@ sub_020AA11C  [arm]  addr=0x020AA11C size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA11C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020AA11C f84f2de9
    mov      sl, r0                   @ 020AA120 00a0a0e1
    ldr      r0, [sl, #8]             @ 020AA124 08009ae5
    mov      sb, r1                   @ 020AA128 0190a0e1
    str      r0, [sb]                 @ 020AA12C 000089e5
    mov      r7, #0                   @ 020AA130 0070a0e3
    add      r6, sl, #0xc             @ 020AA134 0c608ae2
    add      r5, sb, #4               @ 020AA138 045089e2
    mov      fp, #0x10                @ 020AA13C 10b0a0e3
    mov      r4, #0x1c                @ 020AA140 1c40a0e3

@ ======================================================================
@ sub_020AA144  [arm]  addr=0x020AA144 size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_copy8, sub_020AA144
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA144:
    .arm
    mul      r8, r7, r4               @ 020AA144 970408e0
    mov      r2, fp                   @ 020AA148 0b20a0e1
    add      r0, r6, r8               @ 020AA14C 080086e0
    add      r1, r5, r8               @ 020AA150 081085e0
    bl       mi_cpu_copy8             @ 020AA154 e977fdeb
    add      r2, sl, r8               @ 020AA158 08208ae0
    ldr      r0, [r2, #0x1c]          @ 020AA15C 1c0092e5
    add      r1, sb, r8               @ 020AA160 081089e0
    str      r0, [r1, #0x14]          @ 020AA164 140081e5
    ldr      r0, [r2, #0x20]          @ 020AA168 200092e5
    add      r7, r7, #1               @ 020AA16C 017087e2
    str      r0, [r1, #0x18]          @ 020AA170 180081e5
    ldr      r0, [r2, #0x24]          @ 020AA174 240092e5
    cmp      r7, #0x12                @ 020AA178 120057e3
    str      r0, [r1, #0x1c]          @ 020AA17C 1c0081e5
    blt      sub_020AA144             @ 020AA180 efffffba
    ldr      r1, [sl, #0x204]         @ 020AA184 04129ae5
    mov      r0, #1                   @ 020AA188 0100a0e3
    str      r1, [sb, #0x1fc]         @ 020AA18C fc1189e5
    ldr      r1, [sl, #0x208]         @ 020AA190 08129ae5
    str      r1, [sb, #0x200]         @ 020AA194 001289e5
    ldr      r1, [sl, #0x20c]         @ 020AA198 0c129ae5
    str      r1, [sb, #0x204]         @ 020AA19C 041289e5
    ldr      r1, [sl, #0x210]         @ 020AA1A0 10129ae5
    str      r1, [sb, #0x208]         @ 020AA1A4 081289e5
    ldr      r1, [sl, #0x214]         @ 020AA1A8 14129ae5
    str      r1, [sb, #0x20c]         @ 020AA1AC 0c1289e5
    ldr      r1, [sl, #0x218]         @ 020AA1B0 18129ae5
    str      r1, [sb, #0x210]         @ 020AA1B4 101289e5
    ldr      r1, [sl, #0x21c]         @ 020AA1B8 1c129ae5
    str      r1, [sb, #0x214]         @ 020AA1BC 141289e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020AA1C0 f88fbde8

@ ======================================================================
@ sub_020AA1C4  [arm]  addr=0x020AA1C4 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA1C4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020AA1C4 f84f2de9
    mov      r3, #0x220               @ 020AA1C8 223ea0e3
    mul      r3, r0, r3               @ 020AA1CC 900303e0
    ldr      r4, [pc, #0xd4]          @ 020AA1D0 d4409fe5
    mov      sl, r2                   @ 020AA1D4 02a0a0e1
    add      r8, r4, r3               @ 020AA1D8 038084e0
    str      r0, [r4, r3]             @ 020AA1DC 030084e7
    str      r1, [r8, #4]             @ 020AA1E0 041088e5
    ldr      r0, [sl]                 @ 020AA1E4 00009ae5
    mov      r7, #0                   @ 020AA1E8 0070a0e3
    str      r0, [r8, #8]             @ 020AA1EC 080088e5
    add      r6, sl, #4               @ 020AA1F0 04608ae2
    add      r5, r8, #0xc             @ 020AA1F4 0c5088e2
    mov      fp, #0x10                @ 020AA1F8 10b0a0e3
    mov      r4, #0x1c                @ 020AA1FC 1c40a0e3

@ ======================================================================
@ sub_020AA200  [arm]  addr=0x020AA200 size=0x8C  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_copy8, sub_020AA200, sub_020AA060, thunk_020AA28C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA200:
    .arm
    mul      sb, r7, r4               @ 020AA200 970409e0
    mov      r2, fp                   @ 020AA204 0b20a0e1
    add      r0, r6, sb               @ 020AA208 090086e0
    add      r1, r5, sb               @ 020AA20C 091085e0
    bl       mi_cpu_copy8             @ 020AA210 ba77fdeb
    add      r2, sl, sb               @ 020AA214 09208ae0
    ldr      r0, [r2, #0x14]          @ 020AA218 140092e5
    add      r1, r8, sb               @ 020AA21C 091088e0
    str      r0, [r1, #0x1c]          @ 020AA220 1c0081e5
    ldr      r0, [r2, #0x18]          @ 020AA224 180092e5
    add      r7, r7, #1               @ 020AA228 017087e2
    str      r0, [r1, #0x20]          @ 020AA22C 200081e5
    ldr      r0, [r2, #0x1c]          @ 020AA230 1c0092e5
    cmp      r7, #0x12                @ 020AA234 120057e3
    str      r0, [r1, #0x24]          @ 020AA238 240081e5
    blt      sub_020AA200             @ 020AA23C efffffba
    mov      r0, r8                   @ 020AA240 0800a0e1
    bl       sub_020AA060             @ 020AA244 85ffffeb
    ldr      r0, [sl, #0x1fc]         @ 020AA248 fc019ae5
    str      r0, [r8, #0x204]         @ 020AA24C 040288e5
    ldr      r0, [sl, #0x200]         @ 020AA250 00029ae5
    str      r0, [r8, #0x208]         @ 020AA254 080288e5
    ldr      r0, [sl, #0x204]         @ 020AA258 04029ae5
    str      r0, [r8, #0x20c]         @ 020AA25C 0c0288e5
    ldr      r1, [sl, #0x208]         @ 020AA260 08129ae5
    str      r1, [r8, #0x210]         @ 020AA264 101288e5
    ldr      r0, [sl, #0x20c]         @ 020AA268 0c029ae5
    cmp      r1, #0                   @ 020AA26C 000051e3
    str      r0, [r8, #0x214]         @ 020AA270 140288e5
    ldr      r0, [sl, #0x210]         @ 020AA274 10029ae5
    str      r0, [r8, #0x218]         @ 020AA278 180288e5
    blt      thunk_020AA28C           @ 020AA27C 020000ba
    cmp      r1, #0x64                @ 020AA280 640051e3
    movlt    r0, #0x64                @ 020AA284 6400a0b3
    strlt    r0, [r8, #0x210]         @ 020AA288 100288b5

@ ======================================================================
@ thunk_020AA28C  [thumb]  addr=0x020AA28C size=0x28  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020AA28C:
    .thumb
    asrs     r0, r2, #8               @ 020AA28C 1012
    b        loc_020A9DC2             @ 020AA28E 98e5
    .word    0xE59F0018          @ 020AA290
    .word    0xE1510000          @ 020AA294
    .word    0xC5880210          @ 020AA298
    .word    0xE59A1214          @ 020AA29C
    .word    0xE1A00008          @ 020AA2A0
    .word    0xE588121C          @ 020AA2A4
    .word    0xE8BD8FF8          @ 020AA2A8
    .word    0x022361F0          @ 020AA2AC
    .word    0x0000C350          @ 020AA2B0

@ ======================================================================
@ sub_020AA2B4  [arm]  addr=0x020AA2B4 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AA3AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA2B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020AA2B4 f84f2de9
    mov      r8, r1                   @ 020AA2B8 0180a0e1
    ldr      r1, [r8, #0x38]          @ 020AA2BC 381098e5
    mov      sb, r0                   @ 020AA2C0 0090a0e1
    cmp      r1, #0                   @ 020AA2C4 000051e3
    ldreq    r0, [r8, #0x3c]          @ 020AA2C8 3c009805
    mov      fp, #0                   @ 020AA2CC 00b0a0e3
    cmpeq    r0, #0                   @ 020AA2D0 00005003
    mov      r1, #1                   @ 020AA2D4 0110a0e3
    ldr      r0, [r8, #0x1c]          @ 020AA2D8 1c0098e5
    moveq    r1, fp                   @ 020AA2DC 0b10a001
    tst      r0, #0xc                 @ 020AA2E0 0c0010e3
    movne    r1, #1                   @ 020AA2E4 0110a013
    cmp      r1, #0                   @ 020AA2E8 000051e3
    moveq    r0, #0                   @ 020AA2EC 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020AA2F0 f88fbd08
    ldr      r6, [r8, #0x7c]          @ 020AA2F4 7c6098e5
    mvn      r4, #0                   @ 020AA2F8 0040e0e3
    str      r4, [r8, #0x7c]          @ 020AA2FC 7c4088e5
    ldr      r0, [sb, #8]             @ 020AA300 080099e5
    mov      r5, #0                   @ 020AA304 0050a0e3
    cmp      r0, #0                   @ 020AA308 000050e3
    ble      sub_020AA3AC             @ 020AA30C 260000da
    add      sl, sb, #0xc             @ 020AA310 0ca089e2

@ ======================================================================
@ sub_020AA314  [arm]  addr=0x020AA314 size=0x98  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02079EE4, sub_020AA5E0, sub_020AA314
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA314:
    .arm
    mov      r0, #0x1c                @ 020AA314 1c00a0e3
    mla      r7, r5, r0, sl           @ 020AA318 95a027e0
    ldr      r2, [r8, #0x28]          @ 020AA31C 282098e5
    ldr      r3, [r8, #0x2c]          @ 020AA320 2c3098e5
    mov      r0, r7                   @ 020AA324 0700a0e1
    mov      r1, fp                   @ 020AA328 0b10a0e1
    asr      r2, r2, #0xc             @ 020AA32C 4226a0e1
    asr      r3, r3, #0xc             @ 020AA330 4336a0e1
    bl       sub_02079EE4             @ 020AA334 ea3effeb
    cmp      r0, #0                   @ 020AA338 000050e3
    beq      loc_020AA39C             @ 020AA33C 1600000a
    str      r5, [r8, #0x7c]          @ 020AA340 7c5088e5
    ldr      r1, [r7, #0x10]          @ 020AA344 101097e5
    mov      r0, fp                   @ 020AA348 0b00a0e1
    cmp      r1, #3                   @ 020AA34C 030051e3
    addls    pc, pc, r1, lsl #2       @ 020AA350 01f18f90
    b        loc_020AA388             @ 020AA354 0b0000ea
    .word    0xEA000006          @ 020AA358
    .word    0xEA000007          @ 020AA35C
    .word    0xEA000008          @ 020AA360
    .word    0xEAFFFFFF          @ 020AA364
    .word    0xE598101C          @ 020AA368
    .word    0xE3110008          @ 020AA36C
    .word    0x15970014          @ 020AA370
    .word    0xEA000003          @ 020AA374
    .word    0xE5970014          @ 020AA378
    .word    0xEA000001          @ 020AA37C
    .word    0xE1560004          @ 020AA380
    .word    0x05970014          @ 020AA384
loc_020AA388:
    cmp      r0, #0                   @ 020AA388 000050e3
    beq      loc_020AA39C             @ 020AA38C 0200000a
    bl       sub_020AA5E0             @ 020AA390 920000eb
    cmp      r0, #0                   @ 020AA394 000050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020AA398 f88fbd18
loc_020AA39C:
    ldr      r0, [sb, #8]             @ 020AA39C 080099e5
    add      r5, r5, #1               @ 020AA3A0 015085e2
    cmp      r5, r0                   @ 020AA3A4 000055e1
    blt      sub_020AA314             @ 020AA3A8 d9ffffba

@ ======================================================================
@ sub_020AA3AC  [arm]  addr=0x020AA3AC size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AA3E8, sub_020AA5E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA3AC:
    .arm
    cmp      r6, #0                   @ 020AA3AC 000056e3
    blt      sub_020AA3E8             @ 020AA3B0 0c0000ba
    ldr      r0, [r8, #0x7c]          @ 020AA3B4 7c0098e5
    cmp      r0, r6                   @ 020AA3B8 060050e1
    beq      sub_020AA3E8             @ 020AA3BC 0900000a
    add      r1, sb, #0xc             @ 020AA3C0 0c1089e2
    mov      r0, #0x1c                @ 020AA3C4 1c00a0e3
    mla      r1, r6, r0, r1           @ 020AA3C8 961021e0
    ldr      r0, [r1, #0x10]          @ 020AA3CC 100091e5
    cmp      r0, #2                   @ 020AA3D0 020050e3
    bne      sub_020AA3E8             @ 020AA3D4 0300001a
    ldr      r0, [r1, #0x14]          @ 020AA3D8 140091e5
    bl       sub_020AA5E0             @ 020AA3DC 7f0000eb
    cmp      r0, #0                   @ 020AA3E0 000050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020AA3E4 f88fbd18

@ ======================================================================
@ sub_020AA3E8  [arm]  addr=0x020AA3E8 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA3E8:
    .arm
    mov      r0, #0                   @ 020AA3E8 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020AA3EC f88fbde8

@ ======================================================================
@ sub_020AA3F0  [arm]  addr=0x020AA3F0 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA3F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020AA3F0 f8472de9
    sub      sp, sp, #4               @ 020AA3F4 04d04de2
    mov      r8, r1                   @ 020AA3F8 0180a0e1
    ldr      r1, [r8, #0x1c]          @ 020AA3FC 1c1098e5
    mov      sb, r0                   @ 020AA400 0090a0e1
    tst      r1, #8                   @ 020AA404 080011e3
    addeq    sp, sp, #4               @ 020AA408 04d08d02
    moveq    r0, #0                   @ 020AA40C 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020AA410 f887bd08
    mov      r6, #0                   @ 020AA414 0060a0e3
    mov      sl, #0x50                @ 020AA418 50a0a0e3
    mov      r4, r6                   @ 020AA41C 0640a0e1

@ ======================================================================
@ sub_020AA420  [arm]  addr=0x020AA420 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6920, math_0207A00C, sub_020A7164, sub_020AA5E0, sub_020AA420
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA420:
    .arm
    ldr      r0, [sb, #4]             @ 020AA420 040099e5
    mov      r1, r6                   @ 020AA424 0610a0e1
    bl       sub_020A6920             @ 020AA428 3cf1ffeb
    movs     r5, r0                   @ 020AA42C 0050b0e1
    cmpne    r5, r8                   @ 020AA430 08005511
    beq      loc_020AA4B4             @ 020AA434 1e00000a
    ldr      r0, [r5, #8]             @ 020AA438 080095e5
    tst      r0, #0x10                @ 020AA43C 100010e3
    beq      loc_020AA4B4             @ 020AA440 1b00000a
    ldrsh    r0, [r5, #0x74]          @ 020AA444 f407d5e1
    mov      r7, r4                   @ 020AA448 0470a0e1
    lsl      r0, r0, #0xc             @ 020AA44C 0006a0e1
    str      r0, [sp]                 @ 020AA450 00008de5
    ldrsh    r2, [r5, #0x70]          @ 020AA454 f027d5e1
    ldr      lr, [r5, #0x28]          @ 020AA458 28e095e5
    ldrsh    r3, [r5, #0x72]          @ 020AA45C f237d5e1
    ldr      ip, [r5, #0x2c]          @ 020AA460 2cc095e5
    ldr      r0, [r8, #0x28]          @ 020AA464 280098e5
    ldr      r1, [r8, #0x2c]          @ 020AA468 2c1098e5
    add      r2, lr, r2, lsl #12      @ 020AA46C 02268ee0
    add      r3, ip, r3, lsl #12      @ 020AA470 03368ce0
    bl       math_0207A00C            @ 020AA474 e43effeb
    cmp      r0, #0                   @ 020AA478 000050e3
    bgt      loc_020AA498             @ 020AA47C 050000ca
    mov      r0, r8                   @ 020AA480 0800a0e1
    mov      r1, r5                   @ 020AA484 0510a0e1
    mov      r2, sl                   @ 020AA488 0a20a0e1
    bl       sub_020A7164             @ 020AA48C 34f3ffeb
    cmp      r0, #0                   @ 020AA490 000050e3
    ldrne    r7, [r5, #0x78]          @ 020AA494 78709515
loc_020AA498:
    cmp      r7, #0                   @ 020AA498 000057e3
    beq      loc_020AA4B4             @ 020AA49C 0400000a
    mov      r0, r7                   @ 020AA4A0 0700a0e1
    bl       sub_020AA5E0             @ 020AA4A4 4d0000eb
    cmp      r0, #0                   @ 020AA4A8 000050e3
    addne    sp, sp, #4               @ 020AA4AC 04d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020AA4B0 f887bd18
loc_020AA4B4:
    add      r6, r6, #1               @ 020AA4B4 016086e2
    cmp      r6, #0x30                @ 020AA4B8 300056e3
    blt      sub_020AA420             @ 020AA4BC d7ffffba
    mov      r0, #0                   @ 020AA4C0 0000a0e3
    add      sp, sp, #4               @ 020AA4C4 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020AA4C8 f887bde8

@ ======================================================================
@ sub_020AA4CC  [arm]  addr=0x020AA4CC size=0xE0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA4CC:
    .arm
    push     {r3, r4, r5, lr}         @ 020AA4CC 38402de9
    mov      r4, r0                   @ 020AA4D0 0040a0e1
    ldr      r0, [r4, #0x20c]         @ 020AA4D4 0c0294e5
    mov      r5, #0                   @ 020AA4D8 0050a0e3
    cmp      r0, #0                   @ 020AA4DC 000050e3
    moveq    r0, r5                   @ 020AA4E0 0500a001
    popeq    {r3, r4, r5, pc}         @ 020AA4E4 3880bd08
    ldr      r0, [r1, #0x38]          @ 020AA4E8 380091e5
    cmp      r0, #0                   @ 020AA4EC 000050e3
    ldreq    r0, [r1, #0x3c]          @ 020AA4F0 3c009105
    .thumb
loc_020AA4F4:
    movs     r0, r0                   @ 020AA4F4 0000
    lsls     r0, r2, #0xd             @ 020AA4F6 5003
    movs     r5, r0                   @ 020AA4F8 0500
    lsls     r0, r4, #6               @ 020AA4FA a001
    strh     r0, [r7]                 @ 020AA4FC 3880
    lsrs     r5, r7, #2               @ 020AA4FE bd08
    movs     r2, #4                   @ 020AA500 0422
    b        loc_020AA02E             @ 020AA502 94e5
    .word    0xE3520000          @ 020AA504
    .word    0xA5941208          @ 020AA508
    .word    0xA3510000          @ 020AA50C
    .word    0xDA000001          @ 020AA510
    .word    0xE1520001          @ 020AA514
    .word    0xBA000003          @ 020AA518
    .word    0xE3E00000          @ 020AA51C
    .word    0xE5840210          @ 020AA520
    .word    0xE3A00000          @ 020AA524
    .word    0xE8BD8038          @ 020AA528
    .word    0xE5940214          @ 020AA52C
    .word    0xE3500000          @ 020AA530
    .word    0x1A000008          @ 020AA534
    .word    0xE0410002          @ 020AA538
    .word    0xE1A00800          @ 020AA53C
    .word    0xE1A00820          @ 020AA540
    .word    0xEBFF3B2A          @ 020AA544
    .word    0xE5942204          @ 020AA548
    .word    0xE3A01064          @ 020AA54C
    .word    0xE0820000          @ 020AA550
    .word    0xE5840214          @ 020AA554
    .word    0xE5841218          @ 020AA558
    .word    0xE5942210          @ 020AA55C
    .word    0xE5941214          @ 020AA560
    .word    0xE5940218          @ 020AA564
    .word    0xE0421001          @ 020AA568
    .word    0xE2400001          @ 020AA56C
    .word    0xE3500000          @ 020AA570
    .word    0xE5841210          @ 020AA574
    .word    0xE5840218          @ 020AA578
    .word    0xE5940210          @ 020AA57C
    .word    0xD5845214          @ 020AA580
    .word    0xE3500000          @ 020AA584
    .word    0xCA000005          @ 020AA588
    .word    0xE1A00004          @ 020AA58C
    .word    0xEBFFFEB2          @ 020AA590
    .word    0xE594020C          @ 020AA594
    .word    0xEB000010          @ 020AA598
    .word    0xE3500000          @ 020AA59C
    .word    0x18BD8038          @ 020AA5A0
    .word    0xE3A00000          @ 020AA5A4
    .word    0xE8BD8038          @ 020AA5A8

@ ======================================================================
@ sub_020AA5AC  [arm]  addr=0x020AA5AC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AA5E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA5AC:
    .arm
    push     {r3, lr}                 @ 020AA5AC 08402de9
    ldr      r1, [r1, #0x1c]          @ 020AA5B0 1c1091e5
    tst      r1, #4                   @ 020AA5B4 040011e3
    moveq    r0, #0                   @ 020AA5B8 0000a003
    popeq    {r3, pc}                 @ 020AA5BC 0880bd08
    ldr      r0, [r0, #0x21c]         @ 020AA5C0 1c0290e5
    cmp      r0, #0                   @ 020AA5C4 000050e3
    moveq    r0, #0                   @ 020AA5C8 0000a003
    popeq    {r3, pc}                 @ 020AA5CC 0880bd08
    bl       sub_020AA5E0             @ 020AA5D0 020000eb
    cmp      r0, #0                   @ 020AA5D4 000050e3
    moveq    r0, #0                   @ 020AA5D8 0000a003
    pop      {r3, pc}                 @ 020AA5DC 0880bde8

@ ======================================================================
@ sub_020AA5E0  [arm]  addr=0x020AA5E0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209D36C, sub_0209D338
@   - Called from 4 known site(s)
@ ======================================================================
sub_020AA5E0:
    .arm
    push     {r4, lr}                 @ 020AA5E0 10402de9
    mov      r4, r0                   @ 020AA5E4 0040a0e1
    bl       sub_0209D36C             @ 020AA5E8 5fcbffeb
    cmp      r0, #0                   @ 020AA5EC 000050e3
    beq      loc_020AA600             @ 020AA5F0 0200000a
    mov      r0, r4                   @ 020AA5F4 0400a0e1
    bl       sub_0209D338             @ 020AA5F8 4ecbffeb
    mov      r4, r0                   @ 020AA5FC 0040a0e1
loc_020AA600:
    mov      r0, r4                   @ 020AA600 0400a0e1
    pop      {r4, pc}                 @ 020AA604 1080bde8

@ ======================================================================
@ sub_020AA608  [arm]  addr=0x020AA608 size=0xB0  category=unknown
@   - References strings: "/MAP_INFO.PAK" | "/MAP_COLL.PAK" | "/MAP_NSCR.PAK"
@   - Calls: fs_lookup_path, mi_cpu_fill8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020AA608:
    .arm
    push     {r4, r5, r6, lr}         @ 020AA608 70402de9
    ldr      r0, [pc, #0x74]          @ 020AA60C 74009fe5 | string "/MAP_INFO.PAK"
    ldr      r1, [pc, #0x74]          @ 020AA610 74109fe5
    bl       fs_lookup_path           @ 020AA614 c37effeb
    ldr      r0, [pc, #0x70]          @ 020AA618 70009fe5 | string "/MAP_COLL.PAK"
    ldr      r1, [pc, #0x70]          @ 020AA61C 70109fe5
    bl       fs_lookup_path           @ 020AA620 c07effeb
    ldr      r0, [pc, #0x6c]          @ 020AA624 6c009fe5 | string "/MAP_NSCR.PAK"
    ldr      r1, [pc, #0x6c]          @ 020AA628 6c109fe5
    bl       fs_lookup_path           @ 020AA62C bd7effeb
    ldr      r0, [pc, #0x68]          @ 020AA630 68009fe5 | string "/MAP_NCGR.PAK"
    ldr      r1, [pc, #0x68]          @ 020AA634 68109fe5
    bl       fs_lookup_path           @ 020AA638 ba7effeb
    ldr      r0, [pc, #0x64]          @ 020AA63C 64009fe5 | string "/MAP_NCLR.PAK"
    ldr      r1, [pc, #0x64]          @ 020AA640 64109fe5
    bl       fs_lookup_path           @ 020AA644 b77effeb
    ldr      r6, [pc, #0x60]          @ 020AA648 60609fe5
    mov      r4, #0                   @ 020AA64C 0040a0e3
    mov      r0, r6                   @ 020AA650 0600a0e1
    mov      r1, r4                   @ 020AA654 0410a0e1
    mov      r5, #0x40                @ 020AA658 4050a0e3
    mov      r2, r5                   @ 020AA65C 0520a0e1
    bl       mi_cpu_fill8             @ 020AA660 4876fdeb
    mov      r1, r4                   @ 020AA664 0410a0e1
    sub      r4, r5, #0x41            @ 020AA668 414045e2
    mov      r2, r5                   @ 020AA66C 0520a0e1
    str      r4, [r6]                 @ 020AA670 004086e5
    ldr      r0, [pc, #0x38]          @ 020AA674 38009fe5
    bl       mi_cpu_fill8             @ 020AA678 4276fdeb
    str      r4, [r6, #0x40]          @ 020AA67C 404086e5
    mov      r0, #1                   @ 020AA680 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020AA684 7080bde8
    .word    0x021536CC          @ 020AA688 | ptr to string "/MAP_INFO.PAK"
    .word    0x02236638          @ 020AA68C
    .word    0x021536DC          @ 020AA690 | ptr to string "/MAP_COLL.PAK"
    .word    0x02236640          @ 020AA694
    .word    0x021536EC          @ 020AA698 | ptr to string "/MAP_NSCR.PAK"
    .word    0x02236648          @ 020AA69C
    .word    0x021536FC          @ 020AA6A0 | ptr to string "/MAP_NCGR.PAK"
    .word    0x02236650          @ 020AA6A4
    .word    0x0215370C          @ 020AA6A8 | ptr to string "/MAP_NCLR.PAK"
    .word    0x02236658          @ 020AA6AC
    .word    0x02236660          @ 020AA6B0
    .word    0x022366A0          @ 020AA6B4

@ ======================================================================
@ sub_020AA6B8  [arm]  addr=0x020AA6B8 size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AA794, sub_020AA848, sub_020AAB34, sub_020AAC40
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA6B8:
    .arm
    push     {r4, r5, r6, lr}         @ 020AA6B8 70402de9
    ldr      r2, [pc, #0xcc]          @ 020AA6BC cc209fe5
    mov      r4, r0                   @ 020AA6C0 0040a0e1
    ldr      r2, [r2, r4, lsl #6]     @ 020AA6C4 042392e7
    mov      r6, r1                   @ 020AA6C8 0160a0e1
    cmn      r2, #1                   @ 020AA6CC 010072e3
    beq      loc_020AA6D8             @ 020AA6D0 0000000a
    bl       sub_020AA794             @ 020AA6D4 2e0000eb
loc_020AA6D8:
    ldr      r0, [pc, #0xb0]          @ 020AA6D8 b0009fe5
    mov      r1, r6                   @ 020AA6DC 0610a0e1
    add      r5, r0, r4, lsl #6       @ 020AA6E0 045380e0
    add      r0, r5, #4               @ 020AA6E4 040085e2
    str      r6, [r5]                 @ 020AA6E8 006085e5
    bl       sub_020AA848             @ 020AA6EC 550000eb
    cmp      r0, #0                   @ 020AA6F0 000050e3
    bne      loc_020AA708             @ 020AA6F4 0300001a
    mov      r0, r4                   @ 020AA6F8 0400a0e1
    bl       sub_020AA794             @ 020AA6FC 240000eb
    mov      r0, #0                   @ 020AA700 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020AA704 7080bde8
loc_020AA708:
    mov      r1, r6                   @ 020AA708 0610a0e1
    add      r0, r5, #0x38            @ 020AA70C 380085e2
    bl       sub_020AAB34             @ 020AA710 070100eb
    cmp      r0, #0                   @ 020AA714 000050e3
    bne      loc_020AA72C             @ 020AA718 0300001a
    mov      r0, r4                   @ 020AA71C 0400a0e1
    bl       sub_020AA794             @ 020AA720 1b0000eb
    mov      r0, #0                   @ 020AA724 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020AA728 7080bde8
loc_020AA72C:
    mov      r1, r6                   @ 020AA72C 0610a0e1
    add      r0, r5, #0x3c            @ 020AA730 3c0085e2
    bl       sub_020AAC40             @ 020AA734 410100eb
    cmp      r0, #0                   @ 020AA738 000050e3
    bne      loc_020AA750             @ 020AA73C 0300001a
    mov      r0, r4                   @ 020AA740 0400a0e1
    bl       sub_020AA794             @ 020AA744 120000eb
    mov      r0, #0                   @ 020AA748 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020AA74C 7080bde8
loc_020AA750:
    ldr      r2, [r5, #0x3c]          @ 020AA750 3c2095e5
    cmp      r2, #0                   @ 020AA754 000052e3
    beq      loc_020AA788             @ 020AA758 0a00000a
    ldr      r1, [r2]                 @ 020AA75C 001092e5
    ldr      r0, [r5, #0x30]          @ 020AA760 300095e5
    cmp      r1, r0                   @ 020AA764 000051e1
    ldreq    r1, [r2, #4]             @ 020AA768 04109205
    ldreq    r0, [r5, #0x34]          @ 020AA76C 34009505
    cmpeq    r1, r0                   @ 020AA770 00005101
    beq      loc_020AA788             @ 020AA774 0300000a
    .thumb
    movs     r4, r0                   @ 020AA778 0400
    b        loc_020AAABE             @ 020AA77A a0e1
    .word    0xEB000004          @ 020AA77C
    .word    0xE3A00000          @ 020AA780
    .word    0xE8BD8070          @ 020AA784
    .arm
loc_020AA788:
    mov      r0, #1                   @ 020AA788 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020AA78C 7080bde8
    .word    0x02236660          @ 020AA790

@ ======================================================================
@ sub_020AA794  [arm]  addr=0x020AA794 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AAA40, sub_020AABFC, sub_020AAC80
@   - Called from 3 known site(s)
@ ======================================================================
sub_020AA794:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020AA794 f8402de9
    ldr      r5, [pc, #0x3c]          @ 020AA798 3c509fe5
    mov      r7, r0                   @ 020AA79C 0070a0e1
    ldr      r0, [r5, r7, lsl #6]     @ 020AA7A0 070395e7
    mvn      r4, #0                   @ 020AA7A4 0040e0e3
    cmp      r0, r4                   @ 020AA7A8 040050e1
    moveq    r0, #1                   @ 020AA7AC 0100a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020AA7B0 f880bd08
    add      r6, r5, r7, lsl #6       @ 020AA7B4 076385e0
    add      r0, r6, #4               @ 020AA7B8 040086e2
    bl       sub_020AAA40             @ 020AA7BC 9f0000eb
    add      r0, r6, #0x38            @ 020AA7C0 380086e2
    bl       sub_020AABFC             @ 020AA7C4 0c0100eb
    add      r0, r6, #0x3c            @ 020AA7C8 3c0086e2
    bl       sub_020AAC80             @ 020AA7CC 2b0100eb
    str      r4, [r5, r7, lsl #6]     @ 020AA7D0 074385e7
    mov      r0, #1                   @ 020AA7D4 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020AA7D8 f880bde8
    .word    0x02236660          @ 020AA7DC

@ ======================================================================
@ sub_020AA7E0  [arm]  addr=0x020AA7E0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA7E0:
    .arm
    ldr      r1, [pc, #0x14]          @ 020AA7E0 14109fe5
    ldr      r1, [r1, r0, lsl #6]     @ 020AA7E4 001391e7
    cmn      r1, #1                   @ 020AA7E8 010071e3
    ldrne    r1, [pc, #0xc]           @ 020AA7EC 0c109f15
    moveq    r0, #0                   @ 020AA7F0 0000a003
    ldrne    r0, [r1, r0, lsl #6]     @ 020AA7F4 00039117
    bx       lr                       @ 020AA7F8 1eff2fe1
    .word    0x02236660          @ 020AA7FC
    .word    0x02236698          @ 020AA800

@ ======================================================================
@ sub_020AA804  [arm]  addr=0x020AA804 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA804:
    .arm
    ldr      r1, [pc, #0x14]          @ 020AA804 14109fe5
    ldr      r1, [r1, r0, lsl #6]     @ 020AA808 001391e7
    cmn      r1, #1                   @ 020AA80C 010071e3
    ldrne    r1, [pc, #0xc]           @ 020AA810 0c109f15
    moveq    r0, #0                   @ 020AA814 0000a003
    ldrne    r0, [r1, r0, lsl #6]     @ 020AA818 00039117
    bx       lr                       @ 020AA81C 1eff2fe1
    .word    0x02236660          @ 020AA820
    .word    0x0223669C          @ 020AA824

@ ======================================================================
@ sub_020AA828  [arm]  addr=0x020AA828 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA828:
    .arm
    ldr      r2, [pc, #0x14]          @ 020AA828 14209fe5
    ldr      r1, [r2, r0, lsl #6]     @ 020AA82C 001392e7
    cmn      r1, #1                   @ 020AA830 010071e3
    moveq    r0, #0                   @ 020AA834 0000a003
    addne    r0, r2, r0, lsl #6       @ 020AA838 00038210
    addne    r0, r0, #4               @ 020AA83C 04008012
    bx       lr                       @ 020AA840 1eff2fe1
    .word    0x02236660          @ 020AA844

@ ======================================================================
@ sub_020AA848  [arm]  addr=0x020AA848 size=0x1F8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208A23C, sub_02028E1C, sub_02028D38, sub_02028DC0, sub_02028D84, sub_0207ECA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AA848:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020AA848 f0412de9
    mov      r5, r1                   @ 020AA84C 0150a0e1
    ldr      r2, [pc, #0x1c4]         @ 020AA850 c4219fe5 | ptr 0x02121F6E
    lsl      r3, r5, #4               @ 020AA854 0532a0e1
    ldr      r1, [pc, #0x1c0]         @ 020AA858 c0119fe5 | ptr 0x02121F70
    ldrsh    r2, [r2, r3]             @ 020AA85C f32092e1
    mvn      r7, #0                   @ 020AA860 0070e0e3
    mov      r6, r0                   @ 020AA864 0060a0e1
    mov      r4, #0                   @ 020AA868 0040a0e3
    cmp      r2, r7                   @ 020AA86C 070052e1
    ldrsh    r8, [r1, r3]             @ 020AA870 f38091e1
    streq    r4, [r6]                 @ 020AA874 00408605
    streq    r4, [r6, #8]             @ 020AA878 08408605
    beq      loc_020AA8BC             @ 020AA87C 0e00000a
    ldr      r0, [pc, #0x19c]         @ 020AA880 9c019fe5
    ldm      r0, {r0, r1}             @ 020AA884 030090e8
    bl       sub_0208A23C             @ 020AA888 6b7effeb
    ldr      r1, [pc, #0x194]         @ 020AA88C 94119fe5
    str      r0, [r6]                 @ 020AA890 000086e5
    ldm      r1, {r0, r1}             @ 020AA894 030091e8
    mov      r2, r8                   @ 020AA898 0820a0e1
    bl       sub_0208A23C             @ 020AA89C 667effeb
    str      r0, [r6, #8]             @ 020AA8A0 080086e5
    ldr      r0, [r6]                 @ 020AA8A4 000096e5
    add      r1, r6, #4               @ 020AA8A8 041086e2
    bl       sub_02028E1C             @ 020AA8AC 5af9fdeb
    ldr      r0, [r6, #8]             @ 020AA8B0 080096e5
    add      r1, r6, #0xc             @ 020AA8B4 0c1086e2
    bl       sub_02028D38             @ 020AA8B8 1ef9fdeb
loc_020AA8BC:
    ldr      r0, [pc, #0x168]         @ 020AA8BC 68019fe5 | ptr 0x02121F68
    lsl      r1, r5, #4               @ 020AA8C0 0512a0e1
    ldrsh    r2, [r0, r1]             @ 020AA8C4 f12090e1
    ldr      r0, [pc, #0x160]         @ 020AA8C8 60019fe5 | ptr 0x02121F6A
    cmp      r2, r7                   @ 020AA8CC 070052e1
    ldrsh    r8, [r0, r1]             @ 020AA8D0 f18090e1
    streq    r4, [r6, #0x10]          @ 020AA8D4 10408605
    streq    r4, [r6, #0x18]          @ 020AA8D8 18408605
    beq      loc_020AA91C             @ 020AA8DC 0e00000a
    ldr      r0, [pc, #0x13c]         @ 020AA8E0 3c019fe5
    ldm      r0, {r0, r1}             @ 020AA8E4 030090e8
    bl       sub_0208A23C             @ 020AA8E8 537effeb
    ldr      r1, [pc, #0x134]         @ 020AA8EC 34119fe5
    str      r0, [r6, #0x10]          @ 020AA8F0 100086e5
    ldm      r1, {r0, r1}             @ 020AA8F4 030091e8
    mov      r2, r8                   @ 020AA8F8 0820a0e1
    bl       sub_0208A23C             @ 020AA8FC 4e7effeb
    str      r0, [r6, #0x18]          @ 020AA900 180086e5
    ldr      r0, [r6, #0x10]          @ 020AA904 100096e5
    add      r1, r6, #0x14            @ 020AA908 141086e2
    bl       sub_02028E1C             @ 020AA90C 42f9fdeb
    ldr      r0, [r6, #0x18]          @ 020AA910 180096e5
    add      r1, r6, #0x1c            @ 020AA914 1c1086e2
    bl       sub_02028D38             @ 020AA918 06f9fdeb
loc_020AA91C:
    ldr      r0, [pc, #0x110]         @ 020AA91C 10019fe5 | ptr 0x02121F72
    lsl      r1, r5, #4               @ 020AA920 0512a0e1
    ldrsh    r3, [r0, r1]             @ 020AA924 f13090e1
    ldr      r0, [pc, #0x108]         @ 020AA928 08019fe5 | ptr 0x02121F6C
    ldrsh    r2, [r0, r1]             @ 020AA92C f12090e1
    cmp      r3, r7                   @ 020AA930 070053e1
    cmpne    r2, r7                   @ 020AA934 07005211
    cmpne    r3, r2                   @ 020AA938 02005311
    movne    r0, #0                   @ 020AA93C 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 020AA940 f081bd18
    ldr      r0, [pc, #0xf0]          @ 020AA944 f0009fe5
    cmp      r2, r7                   @ 020AA948 070052e1
    ldm      r0, {r0, r1}             @ 020AA94C 030090e8
    moveq    r2, r3                   @ 020AA950 0320a001
    bl       sub_0208A23C             @ 020AA954 387effeb
    add      r1, r6, #0x28            @ 020AA958 281086e2
    str      r0, [r6, #0x20]          @ 020AA95C 200086e5
    bl       sub_02028DC0             @ 020AA960 16f9fdeb
    cmp      r0, #0                   @ 020AA964 000050e3
    ldr      r0, [r6, #0x20]          @ 020AA968 200096e5
    streq    r4, [r6, #0x28]          @ 020AA96C 28408605
    add      r1, r6, #0x24            @ 020AA970 241086e2
    bl       sub_02028D84             @ 020AA974 02f9fdeb
    ldr      r0, [r6, #0x24]          @ 020AA978 240096e5
    ldr      r1, [r6, #0x28]          @ 020AA97C 281096e5
    bl       sub_0207ECA0             @ 020AA980 c650ffeb
    mvn      r4, #0                   @ 020AA984 0040e0e3
    ldr      r0, [r6]                 @ 020AA988 000096e5
    mov      r2, r4                   @ 020AA98C 0420a0e1
    cmp      r0, #0                   @ 020AA990 000050e3
    ldrne    r0, [r6, #4]             @ 020AA994 04009615
    mov      r1, r4                   @ 020AA998 0410a0e1
    ldrhne   r1, [r0]                 @ 020AA99C b010d011
    ldrhne   r2, [r0, #2]             @ 020AA9A0 b220d011
    ldr      r0, [r6, #0x10]          @ 020AA9A4 100096e5
    mov      r3, r4                   @ 020AA9A8 0430a0e1
    cmp      r0, #0                   @ 020AA9AC 000050e3
    ldrne    r0, [r6, #0x14]          @ 020AA9B0 14009615
    ldrhne   r3, [r0]                 @ 020AA9B4 b030d011
    ldrhne   r4, [r0, #2]             @ 020AA9B8 b240d011
    cmp      r1, r7                   @ 020AA9BC 070051e1
    cmpeq    r3, r7                   @ 020AA9C0 07005301
    cmpeq    r2, r7                   @ 020AA9C4 07005201
    cmpeq    r4, r7                   @ 020AA9C8 07005401
    moveq    r0, #0                   @ 020AA9CC 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 020AA9D0 f081bd08
    cmp      r1, r7                   @ 020AA9D4 070051e1
    cmpne    r3, r7                   @ 020AA9D8 07005311
    cmpne    r1, r3                   @ 020AA9DC 03005111
    movne    r0, #0                   @ 020AA9E0 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 020AA9E4 f081bd18
    cmp      r2, r7                   @ 020AA9E8 070052e1
    cmpne    r4, r7                   @ 020AA9EC 07005411
    cmpne    r2, r4                   @ 020AA9F0 04005211
    movne    r0, #0                   @ 020AA9F4 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 020AA9F8 f081bd18
    cmp      r3, r7                   @ 020AA9FC 070053e1
    moveq    r3, r1                   @ 020AAA00 0130a001
    cmp      r4, r7                   @ 020AAA04 070054e1
    moveq    r4, r2                   @ 020AAA08 0240a001
    str      r3, [r6, #0x2c]          @ 020AAA0C 2c3086e5
    str      r4, [r6, #0x30]          @ 020AAA10 304086e5
    mov      r0, #1                   @ 020AAA14 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020AAA18 f081bde8
    .word    0x02121F6E          @ 020AAA1C
    .word    0x02121F70          @ 020AAA20
    .word    0x02236648          @ 020AAA24
    .word    0x02236650          @ 020AAA28
    .word    0x02121F68          @ 020AAA2C
    .word    0x02121F6A          @ 020AAA30
    .word    0x02121F72          @ 020AAA34
    .word    0x02121F6C          @ 020AAA38
    .word    0x02236658          @ 020AAA3C

@ ======================================================================
@ sub_020AAA40  [arm]  addr=0x020AAA40 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AAA40:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020AAA40 f8402de9
    mov      r4, r0                   @ 020AAA44 0040a0e1
    ldr      r7, [r4]                 @ 020AAA48 007094e5
    ldr      r5, [pc, #0xdc]          @ 020AAA4C dc509fe5
    cmp      r7, #0                   @ 020AAA50 000057e3
    mov      r6, #0                   @ 020AAA54 0060a0e3
    beq      loc_020AAA7C             @ 020AAA58 0700000a
    cmp      r7, #0                   @ 020AAA5C 000057e3
    beq      loc_020AAA68             @ 020AAA60 0000000a
    bl       alloc_count_dec          @ 020AAA64 b13dffeb
loc_020AAA68:
    ldr      r0, [r5]                 @ 020AAA68 000095e5
    mov      r1, r7                   @ 020AAA6C 0710a0e1
    bl       heap_free                @ 020AAA70 21f7fdeb
    str      r6, [r4]                 @ 020AAA74 006084e5
    str      r6, [r4, #4]             @ 020AAA78 046084e5
loc_020AAA7C:
    ldr      r7, [r4, #8]             @ 020AAA7C 087094e5
    cmp      r7, #0                   @ 020AAA80 000057e3
    beq      loc_020AAAA4             @ 020AAA84 0600000a
    beq      loc_020AAA90             @ 020AAA88 0000000a
    bl       alloc_count_dec          @ 020AAA8C a73dffeb
loc_020AAA90:
    ldr      r0, [r5]                 @ 020AAA90 000095e5
    mov      r1, r7                   @ 020AAA94 0710a0e1
    bl       heap_free                @ 020AAA98 17f7fdeb
    str      r6, [r4, #8]             @ 020AAA9C 086084e5
    str      r6, [r4, #0xc]           @ 020AAAA0 0c6084e5
loc_020AAAA4:
    ldr      r7, [r4, #0x10]          @ 020AAAA4 107094e5
    cmp      r7, #0                   @ 020AAAA8 000057e3
    beq      loc_020AAACC             @ 020AAAAC 0600000a
    beq      loc_020AAAB8             @ 020AAAB0 0000000a
    bl       alloc_count_dec          @ 020AAAB4 9d3dffeb
loc_020AAAB8:
    ldr      r0, [r5]                 @ 020AAAB8 000095e5
    mov      r1, r7                   @ 020AAABC 0710a0e1
    bl       heap_free                @ 020AAAC0 0df7fdeb
    str      r6, [r4, #0x10]          @ 020AAAC4 106084e5
    str      r6, [r4, #0x14]          @ 020AAAC8 146084e5
loc_020AAACC:
    ldr      r7, [r4, #0x18]          @ 020AAACC 187094e5
    cmp      r7, #0                   @ 020AAAD0 000057e3
    beq      loc_020AAAF4             @ 020AAAD4 0600000a
    beq      loc_020AAAE0             @ 020AAAD8 0000000a
    bl       alloc_count_dec          @ 020AAADC 933dffeb
loc_020AAAE0:
    ldr      r0, [r5]                 @ 020AAAE0 000095e5
    mov      r1, r7                   @ 020AAAE4 0710a0e1
    bl       heap_free                @ 020AAAE8 03f7fdeb
    str      r6, [r4, #0x18]          @ 020AAAEC 186084e5
    str      r6, [r4, #0x1c]          @ 020AAAF0 1c6084e5
loc_020AAAF4:
    ldr      r7, [r4, #0x20]          @ 020AAAF4 207094e5
    cmp      r7, #0                   @ 020AAAF8 000057e3
    beq      loc_020AAB20             @ 020AAAFC 0700000a
    beq      loc_020AAB08             @ 020AAB00 0000000a
    bl       alloc_count_dec          @ 020AAB04 893dffeb
loc_020AAB08:
    ldr      r0, [r5]                 @ 020AAB08 000095e5
    mov      r1, r7                   @ 020AAB0C 0710a0e1
    bl       heap_free                @ 020AAB10 f9f6fdeb
    str      r6, [r4, #0x20]          @ 020AAB14 206084e5
    str      r6, [r4, #0x24]          @ 020AAB18 246084e5
    str      r6, [r4, #0x28]          @ 020AAB1C 286084e5
loc_020AAB20:
    str      r6, [r4, #0x2c]          @ 020AAB20 2c6084e5
    str      r6, [r4, #0x30]          @ 020AAB24 306084e5
    mov      r0, #1                   @ 020AAB28 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020AAB2C f880bde8
    .word    0x02173614          @ 020AAB30

@ ======================================================================
@ sub_020AAB34  [arm]  addr=0x020AAB34 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_0208A23C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AAB34:
    .arm
    push     {r3, r4, r5, lr}         @ 020AAB34 38402de9
    ldr      r2, [pc, #0xac]          @ 020AAB38 ac209fe5 | ptr 0x02121F64
    lsl      r1, r1, #4               @ 020AAB3C 0112a0e1
    ldrsh    r2, [r2, r1]             @ 020AAB40 f12092e1
    mov      r4, r0                   @ 020AAB44 0040a0e1
    cmp      r2, #0                   @ 020AAB48 000052e3
    bge      loc_020AABB8             @ 020AAB4C 190000aa
    ldr      r0, [pc, #0x98]          @ 020AAB50 98009fe5
    mov      r1, #0x20                @ 020AAB54 2010a0e3
    ldr      r0, [r0]                 @ 020AAB58 000090e5
    mov      r2, #4                   @ 020AAB5C 0420a0e3
    bl       heap_alloc               @ 020AAB60 d9f6fdeb
    movs     r5, r0                   @ 020AAB64 0050b0e1
    beq      loc_020AAB70             @ 020AAB68 0000000a
    bl       alloc_count_inc          @ 020AAB6C 693dffeb
loc_020AAB70:
    ldr      r0, [pc, #0x7c]          @ 020AAB70 7c009fe5
    str      r5, [r4]                 @ 020AAB74 005084e5
    str      r0, [r5]                 @ 020AAB78 000085e5
    mov      r2, #1                   @ 020AAB7C 0120a0e3
    str      r2, [r5, #4]             @ 020AAB80 042085e5
    mov      r1, #0                   @ 020AAB84 0010a0e3
    strb     r1, [r5, #8]             @ 020AAB88 0810c5e5
    mov      r0, #0x64                @ 020AAB8C 6400a0e3
    strb     r2, [r5, #9]             @ 020AAB90 0920c5e5
    strh     r0, [r5, #0xa]           @ 020AAB94 ba00c5e1
    sub      r0, r0, #0x65            @ 020AAB98 650040e2
    strh     r0, [r5, #0xc]           @ 020AAB9C bc00c5e1
    strh     r0, [r5, #0xe]           @ 020AABA0 be00c5e1
    str      r1, [r5, #0x10]          @ 020AABA4 101085e5
    str      r1, [r5, #0x14]          @ 020AABA8 141085e5
    str      r1, [r5, #0x18]          @ 020AABAC 181085e5
    str      r1, [r5, #0x1c]          @ 020AABB0 1c1085e5
    b        loc_020AABC8             @ 020AABB4 030000ea
loc_020AABB8:
    ldr      r0, [pc, #0x38]          @ 020AABB8 38009fe5
    ldm      r0, {r0, r1}             @ 020AABBC 030090e8
    bl       sub_0208A23C             @ 020AABC0 9d7dffeb
    str      r0, [r4]                 @ 020AABC4 000084e5
loc_020AABC8:
    ldr      r2, [r4]                 @ 020AABC8 002094e5
    mov      r0, #1                   @ 020AABCC 0100a0e3
    ldr      r1, [r2, #0x14]          @ 020AABD0 141092e5
    add      r1, r1, r2               @ 020AABD4 021081e0
    str      r1, [r2, #0x14]          @ 020AABD8 141082e5
    ldr      r1, [r2, #0x1c]          @ 020AABDC 1c1092e5
    add      r1, r1, r2               @ 020AABE0 021081e0
    str      r1, [r2, #0x1c]          @ 020AABE4 1c1082e5
    pop      {r3, r4, r5, pc}         @ 020AABE8 3880bde8
    .word    0x02121F64          @ 020AABEC
    .word    0x02173614          @ 020AABF0
    .word    0x4D415049          @ 020AABF4
    .word    0x02236638          @ 020AABF8

@ ======================================================================
@ sub_020AABFC  [arm]  addr=0x020AABFC size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AABFC:
    .arm
    push     {r3, r4, r5, lr}         @ 020AABFC 38402de9
    mov      r5, r0                   @ 020AAC00 0050a0e1
    ldr      r4, [r5]                 @ 020AAC04 004095e5
    cmp      r4, #0                   @ 020AAC08 000054e3
    moveq    r0, #1                   @ 020AAC0C 0100a003
    popeq    {r3, r4, r5, pc}         @ 020AAC10 3880bd08
    beq      loc_020AAC1C             @ 020AAC14 0000000a
    bl       alloc_count_dec          @ 020AAC18 443dffeb
loc_020AAC1C:
    ldr      r0, [pc, #0x18]          @ 020AAC1C 18009fe5
    mov      r1, r4                   @ 020AAC20 0410a0e1
    ldr      r0, [r0]                 @ 020AAC24 000090e5
    bl       heap_free                @ 020AAC28 b3f6fdeb
    mov      r0, #0                   @ 020AAC2C 0000a0e3
    str      r0, [r5]                 @ 020AAC30 000085e5
    mov      r0, #1                   @ 020AAC34 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020AAC38 3880bde8
    .word    0x02173614          @ 020AAC3C

@ ======================================================================
@ sub_020AAC40  [arm]  addr=0x020AAC40 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AAC6C, sub_0208A23C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AAC40:
    .arm
    push     {r4, lr}                 @ 020AAC40 10402de9
    ldr      r2, [pc, #0x2c]          @ 020AAC44 2c209fe5 | ptr 0x02121F66
    lsl      r1, r1, #4               @ 020AAC48 0112a0e1
    ldrsh    r2, [r2, r1]             @ 020AAC4C f12092e1
    mov      r4, r0                   @ 020AAC50 0040a0e1
    cmp      r2, #0                   @ 020AAC54 000052e3
    movlt    r0, #0                   @ 020AAC58 0000a0b3
    blt      sub_020AAC6C             @ 020AAC5C 020000ba
    ldr      r0, [pc, #0x14]          @ 020AAC60 14009fe5
    ldm      r0, {r0, r1}             @ 020AAC64 030090e8
    bl       sub_0208A23C             @ 020AAC68 737dffeb

@ ======================================================================
@ sub_020AAC6C  [arm]  addr=0x020AAC6C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AAC6C:
    .arm
    str      r0, [r4]                 @ 020AAC6C 000084e5
    mov      r0, #1                   @ 020AAC70 0100a0e3
    pop      {r4, pc}                 @ 020AAC74 1080bde8
    .word    0x02121F66          @ 020AAC78
    .word    0x02236640          @ 020AAC7C

@ ======================================================================
@ sub_020AAC80  [arm]  addr=0x020AAC80 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AAC80:
    .arm
    push     {r3, r4, r5, lr}         @ 020AAC80 38402de9
    mov      r5, r0                   @ 020AAC84 0050a0e1
    ldr      r4, [r5]                 @ 020AAC88 004095e5
    cmp      r4, #0                   @ 020AAC8C 000054e3
    moveq    r0, #1                   @ 020AAC90 0100a003
    popeq    {r3, r4, r5, pc}         @ 020AAC94 3880bd08
    beq      loc_020AACBC             @ 020AAC98 0700000a
    beq      loc_020AACA4             @ 020AAC9C 0000000a
    bl       alloc_count_dec          @ 020AACA0 223dffeb
loc_020AACA4:
    ldr      r0, [pc, #0x18]          @ 020AACA4 18009fe5
    mov      r1, r4                   @ 020AACA8 0410a0e1
    ldr      r0, [r0]                 @ 020AACAC 000090e5
    bl       heap_free                @ 020AACB0 91f6fdeb
    mov      r0, #0                   @ 020AACB4 0000a0e3
    str      r0, [r5]                 @ 020AACB8 000085e5
loc_020AACBC:
    mov      r0, #1                   @ 020AACBC 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020AACC0 3880bde8
    .word    0x02173614          @ 020AACC4

@ ======================================================================
@ sub_020AACC8  [arm]  addr=0x020AACC8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AA608, sub_020A9410, sub_020A6818, sub_020A8430, sub_020A5EF8, sub_020A9E5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AACC8:
    .arm
    push     {r3, lr}                 @ 020AACC8 08402de9
    ldr      r0, [pc, #0x24]          @ 020AACCC 24009fe5
    mov      r1, #0                   @ 020AACD0 0010a0e3
    str      r1, [r0]                 @ 020AACD4 001080e5
    str      r1, [r0, #4]             @ 020AACD8 041080e5
    bl       sub_020AA608             @ 020AACDC 49feffeb
    bl       sub_020A9410             @ 020AACE0 caf9ffeb
    bl       sub_020A6818             @ 020AACE4 cbeeffeb
    bl       sub_020A8430             @ 020AACE8 d0f5ffeb
    bl       sub_020A5EF8             @ 020AACEC 81ecffeb
    bl       sub_020A9E5C             @ 020AACF0 59fcffeb
    pop      {r3, pc}                 @ 020AACF4 0880bde8
    .word    0x022366E0          @ 020AACF8

@ ======================================================================
@ cache_mpu_020AACFC  [arm]  addr=0x020AACFC size=0x80  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040, sub_020ABE60, sub_020AC000
@   - Called from 2 known site(s)
@ ======================================================================
cache_mpu_020AACFC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020AACFC f8432de9
    ldr      r4, [pc, #0x68]          @ 020AAD00 68409fe5
    mov      r7, r0                   @ 020AAD04 0070a0e1
    ldr      r0, [r4, r7, lsl #2]     @ 020AAD08 070194e7
    mov      r8, r1                   @ 020AAD0C 0180a0e1
    cmp      r0, #0                   @ 020AAD10 000050e3
    mov      r6, r2                   @ 020AAD14 0260a0e1
    mov      r5, r3                   @ 020AAD18 0350a0e1
    movne    r0, #0                   @ 020AAD1C 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020AAD20 f883bd18
    ldr      r0, [pc, #0x48]          @ 020AAD24 48009fe5 | func pointer
    ldr      r1, [pc, #0x48]          @ 020AAD28 48109fe5 | func pointer
    mov      r2, #0x200               @ 020AAD2C 022ca0e3
    bl       cache_mpu_02079040       @ 020AAD30 c238ffeb
    mov      sb, r0                   @ 020AAD34 0090a0e1
    mov      r1, r7                   @ 020AAD38 0710a0e1
    mov      r2, r8                   @ 020AAD3C 0820a0e1
    bl       sub_020ABE60             @ 020AAD40 460400eb
    ldr      r0, [sb, #0x14]          @ 020AAD44 140099e5
    mov      r8, #0                   @ 020AAD48 0080a0e3
    str      r0, [r4, r7, lsl #2]     @ 020AAD4C 070184e7
    mov      r0, sb                   @ 020AAD50 0900a0e1
    mov      r1, r6                   @ 020AAD54 0610a0e1
    mov      r2, r5                   @ 020AAD58 0520a0e1
    mov      r3, r8                   @ 020AAD5C 0830a0e1
    bl       sub_020AC000             @ 020AAD60 a60400eb
    str      r8, [sb, #0x2c]          @ 020AAD64 2c8089e5
    mov      r0, #1                   @ 020AAD68 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020AAD6C f883bde8
    .word    0x022366E0          @ 020AAD70
    .word    0x020ABE28          @ 020AAD74 | func pointer -> sub_020ABE28
    .word    0x020ABE38          @ 020AAD78 | func pointer -> sub_020ABE38

@ ======================================================================
@ sub_020AAD7C  [arm]  addr=0x020AAD7C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 6 known site(s)
@ ======================================================================
sub_020AAD7C:
    .arm
    push     {r4, r5, r6, lr}         @ 020AAD7C 70402de9
    ldr      r1, [pc, #0xdc]          @ 020AAD80 dc109fe5
    mov      r6, r0                   @ 020AAD84 0060a0e1
    ldr      r0, [r1, r6, lsl #2]     @ 020AAD88 060191e7
    cmp      r0, #0                   @ 020AAD8C 000050e3
    moveq    r5, #0                   @ 020AAD90 0050a003
    beq      loc_020AADA0             @ 020AAD94 0100000a
    bl       task_find_by_id          @ 020AAD98 ef38ffeb
    mov      r5, r0                   @ 020AAD9C 0050a0e1
loc_020AADA0:
    cmp      r5, #0                   @ 020AADA0 000055e3
    moveq    r0, #0                   @ 020AADA4 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AADA8 7080bd08
    mov      r4, #0                   @ 020AADAC 0040a0e3

@ ======================================================================
@ sub_020AADB0  [arm]  addr=0x020AADB0 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AB2C0, sub_020AADB0, sub_020AB340, sub_020AB088
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AADB0:
    .arm
    mov      r0, r6                   @ 020AADB0 0600a0e1
    add      r1, r4, #8               @ 020AADB4 081084e2
    bl       sub_020AB2C0             @ 020AADB8 400100eb
    add      r4, r4, #1               @ 020AADBC 014084e2
    cmp      r4, #0x14                @ 020AADC0 140054e3
    blt      sub_020AADB0             @ 020AADC4 f9ffffba
    mov      r0, r6                   @ 020AADC8 0600a0e1
    mov      r1, #0                   @ 020AADCC 0010a0e3
    bl       sub_020AB340             @ 020AADD0 5a0100eb
    cmp      r0, #0                   @ 020AADD4 000050e3
    beq      loc_020AADE4             @ 020AADD8 0100000a
    mov      r0, r6                   @ 020AADDC 0600a0e1
    bl       sub_020AB088             @ 020AADE0 a80000eb
loc_020AADE4:
    mov      r4, #1                   @ 020AADE4 0140a0e3
    mov      r0, r6                   @ 020AADE8 0600a0e1
    mov      r1, r4                   @ 020AADEC 0410a0e1
    bl       sub_020AB340             @ 020AADF0 520100eb
    cmp      r0, #0                   @ 020AADF4 000050e3
    beq      loc_020AAE08             @ 020AADF8 0200000a
    mov      r0, r6                   @ 020AADFC 0600a0e1
    mov      r1, r4                   @ 020AAE00 0410a0e1
    bl       sub_020AB2C0             @ 020AAE04 2d0100eb
loc_020AAE08:
    mov      r4, #2                   @ 020AAE08 0240a0e3
    mov      r0, r6                   @ 020AAE0C 0600a0e1
    mov      r1, r4                   @ 020AAE10 0410a0e1
    bl       sub_020AB340             @ 020AAE14 490100eb
    cmp      r0, #0                   @ 020AAE18 000050e3
    beq      loc_020AAE2C             @ 020AAE1C 0200000a
    mov      r0, r6                   @ 020AAE20 0600a0e1
    mov      r1, r4                   @ 020AAE24 0410a0e1
    bl       sub_020AB2C0             @ 020AAE28 240100eb
loc_020AAE2C:
    mov      r4, #3                   @ 020AAE2C 0340a0e3
    mov      r0, r6                   @ 020AAE30 0600a0e1
    mov      r1, r4                   @ 020AAE34 0410a0e1
    bl       sub_020AB340             @ 020AAE38 400100eb
    cmp      r0, #0                   @ 020AAE3C 000050e3
    beq      loc_020AAE50             @ 020AAE40 0200000a
    mov      r0, r6                   @ 020AAE44 0600a0e1
    mov      r1, r4                   @ 020AAE48 0410a0e1
    bl       sub_020AB2C0             @ 020AAE4C 1b0100eb
loc_020AAE50:
    ldr      r1, [r5, #0x1c]          @ 020AAE50 1c1095e5
    mov      r0, #1                   @ 020AAE54 0100a0e3
    orr      r1, r1, #2               @ 020AAE58 021081e3
    str      r1, [r5, #0x1c]          @ 020AAE5C 1c1085e5
    pop      {r4, r5, r6, pc}         @ 020AAE60 7080bde8
    .word    0x022366E0          @ 020AAE64

@ ======================================================================
@ sub_020AAE68  [arm]  addr=0x020AAE68 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_020AAE68:
    .arm
    ldr      r1, [pc, #0x10]          @ 020AAE68 10109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 020AAE6C 000191e7
    cmp      r0, #0                   @ 020AAE70 000050e3
    moveq    r0, #1                   @ 020AAE74 0100a003
    movne    r0, #0                   @ 020AAE78 0000a013
    bx       lr                       @ 020AAE7C 1eff2fe1
    .word    0x022366E0          @ 020AAE80

@ ======================================================================
@ sub_020AAE84  [arm]  addr=0x020AAE84 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, thunk_020A6F60, sub_020A6234, sub_020AA11C
@   - Called from 3 known site(s)
@ ======================================================================
sub_020AAE84:
    .arm
    push     {r3, r4, r5, lr}         @ 020AAE84 38402de9
    ldr      r2, [pc, #0x7c]          @ 020AAE88 7c209fe5
    mov      r5, r1                   @ 020AAE8C 0150a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AAE90 000192e7
    cmp      r0, #0                   @ 020AAE94 000050e3
    moveq    r4, #0                   @ 020AAE98 0040a003
    beq      loc_020AAEA8             @ 020AAE9C 0100000a
    bl       task_find_by_id          @ 020AAEA0 ad38ffeb
    mov      r4, r0                   @ 020AAEA4 0040a0e1
loc_020AAEA8:
    cmp      r4, #0                   @ 020AAEA8 000054e3
    moveq    r0, #0                   @ 020AAEAC 0000a003
    popeq    {r3, r4, r5, pc}         @ 020AAEB0 3880bd08
    cmp      r5, #0                   @ 020AAEB4 000055e3
    moveq    r0, #0                   @ 020AAEB8 0000a003
    popeq    {r3, r4, r5, pc}         @ 020AAEBC 3880bd08
    ldr      r0, [r4, #0x24]          @ 020AAEC0 240094e5
    add      r1, r5, #0xc             @ 020AAEC4 0c1085e2
    str      r0, [r5]                 @ 020AAEC8 000085e5
    ldr      r0, [r4, #0x48]          @ 020AAECC 480094e5
    str      r0, [r5, #4]             @ 020AAED0 040085e5
    ldr      r0, [r4, #0x54]          @ 020AAED4 540094e5
    str      r0, [r5, #8]             @ 020AAED8 080085e5
    ldr      r0, [r4, #0x3c]          @ 020AAEDC 3c0094e5
    bl       thunk_020A6F60           @ 020AAEE0 1ef0ffeb
    add      r1, r5, #0x33c           @ 020AAEE4 cf1f85e2
    ldr      r0, [r4, #0x40]          @ 020AAEE8 400094e5
    add      r1, r1, #0xc00           @ 020AAEEC 031b81e2
    bl       sub_020A6234             @ 020AAEF0 cfecffeb
    add      r1, r5, #0x34c           @ 020AAEF4 d31f85e2
    ldr      r0, [r4, #0x44]          @ 020AAEF8 440094e5
    add      r1, r1, #0xc00           @ 020AAEFC 031b81e2
    bl       sub_020AA11C             @ 020AAF00 85fcffeb
    mov      r0, #1                   @ 020AAF04 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020AAF08 3880bde8
    .word    0x022366E0          @ 020AAF0C

@ ======================================================================
@ cache_mpu_020AAF10  [arm]  addr=0x020AAF10 size=0x78  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040, sub_020ABE60, sub_020AC000
@   - Called from 5 known site(s)
@ ======================================================================
cache_mpu_020AAF10:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020AAF10 f0412de9
    ldr      r6, [pc, #0x60]          @ 020AAF14 60609fe5
    mov      r8, r0                   @ 020AAF18 0080a0e1
    ldr      r0, [r6, r8, lsl #2]     @ 020AAF1C 080196e7
    mov      r7, r1                   @ 020AAF20 0170a0e1
    cmp      r0, #0                   @ 020AAF24 000050e3
    movne    r0, #0                   @ 020AAF28 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 020AAF2C f081bd18
    ldr      r0, [pc, #0x48]          @ 020AAF30 48009fe5 | func pointer
    ldr      r1, [pc, #0x48]          @ 020AAF34 48109fe5 | func pointer
    mov      r2, #0x200               @ 020AAF38 022ca0e3
    bl       cache_mpu_02079040       @ 020AAF3C 3f38ffeb
    ldr      r2, [r7]                 @ 020AAF40 002097e5
    mov      r5, r0                   @ 020AAF44 0050a0e1
    mov      r1, r8                   @ 020AAF48 0810a0e1
    bl       sub_020ABE60             @ 020AAF4C c30300eb
    mov      r4, #0                   @ 020AAF50 0040a0e3
    ldr      r1, [r5, #0x14]          @ 020AAF54 141095e5
    mov      r0, r5                   @ 020AAF58 0500a0e1
    str      r1, [r6, r8, lsl #2]     @ 020AAF5C 081186e7
    mov      r1, r4                   @ 020AAF60 0410a0e1
    mov      r2, r4                   @ 020AAF64 0420a0e1
    mov      r3, r7                   @ 020AAF68 0730a0e1
    bl       sub_020AC000             @ 020AAF6C 230400eb
    str      r4, [r5, #0x2c]          @ 020AAF70 2c4085e5
    mov      r0, #1                   @ 020AAF74 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020AAF78 f081bde8
    .word    0x022366E0          @ 020AAF7C
    .word    0x020ABE28          @ 020AAF80 | func pointer -> sub_020ABE28
    .word    0x020ABE38          @ 020AAF84 | func pointer -> sub_020ABE38

@ ======================================================================
@ sub_020AAF88  [arm]  addr=0x020AAF88 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AAF88:
    .arm
    push     {r4, lr}                 @ 020AAF88 10402de9
    ldr      r2, [pc, #0x44]          @ 020AAF8C 44209fe5
    mov      r4, r1                   @ 020AAF90 0140a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AAF94 000192e7
    cmp      r0, #0                   @ 020AAF98 000050e3
    moveq    r0, #0                   @ 020AAF9C 0000a003
    beq      loc_020AAFA8             @ 020AAFA0 0000000a
    bl       task_find_by_id          @ 020AAFA4 6c38ffeb
loc_020AAFA8:
    cmp      r0, #0                   @ 020AAFA8 000050e3
    moveq    r0, #0                   @ 020AAFAC 0000a003
    popeq    {r4, pc}                 @ 020AAFB0 1080bd08
    cmp      r4, #5                   @ 020AAFB4 050054e3
    movhs    r0, #0                   @ 020AAFB8 0000a023
    pophs    {r4, pc}                 @ 020AAFBC 1080bd28
    cmp      r4, #0                   @ 020AAFC0 000054e3
    cmpne    r4, #1                   @ 020AAFC4 01005413
    movne    r0, #0                   @ 020AAFC8 0000a013
    streq    r4, [r0, #0x30]          @ 020AAFCC 30408005
    moveq    r0, #1                   @ 020AAFD0 0100a003
    pop      {r4, pc}                 @ 020AAFD4 1080bde8
    .word    0x022366E0          @ 020AAFD8

@ ======================================================================
@ sub_020AAFDC  [arm]  addr=0x020AAFDC size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6E7C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020AAFDC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020AAFDC f8412de9
    sub      sp, sp, #0x2c            @ 020AAFE0 2cd04de2
    ldr      r4, [pc, #0x94]          @ 020AAFE4 94409fe5
    mov      r7, r1                   @ 020AAFE8 0170a0e1
    ldr      r0, [r4, r0, lsl #2]     @ 020AAFEC 000194e7
    mov      r6, r2                   @ 020AAFF0 0260a0e1
    cmp      r0, #0                   @ 020AAFF4 000050e3
    mov      r5, r3                   @ 020AAFF8 0350a0e1
    moveq    r4, #0                   @ 020AAFFC 0040a003
    beq      loc_020AB00C             @ 020AB000 0100000a
    bl       task_find_by_id          @ 020AB004 5438ffeb
    mov      r4, r0                   @ 020AB008 0040a0e1
loc_020AB00C:
    cmp      r4, #0                   @ 020AB00C 000054e3
    addeq    sp, sp, #0x2c            @ 020AB010 2cd08d02
    moveq    r0, #0                   @ 020AB014 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020AB018 f881bd08
    ldr      r2, [pc, #0x60]          @ 020AB01C 60209fe5
    mov      r3, #0x178               @ 020AB020 5e3fa0e3
    mov      r1, #7                   @ 020AB024 0710a0e3
    mov      r0, #2                   @ 020AB028 0200a0e3
    str      r2, [sp, #8]             @ 020AB02C 08208de5
    str      r3, [sp, #4]             @ 020AB030 04308de5
    str      r7, [sp, #0xc]           @ 020AB034 0c708de5
    str      r6, [sp, #0x10]          @ 020AB038 10608de5
    str      r5, [sp, #0x14]          @ 020AB03C 14508de5
    str      r1, [sp, #0x18]          @ 020AB040 18108de5
    str      r0, [sp, #0x1c]          @ 020AB044 1c008de5
    ldr      r0, [r4, #0x50]          @ 020AB048 500094e5
    mov      r8, #0                   @ 020AB04C 0080a0e3
    str      r0, [sp]                 @ 020AB050 00008de5
    ldr      r0, [r4, #0x3c]          @ 020AB054 3c0094e5
    ldr      r3, [r4, #0x38]          @ 020AB058 383094e5
    add      r2, sp, #4               @ 020AB05C 04208de2
    mov      r1, r8                   @ 020AB060 0810a0e1
    bl       sub_020A6E7C             @ 020AB064 84efffeb
    cmp      r0, #0                   @ 020AB068 000050e3
    moveq    r0, r8                   @ 020AB06C 0800a001
    strne    r8, [r4, #0x54]          @ 020AB070 54808415
    movne    r0, #1                   @ 020AB074 0100a013
    add      sp, sp, #0x2c            @ 020AB078 2cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020AB07C f881bde8
    .word    0x022366E0          @ 020AB080
    .word    0x000020C6          @ 020AB084

@ ======================================================================
@ sub_020AB088  [arm]  addr=0x020AB088 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6ED4
@   - Called from 7 known site(s)
@ ======================================================================
sub_020AB088:
    .arm
    push     {r3, lr}                 @ 020AB088 08402de9
    ldr      r1, [pc, #0x34]          @ 020AB08C 34109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 020AB090 000191e7
    cmp      r0, #0                   @ 020AB094 000050e3
    moveq    r0, #0                   @ 020AB098 0000a003
    beq      loc_020AB0A4             @ 020AB09C 0000000a
    bl       task_find_by_id          @ 020AB0A0 2d38ffeb
loc_020AB0A4:
    cmp      r0, #0                   @ 020AB0A4 000050e3
    moveq    r0, #0                   @ 020AB0A8 0000a003
    popeq    {r3, pc}                 @ 020AB0AC 0880bd08
    mvn      r1, #0                   @ 020AB0B0 0010e0e3
    str      r1, [r0, #0x54]          @ 020AB0B4 541080e5
    ldr      r0, [r0, #0x3c]          @ 020AB0B8 3c0090e5
    mov      r1, #0                   @ 020AB0BC 0010a0e3
    bl       sub_020A6ED4             @ 020AB0C0 83efffeb
    pop      {r3, pc}                 @ 020AB0C4 0880bde8
    .word    0x022366E0          @ 020AB0C8

@ ======================================================================
@ sub_020AB0CC  [arm]  addr=0x020AB0CC size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A7088
@   - Called from 3 known site(s)
@ ======================================================================
sub_020AB0CC:
    .arm
    push     {r3, lr}                 @ 020AB0CC 08402de9
    ldr      r1, [pc, #0x3c]          @ 020AB0D0 3c109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 020AB0D4 000191e7
    cmp      r0, #0                   @ 020AB0D8 000050e3
    moveq    r0, #0                   @ 020AB0DC 0000a003
    beq      loc_020AB0E8             @ 020AB0E0 0000000a
    bl       task_find_by_id          @ 020AB0E4 1c38ffeb
loc_020AB0E8:
    cmp      r0, #0                   @ 020AB0E8 000050e3
    moveq    r0, #0                   @ 020AB0EC 0000a003
    popeq    {r3, pc}                 @ 020AB0F0 0880bd08
    ldr      r1, [r0, #0x54]          @ 020AB0F4 541090e5
    cmn      r1, #1                   @ 020AB0F8 010071e3
    moveq    r0, #0                   @ 020AB0FC 0000a003
    popeq    {r3, pc}                 @ 020AB100 0880bd08
    ldr      r0, [r0, #0x3c]          @ 020AB104 3c0090e5
    mov      r1, #0                   @ 020AB108 0010a0e3
    bl       sub_020A7088             @ 020AB10C ddefffeb
    pop      {r3, pc}                 @ 020AB110 0880bde8
    .word    0x022366E0          @ 020AB114

@ ======================================================================
@ sub_020AB118  [arm]  addr=0x020AB118 size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6E7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AB118:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020AB118 78402de9
    sub      sp, sp, #0x2c            @ 020AB11C 2cd04de2
    ldr      r4, [pc, #0xcc]          @ 020AB120 cc409fe5
    mov      r6, r1                   @ 020AB124 0160a0e1
    ldr      r0, [r4, r0, lsl #2]     @ 020AB128 000194e7
    mov      r5, r2                   @ 020AB12C 0250a0e1
    mov      r4, r3                   @ 020AB130 0340a0e1
    cmp      r0, #0                   @ 020AB134 000050e3
    moveq    r3, #0                   @ 020AB138 0030a003
    beq      loc_020AB148             @ 020AB13C 0100000a
    bl       task_find_by_id          @ 020AB140 0538ffeb
    mov      r3, r0                   @ 020AB144 0030a0e1
loc_020AB148:
    cmp      r3, #0                   @ 020AB148 000053e3
    addeq    sp, sp, #0x2c            @ 020AB14C 2cd08d02
    moveq    r0, #0                   @ 020AB150 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 020AB154 7880bd08
    cmp      r6, #0                   @ 020AB158 000056e3
    moveq    r0, #0x100               @ 020AB15C 010ca003
    streq    r0, [sp, #8]             @ 020AB160 08008d05
    moveq    r1, #1                   @ 020AB164 0110a003
    beq      loc_020AB1A0             @ 020AB168 0c00000a
    cmp      r6, #1                   @ 020AB16C 010056e3
    moveq    r0, #0x200               @ 020AB170 020ca003
    streq    r0, [sp, #8]             @ 020AB174 08008d05
    moveq    r1, #2                   @ 020AB178 0210a003
    beq      loc_020AB1A0             @ 020AB17C 0700000a
    cmp      r6, #2                   @ 020AB180 020056e3
    moveq    r0, #0x400               @ 020AB184 010ba003
    streq    r0, [sp, #8]             @ 020AB188 08008d05
    moveq    r1, #3                   @ 020AB18C 0310a003
    beq      loc_020AB1A0             @ 020AB190 0200000a
    add      sp, sp, #0x2c            @ 020AB194 2cd08de2
    mov      r0, #0                   @ 020AB198 0000a0e3
    pop      {r3, r4, r5, r6, pc}     @ 020AB19C 7880bde8
loc_020AB1A0:
    ldr      lr, [sp, #0x40]          @ 020AB1A0 40e09de5
    ldr      ip, [sp, #0x44]          @ 020AB1A4 44c09de5
    mov      r2, #7                   @ 020AB1A8 0720a0e3
    mov      r0, #2                   @ 020AB1AC 0200a0e3
    str      r2, [sp, #0x18]          @ 020AB1B0 18208de5
    str      r5, [sp, #4]             @ 020AB1B4 04508de5
    str      r4, [sp, #0xc]           @ 020AB1B8 0c408de5
    str      lr, [sp, #0x10]          @ 020AB1BC 10e08de5
    str      ip, [sp, #0x14]          @ 020AB1C0 14c08de5
    str      r0, [sp, #0x1c]          @ 020AB1C4 1c008de5
    ldr      r0, [r3, #0x50]          @ 020AB1C8 500093e5
    add      r2, sp, #4               @ 020AB1CC 04208de2
    str      r0, [sp]                 @ 020AB1D0 00008de5
    ldr      r0, [r3, #0x3c]          @ 020AB1D4 3c0093e5
    ldr      r3, [r3, #0x38]          @ 020AB1D8 383093e5
    bl       sub_020A6E7C             @ 020AB1DC 26efffeb
    cmp      r0, #0                   @ 020AB1E0 000050e3
    movne    r0, #1                   @ 020AB1E4 0100a013
    moveq    r0, #0                   @ 020AB1E8 0000a003
    add      sp, sp, #0x2c            @ 020AB1EC 2cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020AB1F0 7880bde8
    .word    0x022366E0          @ 020AB1F4

@ ======================================================================
@ sub_020AB1F8  [arm]  addr=0x020AB1F8 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6ED4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AB1F8:
    .arm
    push     {r4, lr}                 @ 020AB1F8 10402de9
    ldr      r2, [pc, #0x54]          @ 020AB1FC 54209fe5
    mov      r4, r1                   @ 020AB200 0140a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AB204 000192e7
    cmp      r0, #0                   @ 020AB208 000050e3
    moveq    r0, #0                   @ 020AB20C 0000a003
    beq      loc_020AB218             @ 020AB210 0000000a
    bl       task_find_by_id          @ 020AB214 d037ffeb
loc_020AB218:
    cmp      r0, #0                   @ 020AB218 000050e3
    moveq    r0, #0                   @ 020AB21C 0000a003
    popeq    {r4, pc}                 @ 020AB220 1080bd08
    mvn      r1, #0                   @ 020AB224 0010e0e3
    cmp      r4, #0                   @ 020AB228 000054e3
    moveq    r1, #1                   @ 020AB22C 0110a003
    cmp      r4, #1                   @ 020AB230 010054e3
    moveq    r1, #2                   @ 020AB234 0210a003
    cmp      r4, #2                   @ 020AB238 020054e3
    moveq    r1, #3                   @ 020AB23C 0310a003
    cmn      r1, #1                   @ 020AB240 010071e3
    moveq    r0, #0                   @ 020AB244 0000a003
    popeq    {r4, pc}                 @ 020AB248 1080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB24C 3c0090e5
    bl       sub_020A6ED4             @ 020AB250 1fefffeb
    pop      {r4, pc}                 @ 020AB254 1080bde8
    .word    0x022366E0          @ 020AB258

@ ======================================================================
@ sub_020AB25C  [arm]  addr=0x020AB25C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6E7C
@   - Called from 5 known site(s)
@ ======================================================================
sub_020AB25C:
    .arm
    push     {r3, r4, r5, lr}         @ 020AB25C 38402de9
    ldr      r3, [pc, #0x54]          @ 020AB260 54309fe5
    mov      r5, r1                   @ 020AB264 0150a0e1
    ldr      r0, [r3, r0, lsl #2]     @ 020AB268 000193e7
    mov      r4, r2                   @ 020AB26C 0240a0e1
    cmp      r0, #0                   @ 020AB270 000050e3
    moveq    r2, #0                   @ 020AB274 0020a003
    beq      loc_020AB284             @ 020AB278 0100000a
    bl       task_find_by_id          @ 020AB27C b637ffeb
    mov      r2, r0                   @ 020AB280 0020a0e1
loc_020AB284:
    cmp      r2, #0                   @ 020AB284 000052e3
    moveq    r0, #0                   @ 020AB288 0000a003
    popeq    {r3, r4, r5, pc}         @ 020AB28C 3880bd08
    ldr      r0, [r2, #0x50]          @ 020AB290 500092e5
    mov      r1, r5                   @ 020AB294 0510a0e1
    str      r0, [sp]                 @ 020AB298 00008de5
    ldr      r0, [r2, #0x3c]          @ 020AB29C 3c0092e5
    ldr      r3, [r2, #0x38]          @ 020AB2A0 383092e5
    mov      r2, r4                   @ 020AB2A4 0420a0e1
    bl       sub_020A6E7C             @ 020AB2A8 f3eeffeb
    cmp      r0, #0                   @ 020AB2AC 000050e3
    movne    r0, #1                   @ 020AB2B0 0100a013
    moveq    r0, #0                   @ 020AB2B4 0000a003
    pop      {r3, r4, r5, pc}         @ 020AB2B8 3880bde8
    .word    0x022366E0          @ 020AB2BC

@ ======================================================================
@ sub_020AB2C0  [arm]  addr=0x020AB2C0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6ED4
@   - Called from 11 known site(s)
@ ======================================================================
sub_020AB2C0:
    .arm
    push     {r4, lr}                 @ 020AB2C0 10402de9
    ldr      r2, [pc, #0x30]          @ 020AB2C4 30209fe5
    mov      r4, r1                   @ 020AB2C8 0140a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AB2CC 000192e7
    cmp      r0, #0                   @ 020AB2D0 000050e3
    moveq    r0, #0                   @ 020AB2D4 0000a003
    beq      loc_020AB2E0             @ 020AB2D8 0000000a
    bl       task_find_by_id          @ 020AB2DC 9e37ffeb
loc_020AB2E0:
    cmp      r0, #0                   @ 020AB2E0 000050e3
    moveq    r0, #0                   @ 020AB2E4 0000a003
    popeq    {r4, pc}                 @ 020AB2E8 1080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB2EC 3c0090e5
    mov      r1, r4                   @ 020AB2F0 0410a0e1
    bl       sub_020A6ED4             @ 020AB2F4 f6eeffeb
    pop      {r4, pc}                 @ 020AB2F8 1080bde8
    .word    0x022366E0          @ 020AB2FC

@ ======================================================================
@ sub_020AB300  [arm]  addr=0x020AB300 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6EF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AB300:
    .arm
    push     {r4, lr}                 @ 020AB300 10402de9
    ldr      r2, [pc, #0x30]          @ 020AB304 30209fe5
    mov      r4, r1                   @ 020AB308 0140a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AB30C 000192e7
    cmp      r0, #0                   @ 020AB310 000050e3
    moveq    r0, #0                   @ 020AB314 0000a003
    beq      loc_020AB320             @ 020AB318 0000000a
    bl       task_find_by_id          @ 020AB31C 8e37ffeb
loc_020AB320:
    cmp      r0, #0                   @ 020AB320 000050e3
    moveq    r0, #0                   @ 020AB324 0000a003
    popeq    {r4, pc}                 @ 020AB328 1080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB32C 3c0090e5
    mov      r1, r4                   @ 020AB330 0410a0e1
    bl       sub_020A6EF8             @ 020AB334 efeeffeb
    pop      {r4, pc}                 @ 020AB338 1080bde8
    .word    0x022366E0          @ 020AB33C

@ ======================================================================
@ sub_020AB340  [arm]  addr=0x020AB340 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6F3C
@   - Called from 11 known site(s)
@ ======================================================================
sub_020AB340:
    .arm
    push     {r4, lr}                 @ 020AB340 10402de9
    ldr      r2, [pc, #0x30]          @ 020AB344 30209fe5
    mov      r4, r1                   @ 020AB348 0140a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AB34C 000192e7
    cmp      r0, #0                   @ 020AB350 000050e3
    moveq    r0, #0                   @ 020AB354 0000a003
    beq      loc_020AB360             @ 020AB358 0000000a
    bl       task_find_by_id          @ 020AB35C 7e37ffeb
loc_020AB360:
    cmp      r0, #0                   @ 020AB360 000050e3
    moveq    r0, #0                   @ 020AB364 0000a003
    popeq    {r4, pc}                 @ 020AB368 1080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB36C 3c0090e5
    mov      r1, r4                   @ 020AB370 0410a0e1
    bl       sub_020A6F3C             @ 020AB374 f0eeffeb
    pop      {r4, pc}                 @ 020AB378 1080bde8
    .word    0x022366E0          @ 020AB37C

@ ======================================================================
@ thunk_020AB380  [arm]  addr=0x020AB380 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020AB380:
    .arm
    ldr      ip, [pc, #4]             @ 020AB380 04c09fe5 | func pointer
    mvn      r3, #0                   @ 020AB384 0030e0e3
    bx       ip                       @ 020AB388 1cff2fe1
    .word    0x020AB390          @ 020AB38C | func pointer -> sub_020AB390

@ ======================================================================
@ sub_020AB390  [arm]  addr=0x020AB390 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6920, sub_020A7258
@   - Called from 2 known site(s)
@ ======================================================================
sub_020AB390:
    .arm
    push     {r4, r5, r6, lr}         @ 020AB390 70402de9
    ldr      ip, [pc, #0x50]          @ 020AB394 50c09fe5
    mov      r6, r1                   @ 020AB398 0160a0e1
    ldr      r0, [ip, r0, lsl #2]     @ 020AB39C 00019ce7
    mov      r5, r2                   @ 020AB3A0 0250a0e1
    cmp      r0, #0                   @ 020AB3A4 000050e3
    mov      r4, r3                   @ 020AB3A8 0340a0e1
    moveq    r0, #0                   @ 020AB3AC 0000a003
    beq      loc_020AB3B8             @ 020AB3B0 0000000a
    bl       task_find_by_id          @ 020AB3B4 6837ffeb
loc_020AB3B8:
    cmp      r0, #0                   @ 020AB3B8 000050e3
    moveq    r0, #0                   @ 020AB3BC 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AB3C0 7080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB3C4 3c0090e5
    mov      r1, r6                   @ 020AB3C8 0610a0e1
    bl       sub_020A6920             @ 020AB3CC 53edffeb
    cmp      r0, #0                   @ 020AB3D0 000050e3
    moveq    r0, #0                   @ 020AB3D4 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AB3D8 7080bd08
    mov      r1, r5                   @ 020AB3DC 0510a0e1
    mov      r2, r4                   @ 020AB3E0 0420a0e1
    bl       sub_020A7258             @ 020AB3E4 9befffeb
    pop      {r4, r5, r6, pc}         @ 020AB3E8 7080bde8
    .word    0x022366E0          @ 020AB3EC

@ ======================================================================
@ sub_020AB3F0  [arm]  addr=0x020AB3F0 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6920, sub_020A7344
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AB3F0:
    .arm
    push     {r4, r5, r6, lr}         @ 020AB3F0 70402de9
    ldr      r3, [pc, #0x80]          @ 020AB3F4 80309fe5
    mov      r4, r1                   @ 020AB3F8 0140a0e1
    ldr      r0, [r3, r0, lsl #2]     @ 020AB3FC 000193e7
    mov      r6, r2                   @ 020AB400 0260a0e1
    cmp      r0, #0                   @ 020AB404 000050e3
    moveq    r5, #0                   @ 020AB408 0050a003
    beq      loc_020AB418             @ 020AB40C 0100000a
    bl       task_find_by_id          @ 020AB410 5137ffeb
    mov      r5, r0                   @ 020AB414 0050a0e1
loc_020AB418:
    cmp      r5, #0                   @ 020AB418 000055e3
    moveq    r0, #0                   @ 020AB41C 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AB420 7080bd08
    ldr      r0, [r5, #0x3c]          @ 020AB424 3c0095e5
    mov      r1, r4                   @ 020AB428 0410a0e1
    bl       sub_020A6920             @ 020AB42C 3bedffeb
    movs     r4, r0                   @ 020AB430 0040b0e1
    moveq    r0, #0                   @ 020AB434 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AB438 7080bd08
    ldr      r0, [r5, #0x3c]          @ 020AB43C 3c0095e5
    mov      r1, r6                   @ 020AB440 0610a0e1
    bl       sub_020A6920             @ 020AB444 35edffeb
    cmp      r0, #0                   @ 020AB448 000050e3
    moveq    r0, #0                   @ 020AB44C 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AB450 7080bd08
    ldr      ip, [r0, #0x28]          @ 020AB454 28c090e5
    ldr      r1, [r4, #0x28]          @ 020AB458 281094e5
    ldr      r3, [r0, #0x2c]          @ 020AB45C 2c3090e5
    ldr      r2, [r4, #0x2c]          @ 020AB460 2c2094e5
    mov      r0, r4                   @ 020AB464 0400a0e1
    sub      r2, r3, r2               @ 020AB468 022043e0
    sub      r1, ip, r1               @ 020AB46C 01104ce0
    mvn      r3, #0                   @ 020AB470 0030e0e3
    bl       sub_020A7344             @ 020AB474 b2efffeb
    pop      {r4, r5, r6, pc}         @ 020AB478 7080bde8
    .word    0x022366E0          @ 020AB47C

@ ======================================================================
@ thunk_020AB480  [arm]  addr=0x020AB480 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_020AB480:
    .arm
    ldr      ip, [pc, #4]             @ 020AB480 04c09fe5 | func pointer
    mvn      r2, #0                   @ 020AB484 0020e0e3
    bx       ip                       @ 020AB488 1cff2fe1
    .word    0x020AB380          @ 020AB48C | func pointer -> thunk_020AB380

@ ======================================================================
@ sub_020AB490  [arm]  addr=0x020AB490 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6920, sub_020A7548
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AB490:
    .arm
    push     {r4, lr}                 @ 020AB490 10402de9
    ldr      r2, [pc, #0x48]          @ 020AB494 48209fe5
    mov      r4, r1                   @ 020AB498 0140a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AB49C 000192e7
    cmp      r0, #0                   @ 020AB4A0 000050e3
    moveq    r0, #0                   @ 020AB4A4 0000a003
    beq      loc_020AB4B0             @ 020AB4A8 0000000a
    bl       task_find_by_id          @ 020AB4AC 2a37ffeb
loc_020AB4B0:
    cmp      r0, #0                   @ 020AB4B0 000050e3
    mvneq    r0, #0                   @ 020AB4B4 0000e003
    popeq    {r4, pc}                 @ 020AB4B8 1080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB4BC 3c0090e5
    mov      r1, r4                   @ 020AB4C0 0410a0e1
    bl       sub_020A6920             @ 020AB4C4 15edffeb
    cmp      r0, #0                   @ 020AB4C8 000050e3
    mvneq    r0, #0                   @ 020AB4CC 0000e003
    popeq    {r4, pc}                 @ 020AB4D0 1080bd08
    bl       sub_020A7548             @ 020AB4D4 1bf0ffeb
    cmp      r0, #0                   @ 020AB4D8 000050e3
    movlt    r0, #4                   @ 020AB4DC 0400a0b3
    pop      {r4, pc}                 @ 020AB4E0 1080bde8
    .word    0x022366E0          @ 020AB4E4

@ ======================================================================
@ sub_020AB4E8  [arm]  addr=0x020AB4E8 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6920, sub_020A7370
@   - Called from 2 known site(s)
@ ======================================================================
sub_020AB4E8:
    .arm
    push     {r4, r5, r6, lr}         @ 020AB4E8 70402de9
    ldr      ip, [pc, #0x50]          @ 020AB4EC 50c09fe5
    mov      r6, r1                   @ 020AB4F0 0160a0e1
    ldr      r0, [ip, r0, lsl #2]     @ 020AB4F4 00019ce7
    mov      r5, r2                   @ 020AB4F8 0250a0e1
    cmp      r0, #0                   @ 020AB4FC 000050e3
    mov      r4, r3                   @ 020AB500 0340a0e1
    moveq    r0, #0                   @ 020AB504 0000a003
    beq      loc_020AB510             @ 020AB508 0000000a
    bl       task_find_by_id          @ 020AB50C 1237ffeb
loc_020AB510:
    cmp      r0, #0                   @ 020AB510 000050e3
    moveq    r0, #0                   @ 020AB514 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AB518 7080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB51C 3c0090e5
    mov      r1, r6                   @ 020AB520 0610a0e1
    bl       sub_020A6920             @ 020AB524 fdecffeb
    cmp      r0, #0                   @ 020AB528 000050e3
    moveq    r0, #0                   @ 020AB52C 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AB530 7080bd08
    mov      r1, r5                   @ 020AB534 0510a0e1
    mov      r2, r4                   @ 020AB538 0420a0e1
    bl       sub_020A7370             @ 020AB53C 8befffeb
    pop      {r4, r5, r6, pc}         @ 020AB540 7080bde8
    .word    0x022366E0          @ 020AB544

@ ======================================================================
@ sub_020AB548  [arm]  addr=0x020AB548 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_020A6920, sub_020850D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AB548:
    .arm
    push     {r4, lr}                 @ 020AB548 10402de9
    ldr      r2, [pc, #0x50]          @ 020AB54C 50209fe5
    mov      r4, r1                   @ 020AB550 0140a0e1
    ldr      r0, [r2, r0, lsl #2]     @ 020AB554 000192e7
    cmp      r0, #0                   @ 020AB558 000050e3
    moveq    r0, #0                   @ 020AB55C 0000a003
    beq      loc_020AB568             @ 020AB560 0000000a
    bl       task_find_by_id          @ 020AB564 fc36ffeb
loc_020AB568:
    cmp      r0, #0                   @ 020AB568 000050e3
    moveq    r0, #0                   @ 020AB56C 0000a003
    popeq    {r4, pc}                 @ 020AB570 1080bd08
    ldr      r0, [r0, #0x3c]          @ 020AB574 3c0090e5
    mov      r1, r4                   @ 020AB578 0410a0e1
    bl       sub_020A6920             @ 020AB57C e7ecffeb
    cmp      r0, #0                   @ 020AB580 000050e3
    moveq    r0, #0                   @ 020AB584 0000a003
    popeq    {r4, pc}                 @ 020AB588 1080bd08
    ldr      r0, [r0, #0x10]          @ 020AB58C 100090e5
    bl       sub_020850D8             @ 020AB590 d066ffeb
    tst      r0, #0x40                @ 020AB594 400010e3
    movne    r0, #1                   @ 020AB598 0100a013
    moveq    r0, #0                   @ 020AB59C 0000a003
    pop      {r4, pc}                 @ 020AB5A0 1080bde8
    .word    0x022366E0          @ 020AB5A4

