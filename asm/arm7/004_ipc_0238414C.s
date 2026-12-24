@ FILE 004_ipc_0238414C.s  addr=0x0238414C-0x02388E48  category=ipc
@ Mostly: Inter-processor communication (ARM9<->ARM7 FIFO/sync). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ ipc_0238414C  [arm]  addr=0x0238414C size=0x30  category=ipc (inferred)
@   - Contains a loop
@   - Calls: ipc_02386EC8
@   - Called from 1 known site(s)
@ ======================================================================
ipc_0238414C:
    .arm
    push     {r4, r5, r6, lr}         @ 0238414C 70402de9
    lsl      r6, r0, #8               @ 02384150 0064a0e1
    mov      r5, #0xc                 @ 02384154 0c50a0e3
    mov      r4, #0                   @ 02384158 0040a0e3
loc_0238415C:
    mov      r0, r5                   @ 0238415C 0500a0e1
    mov      r1, r6                   @ 02384160 0610a0e1
    mov      r2, r4                   @ 02384164 0420a0e1
    bl       ipc_02386EC8             @ 02384168 560b00eb
    cmp      r0, #0                   @ 0238416C 000050e3
    bne      loc_0238415C             @ 02384170 f9ffff1a
    pop      {r4, r5, r6, lr}         @ 02384174 7040bde8
    bx       lr                       @ 02384178 1eff2fe1

@ ======================================================================
@ sub_0238417C  [arm]  addr=0x0238417C size=0x74  category=unknown
@   - Contains a loop
@   - Calls: thunk_023841F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238417C:
    .arm
    push     {r3, r4, r5, lr}         @ 0238417C 38402de9
    ldr      r0, [pc, #0x5c]          @ 02384180 5c009fe5
    ldr      r1, [r0]                 @ 02384184 001090e5
    cmp      r1, #0                   @ 02384188 000051e3
    bne      loc_023841DC             @ 0238418C 1200001a
    ldr      r4, [pc, #0x50]          @ 02384190 50409fe5
    mov      r2, #1                   @ 02384194 0120a0e3
    mov      r1, #0                   @ 02384198 0010a0e3
    str      r2, [r0]                 @ 0238419C 002080e5
    strh     r1, [r4, #6]             @ 023841A0 b610c4e1
    mov      r5, #0x400               @ 023841A4 015ba0e3
    b        loc_023841B4             @ 023841A8 010000ea
loc_023841AC:
    mov      r0, r5                   @ 023841AC 0500a0e1
    bl       thunk_023841F0           @ 023841B0 0e0000eb
loc_023841B4:
    ldrh     r0, [r4, #4]             @ 023841B4 b400d4e1
    cmp      r0, #0x7f                @ 023841B8 7f0050e3
    bne      loc_023841AC             @ 023841BC faffff1a
    ldr      r1, [pc, #0x24]          @ 023841C0 24109fe5
    mvn      r0, #0                   @ 023841C4 0000e0e3
    str      r0, [r1]                 @ 023841C8 000081e5
    lsl      r0, r0, #0x10            @ 023841CC 0008a0e1
    str      r0, [r1, #4]             @ 023841D0 040081e5
    mov      r0, #0xbf                @ 023841D4 bf00a0e3
    strh     r0, [r4, #6]             @ 023841D8 b600c4e1
loc_023841DC:
    pop      {r3, r4, r5, lr}         @ 023841DC 3840bde8
    bx       lr                       @ 023841E0 1eff2fe1
    .word    0x03807C64          @ 023841E4
    .word    0x02FFFFF0          @ 023841E8
    .word    0x02FFFFB8          @ 023841EC

@ ======================================================================
@ thunk_023841F0  [arm]  addr=0x023841F0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 9 known site(s)
@ ======================================================================
thunk_023841F0:
    .arm
    ldr      ip, [pc]                 @ 023841F0 00c09fe5
    bx       ip                       @ 023841F4 1cff2fe1
    .word    0x037FB2C1          @ 023841F8

@ ======================================================================
@ sub_023841FC  [arm]  addr=0x023841FC size=0x48  category=unknown
@   - Contains a loop
@   - Calls: thunk_023841F0, sub_023842BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_023841FC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 023841FC f0412de9
    mov      r8, r0                   @ 02384200 0080a0e1
    mov      r7, r1                   @ 02384204 0170a0e1
    mov      r6, r2                   @ 02384208 0260a0e1
    mov      r5, #0x400               @ 0238420C 015ba0e3
    mov      r4, #0                   @ 02384210 0040a0e3
    b        loc_02384220             @ 02384214 010000ea
loc_02384218:
    mov      r0, r5                   @ 02384218 0500a0e1
    bl       thunk_023841F0           @ 0238421C f3ffffeb
loc_02384220:
    mov      r0, r8                   @ 02384220 0800a0e1
    mov      r1, r7                   @ 02384224 0710a0e1
    mov      r2, r6                   @ 02384228 0620a0e1
    mov      r3, r4                   @ 0238422C 0430a0e1
    bl       sub_023842BC             @ 02384230 210000eb
    cmp      r0, #0                   @ 02384234 000050e3
    bgt      loc_02384218             @ 02384238 f6ffffca
    pop      {r4, r5, r6, r7, r8, lr} @ 0238423C f041bde8
    bx       lr                       @ 02384240 1eff2fe1

@ ======================================================================
@ sub_02384244  [arm]  addr=0x02384244 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0238680C, os_disable_irq, sub_02386820, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_02384244:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02384244 f0412de9
    mov      r8, r1                   @ 02384248 0180a0e1
    ldrh     r1, [r8, #4]             @ 0238424C b410d8e1
    mov      r7, r2                   @ 02384250 0270a0e1
    cmp      r0, r1                   @ 02384254 010050e1
    mov      r6, r3                   @ 02384258 0360a0e1
    mov      r4, #0                   @ 0238425C 0040a0e3
    mvnne    r0, #1                   @ 02384260 0100e013
    bne      loc_023842B4             @ 02384264 1200001a
    cmp      r6, #0                   @ 02384268 000056e3
    beq      loc_02384278             @ 0238426C 0100000a
    bl       sub_0238680C             @ 02384270 650900eb
    b        loc_0238427C             @ 02384274 000000ea
loc_02384278:
    bl       os_disable_irq           @ 02384278 580900eb
loc_0238427C:
    mov      r5, r0                   @ 0238427C 0050a0e1
    strh     r4, [r8, #4]             @ 02384280 b440c8e1
    cmp      r7, #0                   @ 02384284 000057e3
    beq      loc_02384294             @ 02384288 0100000a
    mov      lr, pc                   @ 0238428C 0fe0a0e1
    bx       r7                       @ 02384290 17ff2fe1
loc_02384294:
    str      r4, [r8]                 @ 02384294 004088e5
    cmp      r6, #0                   @ 02384298 000056e3
    mov      r0, r5                   @ 0238429C 0500a0e1
    beq      loc_023842AC             @ 023842A0 0100000a
    bl       sub_02386820             @ 023842A4 5d0900eb
    b        loc_023842B0             @ 023842A8 000000ea
loc_023842AC:
    bl       os_restore_irq           @ 023842AC 500900eb
loc_023842B0:
    mov      r0, #0                   @ 023842B0 0000a0e3
loc_023842B4:
    pop      {r4, r5, r6, r7, r8, lr} @ 023842B4 f041bde8
    bx       lr                       @ 023842B8 1eff2fe1

@ ======================================================================
@ sub_023842BC  [arm]  addr=0x023842BC size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0238680C, os_disable_irq, thunk_02386C8C, sub_02386820, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_023842BC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 023842BC f8432de9
    movs     r6, r3                   @ 023842C0 0360b0e1
    mov      sb, r0                   @ 023842C4 0090a0e1
    mov      r8, r1                   @ 023842C8 0180a0e1
    mov      r7, r2                   @ 023842CC 0270a0e1
    beq      loc_023842DC             @ 023842D0 0100000a
    bl       sub_0238680C             @ 023842D4 4c0900eb
    b        loc_023842E0             @ 023842D8 000000ea
loc_023842DC:
    bl       os_disable_irq           @ 023842DC 3f0900eb
loc_023842E0:
    mov      r5, r0                   @ 023842E0 0050a0e1
    mov      r0, sb                   @ 023842E4 0900a0e1
    mov      r1, r8                   @ 023842E8 0810a0e1
    bl       thunk_02386C8C           @ 023842EC 660a00eb
    movs     r4, r0                   @ 023842F0 0040b0e1
    bne      loc_0238430C             @ 023842F4 0400001a
    cmp      r7, #0                   @ 023842F8 000057e3
    beq      loc_02384308             @ 023842FC 0100000a
    mov      lr, pc                   @ 02384300 0fe0a0e1
    bx       r7                       @ 02384304 17ff2fe1
loc_02384308:
    strh     sb, [r8, #4]             @ 02384308 b490c8e1
loc_0238430C:
    cmp      r6, #0                   @ 0238430C 000056e3
    mov      r0, r5                   @ 02384310 0500a0e1
    beq      loc_02384320             @ 02384314 0100000a
    bl       sub_02386820             @ 02384318 400900eb
    b        loc_02384324             @ 0238431C 000000ea
loc_02384320:
    bl       os_restore_irq           @ 02384320 330900eb
loc_02384324:
    mov      r0, r4                   @ 02384324 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 02384328 f843bde8
    bx       lr                       @ 0238432C 1eff2fe1

@ ======================================================================
@ sub_02384330  [arm]  addr=0x02384330 size=0x50  category=unknown
@   - Contains a loop
@   - Calls: thunk_023841F0, sub_023842BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384330:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02384330 f0412de9
    ldr      r6, [pc, #0x3c]          @ 02384334 3c609fe5
    ldr      r5, [pc, #0x3c]          @ 02384338 3c509fe5
    mov      r8, r0                   @ 0238433C 0080a0e1
    mov      r7, #0x400               @ 02384340 017ba0e3
    mov      r4, #1                   @ 02384344 0140a0e3
    b        loc_02384354             @ 02384348 010000ea
loc_0238434C:
    mov      r0, r7                   @ 0238434C 0700a0e1
    bl       thunk_023841F0           @ 02384350 a6ffffeb
loc_02384354:
    mov      r0, r8                   @ 02384354 0800a0e1
    mov      r1, r6                   @ 02384358 0610a0e1
    mov      r2, r5                   @ 0238435C 0520a0e1
    mov      r3, r4                   @ 02384360 0430a0e1
    bl       sub_023842BC             @ 02384364 d4ffffeb
    cmp      r0, #0                   @ 02384368 000050e3
    bgt      loc_0238434C             @ 0238436C f6ffffca
    pop      {r4, r5, r6, r7, r8, lr} @ 02384370 f041bde8
    bx       lr                       @ 02384374 1eff2fe1
    .word    0x02FFFFE8          @ 02384378
    .word    0x037FC0E8          @ 0238437C

@ ======================================================================
@ sub_02384380  [arm]  addr=0x02384380 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384380:
    .arm
    ldr      r1, [pc, #0xc]           @ 02384380 0c109fe5
    ldr      r2, [pc, #0xc]           @ 02384384 0c209fe5
    ldr      ip, [pc, #0xc]           @ 02384388 0cc09fe5
    mov      r3, #1                   @ 0238438C 0130a0e3
    bx       ip                       @ 02384390 1cff2fe1
    .word    0x02FFFFE8          @ 02384394
    .word    0x037FC0EC          @ 02384398
    .word    0x037FBF60          @ 0238439C

@ ======================================================================
@ thunk_023843A0  [arm]  addr=0x023843A0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_023843A0:
    .arm
    ldr      r1, [pc]                 @ 023843A0 00109fe5
    bx       r1                       @ 023843A4 11ff2fe1
    .word    0x037FC09C          @ 023843A8

@ ======================================================================
@ sub_023843AC  [arm]  addr=0x023843AC size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_023843AC:
    .arm
    ldr      r1, [pc, #0xc]           @ 023843AC 0c109fe5
    ldr      r2, [pc, #0xc]           @ 023843B0 0c209fe5
    ldr      ip, [pc, #0xc]           @ 023843B4 0cc09fe5
    mov      r3, #1                   @ 023843B8 0130a0e3
    bx       ip                       @ 023843BC 1cff2fe1
    .word    0x02FFFFE8          @ 023843C0
    .word    0x037FC0E8          @ 023843C4
    .word    0x037FBFD8          @ 023843C8
    .word    0xE12FFF1E          @ 023843CC
    .word    0xE12FFF1E          @ 023843D0

@ ======================================================================
@ sub_023843D4  [arm]  addr=0x023843D4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023843D4:
    .arm
    ldr      r1, [pc, #8]             @ 023843D4 08109fe5
    ldr      r2, [pc, #8]             @ 023843D8 08209fe5
    ldr      ip, [pc, #8]             @ 023843DC 08c09fe5
    bx       ip                       @ 023843E0 1cff2fe1
    .word    0x02FFFFE0          @ 023843E4
    .word    0x037FC14C          @ 023843E8
    .word    0x037FBF18          @ 023843EC

@ ======================================================================
@ sub_023843F0  [arm]  addr=0x023843F0 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_023843F0:
    .arm
    ldr      r1, [pc, #0xc]           @ 023843F0 0c109fe5
    ldr      r2, [pc, #0xc]           @ 023843F4 0c209fe5
    ldr      ip, [pc, #0xc]           @ 023843F8 0cc09fe5
    mov      r3, #0                   @ 023843FC 0030a0e3
    bx       ip                       @ 02384400 1cff2fe1
    .word    0x02FFFFE0          @ 02384404
    .word    0x037FC150          @ 02384408
    .word    0x037FBF60          @ 0238440C

@ ======================================================================
@ sub_02384410  [arm]  addr=0x02384410 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384410:
    .arm
    ldr      r1, [pc, #0xc]           @ 02384410 0c109fe5
    ldr      r2, [pc, #0xc]           @ 02384414 0c209fe5
    ldr      ip, [pc, #0xc]           @ 02384418 0cc09fe5
    mov      r3, #0                   @ 0238441C 0030a0e3
    bx       ip                       @ 02384420 1cff2fe1
    .word    0x02FFFFE0          @ 02384424
    .word    0x037FC14C          @ 02384428
    .word    0x037FBFD8          @ 0238442C
    .word    0xE12FFF1E          @ 02384430
    .word    0xE12FFF1E          @ 02384434

@ ======================================================================
@ thunk_02384438  [arm]  addr=0x02384438 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02384438:
    .arm
    ldrh     r0, [r0, #4]             @ 02384438 b400d0e1
    bx       lr                       @ 0238443C 1eff2fe1

@ ======================================================================
@ memcpy_02384440  [arm]  addr=0x02384440 size=0x98  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 5 known site(s)
@ ======================================================================
memcpy_02384440:
    .arm
    ldr      r3, [pc, #0x88]          @ 02384440 88309fe5
    ldr      r1, [r3]                 @ 02384444 001093e5
    mov      r2, #0                   @ 02384448 0020a0e3
    mov      r0, #0x80000000          @ 0238444C 0201a0e3
loc_02384450:
    tst      r1, r0                   @ 02384450 000011e1
    bne      loc_0238446C             @ 02384454 0400001a
    add      r2, r2, #1               @ 02384458 012082e2
    cmp      r2, #0x20                @ 0238445C 200052e3
    beq      loc_0238446C             @ 02384460 0100000a
    lsr      r0, r0, #1               @ 02384464 a000a0e1
    b        loc_02384450             @ 02384468 f8ffffea
loc_0238446C:
    cmp      r2, #0x20                @ 0238446C 200052e3
    movne    r0, #0x80                @ 02384470 8000a013
    bne      loc_023844B4             @ 02384474 0e00001a
    add      r3, r3, #4               @ 02384478 043083e2
    ldr      r1, [r3]                 @ 0238447C 001093e5
    mov      r2, #0                   @ 02384480 0020a0e3
    mov      r0, #0x80000000          @ 02384484 0201a0e3
loc_02384488:
    tst      r1, r0                   @ 02384488 000011e1
    bne      loc_023844A4             @ 0238448C 0400001a
    add      r2, r2, #1               @ 02384490 012082e2
    cmp      r2, #0x20                @ 02384494 200052e3
    beq      loc_023844A4             @ 02384498 0100000a
    lsr      r0, r0, #1               @ 0238449C a000a0e1
    b        loc_02384488             @ 023844A0 f8ffffea
loc_023844A4:
    cmp      r2, #0x20                @ 023844A4 200052e3
    ldr      r0, [pc, #0x24]          @ 023844A8 24009fe5
    bxeq     lr                       @ 023844AC 1eff2f01
    mov      r0, #0xa0                @ 023844B0 a000a0e3
loc_023844B4:
    add      r0, r0, r2               @ 023844B4 020080e0
    mov      r1, #0x80000000          @ 023844B8 0211a0e3
    lsr      r1, r1, r2               @ 023844BC 3112a0e1
    ldr      r2, [r3]                 @ 023844C0 002093e5
    bic      r2, r2, r1               @ 023844C4 0120c2e1
    str      r2, [r3]                 @ 023844C8 002083e5
    bx       lr                       @ 023844CC 1eff2fe1
    .word    0x02FFFFB8          @ 023844D0
    .word    0xFFFFFFFD          @ 023844D4

@ ======================================================================
@ sub_023844D8  [arm]  addr=0x023844D8 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_023844D8:
    .arm
    ldr      r3, [pc, #0x24]          @ 023844D8 24309fe5
    cmp      r0, #0xa0                @ 023844DC a00050e3
    addpl    r3, r3, #4               @ 023844E0 04308352
    subpl    r0, r0, #0xa0            @ 023844E4 a0004052
    submi    r0, r0, #0x80            @ 023844E8 80004042
    mov      r1, #0x80000000          @ 023844EC 0211a0e3
    lsr      r1, r1, r0               @ 023844F0 3110a0e1
    ldr      r2, [r3]                 @ 023844F4 002093e5
    orr      r2, r2, r1               @ 023844F8 012082e1
    str      r2, [r3]                 @ 023844FC 002083e5
    bx       lr                       @ 02384500 1eff2fe1
    .word    0x02FFFFB8          @ 02384504

@ ======================================================================
@ thunk_02384508  [arm]  addr=0x02384508 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02384508:
    .arm
    ldr      ip, [r0]                 @ 02384508 00c090e5
    b        loc_0238451C             @ 0238450C 020000ea

@ ======================================================================
@ sub_02384510  [arm]  addr=0x02384510 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02384510
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384510:
    .arm
    cmp      ip, r1                   @ 02384510 01005ce1
    bxeq     lr                       @ 02384514 1eff2f01
    ldr      ip, [ip, #0x64]          @ 02384518 64c09ce5
loc_0238451C:
    cmp      ip, #0                   @ 0238451C 00005ce3
    beq      loc_02384534             @ 02384520 0300000a
    ldr      r3, [ip, #0x54]          @ 02384524 54309ce5
    ldr      r2, [r1, #0x54]          @ 02384528 542091e5
    cmp      r3, r2                   @ 0238452C 020053e1
    bls      sub_02384510             @ 02384530 f6ffff9a
loc_02384534:
    cmp      ip, #0                   @ 02384534 00005ce3
    bne      loc_02384560             @ 02384538 0800001a
    ldr      r3, [r0, #4]             @ 0238453C 043090e5
    mov      r2, #0                   @ 02384540 0020a0e3
    cmp      r3, #0                   @ 02384544 000053e3
    streq    r1, [r0]                 @ 02384548 00108005
    strne    r1, [r3, #0x64]          @ 0238454C 64108315
    str      r3, [r1, #0x60]          @ 02384550 603081e5
    str      r2, [r1, #0x64]          @ 02384554 642081e5
    str      r1, [r0, #4]             @ 02384558 041080e5
    bx       lr                       @ 0238455C 1eff2fe1
loc_02384560:
    ldr      r2, [ip, #0x60]          @ 02384560 60209ce5
    cmp      r2, #0                   @ 02384564 000052e3
    streq    r1, [r0]                 @ 02384568 00108005
    strne    r1, [r2, #0x64]          @ 0238456C 64108215
    str      r2, [r1, #0x60]          @ 02384570 602081e5
    str      ip, [r1, #0x64]          @ 02384574 64c081e5
    str      r1, [ip, #0x60]          @ 02384578 60108ce5
    bx       lr                       @ 0238457C 1eff2fe1

@ ======================================================================
@ memcpy_02384580  [arm]  addr=0x02384580 size=0x88  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02384580:
    .arm
    push     {r3, lr}                 @ 02384580 08402de9
    ldr      lr, [r0]                 @ 02384584 00e090e5
    mov      r2, lr                   @ 02384588 0e20a0e1
    b        loc_023845C4             @ 0238458C 0c0000ea
loc_02384590:
    ldr      r3, [r2, #0x64]          @ 02384590 643092e5
    cmp      r2, r1                   @ 02384594 010052e1
    bne      loc_023845C0             @ 02384598 0800001a
    ldr      ip, [r2, #0x60]          @ 0238459C 60c092e5
    cmp      lr, r2                   @ 023845A0 02005ee1
    streq    r3, [r0]                 @ 023845A4 00308005
    strne    r3, [ip, #0x64]          @ 023845A8 64308c15
    ldr      r1, [r0, #4]             @ 023845AC 041090e5
    cmp      r1, r2                   @ 023845B0 020051e1
    streq    ip, [r0, #4]             @ 023845B4 04c08005
    strne    ip, [r3, #0x60]          @ 023845B8 60c08315
    b        loc_023845CC             @ 023845BC 020000ea
loc_023845C0:
    mov      r2, r3                   @ 023845C0 0320a0e1
loc_023845C4:
    cmp      r2, #0                   @ 023845C4 000052e3
    bne      loc_02384590             @ 023845C8 f0ffff1a
loc_023845CC:
    mov      r0, r2                   @ 023845CC 0200a0e1
    pop      {r3, lr}                 @ 023845D0 0840bde8
    bx       lr                       @ 023845D4 1eff2fe1
    .word    0xE5902000          @ 023845D8
    .word    0xE3520000          @ 023845DC
    .word    0x0A000006          @ 023845E0
    .word    0xE5921010          @ 023845E4
    .word    0xE5801000          @ 023845E8
    .word    0xE3510000          @ 023845EC
    .word    0x13A00000          @ 023845F0
    .word    0x15810014          @ 023845F4
    .word    0x03A01000          @ 023845F8
    .word    0x05801004          @ 023845FC
    .word    0xE1A00002          @ 02384600
    .word    0xE12FFF1E          @ 02384604

@ ======================================================================
@ sub_02384608  [arm]  addr=0x02384608 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02384608:
    .arm
    push     {r3, lr}                 @ 02384608 08402de9
    ldr      r1, [pc, #0x50]          @ 0238460C 50109fe5
    mov      ip, #0                   @ 02384610 00c0a0e3
    ldr      lr, [r1, #0x24]          @ 02384614 24e091e5
    mov      r3, lr                   @ 02384618 0e30a0e1
    b        loc_02384628             @ 0238461C 010000ea

@ ======================================================================
@ sub_02384620  [arm]  addr=0x02384620 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02384620
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384620:
    .arm
    mov      ip, r3                   @ 02384620 03c0a0e1
    ldr      r3, [r3, #0x4c]          @ 02384624 4c3093e5
loc_02384628:
    cmp      r3, #0                   @ 02384628 000053e3
    beq      loc_02384640             @ 0238462C 0300000a
    ldr      r2, [r3, #0x54]          @ 02384630 542093e5
    ldr      r1, [r0, #0x54]          @ 02384634 541090e5
    cmp      r2, r1                   @ 02384638 010052e1
    blo      sub_02384620             @ 0238463C f7ffff3a
loc_02384640:
    cmp      ip, #0                   @ 02384640 00005ce3
    ldreq    r1, [pc, #0x18]          @ 02384644 18109f05
    streq    lr, [r0, #0x4c]          @ 02384648 4ce08005
    streq    r0, [r1, #0x24]          @ 0238464C 24008105
    ldrne    r1, [ip, #0x4c]          @ 02384650 4c109c15
    strne    r1, [r0, #0x4c]          @ 02384654 4c108015
    strne    r0, [ip, #0x4c]          @ 02384658 4c008c15
    pop      {r3, lr}                 @ 0238465C 0840bde8
    bx       lr                       @ 02384660 1eff2fe1
    .word    0x03807C68          @ 02384664

@ ======================================================================
@ memcpy_02384668  [arm]  addr=0x02384668 size=0x48  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02384668:
    .arm
    ldr      r1, [pc, #0x3c]          @ 02384668 3c109fe5
    mov      r2, #0                   @ 0238466C 0020a0e3
    ldr      r1, [r1, #0x24]          @ 02384670 241091e5
    b        loc_02384680             @ 02384674 010000ea
loc_02384678:
    mov      r2, r1                   @ 02384678 0120a0e1
    ldr      r1, [r1, #0x4c]          @ 0238467C 4c1091e5
loc_02384680:
    cmp      r1, #0                   @ 02384680 000051e3
    beq      loc_02384690             @ 02384684 0100000a
    cmp      r1, r0                   @ 02384688 000051e1
    bne      loc_02384678             @ 0238468C f9ffff1a
loc_02384690:
    cmp      r2, #0                   @ 02384690 000052e3
    ldreq    r1, [r0, #0x4c]          @ 02384694 4c109005
    ldreq    r0, [pc, #0xc]           @ 02384698 0c009f05
    streq    r1, [r0, #0x24]          @ 0238469C 24108005
    ldrne    r0, [r0, #0x4c]          @ 023846A0 4c009015
    strne    r0, [r2, #0x4c]          @ 023846A4 4c008215
    bx       lr                       @ 023846A8 1eff2fe1
    .word    0x03807C68          @ 023846AC

@ ======================================================================
@ sub_023846B0  [arm]  addr=0x023846B0 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02386838, strlen_02384BDC, sub_02384E8C, sub_02384EC0
@   - Called from 5 known site(s)
@ ======================================================================
sub_023846B0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023846B0 f8402de9
    ldr      r4, [pc, #0xb4]          @ 023846B4 b4409fe5
    ldr      r0, [r4, #4]             @ 023846B8 040094e5
    cmp      r0, #0                   @ 023846BC 000050e3
    bne      loc_02384768             @ 023846C0 2800001a
    ldrh     r0, [r4, #0x1e]          @ 023846C4 be01d4e1
    ldr      r5, [pc, #0xa4]          @ 023846C8 a4509fe5
    cmp      r0, #0                   @ 023846CC 000050e3
    bne      loc_023846E0             @ 023846D0 0200001a
    bl       thunk_02386838           @ 023846D4 570800eb
    cmp      r0, #0x12                @ 023846D8 120050e3
    bne      loc_023846EC             @ 023846DC 0200001a
loc_023846E0:
    mov      r0, #1                   @ 023846E0 0100a0e3
    strh     r0, [r5]                 @ 023846E4 b000c5e1
    b        loc_02384768             @ 023846E8 1e0000ea
loc_023846EC:
    ldr      r0, [r4, #8]             @ 023846EC 080094e5
    ldr      r6, [r0]                 @ 023846F0 006090e5
    bl       strlen_02384BDC          @ 023846F4 380100eb
    mov      r7, r0                   @ 023846F8 0070a0e1
    cmp      r6, r7                   @ 023846FC 070056e1
    cmpne    r7, #0                   @ 02384700 00005713
    beq      loc_02384768             @ 02384704 1700000a
    ldr      r0, [r6, #0x48]          @ 02384708 480096e5
    cmp      r0, #2                   @ 0238470C 020050e3
    beq      loc_02384724             @ 02384710 0300000a
    mov      r0, r6                   @ 02384714 0600a0e1
    bl       sub_02384E8C             @ 02384718 db0100eb
    cmp      r0, #0                   @ 0238471C 000050e3
    bne      loc_02384768             @ 02384720 1000001a
loc_02384724:
    ldr      r2, [r4]                 @ 02384724 002094e5
    cmp      r2, #0                   @ 02384728 000052e3
    beq      loc_02384740             @ 0238472C 0300000a
    mov      r0, r6                   @ 02384730 0600a0e1
    mov      r1, r7                   @ 02384734 0710a0e1
    mov      lr, pc                   @ 02384738 0fe0a0e1
    bx       r2                       @ 0238473C 12ff2fe1
loc_02384740:
    ldr      r2, [r5, #0xc]           @ 02384740 0c2095e5
    cmp      r2, #0                   @ 02384744 000052e3
    beq      loc_0238475C             @ 02384748 0300000a
    mov      r0, r6                   @ 0238474C 0600a0e1
    mov      r1, r7                   @ 02384750 0710a0e1
    mov      lr, pc                   @ 02384754 0fe0a0e1
    bx       r2                       @ 02384758 12ff2fe1
loc_0238475C:
    mov      r0, r7                   @ 0238475C 0700a0e1
    str      r7, [r4, #0x20]          @ 02384760 207084e5
    bl       sub_02384EC0             @ 02384764 d50100eb
loc_02384768:
    pop      {r3, r4, r5, r6, r7, lr} @ 02384768 f840bde8
    bx       lr                       @ 0238476C 1eff2fe1
    .word    0x03807C68          @ 02384770
    .word    0x03807C84          @ 02384774

@ ======================================================================
@ sub_02384778  [arm]  addr=0x02384778 size=0x13C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02384D78, sub_023848B4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02384778:
    .arm
    push     {r1, r2, r3, r4, r5, lr} @ 02384778 3e402de9
    ldr      r0, [pc, #0xf8]          @ 0238477C f8009fe5
    ldr      r1, [r0, #0xc]           @ 02384780 0c1090e5
    cmp      r1, #0                   @ 02384784 000051e3
    bne      loc_02384874             @ 02384788 3900001a
    ldr      r2, [pc, #0xec]          @ 0238478C ec209fe5
    mov      r3, #1                   @ 02384790 0130a0e3
    str      r3, [r0, #0xc]           @ 02384794 0c3080e5
    str      r2, [r0, #8]             @ 02384798 082080e5
    ldr      r1, [pc, #0xe0]          @ 0238479C e0109fe5
    mov      r2, #0x10                @ 023847A0 1020a0e3
    str      r2, [r1, #0x54]          @ 023847A4 542081e5
    mov      r2, #0                   @ 023847A8 0020a0e3
    str      r2, [r1, #0x50]          @ 023847AC 502081e5
    str      r3, [r1, #0x48]          @ 023847B0 483081e5
    str      r2, [r1, #0x4c]          @ 023847B4 4c2081e5
    str      r2, [r1, #0x58]          @ 023847B8 582081e5
    ldr      r2, [pc, #0xc4]          @ 023847BC c4209fe5
    str      r1, [r0, #0x24]          @ 023847C0 241080e5
    str      r1, [r0, #0x20]          @ 023847C4 201080e5
    cmp      r2, #0                   @ 023847C8 000052e3
    ldrle    r0, [pc, #0xb8]          @ 023847CC b8009fd5
    ldrgt    r1, [pc, #0xb8]          @ 023847D0 b8109fc5
    ldrgt    r0, [pc, #0xb8]          @ 023847D4 b8009fc5
    mov      r4, #0                   @ 023847D8 0040a0e3
    subgt    r0, r0, r1               @ 023847DC 010040c0
    sub      r3, r0, r2               @ 023847E0 023040e0
    ldr      r2, [pc, #0xa4]          @ 023847E4 a4209fe5
    ldr      r0, [pc, #0xa4]          @ 023847E8 a4009fe5
    ldr      r1, [pc, #0x90]          @ 023847EC 90109fe5
    sub      r2, r0, r2               @ 023847F0 022040e0
    str      r2, [r1, #0x78]          @ 023847F4 782081e5
    str      r3, [r1, #0x74]          @ 023847F8 743081e5
    ldr      r0, [pc, #0x94]          @ 023847FC 94009fe5
    str      r4, [r1, #0x7c]          @ 02384800 7c4081e5
    str      r0, [r2, #-8]            @ 02384804 080002e5
    ldr      r2, [r1, #0x74]          @ 02384808 742091e5
    ldr      r3, [pc, #0x88]          @ 0238480C 88309fe5
    ldr      r0, [pc, #0x64]          @ 02384810 64009fe5
    str      r3, [r2]                 @ 02384814 003082e5
    str      r4, [r1, #0x84]          @ 02384818 844081e5
    str      r4, [r1, #0x80]          @ 0238481C 804081e5
    strh     r4, [r0, #0x1c]          @ 02384820 bc41c0e1
    strh     r4, [r0, #0x1e]          @ 02384824 be41c0e1
    ldr      r2, [pc, #0x70]          @ 02384828 70209fe5
    ldr      r1, [pc, #0x70]          @ 0238482C 70109fe5
    mov      r0, r4                   @ 02384830 0400a0e1
    str      r2, [r1]                 @ 02384834 002081e5
    bl       sub_02384D78             @ 02384838 4e0100eb
    mov      r0, #0x88                @ 0238483C 8800a0e3
    ldr      r5, [pc, #0x60]          @ 02384840 60509fe5
    str      r0, [sp]                 @ 02384844 00008de5
    mov      ip, #0x1f                @ 02384848 1fc0a0e3
    ldr      r1, [pc, #0x58]          @ 0238484C 58109fe5
    ldr      r3, [pc, #0x58]          @ 02384850 58309fe5
    mov      r0, r5                   @ 02384854 0500a0e1
    mov      r2, r4                   @ 02384858 0420a0e1
    str      ip, [sp, #4]             @ 0238485C 04c08de5
    bl       sub_023848B4             @ 02384860 130000eb
    mov      r0, #0x20                @ 02384864 2000a0e3
    str      r0, [r5, #0x54]          @ 02384868 540085e5
    mov      r0, #1                   @ 0238486C 0100a0e3
    str      r0, [r5, #0x48]          @ 02384870 480085e5
loc_02384874:
    pop      {r1, r2, r3, r4, r5, lr} @ 02384874 3e40bde8
    bx       lr                       @ 02384878 1eff2fe1
    .word    0x03807C68          @ 0238487C
    .word    0x03807C88          @ 02384880
    .word    0x03807DC0          @ 02384884
    .word    0x00000400          @ 02384888
    .word    0x037F8000          @ 0238488C
    .word    0x00000400          @ 02384890
    .word    0x0380FF80          @ 02384894
    .word    0xD73BFDF7          @ 02384898
    .word    0xFBDD37BB          @ 0238489C
    .word    0x03807C84          @ 023848A0
    .word    0x02FFFFA4          @ 023848A4
    .word    0x03807D1C          @ 023848A8
    .word    0x037FCAC0          @ 023848AC
    .word    0x03807D1C          @ 023848B0

@ ======================================================================
@ sub_023848B4  [arm]  addr=0x023848B4 size=0xFC  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02384608, sub_02384E20, sub_02386A50, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
sub_023848B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 023848B4 f8432de9
    mov      sb, r0                   @ 023848B8 0090a0e1
    mov      r6, r1                   @ 023848BC 0160a0e1
    mov      r8, r2                   @ 023848C0 0280a0e1
    mov      r7, r3                   @ 023848C4 0370a0e1
    bl       os_disable_irq           @ 023848C8 c40700eb
    ldr      r1, [pc, #0xcc]          @ 023848CC cc109fe5
    mov      r5, r0                   @ 023848D0 0050a0e1
    ldr      r2, [r1, #0x18]          @ 023848D4 182091e5
    ldr      r0, [sp, #0x24]          @ 023848D8 24009de5
    add      r2, r2, #1               @ 023848DC 012082e2
    str      r2, [r1, #0x18]          @ 023848E0 182081e5
    mov      r4, #0                   @ 023848E4 0040a0e3
    str      r0, [sb, #0x54]          @ 023848E8 540089e5
    mov      r0, sb                   @ 023848EC 0900a0e1
    str      r2, [sb, #0x50]          @ 023848F0 502089e5
    str      r4, [sb, #0x48]          @ 023848F4 484089e5
    str      r4, [sb, #0x58]          @ 023848F8 584089e5
    bl       sub_02384608             @ 023848FC 41ffffeb
    mov      r1, r6                   @ 02384900 0610a0e1
    str      r7, [sb, #0x78]          @ 02384904 787089e5
    str      r4, [sb, #0x7c]          @ 02384908 7c4089e5
    ldr      r2, [sp, #0x20]          @ 0238490C 20209de5
    ldr      r0, [pc, #0x8c]          @ 02384910 8c009fe5
    sub      r6, r7, r2               @ 02384914 026047e0
    str      r6, [sb, #0x74]          @ 02384918 746089e5
    str      r0, [r7, #-8]            @ 0238491C 080007e5
    sub      r2, r7, #8               @ 02384920 082047e2
    ldr      r7, [pc, #0x7c]          @ 02384924 7c709fe5
    ldr      r3, [sb, #0x74]          @ 02384928 743099e5
    mov      r0, sb                   @ 0238492C 0900a0e1
    str      r7, [r3]                 @ 02384930 007083e5
    str      r4, [sb, #0x84]          @ 02384934 844089e5
    str      r4, [sb, #0x80]          @ 02384938 804089e5
    bl       sub_02384E20             @ 0238493C 370100eb
    str      r8, [sb, #4]             @ 02384940 048089e5
    add      r1, r6, #4               @ 02384944 041086e2
    ldr      r2, [pc, #0x5c]          @ 02384948 5c209fe5
    mov      r0, r4                   @ 0238494C 0400a0e1
    str      r2, [sb, #0x3c]          @ 02384950 3c2089e5
    ldr      r2, [sp, #0x20]          @ 02384954 20209de5
    sub      r2, r2, #0xc             @ 02384958 0c2042e2
    bl       sub_02386A50             @ 0238495C 3b0800eb
    str      r4, [sb, #0x68]          @ 02384960 684089e5
    str      r4, [sb, #0x6c]          @ 02384964 6c4089e5
    str      r4, [sb, #0x70]          @ 02384968 704089e5
    str      r4, [sb, #0x98]          @ 0238496C 984089e5
    str      r4, [sb, #0x5c]          @ 02384970 5c4089e5
    str      r4, [sb, #0x64]          @ 02384974 644089e5
    str      r4, [sb, #0x60]          @ 02384978 604089e5
    mov      r0, r4                   @ 0238497C 0400a0e1
    add      r1, sb, #0x88            @ 02384980 881089e2
    mov      r2, #0xc                 @ 02384984 0c20a0e3
    bl       sub_02386A50             @ 02384988 300800eb
    str      r4, [sb, #0x94]          @ 0238498C 944089e5
    mov      r0, r5                   @ 02384990 0500a0e1
    bl       os_restore_irq           @ 02384994 960700eb
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 02384998 f843bde8
    bx       lr                       @ 0238499C 1eff2fe1
    .word    0x03807C68          @ 023849A0
    .word    0xD73BFDF7          @ 023849A4
    .word    0xFBDD37BB          @ 023849A8
    .word    0x037FC6CC          @ 023849AC

@ ======================================================================
@ sub_023849B0  [arm]  addr=0x023849B0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_023849D4
@   - Called from 0 known site(s)
@ ======================================================================
sub_023849B0:
    .arm
    push     {r3, lr}                 @ 023849B0 08402de9
    bl       os_disable_irq           @ 023849B4 890700eb
    ldr      r0, [pc, #0x10]          @ 023849B8 10009fe5
    mov      r1, #0                   @ 023849BC 0010a0e3
    ldr      r0, [r0, #0x20]          @ 023849C0 200090e5
    bl       sub_023849D4             @ 023849C4 020000eb
    pop      {r3, lr}                 @ 023849C8 0840bde8
    bx       lr                       @ 023849CC 1eff2fe1
    .word    0x03807C68          @ 023849D0

@ ======================================================================
@ sub_023849D4  [arm]  addr=0x023849D4 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02384E20, sub_02384EC0, sub_02384A30
@   - Called from 1 known site(s)
@ ======================================================================
sub_023849D4:
    .arm
    push     {r3, r4, r5, lr}         @ 023849D4 38402de9
    ldr      r2, [pc, #0x48]          @ 023849D8 48209fe5
    mov      r5, r0                   @ 023849DC 0050a0e1
    ldr      r2, [r2, #0x14]          @ 023849E0 142092e5
    mov      r4, r1                   @ 023849E4 0140a0e1
    cmp      r2, #0                   @ 023849E8 000052e3
    beq      loc_02384A18             @ 023849EC 0900000a
    ldr      r1, [pc, #0x34]          @ 023849F0 34109fe5
    bl       sub_02384E20             @ 023849F4 090100eb
    ldr      r0, [r5]                 @ 023849F8 000095e5
    mov      r1, #1                   @ 023849FC 0110a0e3
    orr      r2, r0, #0x80            @ 02384A00 802080e3
    stm      r5, {r2, r4}             @ 02384A04 140085e8
    mov      r0, r5                   @ 02384A08 0500a0e1
    str      r1, [r5, #0x48]          @ 02384A0C 481085e5
    bl       sub_02384EC0             @ 02384A10 2a0100eb
    b        loc_02384A20             @ 02384A14 010000ea
loc_02384A18:
    mov      r0, r4                   @ 02384A18 0400a0e1
    bl       sub_02384A30             @ 02384A1C 030000eb
loc_02384A20:
    pop      {r3, r4, r5, lr}         @ 02384A20 3840bde8
    bx       lr                       @ 02384A24 1eff2fe1
    .word    0x03807C68          @ 02384A28
    .word    0x037FC74C          @ 02384A2C

@ ======================================================================
@ sub_02384A30  [arm]  addr=0x02384A30 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02384A70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384A30:
    .arm
    push     {r3, lr}                 @ 02384A30 08402de9
    ldr      r1, [pc, #0x30]          @ 02384A34 30109fe5
    ldr      r1, [r1, #8]             @ 02384A38 081091e5
    ldr      r3, [r1]                 @ 02384A3C 003091e5
    ldr      r2, [r3, #0x98]          @ 02384A40 982093e5
    cmp      r2, #0                   @ 02384A44 000052e3
    beq      loc_02384A60             @ 02384A48 0400000a
    mov      r1, #0                   @ 02384A4C 0010a0e3
    str      r1, [r3, #0x98]          @ 02384A50 981083e5
    mov      lr, pc                   @ 02384A54 0fe0a0e1
    bx       r2                       @ 02384A58 12ff2fe1
    .word    0xEB00075F          @ 02384A5C
loc_02384A60:
    bl       sub_02384A70             @ 02384A60 020000eb
    pop      {r3, lr}                 @ 02384A64 0840bde8
    bx       lr                       @ 02384A68 1eff2fe1
    .word    0x03807C68          @ 02384A6C

@ ======================================================================
@ sub_02384A70  [arm]  addr=0x02384A70 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02384DB4, sub_02385138, memcpy_02384580, memcpy_02384668, sub_02384B34, sub_02384DE8, os_disable_irq, sub_023846B0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384A70:
    .arm
    push     {r4, lr}                 @ 02384A70 10402de9
    ldr      r0, [pc, #0x60]          @ 02384A74 60009fe5
    ldr      r0, [r0, #8]             @ 02384A78 080090e5
    ldr      r4, [r0]                 @ 02384A7C 004090e5
    bl       sub_02384DB4             @ 02384A80 cb0000eb
    mov      r0, r4                   @ 02384A84 0400a0e1
    bl       sub_02385138             @ 02384A88 aa0100eb
    ldr      r0, [r4, #0x5c]          @ 02384A8C 5c0094e5
    cmp      r0, #0                   @ 02384A90 000050e3
    beq      loc_02384AA0             @ 02384A94 0100000a
    mov      r1, r4                   @ 02384A98 0410a0e1
    bl       memcpy_02384580          @ 02384A9C b7feffeb
loc_02384AA0:
    mov      r0, r4                   @ 02384AA0 0400a0e1
    bl       memcpy_02384668          @ 02384AA4 effeffeb
    mov      r1, #2                   @ 02384AA8 0210a0e3
    add      r0, r4, #0x80            @ 02384AAC 800084e2
    str      r1, [r4, #0x48]          @ 02384AB0 481084e5
    bl       sub_02384B34             @ 02384AB4 1e0000eb
    bl       sub_02384DE8             @ 02384AB8 ca0000eb
    bl       os_disable_irq           @ 02384ABC 470700eb
    mov      r4, r0                   @ 02384AC0 0040a0e1
    bl       sub_023846B0             @ 02384AC4 f9feffeb
    mov      r0, r4                   @ 02384AC8 0400a0e1
    bl       os_restore_irq           @ 02384ACC 480700eb
    bl       os_halt_forever          @ 02384AD0 840700eb
    pop      {r4, lr}                 @ 02384AD4 1040bde8
    bx       lr                       @ 02384AD8 1eff2fe1
    .word    0x03807C68          @ 02384ADC

@ ======================================================================
@ sub_02384AE0  [arm]  addr=0x02384AE0 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_02384508, sub_023846B0, os_restore_irq
@   - Called from 7 known site(s)
@ ======================================================================
sub_02384AE0:
    .arm
    push     {r4, r5, r6, lr}         @ 02384AE0 70402de9
    mov      r6, r0                   @ 02384AE4 0060a0e1
    bl       os_disable_irq           @ 02384AE8 3c0700eb
    ldr      r1, [pc, #0x3c]          @ 02384AEC 3c109fe5
    mov      r4, r0                   @ 02384AF0 0040a0e1
    ldr      r0, [r1, #8]             @ 02384AF4 080091e5
    cmp      r6, #0                   @ 02384AF8 000056e3
    ldr      r5, [r0]                 @ 02384AFC 005090e5
    beq      loc_02384B14             @ 02384B00 0300000a
    mov      r0, r6                   @ 02384B04 0600a0e1
    mov      r1, r5                   @ 02384B08 0510a0e1
    str      r6, [r5, #0x5c]          @ 02384B0C 5c6085e5
    bl       thunk_02384508           @ 02384B10 7cfeffeb
loc_02384B14:
    mov      r0, #0                   @ 02384B14 0000a0e3
    str      r0, [r5, #0x48]          @ 02384B18 480085e5
    bl       sub_023846B0             @ 02384B1C e3feffeb
    mov      r0, r4                   @ 02384B20 0400a0e1
    bl       os_restore_irq           @ 02384B24 320700eb
    pop      {r4, r5, r6, lr}         @ 02384B28 7040bde8
    bx       lr                       @ 02384B2C 1eff2fe1
    .word    0x03807C68          @ 02384B30

@ ======================================================================
@ sub_02384B34  [arm]  addr=0x02384B34 size=0x7C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_023846B0, os_restore_irq
@   - Called from 6 known site(s)
@ ======================================================================
sub_02384B34:
    .arm
    push     {r4, r5, r6, lr}         @ 02384B34 70402de9
    mov      r6, r0                   @ 02384B38 0060a0e1
    mov      r4, #0                   @ 02384B3C 0040a0e3
    bl       os_disable_irq           @ 02384B40 260700eb
    ldr      r1, [r6]                 @ 02384B44 001096e5
    mov      r5, r0                   @ 02384B48 0050a0e1
    cmp      r1, #0                   @ 02384B4C 000051e3
    beq      loc_02384BA0             @ 02384B50 1200000a
    mov      r0, #1                   @ 02384B54 0100a0e3
    b        loc_02384B88             @ 02384B58 0a0000ea
loc_02384B5C:
    beq      loc_02384B78             @ 02384B5C 0500000a
    ldr      r1, [r2, #0x64]          @ 02384B60 641092e5
    str      r1, [r6]                 @ 02384B64 001086e5
    cmp      r1, #0                   @ 02384B68 000051e3
    strne    r4, [r1, #0x60]          @ 02384B6C 60408115
    streq    r4, [r6, #4]             @ 02384B70 04408605
    streq    r4, [r2, #0x5c]          @ 02384B74 5c408205
loc_02384B78:
    str      r0, [r2, #0x48]          @ 02384B78 480082e5
    str      r4, [r2, #0x5c]          @ 02384B7C 5c4082e5
    str      r4, [r2, #0x64]          @ 02384B80 644082e5
    str      r4, [r2, #0x60]          @ 02384B84 604082e5
loc_02384B88:
    ldr      r2, [r6]                 @ 02384B88 002096e5
    cmp      r2, #0                   @ 02384B8C 000052e3
    bne      loc_02384B5C             @ 02384B90 f1ffff1a
    str      r4, [r6, #4]             @ 02384B94 044086e5
    str      r4, [r6]                 @ 02384B98 004086e5
    bl       sub_023846B0             @ 02384B9C c3feffeb
loc_02384BA0:
    mov      r0, r5                   @ 02384BA0 0500a0e1
    bl       os_restore_irq           @ 02384BA4 120700eb
    pop      {r4, r5, r6, lr}         @ 02384BA8 7040bde8
    bx       lr                       @ 02384BAC 1eff2fe1

@ ======================================================================
@ sub_02384BB0  [arm]  addr=0x02384BB0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_023846B0, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
sub_02384BB0:
    .arm
    push     {r3, r4, r5, lr}         @ 02384BB0 38402de9
    mov      r5, r0                   @ 02384BB4 0050a0e1
    bl       os_disable_irq           @ 02384BB8 080700eb
    mov      r1, #1                   @ 02384BBC 0110a0e3
    mov      r4, r0                   @ 02384BC0 0040a0e1
    str      r1, [r5, #0x48]          @ 02384BC4 481085e5
    bl       sub_023846B0             @ 02384BC8 b8feffeb
    mov      r0, r4                   @ 02384BCC 0400a0e1
    bl       os_restore_irq           @ 02384BD0 070700eb
    pop      {r3, r4, r5, lr}         @ 02384BD4 3840bde8
    bx       lr                       @ 02384BD8 1eff2fe1

@ ======================================================================
@ strlen_02384BDC  [arm]  addr=0x02384BDC size=0x2C  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_02384BDC:
    .arm
    ldr      r0, [pc, #0x20]          @ 02384BDC 20009fe5
    ldr      r0, [r0, #0x24]          @ 02384BE0 240090e5
    b        loc_02384BEC             @ 02384BE4 000000ea
loc_02384BE8:
    ldr      r0, [r0, #0x4c]          @ 02384BE8 4c0090e5
loc_02384BEC:
    cmp      r0, #0                   @ 02384BEC 000050e3
    bxeq     lr                       @ 02384BF0 1eff2f01
    ldr      r1, [r0, #0x48]          @ 02384BF4 481090e5
    cmp      r1, #1                   @ 02384BF8 010051e3
    bne      loc_02384BE8             @ 02384BFC f9ffff1a
    bx       lr                       @ 02384C00 1eff2fe1
    .word    0x03807C68          @ 02384C04

@ ======================================================================
@ sub_02384C08  [arm]  addr=0x02384C08 size=0xAC  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_02384608, sub_023846B0
@   - Called from 3 known site(s)
@ ======================================================================
sub_02384C08:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02384C08 f0412de9
    ldr      r2, [pc, #0x98]          @ 02384C0C 98209fe5
    mov      r7, r0                   @ 02384C10 0070a0e1
    ldr      r8, [r2, #0x24]          @ 02384C14 248092e5
    mov      r6, r1                   @ 02384C18 0160a0e1
    mov      r4, #0                   @ 02384C1C 0040a0e3
    bl       os_disable_irq           @ 02384C20 ee0600eb
    mov      r5, r0                   @ 02384C24 0050a0e1
    b        loc_02384C34             @ 02384C28 010000ea
loc_02384C2C:
    mov      r4, r8                   @ 02384C2C 0840a0e1
    ldr      r8, [r8, #0x4c]          @ 02384C30 4c8098e5
loc_02384C34:
    cmp      r8, #0                   @ 02384C34 000058e3
    beq      loc_02384C44             @ 02384C38 0100000a
    cmp      r8, r7                   @ 02384C3C 070058e1
    bne      loc_02384C2C             @ 02384C40 f9ffff1a
loc_02384C44:
    cmp      r8, #0                   @ 02384C44 000058e3
    ldrne    r0, [pc, #0x60]          @ 02384C48 60009f15
    cmpne    r8, r0                   @ 02384C4C 00005811
    bne      loc_02384C64             @ 02384C50 0300001a
    mov      r0, r5                   @ 02384C54 0500a0e1
    bl       os_restore_irq           @ 02384C58 e50600eb
    mov      r0, #0                   @ 02384C5C 0000a0e3
    b        loc_02384CA4             @ 02384C60 0f0000ea
loc_02384C64:
    ldr      r0, [r8, #0x54]          @ 02384C64 540098e5
    cmp      r0, r6                   @ 02384C68 060050e1
    beq      loc_02384C98             @ 02384C6C 0900000a
    cmp      r4, #0                   @ 02384C70 000054e3
    ldreq    r1, [r7, #0x4c]          @ 02384C74 4c109705
    ldreq    r0, [pc, #0x2c]          @ 02384C78 2c009f05
    streq    r1, [r0, #0x24]          @ 02384C7C 24108005
    ldrne    r0, [r7, #0x4c]          @ 02384C80 4c009715
    strne    r0, [r4, #0x4c]          @ 02384C84 4c008415
    mov      r0, r7                   @ 02384C88 0700a0e1
    str      r6, [r7, #0x54]          @ 02384C8C 546087e5
    bl       sub_02384608             @ 02384C90 5cfeffeb
    bl       sub_023846B0             @ 02384C94 85feffeb
loc_02384C98:
    mov      r0, r5                   @ 02384C98 0500a0e1
    bl       os_restore_irq           @ 02384C9C d40600eb
    mov      r0, #1                   @ 02384CA0 0100a0e3
loc_02384CA4:
    pop      {r4, r5, r6, r7, r8, lr} @ 02384CA4 f041bde8
    bx       lr                       @ 02384CA8 1eff2fe1
    .word    0x03807C68          @ 02384CAC
    .word    0x03807D1C          @ 02384CB0

@ ======================================================================
@ thunk_02384CB4  [arm]  addr=0x02384CB4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02384CB4:
    .arm
    ldr      r0, [r0, #0x54]          @ 02384CB4 540090e5
    bx       lr                       @ 02384CB8 1eff2fe1

@ ======================================================================
@ sub_02384CBC  [arm]  addr=0x02384CBC size=0xBC  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02385EC8, os_disable_irq, timer_02385FF8, sub_02384AE0, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_02384CBC:
    .arm
    push     {r4, r5, lr}             @ 02384CBC 30402de9
    sub      sp, sp, #0x34            @ 02384CC0 34d04de2
    add      r4, sp, #8               @ 02384CC4 08408de2
    mov      r5, r0                   @ 02384CC8 0050a0e1
    mov      r0, r4                   @ 02384CCC 0400a0e1
    bl       sub_02385EC8             @ 02384CD0 7c0400eb
    ldr      r0, [pc, #0x70]          @ 02384CD4 70009fe5
    ldr      r0, [r0, #8]             @ 02384CD8 080090e5
    ldr      r0, [r0]                 @ 02384CDC 000090e5
    str      r0, [sp, #4]             @ 02384CE0 04008de5
    bl       os_disable_irq           @ 02384CE4 bd0600eb
    ldr      r1, [pc, #0x60]          @ 02384CE8 60109fe5
    ldr      r2, [sp, #4]             @ 02384CEC 04209de5
    umull    r1, ip, r5, r1           @ 02384CF0 95118ce0
    str      r4, [r2, #0x94]          @ 02384CF4 944082e5
    lsr      r1, r1, #6               @ 02384CF8 2113a0e1
    add      r2, sp, #4               @ 02384CFC 04208de2
    mov      r5, r0                   @ 02384D00 0050a0e1
    str      r2, [sp]                 @ 02384D04 00208de5
    ldr      r3, [pc, #0x44]          @ 02384D08 44309fe5
    mov      r0, r4                   @ 02384D0C 0400a0e1
    lsr      r2, ip, #6               @ 02384D10 2c23a0e1
    orr      r1, r1, ip, lsl #26      @ 02384D14 0c1d81e1
    bl       timer_02385FF8           @ 02384D18 b60400eb
    mov      r4, #0                   @ 02384D1C 0040a0e3
    b        loc_02384D2C             @ 02384D20 010000ea
loc_02384D24:
    mov      r0, r4                   @ 02384D24 0400a0e1
    bl       sub_02384AE0             @ 02384D28 6cffffeb
loc_02384D2C:
    ldr      r0, [sp, #4]             @ 02384D2C 04009de5
    cmp      r0, #0                   @ 02384D30 000050e3
    bne      loc_02384D24             @ 02384D34 faffff1a
    mov      r0, r5                   @ 02384D38 0500a0e1
    bl       os_restore_irq           @ 02384D3C ac0600eb
    add      sp, sp, #0x34            @ 02384D40 34d08de2
    pop      {r4, r5, lr}             @ 02384D44 3040bde8
    bx       lr                       @ 02384D48 1eff2fe1
    .word    0x03807C68          @ 02384D4C
    .word    0x000082EA          @ 02384D50
    .word    0x037FCA74          @ 02384D54
    .word    0xE5902000          @ 02384D58
    .word    0xE3A01000          @ 02384D5C
    .word    0xE5801000          @ 02384D60
    .word    0xE59FC008          @ 02384D64
    .word    0xE1A00002          @ 02384D68
    .word    0xE5821094          @ 02384D6C
    .word    0xE12FFF1C          @ 02384D70
    .word    0x037FC8CC          @ 02384D74

@ ======================================================================
@ sub_02384D78  [arm]  addr=0x02384D78 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384D78:
    .arm
    push     {r3, r4, r5, lr}         @ 02384D78 38402de9
    mov      r5, r0                   @ 02384D7C 0050a0e1
    bl       os_disable_irq           @ 02384D80 960600eb
    ldr      r1, [pc, #0x14]          @ 02384D84 14109fe5
    ldr      r4, [r1, #0x28]          @ 02384D88 284091e5
    str      r5, [r1, #0x28]          @ 02384D8C 285081e5
    bl       os_restore_irq           @ 02384D90 970600eb
    mov      r0, r4                   @ 02384D94 0400a0e1
    pop      {r3, r4, r5, lr}         @ 02384D98 3840bde8
    bx       lr                       @ 02384D9C 1eff2fe1
    .word    0x03807C68          @ 02384DA0

@ ======================================================================
@ sub_02384DA4  [arm]  addr=0x02384DA4 size=0x10  category=unknown
@   - Contains a loop
@   - Calls: sub_023867CC, thunk_02380664
@   - Called from 0 known site(s)
@ ======================================================================
sub_02384DA4:
    .arm
    push     {r3, lr}                 @ 02384DA4 08402de9
    bl       sub_023867CC             @ 02384DA8 870600eb
loc_02384DAC:
    bl       thunk_02380664           @ 02384DAC 2ceeffeb
    b        loc_02384DAC             @ 02384DB0 fdffffea

@ ======================================================================
@ sub_02384DB4  [arm]  addr=0x02384DB4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384DB4:
    .arm
    push     {r4, lr}                 @ 02384DB4 10402de9
    bl       os_disable_irq           @ 02384DB8 880600eb
    ldr      r1, [pc, #0x20]          @ 02384DBC 20109fe5
    ldr      r3, [r1, #4]             @ 02384DC0 043091e5
    cmn      r3, #1                   @ 02384DC4 010073e3
    addlo    r2, r3, #1               @ 02384DC8 01208332
    strlo    r2, [r1, #4]             @ 02384DCC 04208135
    movlo    r4, r3                   @ 02384DD0 0340a031
    bl       os_restore_irq           @ 02384DD4 860600eb
    mov      r0, r4                   @ 02384DD8 0400a0e1
    pop      {r4, lr}                 @ 02384DDC 1040bde8
    bx       lr                       @ 02384DE0 1eff2fe1
    .word    0x03807C68          @ 02384DE4

@ ======================================================================
@ sub_02384DE8  [arm]  addr=0x02384DE8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384DE8:
    .arm
    push     {r4, lr}                 @ 02384DE8 10402de9
    bl       os_disable_irq           @ 02384DEC 7b0600eb
    ldr      r1, [pc, #0x24]          @ 02384DF0 24109fe5
    mov      r4, #0                   @ 02384DF4 0040a0e3
    ldr      r3, [r1, #4]             @ 02384DF8 043091e5
    cmp      r3, #0                   @ 02384DFC 000053e3
    subne    r2, r3, #1               @ 02384E00 01204312
    strne    r2, [r1, #4]             @ 02384E04 04208115
    movne    r4, r3                   @ 02384E08 0340a011
    bl       os_restore_irq           @ 02384E0C 780600eb
    mov      r0, r4                   @ 02384E10 0400a0e1
    pop      {r4, lr}                 @ 02384E14 1040bde8
    bx       lr                       @ 02384E18 1eff2fe1
    .word    0x03807C68          @ 02384E1C

@ ======================================================================
@ sub_02384E20  [arm]  addr=0x02384E20 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02384E20:
    .arm
    add      r1, r1, #4               @ 02384E20 041081e2
    str      r1, [r0, #0x40]          @ 02384E24 401080e5
    str      r2, [r0, #0x44]          @ 02384E28 442080e5
    sub      r2, r2, #0x40            @ 02384E2C 402042e2
    tst      r2, #4                   @ 02384E30 040012e3
    subne    r2, r2, #4               @ 02384E34 04204212
    str      r2, [r0, #0x38]          @ 02384E38 382080e5
    ands     r1, r1, #1               @ 02384E3C 011011e2
    movne    r1, #0x3f                @ 02384E40 3f10a013
    moveq    r1, #0x1f                @ 02384E44 1f10a003
    str      r1, [r0]                 @ 02384E48 001080e5
    mov      r1, #0                   @ 02384E4C 0010a0e3
    str      r1, [r0, #4]             @ 02384E50 041080e5
    str      r1, [r0, #8]             @ 02384E54 081080e5
    str      r1, [r0, #0xc]           @ 02384E58 0c1080e5
    str      r1, [r0, #0x10]          @ 02384E5C 101080e5
    str      r1, [r0, #0x14]          @ 02384E60 141080e5
    str      r1, [r0, #0x18]          @ 02384E64 181080e5
    str      r1, [r0, #0x1c]          @ 02384E68 1c1080e5
    str      r1, [r0, #0x20]          @ 02384E6C 201080e5
    str      r1, [r0, #0x24]          @ 02384E70 241080e5
    str      r1, [r0, #0x28]          @ 02384E74 281080e5
    str      r1, [r0, #0x2c]          @ 02384E78 2c1080e5
    str      r1, [r0, #0x30]          @ 02384E7C 301080e5
    str      r1, [r0, #0x34]          @ 02384E80 341080e5
    str      r1, [r0, #0x3c]          @ 02384E84 3c1080e5
    bx       lr                       @ 02384E88 1eff2fe1

@ ======================================================================
@ sub_02384E8C  [arm]  addr=0x02384E8C size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384E8C:
    .arm
    add      r1, r0, #0               @ 02384E8C 001080e2
    mrs      r2, apsr                 @ 02384E90 00200fe1
    str      r2, [r1], #4             @ 02384E94 042081e4
    mov      r0, #0xd3                @ 02384E98 d300a0e3
    msr      cpsr_c, r0               @ 02384E9C 00f021e1
    str      sp, [r1, #0x40]          @ 02384EA0 40d081e5
    msr      cpsr_c, r2               @ 02384EA4 02f021e1
    mov      r0, #1                   @ 02384EA8 0100a0e3
    stm      r1, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} @ 02384EAC ff7f81e8
    add      r0, pc, #8               @ 02384EB0 08008fe2
    str      r0, [r1, #0x3c]          @ 02384EB4 3c0081e5
    mov      r0, #0                   @ 02384EB8 0000a0e3
    bx       lr                       @ 02384EBC 1eff2fe1

@ ======================================================================
@ sub_02384EC0  [arm]  addr=0x02384EC0 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02384EC0:
    .arm
    mrs      r1, apsr                 @ 02384EC0 00100fe1
    bic      r1, r1, #0x1f            @ 02384EC4 1f10c1e3
    orr      r1, r1, #0xd3            @ 02384EC8 d31081e3
    msr      cpsr_c, r1               @ 02384ECC 01f021e1
    ldr      r1, [r0], #4             @ 02384ED0 041090e4
    msr      spsr_fsxc, r1            @ 02384ED4 01f06fe1
    ldr      sp, [r0, #0x40]          @ 02384ED8 40d090e5
    ldr      lr, [r0, #0x3c]          @ 02384EDC 3ce090e5
    ldm      r0, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^ @ 02384EE0 ff7fd0e8
    mov      r0, r0                   @ 02384EE4 0000a0e1
    subs     pc, lr, #4               @ 02384EE8 04f05ee2

@ ======================================================================
@ sub_02384EEC  [arm]  addr=0x02384EEC size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02384EEC:
    .arm
    mov      r3, #0                   @ 02384EEC 0030a0e3
    str      r3, [r0, #4]             @ 02384EF0 043080e5
    str      r3, [r0]                 @ 02384EF4 003080e5
    str      r3, [r0, #0xc]           @ 02384EF8 0c3080e5
    str      r3, [r0, #8]             @ 02384EFC 083080e5
    str      r1, [r0, #0x10]          @ 02384F00 101080e5
    str      r2, [r0, #0x14]          @ 02384F04 142080e5
    str      r3, [r0, #0x18]          @ 02384F08 183080e5
    str      r3, [r0, #0x1c]          @ 02384F0C 1c3080e5
    bx       lr                       @ 02384F10 1eff2fe1

@ ======================================================================
@ sub_02384F14  [arm]  addr=0x02384F14 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 4 known site(s)
@ ======================================================================
sub_02384F14:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02384F14 f8402de9
    mov      r7, r2                   @ 02384F18 0270a0e1
    mov      r6, r0                   @ 02384F1C 0060a0e1
    mov      r5, r1                   @ 02384F20 0150a0e1
    bl       os_disable_irq           @ 02384F24 2d0600eb
    mov      r4, r0                   @ 02384F28 0040a0e1
    and      r7, r7, #1               @ 02384F2C 017007e2
    b        loc_02384F54             @ 02384F30 070000ea

@ ======================================================================
@ sub_02384F34  [arm]  addr=0x02384F34 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq, sub_02384AE0, sub_02384F34, sub_02383840, sub_02384B34
@   - Called from 1 known site(s)
@ ======================================================================
sub_02384F34:
    .arm
    cmp      r7, #0                   @ 02384F34 000057e3
    bne      loc_02384F4C             @ 02384F38 0300001a
    mov      r0, r4                   @ 02384F3C 0400a0e1
    bl       os_restore_irq           @ 02384F40 2b0600eb
    mov      r0, #0                   @ 02384F44 0000a0e3
    b        loc_02384F98             @ 02384F48 120000ea
loc_02384F4C:
    mov      r0, r6                   @ 02384F4C 0600a0e1
    bl       sub_02384AE0             @ 02384F50 e2feffeb
loc_02384F54:
    ldr      r2, [r6, #0x1c]          @ 02384F54 1c2096e5
    ldr      r1, [r6, #0x14]          @ 02384F58 141096e5
    cmp      r1, r2                   @ 02384F5C 020051e1
    ble      sub_02384F34             @ 02384F60 f3ffffda
    ldr      r0, [r6, #0x18]          @ 02384F64 180096e5
    add      r0, r0, r2               @ 02384F68 020080e0
    bl       sub_02383840             @ 02384F6C 33faffeb
    ldr      r2, [r6, #0x10]          @ 02384F70 102096e5
    add      r0, r6, #8               @ 02384F74 080086e2
    str      r5, [r2, r1, lsl #2]     @ 02384F78 015182e7
    ldr      r1, [r6, #0x1c]          @ 02384F7C 1c1096e5
    add      r1, r1, #1               @ 02384F80 011081e2
    str      r1, [r6, #0x1c]          @ 02384F84 1c1086e5
    bl       sub_02384B34             @ 02384F88 e9feffeb
    mov      r0, r4                   @ 02384F8C 0400a0e1
    bl       os_restore_irq           @ 02384F90 170600eb
    mov      r0, #1                   @ 02384F94 0100a0e3
loc_02384F98:
    pop      {r3, r4, r5, r6, r7, lr} @ 02384F98 f840bde8
    bx       lr                       @ 02384F9C 1eff2fe1

@ ======================================================================
@ sub_02384FA0  [arm]  addr=0x02384FA0 size=0x9C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_02384AE0, sub_02383840, sub_02384B34
@   - Called from 5 known site(s)
@ ======================================================================
sub_02384FA0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02384FA0 f8402de9
    mov      r7, r2                   @ 02384FA4 0270a0e1
    mov      r6, r0                   @ 02384FA8 0060a0e1
    mov      r5, r1                   @ 02384FAC 0150a0e1
    bl       os_disable_irq           @ 02384FB0 0a0600eb
    mov      r4, r0                   @ 02384FB4 0040a0e1
    and      r7, r7, #1               @ 02384FB8 017007e2
    b        loc_02384FE0             @ 02384FBC 070000ea
loc_02384FC0:
    cmp      r7, #0                   @ 02384FC0 000057e3
    bne      loc_02384FD8             @ 02384FC4 0300001a
    mov      r0, r4                   @ 02384FC8 0400a0e1
    bl       os_restore_irq           @ 02384FCC 080600eb
    mov      r0, #0                   @ 02384FD0 0000a0e3
    b        loc_02385034             @ 02384FD4 160000ea
loc_02384FD8:
    add      r0, r6, #8               @ 02384FD8 080086e2
    bl       sub_02384AE0             @ 02384FDC bffeffeb
loc_02384FE0:
    ldr      r0, [r6, #0x1c]          @ 02384FE0 1c0096e5
    cmp      r0, #0                   @ 02384FE4 000050e3
    beq      loc_02384FC0             @ 02384FE8 f4ffff0a
    cmp      r5, #0                   @ 02384FEC 000055e3
    ldrne    r1, [r6, #0x10]          @ 02384FF0 10109615
    ldrne    r0, [r6, #0x18]          @ 02384FF4 18009615
    ldrne    r0, [r1, r0, lsl #2]     @ 02384FF8 00019117
    strne    r0, [r5]                 @ 02384FFC 00008515
    ldr      r0, [r6, #0x18]          @ 02385000 180096e5
    ldr      r1, [r6, #0x14]          @ 02385004 141096e5
    add      r0, r0, #1               @ 02385008 010080e2
    bl       sub_02383840             @ 0238500C 0bfaffeb
    ldr      r2, [r6, #0x1c]          @ 02385010 1c2096e5
    mov      r0, r6                   @ 02385014 0600a0e1
    sub      r2, r2, #1               @ 02385018 012042e2
    str      r1, [r6, #0x18]          @ 0238501C 181086e5
    str      r2, [r6, #0x1c]          @ 02385020 1c2086e5
    bl       sub_02384B34             @ 02385024 c2feffeb
    mov      r0, r4                   @ 02385028 0400a0e1
    bl       os_restore_irq           @ 0238502C f00500eb
    mov      r0, #1                   @ 02385030 0100a0e3
loc_02385034:
    pop      {r3, r4, r5, r6, r7, lr} @ 02385034 f840bde8
    bx       lr                       @ 02385038 1eff2fe1

@ ======================================================================
@ sub_0238503C  [arm]  addr=0x0238503C size=0x98  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_02384AE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238503C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0238503C f8402de9
    mov      r6, r2                   @ 02385040 0260a0e1
    mov      r7, r0                   @ 02385044 0070a0e1
    mov      r4, r1                   @ 02385048 0140a0e1
    bl       os_disable_irq           @ 0238504C e30500eb
    mov      r5, r0                   @ 02385050 0050a0e1
    and      r6, r6, #1               @ 02385054 016006e2
    b        loc_0238507C             @ 02385058 070000ea
loc_0238505C:
    cmp      r6, #0                   @ 0238505C 000056e3
    bne      loc_02385074             @ 02385060 0300001a
    mov      r0, r5                   @ 02385064 0500a0e1
    bl       os_restore_irq           @ 02385068 e10500eb
    mov      r0, #0                   @ 0238506C 0000a0e3
    b        loc_023850A8             @ 02385070 0c0000ea
loc_02385074:
    add      r0, r7, #8               @ 02385074 080087e2
    bl       sub_02384AE0             @ 02385078 98feffeb
loc_0238507C:
    ldr      r0, [r7, #0x1c]          @ 0238507C 1c0097e5
    cmp      r0, #0                   @ 02385080 000050e3
    beq      loc_0238505C             @ 02385084 f4ffff0a
    cmp      r4, #0                   @ 02385088 000054e3
    ldrne    r1, [r7, #0x10]          @ 0238508C 10109715
    ldrne    r0, [r7, #0x18]          @ 02385090 18009715
    ldrne    r0, [r1, r0, lsl #2]     @ 02385094 00019117
    strne    r0, [r4]                 @ 02385098 00008415
    mov      r0, r5                   @ 0238509C 0500a0e1
    bl       os_restore_irq           @ 023850A0 d30500eb
    mov      r0, #1                   @ 023850A4 0100a0e3
loc_023850A8:
    pop      {r3, r4, r5, r6, r7, lr} @ 023850A8 f840bde8
    bx       lr                       @ 023850AC 1eff2fe1
    .word    0xE590100C          @ 023850B0
    .word    0xE3A02000          @ 023850B4
    .word    0xE20114FF          @ 023850B8
    .word    0xE3C114FF          @ 023850BC
    .word    0xE5802004          @ 023850C0
    .word    0xE5802000          @ 023850C4
    .word    0xE5802008          @ 023850C8
    .word    0xE580100C          @ 023850CC
    .word    0xE12FFF1E          @ 023850D0

@ ======================================================================
@ sub_023850D4  [arm]  addr=0x023850D4 size=0x54  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_0238517C, sub_02384AE0, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_023850D4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023850D4 f8402de9
    mov      r7, r0                   @ 023850D8 0070a0e1
    bl       os_disable_irq           @ 023850DC bf0500eb
    ldr      r1, [pc, #0x3c]          @ 023850E0 3c109fe5
    mov      r5, r0                   @ 023850E4 0050a0e1
    ldr      r6, [r1, #4]             @ 023850E8 046091e5
    mov      r4, #0                   @ 023850EC 0040a0e3
loc_023850F0:
    mov      r0, r7                   @ 023850F0 0700a0e1
    bl       sub_0238517C             @ 023850F4 200000eb
    cmp      r0, #0                   @ 023850F8 000050e3
    bne      loc_02385114             @ 023850FC 0400001a
    str      r7, [r6, #0x68]          @ 02385100 687086e5
    mov      r0, r7                   @ 02385104 0700a0e1
    bl       sub_02384AE0             @ 02385108 74feffeb
    str      r4, [r6, #0x68]          @ 0238510C 684086e5
    b        loc_023850F0             @ 02385110 f6ffffea
loc_02385114:
    mov      r0, r5                   @ 02385114 0500a0e1
    bl       os_restore_irq           @ 02385118 b50500eb
    pop      {r3, r4, r5, r6, r7, lr} @ 0238511C f840bde8
    bx       lr                       @ 02385120 1eff2fe1
    .word    0x03807C84          @ 02385124

@ ======================================================================
@ thunk_02385128  [arm]  addr=0x02385128 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02385128:
    .arm
    ldr      ip, [pc, #4]             @ 02385128 04c09fe5
    mov      r1, #0x10000000          @ 0238512C 0112a0e3
    bx       ip                       @ 02385130 1cff2fe1
    .word    0x037FCF34          @ 02385134

@ ======================================================================
@ sub_02385138  [arm]  addr=0x02385138 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385138:
    .arm
    push     {r3, r4, r5, lr}         @ 02385138 38402de9
    mov      r5, r0                   @ 0238513C 0050a0e1
    mov      r4, #0                   @ 02385140 0040a0e3
    .thumb
loc_02385144:
    movs     r7, r0                   @ 02385144 0700
    and.w    r0, r0, ip, asr #1       @ 02385146 00ea6c00
    b        loc_02385658             @ 0238514A 85e2
    .word    0xEBFFFD21          @ 0238514C
    .word    0xE590100C          @ 02385150
    .word    0xE20114FF          @ 02385154
    .word    0xE5804008          @ 02385158
    .word    0xE3C114FF          @ 0238515C
    .word    0xE580100C          @ 02385160
    .word    0xEBFFFE72          @ 02385164
    .word    0xE595006C          @ 02385168
    .word    0xE3500000          @ 0238516C
    .word    0x1AFFFFF4          @ 02385170
    .word    0xE8BD4038          @ 02385174
    .word    0xE12FFF1E          @ 02385178

@ ======================================================================
@ sub_0238517C  [arm]  addr=0x0238517C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_023851FC, sub_023852FC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238517C:
    .arm
    push     {r4, r5, r6, lr}         @ 0238517C 70402de9
    mov      r4, r0                   @ 02385180 0040a0e1
    bl       os_disable_irq           @ 02385184 950500eb
    ldr      r1, [pc, #0x68]          @ 02385188 68109fe5
    ldr      r2, [r4, #8]             @ 0238518C 082094e5
    ldr      r6, [r1, #4]             @ 02385190 046091e5
    mov      r5, r0                   @ 02385194 0050a0e1
    cmp      r2, #0                   @ 02385198 000052e3
    bne      loc_023851CC             @ 0238519C 0a00001a
    ldr      r1, [r4, #0xc]           @ 023851A0 0c1094e5
    mov      r0, r4                   @ 023851A4 0400a0e1
    bic      r1, r1, #0xff000000      @ 023851A8 ff14c1e3
    orr      r1, r1, #0x10000000      @ 023851AC 011281e3
    str      r6, [r4, #8]             @ 023851B0 086084e5
    str      r1, [r4, #0xc]           @ 023851B4 0c1084e5
    bl       sub_023851FC             @ 023851B8 0f0000eb
    mov      r0, r6                   @ 023851BC 0600a0e1
    mov      r1, r4                   @ 023851C0 0410a0e1
    bl       sub_023852FC             @ 023851C4 4c0000eb
    b        loc_023851E0             @ 023851C8 040000ea
loc_023851CC:
    cmp      r2, r6                   @ 023851CC 060052e1
    movne    r4, #0                   @ 023851D0 0040a013
    bne      loc_023851E4             @ 023851D4 0200001a
    mov      r0, r4                   @ 023851D8 0400a0e1
    bl       sub_023851FC             @ 023851DC 060000eb
loc_023851E0:
    mov      r4, #1                   @ 023851E0 0140a0e3
loc_023851E4:
    mov      r0, r5                   @ 023851E4 0500a0e1
    bl       os_restore_irq           @ 023851E8 810500eb
    mov      r0, r4                   @ 023851EC 0400a0e1
    pop      {r4, r5, r6, lr}         @ 023851F0 7040bde8
    bx       lr                       @ 023851F4 1eff2fe1
    .word    0x03807C84          @ 023851F8

@ ======================================================================
@ sub_023851FC  [arm]  addr=0x023851FC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023851FC:
    .arm
    ldr      r2, [r0, #0xc]           @ 023851FC 0c2090e5
    add      r1, r2, #1               @ 02385200 011082e2
    and      r2, r2, #0xff000000      @ 02385204 ff2402e2
    bic      r1, r1, #0xff000000      @ 02385208 ff14c1e3
    orr      r1, r2, r1               @ 0238520C 011082e1
    str      r1, [r0, #0xc]           @ 02385210 0c1080e5
    bx       lr                       @ 02385214 1eff2fe1

@ ======================================================================
@ sub_02385218  [arm]  addr=0x02385218 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_02385218:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02385218 f0412de9
    mov      r8, r0                   @ 0238521C 0080a0e1
    mov      r7, r1                   @ 02385220 0170a0e1
    bl       os_disable_irq           @ 02385224 6d0500eb
    ldr      r1, [pc, #0xac]          @ 02385228 ac109fe5
    cmp      r7, #0                   @ 0238522C 000057e3
    ldr      r6, [r1, #4]             @ 02385230 046091e5
    ldrne    r1, [r8, #0xc]           @ 02385234 0c109815
    mov      r4, r0                   @ 02385238 0040a0e1
    andne    r1, r1, #0xff000000      @ 0238523C ff140112
    .thumb
    str      r0, [r0, r0]             @ 02385240 0050
    b        loc_02385986             @ 02385242 a0e3
    .word    0x11570001          @ 02385244
    .word    0x0A000000          @ 02385248
    .word    0xEA00001F          @ 0238524C
    .word    0xE598000C          @ 02385250
    .word    0xE20004FF          @ 02385254
    .word    0xE3500201          @ 02385258
    .word    0x0A000003          @ 0238525C
    .word    0xE3500202          @ 02385260
    .word    0x0A000005          @ 02385264
    .word    0xE3500203          @ 02385268
    .word    0x1A000009          @ 0238526C
    .word    0xE5980008          @ 02385270
    .word    0xE1500006          @ 02385274
    .word    0x1A000007          @ 02385278
    .word    0xEAFFFFFF          @ 0238527C
    .word    0xE1A00008          @ 02385280
    .word    0xEB000015          @ 02385284
    .word    0xE598000C          @ 02385288
    .word    0xE3D004FF          @ 0238528C
    .word    0x03A05001          @ 02385290
    .word    0xEA000000          @ 02385294
    .word    0xEA00000B          @ 02385298
    .word    0xE3550000          @ 0238529C
    .word    0x0A000009          @ 023852A0
    .word    0xE1A00006          @ 023852A4
    .word    0xE1A01008          @ 023852A8
    .word    0xEB00001B          @ 023852AC
    .word    0xE598000C          @ 023852B0
    .word    0xE3A02000          @ 023852B4
    .word    0xE3C014FF          @ 023852B8
    .word    0xE1A00008          @ 023852BC
    .word    0xE5882008          @ 023852C0
    .word    0xE588100C          @ 023852C4
    .word    0xEBFFFE19          @ 023852C8
    .word    0xE1A00004          @ 023852CC
    .word    0xEB000547          @ 023852D0
    .word    0xE8BD41F0          @ 023852D4
    .word    0xE12FFF1E          @ 023852D8
    .word    0x03807C84          @ 023852DC
    .word    0xE590200C          @ 023852E0
    .word    0xE2421001          @ 023852E4
    .word    0xE20224FF          @ 023852E8
    .word    0xE3C114FF          @ 023852EC
    .word    0xE1821001          @ 023852F0
    .word    0xE580100C          @ 023852F4
    .word    0xE12FFF1E          @ 023852F8

@ ======================================================================
@ sub_023852FC  [arm]  addr=0x023852FC size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023852FC:
    .arm
    ldr      r3, [r0, #0x70]          @ 023852FC 703090e5
    mov      r2, #0                   @ 02385300 0020a0e3
    cmp      r3, #0                   @ 02385304 000053e3
    streq    r1, [r0, #0x6c]          @ 02385308 6c108005
    strne    r1, [r3, #0x10]          @ 0238530C 10108315
    str      r3, [r1, #0x14]          @ 02385310 143081e5
    str      r2, [r1, #0x10]          @ 02385314 102081e5
    str      r1, [r0, #0x70]          @ 02385318 701080e5
    bx       lr                       @ 0238531C 1eff2fe1
    .word    0xE5912010          @ 02385320
    .word    0xE5911014          @ 02385324
    .word    0xE3520000          @ 02385328
    .word    0x05801070          @ 0238532C
    .word    0x15821014          @ 02385330
    .word    0xE3510000          @ 02385334
    .word    0x0580206C          @ 02385338
    .word    0x15812010          @ 0238533C
    .word    0xE12FFF1E          @ 02385340

@ ======================================================================
@ thunk_02385344  [arm]  addr=0x02385344 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02385344:
    .arm
    ldr      ip, [pc]                 @ 02385344 00c09fe5
    bx       ip                       @ 02385348 1cff2fe1
    .word    0x037FD06C          @ 0238534C

@ ======================================================================
@ sub_02385350  [arm]  addr=0x02385350 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02386D70, sub_02385384, sub_0238417C, sub_02383F0C, sub_02385A58, timer_02385C50, irq_02385E78, sub_02384778 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02385350:
    .arm
    push     {r3, lr}                 @ 02385350 08402de9
    bl       thunk_02386D70           @ 02385354 850600eb
    bl       sub_02385384             @ 02385358 090000eb
    bl       sub_0238417C             @ 0238535C 86fbffeb
    bl       sub_02383F0C             @ 02385360 e9faffeb
    bl       sub_02385A58             @ 02385364 bb0100eb
    bl       timer_02385C50           @ 02385368 380200eb
    bl       irq_02385E78             @ 0238536C c10200eb
    bl       sub_02384778             @ 02385370 00fdffeb
    bl       sub_0238686C             @ 02385374 3c0500eb
    bl       sub_0238F404             @ 02385378 212800eb
    pop      {r3, lr}                 @ 0238537C 0840bde8
    bx       lr                       @ 02385380 1eff2fe1

@ ======================================================================
@ sub_02385384  [arm]  addr=0x02385384 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023853C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385384:
    .arm
    push     {r3, lr}                 @ 02385384 08402de9
    ldr      r1, [pc, #0x2c]          @ 02385388 2c109fe5
    ldr      r0, [r1]                 @ 0238538C 000091e5
    cmp      r0, #0                   @ 02385390 000050e3
    bne      loc_023853B4             @ 02385394 0600001a
    mov      r0, #1                   @ 02385398 0100a0e3
    str      r0, [r1]                 @ 0238539C 000081e5
    bl       sub_023853C0             @ 023853A0 060000eb
    mov      r0, #7                   @ 023853A4 0700a0e3
    bl       sub_023853C0             @ 023853A8 040000eb
    mov      r0, #8                   @ 023853AC 0800a0e3
    bl       sub_023853C0             @ 023853B0 020000eb
loc_023853B4:
    pop      {r3, lr}                 @ 023853B4 0840bde8
    bx       lr                       @ 023853B8 1eff2fe1
    .word    0x03807E64          @ 023853BC

@ ======================================================================
@ sub_023853C0  [arm]  addr=0x023853C0 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02385424, sub_023854A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_023853C0:
    .arm
    push     {r4, lr}                 @ 023853C0 10402de9
    mov      r4, r0                   @ 023853C4 0040a0e1
    bl       sub_02385424             @ 023853C8 150000eb
    lsl      r1, r4, #2               @ 023853CC 0411a0e1
    add      r1, r1, #0x2f00000       @ 023853D0 2f1681e2
    add      r1, r1, #0xff000         @ 023853D4 ff1a81e2
    str      r0, [r1, #0xdc4]         @ 023853D8 c40d81e5
    mov      r0, r4                   @ 023853DC 0400a0e1
    bl       sub_023854A0             @ 023853E0 2e0000eb
    lsl      r1, r4, #2               @ 023853E4 0411a0e1
    add      r1, r1, #0x2f00000       @ 023853E8 2f1681e2
    add      r1, r1, #0xff000         @ 023853EC ff1a81e2
    str      r0, [r1, #0xda0]         @ 023853F0 a00d81e5
    pop      {r4, lr}                 @ 023853F4 1040bde8
    bx       lr                       @ 023853F8 1eff2fe1

@ ======================================================================
@ sub_023853FC  [arm]  addr=0x023853FC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023853FC:
    .arm
    lsl      r0, r0, #2               @ 023853FC 0001a0e1
    add      r0, r0, #0x2f00000       @ 02385400 2f0680e2
    add      r0, r0, #0xff000         @ 02385404 ff0a80e2
    ldr      r0, [r0, #0xdc4]         @ 02385408 c40d90e5
    bx       lr                       @ 0238540C 1eff2fe1

@ ======================================================================
@ sub_02385410  [arm]  addr=0x02385410 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385410:
    .arm
    lsl      r0, r0, #2               @ 02385410 0001a0e1
    add      r0, r0, #0x2f00000       @ 02385414 2f0680e2
    add      r0, r0, #0xff000         @ 02385418 ff0a80e2
    ldr      r0, [r0, #0xda0]         @ 0238541C a00d90e5
    bx       lr                       @ 02385420 1eff2fe1

@ ======================================================================
@ sub_02385424  [arm]  addr=0x02385424 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385424:
    .arm
    cmp      r0, #1                   @ 02385424 010050e3
    beq      loc_02385440             @ 02385428 0400000a
    cmp      r0, #7                   @ 0238542C 070050e3
    beq      loc_02385448             @ 02385430 0400000a
    cmp      r0, #8                   @ 02385434 080050e3
    beq      loc_02385450             @ 02385438 0400000a
    b        loc_02385484             @ 0238543C 100000ea
loc_02385440:
    ldr      r0, [pc, #0x44]          @ 02385440 44009fe5
    bx       lr                       @ 02385444 1eff2fe1
loc_02385448:
    mov      r0, #0x3800000           @ 02385448 0e05a0e3
    bx       lr                       @ 0238544C 1eff2fe1
loc_02385450:
    ldr      r2, [pc, #0x38]          @ 02385450 38209fe5
    ldr      r0, [pc, #0x38]          @ 02385454 38009fe5
    ldr      r1, [pc, #0x38]          @ 02385458 38109fe5
    sub      r2, r0, r2               @ 0238545C 022040e0
    mov      r0, #0x3800000           @ 02385460 0e05a0e3
    cmp      r1, #0x3800000           @ 02385464 0e0551e3
    movhi    r0, r1                   @ 02385468 0100a081
    ldr      r1, [pc, #0x28]          @ 0238546C 28109fe5
    cmp      r1, #0                   @ 02385470 000051e3
    bxeq     lr                       @ 02385474 1eff2f01
    sublt    r0, r0, r1               @ 02385478 010040b0
    subge    r0, r2, r1               @ 0238547C 010042a0
    bx       lr                       @ 02385480 1eff2fe1
loc_02385484:
    mov      r0, #0                   @ 02385484 0000a0e3
    bx       lr                       @ 02385488 1eff2fe1
    .word    0x027FF000          @ 0238548C
    .word    0x00000400          @ 02385490
    .word    0x0380FF80          @ 02385494
    .word    0x0380A4BC          @ 02385498
    .word    0x00000400          @ 0238549C

@ ======================================================================
@ sub_023854A0  [arm]  addr=0x023854A0 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023854A0:
    .arm
    cmp      r0, #1                   @ 023854A0 010050e3
    beq      loc_023854BC             @ 023854A4 0400000a
    cmp      r0, #7                   @ 023854A8 070050e3
    beq      loc_023854C4             @ 023854AC 0400000a
    cmp      r0, #8                   @ 023854B0 080050e3
    beq      loc_023854D4             @ 023854B4 0600000a
    b        loc_023854E8             @ 023854B8 0a0000ea
loc_023854BC:
    ldr      r0, [pc, #0x2c]          @ 023854BC 2c009fe5
    bx       lr                       @ 023854C0 1eff2fe1
loc_023854C4:
    ldr      r0, [pc, #0x28]          @ 023854C4 28009fe5
    cmp      r0, #0x3800000           @ 023854C8 0e0550e3
    movhi    r0, #0x3800000           @ 023854CC 0e05a083
    bx       lr                       @ 023854D0 1eff2fe1
loc_023854D4:
    ldr      r1, [pc, #0x18]          @ 023854D4 18109fe5
    mov      r0, #0x3800000           @ 023854D8 0e05a0e3
    cmp      r1, #0x3800000           @ 023854DC 0e0551e3
    movhi    r0, r1                   @ 023854E0 0100a081
    bx       lr                       @ 023854E4 1eff2fe1
loc_023854E8:
    mov      r0, #0                   @ 023854E8 0000a0e3
    bx       lr                       @ 023854EC 1eff2fe1
    .word    0x027F8D44          @ 023854F0
    .word    0x0380A4BC          @ 023854F4

@ ======================================================================
@ sub_023854F8  [arm]  addr=0x023854F8 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023854F8:
    .arm
    lsl      r0, r0, #2               @ 023854F8 0001a0e1
    add      r0, r0, #0x2f00000       @ 023854FC 2f0680e2
    add      r0, r0, #0xff000         @ 02385500 ff0a80e2
    str      r1, [r0, #0xda0]         @ 02385504 a01d80e5
    bx       lr                       @ 02385508 1eff2fe1
    .word    0xE5913004          @ 0238550C
    .word    0xE3530000          @ 02385510
    .word    0x15912000          @ 02385514
    .word    0x15832000          @ 02385518
    .word    0xE5912000          @ 0238551C
    .word    0xE3520000          @ 02385520
    .word    0x05910004          @ 02385524
    .word    0x15911004          @ 02385528
    .word    0x15821004          @ 0238552C
    .word    0xE12FFF1E          @ 02385530

@ ======================================================================
@ sub_02385534  [arm]  addr=0x02385534 size=0x28  category=unknown
@   - Contains a loop
@   - Calls: sub_0238555C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02385534:
    .arm
    push     {r3, lr}                 @ 02385534 08402de9
    mov      lr, r0                   @ 02385538 00e0a0e1
    mov      ip, #0                   @ 0238553C 00c0a0e3
    b        loc_02385554             @ 02385540 030000ea
loc_02385544:
    cmp      r1, lr                   @ 02385544 0e0051e1
    bls      sub_0238555C             @ 02385548 0300009a
    mov      ip, lr                   @ 0238554C 0ec0a0e1
    ldr      lr, [lr, #4]             @ 02385550 04e09ee5
loc_02385554:
    cmp      lr, #0                   @ 02385554 00005ee3
    bne      loc_02385544             @ 02385558 f9ffff1a

@ ======================================================================
@ sub_0238555C  [arm]  addr=0x0238555C size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238555C:
    .arm
    stm      r1, {ip, lr}             @ 0238555C 005081e8
    cmp      lr, #0                   @ 02385560 00005ee3
    beq      loc_02385598             @ 02385564 0b00000a
    str      r1, [lr]                 @ 02385568 00108ee5
    ldr      r3, [r1, #8]             @ 0238556C 083091e5
    add      r2, r1, r3               @ 02385570 032081e0
    cmp      r2, lr                   @ 02385574 0e0052e1
    bne      loc_02385598             @ 02385578 0600001a
    ldr      r2, [lr, #8]             @ 0238557C 08209ee5
    add      r2, r3, r2               @ 02385580 022083e0
    str      r2, [r1, #8]             @ 02385584 082081e5
    ldr      lr, [lr, #4]             @ 02385588 04e09ee5
    str      lr, [r1, #4]             @ 0238558C 04e081e5
    cmp      lr, #0                   @ 02385590 00005ee3
    strne    r1, [lr]                 @ 02385594 00108e15
loc_02385598:
    cmp      ip, #0                   @ 02385598 00005ce3
    beq      loc_023855D0             @ 0238559C 0b00000a
    str      r1, [ip, #4]             @ 023855A0 04108ce5
    ldr      r2, [ip, #8]             @ 023855A4 08209ce5
    add      r3, ip, r2               @ 023855A8 02308ce0
    cmp      r3, r1                   @ 023855AC 010053e1
    bne      loc_023855D4             @ 023855B0 0700001a
    ldr      r1, [r1, #8]             @ 023855B4 081091e5
    cmp      lr, #0                   @ 023855B8 00005ee3
    add      r1, r2, r1               @ 023855BC 011082e0
    str      r1, [ip, #8]             @ 023855C0 08108ce5
    str      lr, [ip, #4]             @ 023855C4 04e08ce5
    strne    ip, [lr]                 @ 023855C8 00c08e15
    b        loc_023855D4             @ 023855CC 000000ea
loc_023855D0:
    mov      r0, r1                   @ 023855D0 0100a0e1
loc_023855D4:
    pop      {r3, lr}                 @ 023855D4 0840bde8
    bx       lr                       @ 023855D8 1eff2fe1

@ ======================================================================
@ sub_023855DC  [arm]  addr=0x023855DC size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_023855DC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 023855DC f0412de9
    mov      r4, r0                   @ 023855E0 0040a0e1
    mov      r5, r1                   @ 023855E4 0150a0e1
    mov      r7, r2                   @ 023855E8 0270a0e1
    mov      r8, #0                   @ 023855EC 0080a0e3
    bl       os_disable_irq           @ 023855F0 7a0400eb
    ldr      r1, [pc, #0xf0]          @ 023855F4 f0109fe5
    mov      r6, r0                   @ 023855F8 0060a0e1
    ldr      r1, [r1, r4, lsl #2]     @ 023855FC 041191e7
    cmp      r1, #0                   @ 02385600 000051e3
    bne      loc_02385614             @ 02385604 0200001a
    bl       os_restore_irq           @ 02385608 790400eb
    mov      r0, r8                   @ 0238560C 0800a0e1
    b        loc_023856E4             @ 02385610 330000ea
loc_02385614:
    cmp      r5, #0                   @ 02385614 000055e3
    ldrlt    r5, [r1]                 @ 02385618 005091b5
    .thumb
    asrs     r0, r2, #0x20            @ 0238561C 1010
    b        loc_02385144             @ 0238561E 91e5
    .word    0xE3A0000C          @ 02385620
    .word    0xE0241095          @ 02385624
    .word    0xE5940004          @ 02385628
    .word    0xE287103F          @ 0238562C
    .word    0xE1A05000          @ 02385630
    .word    0xE3C1701F          @ 02385634
    .word    0xEA000003          @ 02385638
    .word    0xE5951008          @ 0238563C
    .word    0xE1570001          @ 02385640
    .word    0xDA000002          @ 02385644
    .word    0xE5955004          @ 02385648
    .word    0xE3550000          @ 0238564C
    .word    0x1AFFFFF9          @ 02385650
    .word    0xE3550000          @ 02385654
loc_02385658:
    movs     r3, r0                   @ 02385658 0300
    subs     r0, r0, r0               @ 0238565A 001a
    movs     r6, r0                   @ 0238565C 0600
    b        loc_023859A2             @ 0238565E a0e1
    .word    0xEB000463          @ 02385660
    .word    0xE3A00000          @ 02385664
    .word    0xEA00001D          @ 02385668
    .word    0xE5951008          @ 0238566C
    .word    0xE0411007          @ 02385670
    .word    0xE3510040          @ 02385674
    .word    0x2A000003          @ 02385678
    .word    0xE1A01005          @ 0238567C
    .word    0xEBFFFFA1          @ 02385680
    .word    0xE5840004          @ 02385684
    .word    0xEA00000C          @ 02385688
    .word    0xE5857008          @ 0238568C
    .word    0xE0852007          @ 02385690
    .word    0xE5821008          @ 02385694
    .word    0xE5950000          @ 02385698
    .word    0xE7850007          @ 0238569C
    .word    0xE5950004          @ 023856A0
    .word    0xE5820004          @ 023856A4
    .word    0xE3500000          @ 023856A8
    .word    0x15802000          @ 023856AC
    .word    0xE5920000          @ 023856B0
    .word    0xE3500000          @ 023856B4
    .word    0x15802004          @ 023856B8
    .word    0x05842004          @ 023856BC
    .word    0xE5940008          @ 023856C0
    .word    0xE5850004          @ 023856C4
    .word    0xE5858000          @ 023856C8
    .word    0xE3500000          @ 023856CC
    .word    0x15805000          @ 023856D0
    .word    0xE1A00006          @ 023856D4
    .word    0xE5845008          @ 023856D8
    .word    0xEB000444          @ 023856DC
    .word    0xE2850020          @ 023856E0
    .arm
loc_023856E4:
    pop      {r4, r5, r6, r7, r8, lr} @ 023856E4 f041bde8
    bx       lr                       @ 023856E8 1eff2fe1
    .word    0x03807E68          @ 023856EC

@ ======================================================================
@ sub_023856F0  [arm]  addr=0x023856F0 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_023856F0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023856F0 f8402de9
    mov      r7, r0                   @ 023856F4 0070a0e1
    mov      r6, r1                   @ 023856F8 0160a0e1
    mov      r5, r2                   @ 023856FC 0250a0e1
    bl       os_disable_irq           @ 02385700 360400eb
    ldr      r1, [pc, #0x4c]          @ 02385704 4c109fe5
    mov      r4, r0                   @ 02385708 0040a0e1
    ldr      r0, [r1, r7, lsl #2]     @ 0238570C 070191e7
    cmp      r6, #0                   @ 02385710 000056e3
    ldrlt    r6, [r0]                 @ 02385714 006090b5
    .thumb
    asrs     r0, r2, #0x20            @ 02385718 1010
    b        loc_0238523E             @ 0238571A 90e5
    .word    0xE3A0000C          @ 0238571C
    .word    0xE0271096          @ 02385720
    .word    0xE2455020          @ 02385724
    .word    0xE5970008          @ 02385728
    .word    0xE1A01005          @ 0238572C
    .word    0xEBFFFF75          @ 02385730
    .word    0xE5870008          @ 02385734
    .word    0xE5970004          @ 02385738
    .word    0xE1A01005          @ 0238573C
    .word    0xEBFFFF7B          @ 02385740
    .word    0xE5870004          @ 02385744
    .word    0xE1A00004          @ 02385748
    .word    0xEB000428          @ 0238574C
    .word    0xE8BD40F8          @ 02385750
    .word    0xE12FFF1E          @ 02385754
    .word    0x03807E68          @ 02385758

@ ======================================================================
@ sub_0238575C  [arm]  addr=0x0238575C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238575C:
    .arm
    push     {r3, r4, r5, lr}         @ 0238575C 38402de9
    mov      r4, r0                   @ 02385760 0040a0e1
    mov      r5, r1                   @ 02385764 0150a0e1
    bl       os_disable_irq           @ 02385768 1c0400eb
    ldr      r1, [pc, #0x18]          @ 0238576C 18109fe5
    ldr      r1, [r1, r4, lsl #2]     @ 02385770 041191e7
    ldr      r4, [r1]                 @ 02385774 004091e5
    str      r5, [r1]                 @ 02385778 005081e5
    bl       os_restore_irq           @ 0238577C 1c0400eb
    mov      r0, r4                   @ 02385780 0400a0e1
    pop      {r3, r4, r5, lr}         @ 02385784 3840bde8
    bx       lr                       @ 02385788 1eff2fe1
    .word    0x03807E68          @ 0238578C

@ ======================================================================
@ sub_02385790  [arm]  addr=0x02385790 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385790:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02385790 f8402de9
    mov      r7, r0                   @ 02385794 0070a0e1
    mov      r5, r1                   @ 02385798 0150a0e1
    mov      r4, r2                   @ 0238579C 0240a0e1
    mov      r6, r3                   @ 023857A0 0360a0e1
    bl       os_disable_irq           @ 023857A4 0d0400eb
    ldr      r2, [pc, #0x84]          @ 023857A8 84209fe5
    mov      r1, #0xc                 @ 023857AC 0c10a0e3
    str      r5, [r2, r7, lsl #2]     @ 023857B0 075182e7
    add      r2, r5, #0x14            @ 023857B4 142085e2
    mov      r7, #0                   @ 023857B8 0070a0e3
    str      r2, [r5, #0x10]          @ 023857BC 102085e5
    mul      r1, r6, r1               @ 023857C0 960101e0
    str      r6, [r5, #4]             @ 023857C4 046085e5
    mvn      lr, #0                   @ 023857C8 00e0e0e3
    mov      ip, r7                   @ 023857CC 07c0a0e1
    mov      r2, #0xc                 @ 023857D0 0c20a0e3
    b        loc_023857F4             @ 023857D4 060000ea

@ ======================================================================
@ sub_023857D8  [arm]  addr=0x023857D8 size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_023857D8, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_023857D8:
    .arm
    mul      r3, r7, r2               @ 023857D8 970203e0
    ldr      r6, [r5, #0x10]          @ 023857DC 106095e5
    add      r7, r7, #1               @ 023857E0 017087e2
    str      lr, [r6, r3]             @ 023857E4 03e086e7
    add      r3, r6, r3               @ 023857E8 033086e0
    str      ip, [r3, #8]             @ 023857EC 08c083e5
    str      ip, [r3, #4]             @ 023857F0 04c083e5
loc_023857F4:
    ldr      r3, [r5, #4]             @ 023857F4 043095e5
    cmp      r7, r3                   @ 023857F8 030057e1
    blt      sub_023857D8             @ 023857FC f5ffffba
    ldr      r3, [r5, #0x10]          @ 02385800 103095e5
    bic      r2, r4, #0x1f            @ 02385804 1f20c4e3
    add      r1, r3, r1               @ 02385808 011083e0
    add      r1, r1, #0x1f            @ 0238580C 1f1081e2
    bic      r1, r1, #0x1f            @ 02385810 1f10c1e3
    str      r1, [r5, #8]             @ 02385814 081085e5
    mvn      r1, #0                   @ 02385818 0010e0e3
    str      r1, [r5]                 @ 0238581C 001085e5
    str      r2, [r5, #0xc]           @ 02385820 0c2085e5
    bl       os_restore_irq           @ 02385824 f20300eb
    ldr      r0, [r5, #8]             @ 02385828 080095e5
    pop      {r3, r4, r5, r6, r7, lr} @ 0238582C f840bde8
    bx       lr                       @ 02385830 1eff2fe1
    .word    0x03807E68          @ 02385834

@ ======================================================================
@ sub_02385838  [arm]  addr=0x02385838 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385838:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02385838 f8402de9
    mov      r4, r0                   @ 0238583C 0040a0e1
    mov      r6, r1                   @ 02385840 0160a0e1
    mov      r5, r2                   @ 02385844 0250a0e1
    bl       os_disable_irq           @ 02385848 e40300eb
    ldr      r2, [pc, #0x80]          @ 0238584C 80209fe5
    add      r1, r6, #0x1f            @ 02385850 1f1086e2
    ldr      lr, [r2, r4, lsl #2]     @ 02385854 04e192e7
    bic      r6, r1, #0x1f            @ 02385858 1f60c1e3
    ldr      r7, [lr, #4]             @ 0238585C 04709ee5
    bic      r5, r5, #0x1f            @ 02385860 1f50c5e3
    mov      r4, #0                   @ 02385864 0040a0e3
    mov      r1, #0xc                 @ 02385868 0c10a0e3
    b        loc_023858BC             @ 0238586C 120000ea

@ ======================================================================
@ sub_02385870  [arm]  addr=0x02385870 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: os_restore_irq, sub_02385870
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385870:
    .arm
    mul      r3, r4, r1               @ 02385870 940103e0
    ldr      ip, [lr, #0x10]          @ 02385874 10c09ee5
    ldr      r2, [ip, r3]             @ 02385878 03209ce7
    add      r3, ip, r3               @ 0238587C 03308ce0
    cmp      r2, #0                   @ 02385880 000052e3
    bge      loc_023858B8             @ 02385884 0b0000aa
    sub      r1, r5, r6               @ 02385888 061045e0
    str      r1, [r3]                 @ 0238588C 001083e5
    mov      r2, #0                   @ 02385890 0020a0e3
    str      r2, [r6]                 @ 02385894 002086e5
    str      r2, [r6, #4]             @ 02385898 042086e5
    ldr      r1, [r3]                 @ 0238589C 001093e5
    str      r1, [r6, #8]             @ 023858A0 081086e5
    str      r6, [r3, #4]             @ 023858A4 046083e5
    str      r2, [r3, #8]             @ 023858A8 082083e5
    bl       os_restore_irq           @ 023858AC d00300eb
    mov      r0, r4                   @ 023858B0 0400a0e1
    b        loc_023858CC             @ 023858B4 040000ea
loc_023858B8:
    add      r4, r4, #1               @ 023858B8 014084e2
loc_023858BC:
    cmp      r4, r7                   @ 023858BC 070054e1
    blt      sub_02385870             @ 023858C0 eaffffba
    bl       os_restore_irq           @ 023858C4 ca0300eb
    mvn      r0, #0                   @ 023858C8 0000e0e3
loc_023858CC:
    pop      {r3, r4, r5, r6, r7, lr} @ 023858CC f840bde8
    bx       lr                       @ 023858D0 1eff2fe1
    .word    0x03807E68          @ 023858D4

@ ======================================================================
@ sub_023858D8  [arm]  addr=0x023858D8 size=0x16C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02385A44
@   - Called from 1 known site(s)
@ ======================================================================
sub_023858D8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 023858D8 f0412de9
    mov      r4, #0                   @ 023858DC 0040a0e3
    mov      r8, r0                   @ 023858E0 0080a0e1
    mov      r7, r1                   @ 023858E4 0170a0e1
    mov      r5, r4                   @ 023858E8 0450a0e1
    sub      r6, r4, #1               @ 023858EC 016044e2
    bl       os_disable_irq           @ 023858F0 ba0300eb
    ldr      r2, [pc, #0x158]         @ 023858F4 58219fe5
    mov      r1, r6                   @ 023858F8 0610a0e1
    ldr      r2, [r2, r8, lsl #2]     @ 023858FC 082192e7
    cmp      r7, r1                   @ 02385900 010057e1
    ldr      r3, [r2, #0x10]          @ 02385904 103092e5
    ldreq    r7, [r2]                 @ 02385908 00709205
    cmp      r3, #0                   @ 0238590C 000053e3
    beq      sub_02385A44             @ 02385910 4b00000a
    cmp      r7, #0                   @ 02385914 000057e3
    blt      sub_02385A44             @ 02385918 490000ba
    ldr      r1, [r2, #4]             @ 0238591C 041092e5
    cmp      r7, r1                   @ 02385920 010057e1
    bge      sub_02385A44             @ 02385924 460000aa
    mov      r1, #0xc                 @ 02385928 0c10a0e3
    mul      r2, r7, r1               @ 0238592C 970102e0
    ldr      r1, [r3, r2]             @ 02385930 021093e7
    add      r3, r3, r2               @ 02385934 023083e0
    cmp      r1, #0                   @ 02385938 000051e3
    blt      sub_02385A44             @ 0238593C 400000ba
loc_02385940:
    ldr      r7, [r3, #8]             @ 02385940 087093e5
    cmp      r7, #0                   @ 02385944 000057e3
    beq      loc_023859A8             @ 02385948 1600000a
    ldr      r2, [r7]                 @ 0238594C 002097e5
    cmp      r2, #0                   @ 02385950 000052e3
    bne      sub_02385A44             @ 02385954 3a00001a
    b        loc_023859A8             @ 02385958 120000ea
loc_0238595C:
    tst      r7, #0x1f                @ 0238595C 1f0017e3
    bne      sub_02385A44             @ 02385960 3700001a
    ldr      ip, [r7, #4]             @ 02385964 04c097e5
    cmp      ip, #0                   @ 02385968 00005ce3
    beq      loc_0238597C             @ 0238596C 0200000a
    ldr      r2, [ip]                 @ 02385970 00209ce5
    cmp      r2, r7                   @ 02385974 070052e1
    bne      sub_02385A44             @ 02385978 3100001a
loc_0238597C:
    ldr      r2, [r7, #8]             @ 0238597C 082097e5
    cmp      r2, #0x40                @ 02385980 400052e3
    blo      sub_02385A44             @ 02385984 2e00003a
    tst      r2, #0x1f                @ 02385988 1f0012e3
    bne      sub_02385A44             @ 0238598C 2c00001a
    add      r4, r4, r2               @ 02385990 024084e0
    cmp      r4, #0                   @ 02385994 000054e3
    ble      sub_02385A44             @ 02385998 290000da
    cmp      r4, r1                   @ 0238599C 010054e1
    bgt      sub_02385A44             @ 023859A0 270000ca
    mov      r7, ip                   @ 023859A4 0c70a0e1
loc_023859A8:
    cmp      r7, #0                   @ 023859A8 000057e3
    bne      loc_0238595C             @ 023859AC eaffff1a
    ldr      ip, [r3, #4]             @ 023859B0 04c093e5
    cmp      ip, #0                   @ 023859B4 00005ce3
    beq      loc_02385A34             @ 023859B8 1d00000a
    ldr      r2, [ip]                 @ 023859BC 00209ce5
    cmp      r2, #0                   @ 023859C0 000052e3
    bne      sub_02385A44             @ 023859C4 1e00001a
    b        loc_02385A34             @ 023859C8 190000ea
loc_023859CC:
    tst      ip, #0x1f                @ 023859CC 1f001ce3
    bne      sub_02385A44             @ 023859D0 1b00001a
    ldr      r3, [ip, #4]             @ 023859D4 04309ce5
    cmp      r3, #0                   @ 023859D8 000053e3
    beq      loc_023859EC             @ 023859DC 0200000a
    ldr      r2, [r3]                 @ 023859E0 002093e5
    cmp      r2, ip                   @ 023859E4 0c0052e1
    bne      sub_02385A44             @ 023859E8 1500001a
loc_023859EC:
    ldr      r7, [ip, #8]             @ 023859EC 08709ce5
    cmp      r7, #0x40                @ 023859F0 400057e3
    blo      sub_02385A44             @ 023859F4 1200003a
    tst      r7, #0x1f                @ 023859F8 1f0017e3
    bne      sub_02385A44             @ 023859FC 1000001a
    cmp      r3, #0                   @ 02385A00 000053e3
    beq      loc_02385A14             @ 02385A04 0200000a
    add      r2, ip, r7               @ 02385A08 07208ce0
    cmp      r2, r3                   @ 02385A0C 030052e1
    bhs      sub_02385A44             @ 02385A10 0b00002a
loc_02385A14:
    add      r4, r4, r7               @ 02385A14 074084e0
    sub      r2, r7, #0x20            @ 02385A18 202047e2
    cmp      r4, #0                   @ 02385A1C 000054e3
    add      r5, r5, r2               @ 02385A20 025085e0
    ble      sub_02385A44             @ 02385A24 060000da
    cmp      r4, r1                   @ 02385A28 010054e1
    bgt      sub_02385A44             @ 02385A2C 040000ca
    mov      ip, r3                   @ 02385A30 03c0a0e1
loc_02385A34:
    cmp      ip, #0                   @ 02385A34 00005ce3
    bne      loc_023859CC             @ 02385A38 e3ffff1a
    cmp      r4, r1                   @ 02385A3C 010054e1
    moveq    r6, r5                   @ 02385A40 0560a001

@ ======================================================================
@ sub_02385A44  [arm]  addr=0x02385A44 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385A44:
    .arm
    bl       os_restore_irq           @ 02385A44 6a0300eb
    mov      r0, r6                   @ 02385A48 0600a0e1
    pop      {r4, r5, r6, r7, r8, lr} @ 02385A4C f041bde8
    bx       lr                       @ 02385A50 1eff2fe1
    .word    0x03807E68          @ 02385A54

@ ======================================================================
@ sub_02385A58  [arm]  addr=0x02385A58 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02385A70, sub_02385A74
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385A58:
    .arm
    ldr      r0, [pc, #0x3c]          @ 02385A58 3c009fe5
    ldr      r1, [r0]                 @ 02385A5C 001090e5
    cmp      r1, #0x2600000           @ 02385A60 260651e3
    blo      sub_02385A70             @ 02385A64 0100003a
    cmp      r1, #0x2800000           @ 02385A68 0a0551e3
    blo      sub_02385A74             @ 02385A6C 0000003a

@ ======================================================================
@ sub_02385A70  [arm]  addr=0x02385A70 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385A70:
    .arm
    mov      r1, #0                   @ 02385A70 0010a0e3

@ ======================================================================
@ sub_02385A74  [arm]  addr=0x02385A74 size=0xAC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385A74:
    .arm
    ldr      r0, [pc, #0x24]          @ 02385A74 24009fe5
    cmp      r1, #0                   @ 02385A78 000051e3
    str      r1, [r0, #8]             @ 02385A7C 081080e5
    ldreq    r1, [pc, #0x1c]          @ 02385A80 1c109f05
    ldreq    r0, [pc, #0x1c]          @ 02385A84 1c009f05
    streq    r1, [r0]                 @ 02385A88 00108005
    ldr      r0, [pc, #0xc]           @ 02385A8C 0c009fe5
    mov      r1, #0                   @ 02385A90 0010a0e3
    str      r1, [r0]                 @ 02385A94 001080e5
    bx       lr                       @ 02385A98 1eff2fe1
    .word    0x02FFFD9C          @ 02385A9C
    .word    0x03807E8C          @ 02385AA0
    .word    0x037FD7C8          @ 02385AA4
    .word    0x0380FFDC          @ 02385AA8
    .word    0xE59FC064          @ 02385AAC
    .word    0xE59CC000          @ 02385AB0
    .word    0xE35C0000          @ 02385AB4
    .word    0x11A0E00F          @ 02385AB8
    .word    0x112FFF1C          @ 02385ABC
    .word    0xE59FC054          @ 02385AC0
    .word    0xE92C600F          @ 02385AC4
    .word    0xE20D0001          @ 02385AC8
    .word    0xE1A0D00C          @ 02385ACC
    .word    0xE10F1000          @ 02385AD0
    .word    0xE201101F          @ 02385AD4
    .word    0xE3310017          @ 02385AD8
    .word    0x1A000001          @ 02385ADC
    .word    0xEB00000E          @ 02385AE0
    .word    0xEA000002          @ 02385AE4
    .word    0xE331001B          @ 02385AE8
    .word    0x1A000000          @ 02385AEC
    .word    0xEB00000A          @ 02385AF0
    .word    0xE59FC01C          @ 02385AF4
    .word    0xE59CC000          @ 02385AF8
    .word    0xE35C0000          @ 02385AFC
    .word    0x0AFFFFFE          @ 02385B00
    .word    0xE1A00000          @ 02385B04
    .word    0xEAFFFFFD          @ 02385B08
    .word    0xE8BD500F          @ 02385B0C
    .word    0xE1A0D00C          @ 02385B10
    .word    0xE12FFF1E          @ 02385B14
    .word    0x03807E94          @ 02385B18
    .word    0x03806000          @ 02385B1C

@ ======================================================================
@ sub_02385B20  [arm]  addr=0x02385B20 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02385B34, sub_02385BB4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02385B20:
    .arm
    push     {r0, lr}                 @ 02385B20 01402de9
    bl       sub_02385B34             @ 02385B24 020000eb
    bl       sub_02385BB4             @ 02385B28 210000eb
    pop      {r0, lr}                 @ 02385B2C 0140bde8
    bx       lr                       @ 02385B30 1eff2fe1

@ ======================================================================
@ sub_02385B34  [arm]  addr=0x02385B34 size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385B34:
    .arm
    ldr      r1, [pc, #0x74]          @ 02385B34 74109fe5
    str      r0, [r1, #0x50]          @ 02385B38 500081e5
    ldr      r0, [ip]                 @ 02385B3C 00009ce5
    str      r0, [r1, #4]             @ 02385B40 040081e5
    ldr      r0, [ip, #4]             @ 02385B44 04009ce5
    str      r0, [r1, #8]             @ 02385B48 080081e5
    ldr      r0, [ip, #8]             @ 02385B4C 08009ce5
    str      r0, [r1, #0xc]           @ 02385B50 0c0081e5
    ldr      r0, [ip, #0xc]           @ 02385B54 0c009ce5
    str      r0, [r1, #0x10]          @ 02385B58 100081e5
    ldr      r2, [ip, #0x10]          @ 02385B5C 10209ce5
    bic      r2, r2, #1               @ 02385B60 0120c2e3
    add      r0, r1, #0x14            @ 02385B64 140081e2
    stm      r0, {r4, r5, r6, r7, r8, sb, sl, fp} @ 02385B68 f00f80e8
    mov      r0, #0                   @ 02385B6C 0000a0e3
    str      r0, [r1, #0x48]          @ 02385B70 480081e5
    ldr      r3, [r2]                 @ 02385B74 003092e5
    str      r3, [r1]                 @ 02385B78 003081e5
    ldr      r0, [r2, #4]             @ 02385B7C 040092e5
    str      r0, [r1, #0x34]          @ 02385B80 340081e5
    ldr      r0, [r2, #8]             @ 02385B84 080092e5
    str      r0, [r1, #0x40]          @ 02385B88 400081e5
    mrs      r0, apsr                 @ 02385B8C 00000fe1
    orr      r3, r3, #0x80            @ 02385B90 803083e3
    bic      r3, r3, #0x20            @ 02385B94 2030c3e3
    msr      cpsr_fsxc, r3            @ 02385B98 03f02fe1
    str      sp, [r1, #0x38]          @ 02385B9C 38d081e5
    str      lr, [r1, #0x3c]          @ 02385BA0 3ce081e5
    mrs      r2, spsr                 @ 02385BA4 00204fe1
    msr      cpsr_fsxc, r0            @ 02385BA8 00f02fe1
    bx       lr                       @ 02385BAC 1eff2fe1
    .word    0x03807E98          @ 02385BB0

@ ======================================================================
@ sub_02385BB4  [arm]  addr=0x02385BB4 size=0x78  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02385BB4:
    .arm
    push     {r3, lr}                 @ 02385BB4 08402de9
    ldr      r0, [pc, #0x54]          @ 02385BB8 54009fe5
    ldr      r0, [r0]                 @ 02385BBC 000090e5
    cmp      r0, #0                   @ 02385BC0 000050e3
    beq      loc_02385C0C             @ 02385BC4 1000000a
    mrs      r2, apsr                 @ 02385BC8 00200fe1
    mov      r0, sp                   @ 02385BCC 0d00a0e1
    ldr      r1, [pc, #0x40]          @ 02385BD0 40109fe5
    msr      cpsr_fsxc, r1            @ 02385BD4 01f02fe1
    mov      r1, sp                   @ 02385BD8 0d10a0e1
    mov      sp, r0                   @ 02385BDC 00d0a0e1
    push     {r1, r2}                 @ 02385BE0 06002de9
    ldr      r0, [pc, #0x30]          @ 02385BE4 30009fe5
    ldr      r1, [pc, #0x30]          @ 02385BE8 30109fe5
    ldr      r1, [r1]                 @ 02385BEC 001091e5
    ldr      ip, [pc, #0x2c]          @ 02385BF0 2cc09fe5
    ldr      ip, [ip]                 @ 02385BF4 00c09ce5
    ldr      lr, [pc, #0x28]          @ 02385BF8 28e09fe5
    bx       ip                       @ 02385BFC 1cff2fe1
    .word    0xE8BD0006          @ 02385C00
    .word    0xE1A0D001          @ 02385C04
    .word    0xE12FF002          @ 02385C08
loc_02385C0C:
    pop      {r3, lr}                 @ 02385C0C 0840bde8
    bx       lr                       @ 02385C10 1eff2fe1
    .word    0x03807E8C          @ 02385C14
    .word    0x0000009F          @ 02385C18
    .word    0x03807E98          @ 02385C1C
    .word    0x03807E90          @ 02385C20
    .word    0x03807E8C          @ 02385C24
    .word    0x037FD91C          @ 02385C28

@ ======================================================================
@ sub_02385C2C  [arm]  addr=0x02385C2C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02385C2C:
    .arm
    ldr      r1, [pc, #0x18]          @ 02385C2C 18109fe5
    mov      r2, #1                   @ 02385C30 0120a0e3
    ldrh     r3, [r1]                 @ 02385C34 b030d1e1
    lsl      r0, r2, r0               @ 02385C38 1200a0e1
    lsl      r0, r0, #0x10            @ 02385C3C 0008a0e1
    orr      r0, r3, r0, lsr #16      @ 02385C40 200883e1
    strh     r0, [r1]                 @ 02385C44 b000c1e1
    bx       lr                       @ 02385C48 1eff2fe1
    .word    0x03807EEC          @ 02385C4C

@ ======================================================================
@ timer_02385C50  [arm]  addr=0x02385C50 size=0x74  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: sub_02385C2C, sub_02383F30, irq_enable_mask
@   - Called from 2 known site(s)
@ ======================================================================
timer_02385C50:
    .arm
    push     {r4, r5, r6, lr}         @ 02385C50 70402de9
    ldr      r4, [pc, #0x5c]          @ 02385C54 5c409fe5
    ldrh     r0, [r4]                 @ 02385C58 b000d4e1
    cmp      r0, #0                   @ 02385C5C 000050e3
    bne      loc_02385CB0             @ 02385C60 1200001a
    mov      r0, #1                   @ 02385C64 0100a0e3
    mov      r6, #0                   @ 02385C68 0060a0e3
    strh     r0, [r4]                 @ 02385C6C b000c4e1
    mov      r0, r6                   @ 02385C70 0600a0e1
    bl       sub_02385C2C             @ 02385C74 ecffffeb
    str      r6, [r4, #8]             @ 02385C78 086084e5
    mov      r5, #8                   @ 02385C7C 0850a0e3
    ldr      r3, [pc, #0x34]          @ 02385C80 34309fe5 | HW: TIMER0-3
    str      r6, [r4, #0xc]           @ 02385C84 0c6084e5
    strh     r6, [r3]                 @ 02385C88 b060c3e1 | HW: TIMER0-3
    ldr      r1, [pc, #0x2c]          @ 02385C8C 2c109fe5
    strh     r6, [r3, #-2]            @ 02385C90 b26043e1 | HW: TIMER0-3
    mov      r2, #0xc1                @ 02385C94 c120a0e3
    mov      r0, r5                   @ 02385C98 0500a0e1
    strh     r2, [r3]                 @ 02385C9C b020c3e1 | HW: TIMER0-3
    bl       sub_02383F30             @ 02385CA0 a2f8ffeb
    mov      r0, r5                   @ 02385CA4 0500a0e1
    bl       irq_enable_mask          @ 02385CA8 ecf8ffeb
    str      r6, [r4, #4]             @ 02385CAC 046084e5
loc_02385CB0:
    pop      {r4, r5, r6, lr}         @ 02385CB0 7040bde8
    bx       lr                       @ 02385CB4 1eff2fe1
    .word    0x03807EF0          @ 02385CB8
    .word    0x04000102          @ 02385CBC | HW: TIMER0-3
    .word    0x037FD9F0          @ 02385CC0

@ ======================================================================
@ thunk_02385CC4  [arm]  addr=0x02385CC4 size=0x74  category=timer (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02385CC4:
    .arm
    ldr      r0, [pc, #4]             @ 02385CC4 04009fe5
    ldrh     r0, [r0]                 @ 02385CC8 b000d0e1
    bx       lr                       @ 02385CCC 1eff2fe1
    .word    0x03807EF0          @ 02385CD0
    .word    0xE59F004C          @ 02385CD4
    .word    0xE3A03000          @ 02385CD8
    .word    0xE5902008          @ 02385CDC
    .word    0xE590100C          @ 02385CE0
    .word    0xE2922001          @ 02385CE4
    .word    0xE5802008          @ 02385CE8
    .word    0xE2A11000          @ 02385CEC
    .word    0xE580100C          @ 02385CF0
    .word    0xE5901004          @ 02385CF4
    .word    0xE59FC02C          @ 02385CF8
    .word    0xE3510000          @ 02385CFC
    .word    0x159F2028          @ 02385D00
    .word    0x13A010C1          @ 02385D04
    .word    0x11C230B0          @ 02385D08
    .word    0x114230B2          @ 02385D0C
    .word    0x11C210B0          @ 02385D10
    .word    0x15803004          @ 02385D14
    .word    0xE3A00000          @ 02385D18
    .word    0xE59F1010          @ 02385D1C
    .word    0xE1A02000          @ 02385D20
    .word    0xE12FFF1C          @ 02385D24
    .word    0x03807EF0          @ 02385D28
    .word    0x037FBCE8          @ 02385D2C
    .word    0x04000102          @ 02385D30 | HW: TIMER0-3
    .word    0x037FD9F0          @ 02385D34

@ ======================================================================
@ timer_02385D38  [arm]  addr=0x02385D38 size=0xA4  category=timer
@   - Accesses hardware: IME/IE/IF interrupt regs; TIMER0-3
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 8 known site(s)
@ ======================================================================
timer_02385D38:
    .arm
    stmdb    sp!, {lr}                @ 02385D38 00402de9
    sub      sp, sp, #0xc             @ 02385D3C 0cd04de2
    bl       os_disable_irq           @ 02385D40 a60200eb
    ldr      lr, [pc, #0x84]          @ 02385D44 84e09fe5 | HW: TIMER0-3
    ldr      r1, [pc, #0x84]          @ 02385D48 84109fe5
    ldrh     r3, [lr]                 @ 02385D4C b030dee1 | HW: TIMER0-3
    ldr      r2, [pc, #0x80]          @ 02385D50 80209fe5
    strh     r3, [sp]                 @ 02385D54 b030cde1
    ldr      ip, [r1, #8]             @ 02385D58 08c091e5
    ldr      r3, [r1, #0xc]           @ 02385D5C 0c3091e5
    sub      r1, r2, #0x10000         @ 02385D60 011842e2
    and      ip, ip, r1               @ 02385D64 01c00ce0
    and      r1, r3, r2               @ 02385D68 021003e0
    str      ip, [sp, #4]             @ 02385D6C 04c08de5
    str      r1, [sp, #8]             @ 02385D70 08108de5
    ldr      r1, [lr, #0x114]         @ 02385D74 14119ee5 | HW: IME/IE/IF interrupt regs
    tst      r1, #8                   @ 02385D78 080011e3
    beq      loc_02385DA4             @ 02385D7C 0800000a
    ldrh     r1, [sp]                 @ 02385D80 b010dde1
    tst      r1, #0x8000              @ 02385D84 020911e3
    bne      loc_02385DA4             @ 02385D88 0500001a
    ldr      r2, [sp, #4]             @ 02385D8C 04209de5
    ldr      r1, [sp, #8]             @ 02385D90 08109de5
    adds     r2, r2, #1               @ 02385D94 012092e2
    adc      r1, r1, #0               @ 02385D98 0010a1e2
    str      r2, [sp, #4]             @ 02385D9C 04208de5
    str      r1, [sp, #8]             @ 02385DA0 08108de5
loc_02385DA4:
    bl       os_restore_irq           @ 02385DA4 920200eb
    ldr      r2, [sp, #4]             @ 02385DA8 04209de5
    ldr      r1, [sp, #8]             @ 02385DAC 08109de5
    ldrh     r0, [sp]                 @ 02385DB0 b000dde1
    lsl      r1, r1, #0x10            @ 02385DB4 0118a0e1
    orr      r1, r1, r2, lsr #16      @ 02385DB8 221881e1
    orr      r1, r1, r0, asr #31      @ 02385DBC c01f81e1
    orr      r0, r0, r2, lsl #16      @ 02385DC0 020880e1
    add      sp, sp, #0xc             @ 02385DC4 0cd08de2
    ldm      sp!, {lr}                @ 02385DC8 0040bde8
    bx       lr                       @ 02385DCC 1eff2fe1
    .word    0x04000100          @ 02385DD0 | HW: TIMER0-3
    .word    0x03807EF0          @ 02385DD4
    .word    0x0000FFFF          @ 02385DD8

@ ======================================================================
@ thunk_02385DDC  [arm]  addr=0x02385DDC size=0x10  category=timer
@   - Thunk/veneer: forwards control to another routine
@   - Accesses hardware: TIMER0-3
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02385DDC:
    .arm
    ldr      r0, [pc, #4]             @ 02385DDC 04009fe5 | HW: TIMER0-3
    ldrh     r0, [r0]                 @ 02385DE0 b000d0e1
    bx       lr                       @ 02385DE4 1eff2fe1
    .word    0x04000100          @ 02385DE8 | HW: TIMER0-3

@ ======================================================================
@ timer_02385DEC  [arm]  addr=0x02385DEC size=0x5C  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: timer_02385D38, irq_02383FCC, timer_02385E48
@   - Called from 3 known site(s)
@ ======================================================================
timer_02385DEC:
    .arm
    push     {r4, r5, r6, lr}         @ 02385DEC 70402de9
    mov      r5, r0                   @ 02385DF0 0050a0e1
    bl       timer_02385D38           @ 02385DF4 cfffffeb
    mov      r4, #0                   @ 02385DF8 0040a0e3
    ldr      r3, [pc, #0x64]          @ 02385DFC 64309fe5 | HW: TIMER0-3
    mov      r2, r4                   @ 02385E00 0420a0e1
    strh     r4, [r3]                 @ 02385E04 b040c3e1 | HW: TIMER0-3
    ldr      ip, [r5, #0xc]           @ 02385E08 0cc095e5
    ldr      r3, [r5, #0x10]          @ 02385E0C 103095e5
    subs     r6, ip, r0               @ 02385E10 00605ce0
    sbc      r5, r3, r1               @ 02385E14 0150c3e0
    ldr      r1, [pc, #0x4c]          @ 02385E18 4c109fe5
    mov      r0, #1                   @ 02385E1C 0100a0e3
    bl       irq_02383FCC             @ 02385E20 69f8ffeb
    subs     r0, r6, #0               @ 02385E24 000056e2
    sbcs     r0, r5, #0               @ 02385E28 0000d5e2
    ldrlt    r4, [pc, #0x3c]          @ 02385E2C 3c409fb5
    blt      timer_02385E48           @ 02385E30 040000ba
    subs     r0, r6, #0x10000         @ 02385E34 010856e2
    sbcs     r0, r5, r4               @ 02385E38 0400d5e0
    mvnlt    r0, r6                   @ 02385E3C 0600e0b1
    lsllt    r0, r0, #0x10            @ 02385E40 0008a0b1
    lsrlt    r4, r0, #0x10            @ 02385E44 2048a0b1

@ ======================================================================
@ timer_02385E48  [arm]  addr=0x02385E48 size=0x30  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: irq_enable_mask
@   - Called from 1 known site(s)
@ ======================================================================
timer_02385E48:
    .arm
    ldr      r2, [pc, #0x24]          @ 02385E48 24209fe5 | HW: TIMER0-3
    mov      r1, #0xc1                @ 02385E4C c110a0e3
    strh     r4, [r2]                 @ 02385E50 b040c2e1 | HW: TIMER0-3
    mov      r0, #0x10                @ 02385E54 1000a0e3
    strh     r1, [r2, #2]             @ 02385E58 b210c2e1 | HW: TIMER0-3
    bl       irq_enable_mask          @ 02385E5C 7ff8ffeb
    pop      {r4, r5, r6, lr}         @ 02385E60 7040bde8
    bx       lr                       @ 02385E64 1eff2fe1
    .word    0x04000106          @ 02385E68 | HW: TIMER0-3
    .word    0x037FDE7C          @ 02385E6C
    .word    0x0000FFFE          @ 02385E70
    .word    0x04000104          @ 02385E74 | HW: TIMER0-3

@ ======================================================================
@ irq_02385E78  [arm]  addr=0x02385E78 size=0x40  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02385C2C, irq_disable_mask
@   - Called from 2 known site(s)
@ ======================================================================
irq_02385E78:
    .arm
    push     {r4, lr}                 @ 02385E78 10402de9
    ldr      r4, [pc, #0x30]          @ 02385E7C 30409fe5
    ldrh     r0, [r4]                 @ 02385E80 b000d4e1
    cmp      r0, #0                   @ 02385E84 000050e3
    bne      loc_02385EAC             @ 02385E88 0700001a
    mov      r0, #1                   @ 02385E8C 0100a0e3
    strh     r0, [r4]                 @ 02385E90 b000c4e1
    bl       sub_02385C2C             @ 02385E94 64ffffeb
    mov      r1, #0                   @ 02385E98 0010a0e3
    str      r1, [r4, #4]             @ 02385E9C 041084e5
    mov      r0, #0x10                @ 02385EA0 1000a0e3
    str      r1, [r4, #8]             @ 02385EA4 081084e5
    bl       irq_disable_mask         @ 02385EA8 7af8ffeb
loc_02385EAC:
    pop      {r4, lr}                 @ 02385EAC 1040bde8
    bx       lr                       @ 02385EB0 1eff2fe1
    .word    0x03807F00          @ 02385EB4

@ ======================================================================
@ thunk_02385EB8  [arm]  addr=0x02385EB8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02385EB8:
    .arm
    ldr      r0, [pc, #4]             @ 02385EB8 04009fe5
    ldrh     r0, [r0]                 @ 02385EBC b000d0e1
    bx       lr                       @ 02385EC0 1eff2fe1
    .word    0x03807F00          @ 02385EC4

@ ======================================================================
@ sub_02385EC8  [arm]  addr=0x02385EC8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02385EC8:
    .arm
    mov      r1, #0                   @ 02385EC8 0010a0e3
    str      r1, [r0]                 @ 02385ECC 001080e5
    str      r1, [r0, #8]             @ 02385ED0 081080e5
    bx       lr                       @ 02385ED4 1eff2fe1

@ ======================================================================
@ timer_02385ED8  [arm]  addr=0x02385ED8 size=0x120  category=timer (inferred)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: timer_02385D38, thunk_023837F8, timer_02385DEC
@   - Called from 3 known site(s)
@ ======================================================================
timer_02385ED8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02385ED8 f0472de9
    mov      sb, r0                   @ 02385EDC 0090a0e1
    ldr      r0, [sb, #0x20]          @ 02385EE0 200099e5
    ldr      r3, [sb, #0x1c]          @ 02385EE4 1c3099e5
    cmp      r0, #0                   @ 02385EE8 000050e3
    ldr      r4, [pc, #0x100]         @ 02385EEC 00419fe5
    mov      r8, r1                   @ 02385EF0 0180a0e1
    mov      r7, r2                   @ 02385EF4 0270a0e1
    cmpeq    r3, #0                   @ 02385EF8 00005303
    mov      sl, #0                   @ 02385EFC 00a0a0e3
    beq      loc_02385F54             @ 02385F00 1300000a
    bl       timer_02385D38           @ 02385F04 8bffffeb
    ldr      r7, [sb, #0x28]          @ 02385F08 287099e5
    ldr      r8, [sb, #0x24]          @ 02385F0C 248099e5
    cmp      r7, r1                   @ 02385F10 010057e1
    cmpeq    r8, r0                   @ 02385F14 00005801
    bhs      loc_02385F54             @ 02385F18 0d00002a
    ldr      r6, [sb, #0x1c]          @ 02385F1C 1c6099e5
    ldr      r5, [sb, #0x20]          @ 02385F20 205099e5
    subs     r0, r0, r8               @ 02385F24 080050e0
    mov      r2, r6                   @ 02385F28 0620a0e1
    mov      r3, r5                   @ 02385F2C 0530a0e1
    sbc      r1, r1, r7               @ 02385F30 0710c1e0
    bl       thunk_023837F8           @ 02385F34 2ff6ffeb
    adds     r2, r0, #1               @ 02385F38 012090e2
    adc      r0, r1, sl               @ 02385F3C 0a00a1e0
    umull    r3, r1, r6, r2           @ 02385F40 963281e0
    mla      r1, r6, r0, r1           @ 02385F44 961021e0
    mla      r1, r5, r2, r1           @ 02385F48 951221e0
    adds     r8, r8, r3               @ 02385F4C 038098e0
    adc      r7, r7, r1               @ 02385F50 0170a7e0
loc_02385F54:
    str      r8, [sb, #0xc]           @ 02385F54 0c8089e5
    str      r7, [sb, #0x10]          @ 02385F58 107089e5
    ldr      r3, [r4, #4]             @ 02385F5C 043094e5
    b        loc_02385FB4             @ 02385F60 130000ea
loc_02385F64:
    ldr      r1, [r3, #0xc]           @ 02385F64 0c1093e5
    ldr      r0, [r3, #0x10]          @ 02385F68 100093e5
    subs     r2, r8, r1               @ 02385F6C 012058e0
    sbc      r1, r7, r0               @ 02385F70 0010c7e0
    subs     r0, r2, #0               @ 02385F74 000052e2
    sbcs     r0, r1, #0               @ 02385F78 0000d1e2
    bge      loc_02385FB0             @ 02385F7C 0b0000aa
    ldr      r0, [r3, #0x14]          @ 02385F80 140093e5
    str      r0, [sb, #0x14]          @ 02385F84 140089e5
    str      sb, [r3, #0x14]          @ 02385F88 149083e5
    ldr      r0, [sb, #0x14]          @ 02385F8C 140099e5
    str      r3, [sb, #0x18]          @ 02385F90 183089e5
    cmp      r0, #0                   @ 02385F94 000050e3
    strne    sb, [r0, #0x18]          @ 02385F98 18908015
    bne      loc_02385FEC             @ 02385F9C 1200001a
    mov      r0, sb                   @ 02385FA0 0900a0e1
    str      sb, [r4, #4]             @ 02385FA4 049084e5
    bl       timer_02385DEC           @ 02385FA8 8fffffeb
    b        loc_02385FEC             @ 02385FAC 0e0000ea
loc_02385FB0:
    ldr      r3, [r3, #0x18]          @ 02385FB0 183093e5
loc_02385FB4:
    cmp      r3, #0                   @ 02385FB4 000053e3
    bne      loc_02385F64             @ 02385FB8 e9ffff1a
    mov      r0, #0                   @ 02385FBC 0000a0e3
    str      r0, [sb, #0x18]          @ 02385FC0 180089e5
    ldr      r0, [r4, #8]             @ 02385FC4 080094e5
    str      sb, [r4, #8]             @ 02385FC8 089084e5
    str      r0, [sb, #0x14]          @ 02385FCC 140089e5
    cmp      r0, #0                   @ 02385FD0 000050e3
    strne    sb, [r0, #0x18]          @ 02385FD4 18908015
    bne      loc_02385FEC             @ 02385FD8 0300001a
    str      sb, [r4, #8]             @ 02385FDC 089084e5
    mov      r0, sb                   @ 02385FE0 0900a0e1
    str      sb, [r4, #4]             @ 02385FE4 049084e5
    bl       timer_02385DEC           @ 02385FE8 7fffffeb
loc_02385FEC:
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02385FEC f047bde8
    bx       lr                       @ 02385FF0 1eff2fe1
    .word    0x03807F00          @ 02385FF4

@ ======================================================================
@ timer_02385FF8  [arm]  addr=0x02385FF8 size=0x70  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_halt_forever, os_disable_irq, timer_02385D38, timer_02385ED8, os_restore_irq
@   - Called from 5 known site(s)
@ ======================================================================
timer_02385FF8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02385FF8 f0412de9
    movs     r8, r0                   @ 02385FFC 0080b0e1
    mov      r7, r1                   @ 02386000 0170a0e1
    mov      r6, r2                   @ 02386004 0260a0e1
    mov      r5, r3                   @ 02386008 0350a0e1
    beq      loc_0238601C             @ 0238600C 0200000a
    ldr      r0, [r8]                 @ 02386010 000098e5
    cmp      r0, #0                   @ 02386014 000050e3
    beq      loc_02386020             @ 02386018 0000000a
loc_0238601C:
    bl       os_halt_forever          @ 0238601C 310200eb
loc_02386020:
    bl       os_disable_irq           @ 02386020 ee0100eb
    mov      r2, #0                   @ 02386024 0020a0e3
    ldr      r1, [sp, #0x18]          @ 02386028 18109de5
    mov      r4, r0                   @ 0238602C 0040a0e1
    str      r2, [r8, #0x1c]          @ 02386030 1c2088e5
    str      r2, [r8, #0x20]          @ 02386034 202088e5
    str      r5, [r8]                 @ 02386038 005088e5
    str      r1, [r8, #4]             @ 0238603C 041088e5
    bl       timer_02385D38           @ 02386040 3cffffeb
    adds     r3, r7, r0               @ 02386044 003097e0
    adc      r2, r6, r1               @ 02386048 0120a6e0
    mov      r0, r8                   @ 0238604C 0800a0e1
    mov      r1, r3                   @ 02386050 0310a0e1
    bl       timer_02385ED8           @ 02386054 9fffffeb
    mov      r0, r4                   @ 02386058 0400a0e1
    bl       os_restore_irq           @ 0238605C e40100eb
    pop      {r4, r5, r6, r7, r8, lr} @ 02386060 f041bde8
    bx       lr                       @ 02386064 1eff2fe1

@ ======================================================================
@ timer_02386068  [arm]  addr=0x02386068 size=0x74  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_halt_forever, os_disable_irq, timer_02385ED8, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
timer_02386068:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02386068 f8432de9
    ldr      r5, [sp, #0x20]          @ 0238606C 20509de5
    movs     sb, r0                   @ 02386070 0090b0e1
    mov      r8, r1                   @ 02386074 0180a0e1
    mov      r7, r2                   @ 02386078 0270a0e1
    mov      r6, r3                   @ 0238607C 0360a0e1
    beq      loc_02386090             @ 02386080 0200000a
    ldr      r0, [sb]                 @ 02386084 000099e5
    cmp      r0, #0                   @ 02386088 000050e3
    beq      loc_02386094             @ 0238608C 0000000a
loc_02386090:
    bl       os_halt_forever          @ 02386090 140200eb
loc_02386094:
    bl       os_disable_irq           @ 02386094 d10100eb
    ldr      ip, [sp, #0x24]          @ 02386098 24c09de5
    ldr      r3, [sp, #0x28]          @ 0238609C 28309de5
    mov      r1, #0                   @ 023860A0 0010a0e3
    mov      r4, r0                   @ 023860A4 0040a0e1
    mov      r0, sb                   @ 023860A8 0900a0e1
    mov      r2, r1                   @ 023860AC 0120a0e1
    str      r6, [sb, #0x1c]          @ 023860B0 1c6089e5
    str      r5, [sb, #0x20]          @ 023860B4 205089e5
    str      r8, [sb, #0x24]          @ 023860B8 248089e5
    str      r7, [sb, #0x28]          @ 023860BC 287089e5
    str      ip, [sb]                 @ 023860C0 00c089e5
    str      r3, [sb, #4]             @ 023860C4 043089e5
    bl       timer_02385ED8           @ 023860C8 82ffffeb
    mov      r0, r4                   @ 023860CC 0400a0e1
    bl       os_restore_irq           @ 023860D0 c70100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 023860D4 f843bde8
    bx       lr                       @ 023860D8 1eff2fe1

@ ======================================================================
@ timer_023860DC  [arm]  addr=0x023860DC size=0x84  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, timer_02385DEC, os_restore_irq
@   - Called from 6 known site(s)
@ ======================================================================
timer_023860DC:
    .arm
    push     {r3, r4, r5, lr}         @ 023860DC 38402de9
    mov      r5, r0                   @ 023860E0 0050a0e1
    bl       os_disable_irq           @ 023860E4 bd0100eb
    ldr      r1, [r5]                 @ 023860E8 001095e5
    mov      r4, r0                   @ 023860EC 0040a0e1
    cmp      r1, #0                   @ 023860F0 000051e3
    bne      loc_023860FC             @ 023860F4 0000001a
    b        loc_02386150             @ 023860F8 140000ea
loc_023860FC:
    ldr      r0, [r5, #0x18]          @ 023860FC 180095e5
    cmp      r0, #0                   @ 02386100 000050e3
    ldreq    r2, [r5, #0x14]          @ 02386104 14209505
    ldreq    r1, [pc, #0x4c]          @ 02386108 4c109f05
    streq    r2, [r1, #8]             @ 0238610C 08208105
    ldrne    r1, [r5, #0x14]          @ 02386110 14109515
    strne    r1, [r0, #0x14]          @ 02386114 14108015
    ldr      r1, [r5, #0x14]          @ 02386118 141095e5
    cmp      r1, #0                   @ 0238611C 000051e3
    strne    r0, [r1, #0x18]          @ 02386120 18008115
    bne      loc_0238613C             @ 02386124 0400001a
    ldr      r1, [pc, #0x2c]          @ 02386128 2c109fe5
    cmp      r0, #0                   @ 0238612C 000050e3
    str      r0, [r1, #4]             @ 02386130 040081e5
    beq      loc_0238613C             @ 02386134 0000000a
    bl       timer_02385DEC           @ 02386138 2bffffeb
loc_0238613C:
    mov      r1, #0                   @ 0238613C 0010a0e3
    mov      r0, r4                   @ 02386140 0400a0e1
    str      r1, [r5]                 @ 02386144 001085e5
    str      r1, [r5, #0x1c]          @ 02386148 1c1085e5
    str      r1, [r5, #0x20]          @ 0238614C 201085e5
loc_02386150:
    bl       os_restore_irq           @ 02386150 a70100eb
    pop      {r3, r4, r5, lr}         @ 02386154 3840bde8
    bx       lr                       @ 02386158 1eff2fe1
    .word    0x03807F00          @ 0238615C

@ ======================================================================
@ timer_02386160  [arm]  addr=0x02386160 size=0x10  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02386170
@   - Called from 0 known site(s)
@ ======================================================================
timer_02386160:
    .arm
    push     {r0, lr}                 @ 02386160 01402de9
    bl       timer_02386170           @ 02386164 010000eb
    pop      {r0, lr}                 @ 02386168 0140bde8
    bx       lr                       @ 0238616C 1eff2fe1

@ ======================================================================
@ timer_02386170  [arm]  addr=0x02386170 size=0xE8  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: irq_disable_mask, timer_02385D38, timer_02385ED8, timer_02385DEC
@   - Called from 1 known site(s)
@ ======================================================================
timer_02386170:
    .arm
    push     {r4, r5, r6, lr}         @ 02386170 70402de9
    ldr      r1, [pc, #0xd0]          @ 02386174 d0109fe5 | HW: TIMER0-3
    mov      r4, #0                   @ 02386178 0040a0e3
    mov      r0, #0x10                @ 0238617C 1000a0e3
    strh     r4, [r1]                 @ 02386180 b040c1e1 | HW: TIMER0-3
    bl       irq_disable_mask         @ 02386184 c3f7ffeb
    ldr      r1, [pc, #0xc0]          @ 02386188 c0109fe5
    ldr      r0, [r1]                 @ 0238618C 000091e5
    orr      r0, r0, #0x10            @ 02386190 100080e3
    str      r0, [r1]                 @ 02386194 000081e5
    bl       timer_02385D38           @ 02386198 e6feffeb
    ldr      r2, [pc, #0xb0]          @ 0238619C b0209fe5
    ldr      r5, [r2, #4]             @ 023861A0 045092e5
    cmp      r5, #0                   @ 023861A4 000055e3
    beq      loc_02386244             @ 023861A8 2500000a
    ldr      r3, [r5, #0x10]          @ 023861AC 103095e5
    ldr      ip, [r5, #0xc]           @ 023861B0 0cc095e5
    cmp      r1, r3                   @ 023861B4 030051e1
    cmpeq    r0, ip                   @ 023861B8 0c005001
    bhs      loc_023861C8             @ 023861BC 0100002a
    mov      r0, r5                   @ 023861C0 0500a0e1
    b        loc_02386240             @ 023861C4 1d0000ea
loc_023861C8:
    ldr      r0, [r5, #0x18]          @ 023861C8 180095e5
    str      r0, [r2, #4]             @ 023861CC 040082e5
    cmp      r0, #0                   @ 023861D0 000050e3
    streq    r4, [r2, #8]             @ 023861D4 08408205
    strne    r4, [r0, #0x14]          @ 023861D8 14408015
    ldr      r0, [r5, #0x20]          @ 023861DC 200095e5
    ldr      r1, [r5, #0x1c]          @ 023861E0 1c1095e5
    cmp      r0, r4                   @ 023861E4 040050e1
    ldr      r6, [r5]                 @ 023861E8 006095e5
    cmpeq    r1, r4                   @ 023861EC 04005101
    streq    r4, [r5]                 @ 023861F0 00408505
    cmp      r6, #0                   @ 023861F4 000056e3
    beq      loc_02386208             @ 023861F8 0200000a
    ldr      r0, [r5, #4]             @ 023861FC 040095e5
    mov      lr, pc                   @ 02386200 0fe0a0e1
    bx       r6                       @ 02386204 16ff2fe1
loc_02386208:
    ldr      r0, [r5, #0x20]          @ 02386208 200095e5
    ldr      r1, [r5, #0x1c]          @ 0238620C 1c1095e5
    cmp      r0, #0                   @ 02386210 000050e3
    cmpeq    r1, #0                   @ 02386214 00005103
    mov      r1, #0                   @ 02386218 0010a0e3
    beq      loc_02386230             @ 0238621C 0300000a
    mov      r0, r5                   @ 02386220 0500a0e1
    mov      r2, r1                   @ 02386224 0120a0e1
    str      r6, [r5]                 @ 02386228 006085e5
    bl       timer_02385ED8           @ 0238622C 29ffffeb
loc_02386230:
    ldr      r0, [pc, #0x1c]          @ 02386230 1c009fe5
    ldr      r0, [r0, #4]             @ 02386234 040090e5
    cmp      r0, #0                   @ 02386238 000050e3
    beq      loc_02386244             @ 0238623C 0000000a
loc_02386240:
    bl       timer_02385DEC           @ 02386240 e9feffeb
loc_02386244:
    pop      {r4, r5, r6, lr}         @ 02386244 7040bde8
    bx       lr                       @ 02386248 1eff2fe1
    .word    0x04000106          @ 0238624C | HW: TIMER0-3
    .word    0x0380FFF8          @ 02386250
    .word    0x03807F00          @ 02386254

@ ======================================================================
@ irq_02386258  [arm]  addr=0x02386258 size=0x44  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: irq_disable_mask
@   - Called from 1 known site(s)
@ ======================================================================
irq_02386258:
    .arm
    push     {r3, r4, r5, lr}         @ 02386258 38402de9
    ldr      r4, [pc, #0x34]          @ 0238625C 34409fe5
    ldrh     r0, [r4]                 @ 02386260 b000d4e1
    cmp      r0, #0                   @ 02386264 000050e3
    bne      loc_02386290             @ 02386268 0800001a
    mov      r0, #1                   @ 0238626C 0100a0e3
    strh     r0, [r4]                 @ 02386270 b000c4e1
    mov      r5, #0                   @ 02386274 0050a0e3
    str      r5, [r4, #0xc]           @ 02386278 0c5084e5
    str      r5, [r4, #0x10]          @ 0238627C 105084e5
    mov      r0, #4                   @ 02386280 0400a0e3
    bl       irq_disable_mask         @ 02386284 83f7ffeb
    str      r5, [r4, #8]             @ 02386288 085084e5
    str      r5, [r4, #4]             @ 0238628C 045084e5
loc_02386290:
    pop      {r3, r4, r5, lr}         @ 02386290 3840bde8
    bx       lr                       @ 02386294 1eff2fe1
    .word    0x03807F0C          @ 02386298

@ ======================================================================
@ thunk_0238629C  [arm]  addr=0x0238629C size=0x10  category=irq (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238629C:
    .arm
    ldr      r0, [pc, #4]             @ 0238629C 04009fe5
    ldrh     r0, [r0]                 @ 023862A0 b000d0e1
    bx       lr                       @ 023862A4 1eff2fe1
    .word    0x03807F0C          @ 023862A8

@ ======================================================================
@ irq_023862AC  [arm]  addr=0x023862AC size=0x5C  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: irq_02386308, irq_023864B4
@   - Called from 3 known site(s)
@ ======================================================================
irq_023862AC:
    .arm
    push     {r3, lr}                 @ 023862AC 08402de9
    ldr      r1, [pc, #0x8c]          @ 023862B0 8c109fe5
    ldr      ip, [r1, #0xc]           @ 023862B4 0cc091e5
    b        loc_0238630C             @ 023862B8 130000ea
loc_023862BC:
    ldr      r3, [r0, #0xc]           @ 023862BC 0c3090e5
    ldr      r2, [ip, #0xc]           @ 023862C0 0c209ce5
    cmp      r2, r3                   @ 023862C4 030052e1
    blo      irq_02386308             @ 023862C8 0e00003a
    bne      loc_023862E0             @ 023862CC 0300001a
    ldrsh    r3, [ip, #0x10]          @ 023862D0 f031dce1
    ldrsh    r2, [r0, #0x10]          @ 023862D4 f021d0e1
    cmp      r3, r2                   @ 023862D8 020053e1
    ble      irq_02386308             @ 023862DC 090000da
loc_023862E0:
    ldr      r2, [ip, #0x14]          @ 023862E0 14209ce5
    str      r2, [r0, #0x14]          @ 023862E4 142080e5
    str      ip, [r0, #0x18]          @ 023862E8 18c080e5
    str      r0, [ip, #0x14]          @ 023862EC 14008ce5
    cmp      r2, #0                   @ 023862F0 000052e3
    strne    r0, [r2, #0x18]          @ 023862F4 18008215
    bne      loc_0238633C             @ 023862F8 0f00001a
    str      r0, [r1, #0xc]           @ 023862FC 0c0081e5
    bl       irq_023864B4             @ 02386300 6b0000eb
    b        loc_0238633C             @ 02386304 0c0000ea

@ ======================================================================
@ irq_02386308  [arm]  addr=0x02386308 size=0x40  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: irq_023864B4
@   - Called from 1 known site(s)
@ ======================================================================
irq_02386308:
    .arm
    ldr      ip, [ip, #0x18]          @ 02386308 18c09ce5
loc_0238630C:
    cmp      ip, #0                   @ 0238630C 00005ce3
    bne      loc_023862BC             @ 02386310 e9ffff1a
    ldr      r3, [r1, #0x10]          @ 02386314 103091e5
    mov      r2, #0                   @ 02386318 0020a0e3
    str      r3, [r0, #0x14]          @ 0238631C 143080e5
    str      r2, [r0, #0x18]          @ 02386320 182080e5
    str      r0, [r1, #0x10]          @ 02386324 100081e5
    cmp      r3, #0                   @ 02386328 000053e3
    strne    r0, [r3, #0x18]          @ 0238632C 18008315
    bne      loc_0238633C             @ 02386330 0100001a
    str      r0, [r1, #0xc]           @ 02386334 0c0081e5
    bl       irq_023864B4             @ 02386338 5d0000eb
loc_0238633C:
    pop      {r3, lr}                 @ 0238633C 0840bde8
    bx       lr                       @ 02386340 1eff2fe1
    .word    0x03807F0C          @ 02386344

@ ======================================================================
@ sub_02386348  [arm]  addr=0x02386348 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02386348:
    .arm
    cmp      r0, #0                   @ 02386348 000050e3
    bxeq     lr                       @ 0238634C 1eff2f01
    ldr      r2, [r0, #0x18]          @ 02386350 182090e5
    ldr      r1, [r0, #0x14]          @ 02386354 141090e5
    cmp      r2, #0                   @ 02386358 000052e3
    ldreq    r0, [pc, #0x18]          @ 0238635C 18009f05
    strne    r1, [r2, #0x14]          @ 02386360 14108215
    streq    r1, [r0, #0x10]          @ 02386364 10108005
    cmp      r1, #0                   @ 02386368 000051e3
    ldreq    r0, [pc, #8]             @ 0238636C 08009f05
    strne    r2, [r1, #0x18]          @ 02386370 18208115
    streq    r2, [r0, #0xc]           @ 02386374 0c208005
    bx       lr                       @ 02386378 1eff2fe1
    .word    0x03807F0C          @ 0238637C

@ ======================================================================
@ sub_02386380  [arm]  addr=0x02386380 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386380:
    .arm
    mov      r1, #0                   @ 02386380 0010a0e3
    str      r1, [r0]                 @ 02386384 001080e5
    str      r1, [r0, #8]             @ 02386388 081080e5
    str      r1, [r0, #0x20]          @ 0238638C 201080e5
    bx       lr                       @ 02386390 1eff2fe1

@ ======================================================================
@ display_02386394  [arm]  addr=0x02386394 size=0x90  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: os_disable_irq, os_halt_forever, sub_0238678C, irq_023862AC, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
display_02386394:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02386394 f8432de9
    mov      r8, r0                   @ 02386398 0080a0e1
    mov      r7, r1                   @ 0238639C 0170a0e1
    mov      r6, r2                   @ 023863A0 0260a0e1
    mov      r5, r3                   @ 023863A4 0350a0e1
    bl       os_disable_irq           @ 023863A8 0c0100eb
    mov      r4, r0                   @ 023863AC 0040a0e1
    cmp      r8, #0                   @ 023863B0 000058e3
    beq      loc_023863C4             @ 023863B4 0200000a
    ldr      r0, [r8]                 @ 023863B8 000098e5
    cmp      r0, #0                   @ 023863BC 000050e3
    beq      loc_023863C8             @ 023863C0 0000000a
loc_023863C4:
    bl       os_halt_forever          @ 023863C4 470100eb
loc_023863C8:
    ldr      r0, [pc, #0x50]          @ 023863C8 50009fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     sb, [r0]                 @ 023863CC b090d0e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, sb                   @ 023863D0 0900a0e1
    bl       sub_0238678C             @ 023863D4 ec0000eb
    ldr      r2, [sp, #0x20]          @ 023863D8 20209de5
    mov      r1, #0                   @ 023863DC 0010a0e3
    cmp      r7, sb                   @ 023863E0 090057e1
    addle    r0, r0, #1               @ 023863E4 010080d2
    str      r1, [r8, #0x1c]          @ 023863E8 1c1088e5
    str      r0, [r8, #0xc]           @ 023863EC 0c0088e5
    mov      r1, #0                   @ 023863F0 0010a0e3
    mov      r0, r8                   @ 023863F4 0800a0e1
    strh     r7, [r8, #0x10]          @ 023863F8 b071c8e1
    strh     r6, [r8, #0x12]          @ 023863FC b261c8e1
    str      r5, [r8]                 @ 02386400 005088e5
    str      r2, [r8, #4]             @ 02386404 042088e5
    str      r1, [r8, #0x24]          @ 02386408 241088e5
    bl       irq_023862AC             @ 0238640C a6ffffeb
    mov      r0, r4                   @ 02386410 0400a0e1
    bl       os_restore_irq           @ 02386414 f60000eb
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 02386418 f843bde8
    bx       lr                       @ 0238641C 1eff2fe1
    .word    0x04000006          @ 02386420 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02386424  [arm]  addr=0x02386424 size=0x90  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: os_disable_irq, os_halt_forever, sub_0238678C, irq_023862AC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
display_02386424:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02386424 f8432de9
    mov      r8, r0                   @ 02386428 0080a0e1
    mov      r7, r1                   @ 0238642C 0170a0e1
    mov      r6, r2                   @ 02386430 0260a0e1
    mov      r5, r3                   @ 02386434 0350a0e1
    bl       os_disable_irq           @ 02386438 e80000eb
    mov      r4, r0                   @ 0238643C 0040a0e1
    cmp      r8, #0                   @ 02386440 000058e3
    beq      loc_02386454             @ 02386444 0200000a
    ldr      r0, [r8]                 @ 02386448 000098e5
    cmp      r0, #0                   @ 0238644C 000050e3
    beq      loc_02386458             @ 02386450 0000000a
loc_02386454:
    bl       os_halt_forever          @ 02386454 230100eb
loc_02386458:
    ldr      r0, [pc, #0x50]          @ 02386458 50009fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     sb, [r0]                 @ 0238645C b090d0e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, sb                   @ 02386460 0900a0e1
    bl       sub_0238678C             @ 02386464 c80000eb
    ldr      r2, [sp, #0x20]          @ 02386468 20209de5
    mov      r1, #1                   @ 0238646C 0110a0e3
    cmp      r7, sb                   @ 02386470 090057e1
    addle    r0, r0, #1               @ 02386474 010080d2
    str      r1, [r8, #0x1c]          @ 02386478 1c1088e5
    str      r0, [r8, #0xc]           @ 0238647C 0c0088e5
    mov      r1, #0                   @ 02386480 0010a0e3
    mov      r0, r8                   @ 02386484 0800a0e1
    strh     r7, [r8, #0x10]          @ 02386488 b071c8e1
    strh     r6, [r8, #0x12]          @ 0238648C b261c8e1
    str      r5, [r8]                 @ 02386490 005088e5
    str      r2, [r8, #4]             @ 02386494 042088e5
    str      r1, [r8, #0x24]          @ 02386498 241088e5
    bl       irq_023862AC             @ 0238649C 82ffffeb
    mov      r0, r4                   @ 023864A0 0400a0e1
    bl       os_restore_irq           @ 023864A4 d20000eb
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 023864A8 f843bde8
    bx       lr                       @ 023864AC 1eff2fe1
    .word    0x04000006          @ 023864B0 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ irq_023864B4  [arm]  addr=0x023864B4 size=0x5C  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02383F30, irq_enable_mask
@   - Called from 3 known site(s)
@ ======================================================================
irq_023864B4:
    .arm
    push     {r3, r4, r5, lr}         @ 023864B4 38402de9
    ldr      r1, [pc, #0x4c]          @ 023864B8 4c109fe5
    mov      r4, #4                   @ 023864BC 0440a0e3
    mov      r5, r0                   @ 023864C0 0050a0e1
    mov      r0, r4                   @ 023864C4 0400a0e1
    bl       sub_02383F30             @ 023864C8 98f6ffeb
    ldrsh    r3, [r5, #0x10]          @ 023864CC f031d5e1
    sub      r2, r4, #0xfc000000      @ 023864D0 3f2344e2
    ldrh     r1, [r2]                 @ 023864D4 b010d2e1
    lsl      r0, r3, #0x18            @ 023864D8 030ca0e1
    and      r1, r1, #0x3f            @ 023864DC 3f1001e2
    and      r3, r3, #0x100           @ 023864E0 013c03e2
    orr      r0, r1, r0, lsr #16      @ 023864E4 200881e1
    orr      r0, r0, r3, asr #1       @ 023864E8 c30080e1
    strh     r0, [r2]                 @ 023864EC b000c2e1
    ldrh     r1, [r2]                 @ 023864F0 b010d2e1
    mov      r0, r4                   @ 023864F4 0400a0e1
    orr      r1, r1, #0x20            @ 023864F8 201081e3
    strh     r1, [r2]                 @ 023864FC b010c2e1
    bl       irq_enable_mask          @ 02386500 d6f6ffeb
    pop      {r3, r4, r5, lr}         @ 02386504 3840bde8
    bx       lr                       @ 02386508 1eff2fe1
    .word    0x037FE30C          @ 0238650C

@ ======================================================================
@ sub_02386510  [arm]  addr=0x02386510 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_halt_forever
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386510:
    .arm
    push     {r3, r4, r5, lr}         @ 02386510 38402de9
    movs     r4, r1                   @ 02386514 0140b0e1
    mov      r5, r0                   @ 02386518 0050a0e1
    bne      loc_02386524             @ 0238651C 0000001a
    bl       os_halt_forever          @ 02386520 f00000eb
loc_02386524:
    cmp      r5, #0                   @ 02386524 000055e3
    strne    r4, [r5, #8]             @ 02386528 08408515
    pop      {r3, r4, r5, lr}         @ 0238652C 3840bde8
    bx       lr                       @ 02386530 1eff2fe1

@ ======================================================================
@ sub_02386534  [arm]  addr=0x02386534 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02386348, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386534:
    .arm
    push     {r3, r4, r5, lr}         @ 02386534 38402de9
    mov      r5, r0                   @ 02386538 0050a0e1
    bl       os_disable_irq           @ 0238653C a70000eb
    ldr      r1, [r5]                 @ 02386540 001095e5
    mov      r2, #1                   @ 02386544 0120a0e3
    mov      r4, r0                   @ 02386548 0040a0e1
    str      r2, [r5, #0x24]          @ 0238654C 242085e5
    cmp      r1, #0                   @ 02386550 000051e3
    bne      loc_0238655C             @ 02386554 0000001a
    b        loc_02386570             @ 02386558 040000ea
loc_0238655C:
    mov      r0, r5                   @ 0238655C 0500a0e1
    bl       sub_02386348             @ 02386560 78ffffeb
    mov      r1, #0                   @ 02386564 0010a0e3
    mov      r0, r4                   @ 02386568 0400a0e1
    str      r1, [r5]                 @ 0238656C 001085e5
loc_02386570:
    bl       os_restore_irq           @ 02386570 9f0000eb
    pop      {r3, r4, r5, lr}         @ 02386574 3840bde8
    bx       lr                       @ 02386578 1eff2fe1

@ ======================================================================
@ sub_0238657C  [arm]  addr=0x0238657C size=0x74  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_halt_forever, sub_02386534, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238657C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0238657C f8402de9
    mov      r7, r0                   @ 02386580 0070a0e1
    bl       os_disable_irq           @ 02386584 950000eb
    mov      r5, r0                   @ 02386588 0050a0e1
    cmp      r7, #0                   @ 0238658C 000057e3
    bne      loc_02386598             @ 02386590 0000001a
    bl       os_halt_forever          @ 02386594 d30000eb
loc_02386598:
    ldr      r0, [pc, #0x4c]          @ 02386598 4c009fe5
    mov      r4, #0                   @ 0238659C 0040a0e3
    ldr      r0, [r0, #0xc]           @ 023865A0 0c0090e5
    cmp      r0, #0                   @ 023865A4 000050e3
    ldrne    r6, [r0, #0x18]          @ 023865A8 18609015
    moveq    r6, #0                   @ 023865AC 0060a003
    b        loc_023865D4             @ 023865B0 070000ea
loc_023865B4:
    ldr      r1, [r0, #8]             @ 023865B4 081090e5
    cmp      r1, r7                   @ 023865B8 070051e1
    bne      loc_023865C4             @ 023865BC 0000001a
    bl       sub_02386534             @ 023865C0 dbffffeb
loc_023865C4:
    mov      r0, r6                   @ 023865C4 0600a0e1
    cmp      r6, #0                   @ 023865C8 000056e3
    ldrne    r6, [r6, #0x18]          @ 023865CC 18609615
    moveq    r6, r4                   @ 023865D0 0460a001
loc_023865D4:
    cmp      r0, #0                   @ 023865D4 000050e3
    bne      loc_023865B4             @ 023865D8 f5ffff1a
    mov      r0, r5                   @ 023865DC 0500a0e1
    bl       os_restore_irq           @ 023865E0 830000eb
    pop      {r3, r4, r5, r6, r7, lr} @ 023865E4 f840bde8
    bx       lr                       @ 023865E8 1eff2fe1
    .word    0x03807F0C          @ 023865EC

@ ======================================================================
@ display_023865F0  [arm]  addr=0x023865F0 size=0x19C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Contains a loop
@   - Calls: irq_disable_mask, sub_0238678C, irq_023864B4, irq_023840D4, sub_02386348, irq_023862AC
@   - Called from 0 known site(s)
@ ======================================================================
display_023865F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023865F0 f84f2de9
    mov      r4, #4                   @ 023865F4 0440a0e3
    mov      r0, r4                   @ 023865F8 0400a0e1
    bl       irq_disable_mask         @ 023865FC a5f6ffeb
    sub      sl, r4, #0xfc000000      @ 02386600 3fa344e2
    ldrh     r0, [sl]                 @ 02386604 b000dae1
    ldr      r5, [pc, #0x16c]         @ 02386608 6c519fe5
    ldr      r1, [pc, #0x16c]         @ 0238660C 6c119fe5
    and      r0, r0, r5               @ 02386610 050000e0
    strh     r0, [sl]                 @ 02386614 b000cae1
    ldr      r0, [r1]                 @ 02386618 000091e5
    orr      r0, r0, #4               @ 0238661C 040080e3
    str      r0, [r1]                 @ 02386620 000081e5
    ldrh     r0, [sl]                 @ 02386624 b000dae1
    asr      r1, r0, #8               @ 02386628 4014a0e1
    lsl      r0, r0, #1               @ 0238662C 8000a0e1
    and      r1, r1, #0xff            @ 02386630 ff1001e2
    and      r0, r0, #0x100           @ 02386634 010c00e2
    orr      r0, r1, r0               @ 02386638 000081e1
    sub      r0, r0, #1               @ 0238663C 010040e2
    bl       sub_0238678C             @ 02386640 510000eb
    mov      r7, #0                   @ 02386644 0070a0e3
    ldr      sb, [pc, #0x134]         @ 02386648 34919fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r6, [pc, #0x134]         @ 0238664C 34619fe5
    mov      fp, r7                   @ 02386650 07b0a0e1
    b        loc_02386768             @ 02386654 430000ea
loc_02386658:
    ldrh     r8, [sb]                 @ 02386658 b080d9e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, r8                   @ 0238665C 0800a0e1
    bl       sub_0238678C             @ 02386660 490000eb
    ldrsh    r1, [r4, #0x10]          @ 02386664 f011d4e1
    ldr      r2, [r4, #0xc]           @ 02386668 0c2094e5
    sub      r1, r8, r1               @ 0238666C 011048e0
    mov      r8, r0                   @ 02386670 0080a0e1
    subs     r0, r8, r2               @ 02386674 020058e0
    bmi      loc_0238668C             @ 02386678 0300004a
    cmp      r0, #0                   @ 0238667C 000050e3
    bne      loc_02386694             @ 02386680 0300001a
    cmp      r1, #0                   @ 02386684 000051e3
    bge      loc_02386694             @ 02386688 010000aa
loc_0238668C:
    mov      r0, fp                   @ 0238668C 0b00a0e1
    b        loc_023866B0             @ 02386690 060000ea
loc_02386694:
    cmp      r1, #0                   @ 02386694 000051e3
    addlt    r0, r1, #7               @ 02386698 070081b2
    addlt    r1, r0, #0x100           @ 0238669C 011c80b2
    ldrsh    r0, [r4, #0x12]          @ 023866A0 f201d4e1
    cmp      r1, r0                   @ 023866A4 000051e1
    movle    r0, #1                   @ 023866A8 0100a0d3
    movgt    r0, #2                   @ 023866AC 0200a0c3
loc_023866B0:
    cmp      r0, #0                   @ 023866B0 000050e3
    beq      loc_023866CC             @ 023866B4 0400000a
    cmp      r0, #1                   @ 023866B8 010050e3
    beq      loc_02386708             @ 023866BC 1100000a
    cmp      r0, #2                   @ 023866C0 020050e3
    beq      loc_0238674C             @ 023866C4 2000000a
    b        loc_02386768             @ 023866C8 260000ea
loc_023866CC:
    mov      r0, r4                   @ 023866CC 0400a0e1
    bl       irq_023864B4             @ 023866D0 77ffffeb
    ldrh     r1, [sb]                 @ 023866D4 b010d9e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrsh    r0, [r4, #0x10]          @ 023866D8 f001d4e1
    cmp      r0, r1                   @ 023866DC 010050e1
    ldreq    r0, [r4, #0xc]           @ 023866E0 0c009405
    cmpeq    r0, r8                   @ 023866E4 08005001
    bne      loc_02386774             @ 023866E8 2100001a
    mov      r0, #4                   @ 023866EC 0400a0e3
    bl       irq_disable_mask         @ 023866F0 68f6ffeb
    ldrh     r1, [sl]                 @ 023866F4 b010dae1
    mov      r0, #4                   @ 023866F8 0400a0e3
    and      r1, r1, r5               @ 023866FC 051001e0
    strh     r1, [sl]                 @ 02386700 b010cae1
    bl       irq_023840D4             @ 02386704 72f6ffeb
loc_02386708:
    ldr      r8, [r4]                 @ 02386708 008094e5
    mov      r0, r4                   @ 0238670C 0400a0e1
    bl       sub_02386348             @ 02386710 0cffffeb
    str      r7, [r4]                 @ 02386714 007084e5
    cmp      r8, #0                   @ 02386718 000058e3
    beq      loc_0238672C             @ 0238671C 0200000a
    ldr      r0, [r4, #4]             @ 02386720 040094e5
    mov      lr, pc                   @ 02386724 0fe0a0e1
    bx       r8                       @ 02386728 18ff2fe1
loc_0238672C:
    ldr      r0, [r4, #0x1c]          @ 0238672C 1c0094e5
    cmp      r0, #0                   @ 02386730 000050e3
    beq      loc_02386768             @ 02386734 0b00000a
    ldr      r0, [r4, #0x24]          @ 02386738 240094e5
    cmp      r0, #0                   @ 0238673C 000050e3
    bne      loc_02386768             @ 02386740 0800001a
    str      r8, [r4]                 @ 02386744 008084e5
    b        loc_02386754             @ 02386748 010000ea
loc_0238674C:
    mov      r0, r4                   @ 0238674C 0400a0e1
    bl       sub_02386348             @ 02386750 fcfeffeb
loc_02386754:
    ldr      r1, [r6, #8]             @ 02386754 081096e5
    mov      r0, r4                   @ 02386758 0400a0e1
    add      r1, r1, #1               @ 0238675C 011081e2
    str      r1, [r4, #0xc]           @ 02386760 0c1084e5
    bl       irq_023862AC             @ 02386764 d0feffeb
loc_02386768:
    ldr      r4, [r6, #0xc]           @ 02386768 0c4096e5
    cmp      r4, #0                   @ 0238676C 000054e3
    bne      loc_02386658             @ 02386770 b8ffff1a
loc_02386774:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02386774 f84fbde8
    bx       lr                       @ 02386778 1eff2fe1
    .word    0x0000FFDF          @ 0238677C
    .word    0x0380FFF8          @ 02386780
    .word    0x04000006          @ 02386784 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x03807F0C          @ 02386788

@ ======================================================================
@ sub_0238678C  [arm]  addr=0x0238678C size=0x26  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 3 known site(s)
@ ======================================================================
sub_0238678C:
    .arm
    push     {r3, r4, r5, lr}         @ 0238678C 38402de9
    mov      r5, r0                   @ 02386790 0050a0e1
    bl       os_disable_irq           @ 02386794 110000eb
    ldr      r1, [pc, #0x28]          @ 02386798 28109fe5
    ldr      r4, [pc, #0x24]          @ 0238679C 24409fe5
    ldr      r2, [r1, #4]             @ 023867A0 042091e5
    cmp      r5, r2                   @ 023867A4 020055e1
    ldrlt    r2, [r1, #8]             @ 023867A8 082091b5
    .thumb
    movs     r0, #1                   @ 023867AC 0120
    uxth     r2, r0                   @ 023867AE 82b2
    movs     r0, #8                   @ 023867B0 0820

@ ======================================================================
@ thunk_023867B2  [thumb]  addr=0x023867B2 size=0x1A  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_023867B2:
    .thumb
    push     {r0, r7, lr}             @ 023867B2 81b5
    str      r4, [r0, r0]             @ 023867B4 0450
    b        loc_023862C2             @ 023867B6 84e5
    .word    0xEB00000D          @ 023867B8
    .word    0xE5940008          @ 023867BC
    .word    0xE8BD4038          @ 023867C0
    .word    0xE12FFF1E          @ 023867C4
    .word    0x03807F0C          @ 023867C8

@ ======================================================================
@ sub_023867CC  [arm]  addr=0x023867CC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_023867CC:
    .arm
    mrs      r0, apsr                 @ 023867CC 00000fe1
    bic      r1, r0, #0x80            @ 023867D0 8010c0e3
    msr      cpsr_c, r1               @ 023867D4 01f021e1
    and      r0, r0, #0x80            @ 023867D8 800000e2
    bx       lr                       @ 023867DC 1eff2fe1

@ ======================================================================
@ os_disable_irq  [arm]  addr=0x023867E0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 58 known site(s)
@ ======================================================================
os_disable_irq:
    .arm
    mrs      r0, apsr                 @ 023867E0 00000fe1
    orr      r1, r0, #0x80            @ 023867E4 801080e3
    msr      cpsr_c, r1               @ 023867E8 01f021e1
    and      r0, r0, #0x80            @ 023867EC 800000e2
    bx       lr                       @ 023867F0 1eff2fe1

@ ======================================================================
@ os_restore_irq  [arm]  addr=0x023867F4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 54 known site(s)
@ ======================================================================
os_restore_irq:
    .arm
    mrs      r1, apsr                 @ 023867F4 00100fe1
    bic      r2, r1, #0x80            @ 023867F8 8020c1e3
    orr      r2, r2, r0               @ 023867FC 002082e1
    msr      cpsr_c, r2               @ 02386800 02f021e1
    and      r0, r1, #0x80            @ 02386804 800001e2
    bx       lr                       @ 02386808 1eff2fe1

@ ======================================================================
@ sub_0238680C  [arm]  addr=0x0238680C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0238680C:
    .arm
    mrs      r0, apsr                 @ 0238680C 00000fe1
    orr      r1, r0, #0xc0            @ 02386810 c01080e3
    msr      cpsr_c, r1               @ 02386814 01f021e1
    and      r0, r0, #0xc0            @ 02386818 c00000e2
    bx       lr                       @ 0238681C 1eff2fe1

@ ======================================================================
@ sub_02386820  [arm]  addr=0x02386820 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02386820:
    .arm
    mrs      r1, apsr                 @ 02386820 00100fe1
    bic      r2, r1, #0xc0            @ 02386824 c020c1e3
    orr      r2, r2, r0               @ 02386828 002082e1
    msr      cpsr_c, r2               @ 0238682C 02f021e1
    and      r0, r1, #0xc0            @ 02386830 c00001e2
    bx       lr                       @ 02386834 1eff2fe1

@ ======================================================================
@ thunk_02386838  [arm]  addr=0x02386838 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02386838:
    .arm
    mrs      r0, apsr                 @ 02386838 00000fe1
    and      r0, r0, #0x1f            @ 0238683C 1f0000e2
    bx       lr                       @ 02386840 1eff2fe1

@ ======================================================================
@ sub_02386844  [arm]  addr=0x02386844 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02386844:
    .arm
    ldr      ip, [pc, #0xc]           @ 02386844 0cc09fe5
    asr      r1, r0, #1               @ 02386848 c010a0e1
    add      r0, r0, r1, lsr #30      @ 0238684C 210f80e0
    asr      r0, r0, #2               @ 02386850 4001a0e1
    bx       ip                       @ 02386854 1cff2fe1
    .word    0x037FB2C1          @ 02386858

@ ======================================================================
@ thunk_0238685C  [arm]  addr=0x0238685C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0238685C:
    .arm
    ldr      r0, [pc, #4]             @ 0238685C 04009fe5
    ldrh     r0, [r0]                 @ 02386860 b000d0e1
    bx       lr                       @ 02386864 1eff2fe1
    .word    0x02FFFC40          @ 02386868

@ ======================================================================
@ sub_0238686C  [arm]  addr=0x0238686C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386E58
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238686C:
    .arm
    push     {r3, lr}                 @ 0238686C 08402de9
    ldr      r2, [pc, #0x24]          @ 02386870 24209fe5
    ldrh     r0, [r2]                 @ 02386874 b000d2e1
    cmp      r0, #0                   @ 02386878 000050e3
    bne      loc_02386894             @ 0238687C 0400001a
    ldr      r1, [pc, #0x18]          @ 02386880 18109fe5
    mov      r3, #1                   @ 02386884 0130a0e3
    mov      r0, #0xc                 @ 02386888 0c00a0e3
    strh     r3, [r2]                 @ 0238688C b030c2e1
    bl       sub_02386E58             @ 02386890 700100eb
loc_02386894:
    pop      {r3, lr}                 @ 02386894 0840bde8
    bx       lr                       @ 02386898 1eff2fe1
    .word    0x03807F20          @ 0238689C
    .word    0x037FBE34          @ 023868A0

@ ======================================================================
@ irq_023868A4  [arm]  addr=0x023868A4 size=0x18  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: irq_02384014, irq_023840D4
@   - Called from 1 known site(s)
@ ======================================================================
irq_023868A4:
    .arm
    push     {r4, lr}                 @ 023868A4 10402de9
    mov      r0, #0x40000             @ 023868A8 0107a0e3
    bl       irq_02384014             @ 023868AC d8f5ffeb
    mvn      r0, #0                   @ 023868B0 0000e0e3
    bl       irq_023840D4             @ 023868B4 06f6ffeb
    mov      r4, #0                   @ 023868B8 0040a0e3

@ ======================================================================
@ sub_023868BC  [arm]  addr=0x023868BC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386988, sub_023868BC, gx3d_023870BC, ipc_0238414C, irq_0238FB8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023868BC:
    .arm
    mov      r0, r4                   @ 023868BC 0400a0e1
    bl       sub_02386988             @ 023868C0 300000eb
    add      r4, r4, #1               @ 023868C4 014084e2
    cmp      r4, #4                   @ 023868C8 040054e3
    blo      sub_023868BC             @ 023868CC faffff3a
    bl       gx3d_023870BC            @ 023868D0 f90100eb
    mov      r0, #0x10                @ 023868D4 1000a0e3
    bl       ipc_0238414C             @ 023868D8 1bf6ffeb
    bl       irq_0238FB8C             @ 023868DC aa2400eb
    pop      {r4, lr}                 @ 023868E0 1040bde8
    bx       lr                       @ 023868E4 1eff2fe1

@ ======================================================================
@ os_halt_forever  [arm]  addr=0x023868E8 size=0x38  category=unknown
@   - Contains a loop
@   - Calls: sub_0238F66C, os_disable_irq, thunk_02380664
@   - Called from 16 known site(s)
@ ======================================================================
os_halt_forever:
    .arm
    push     {r3, lr}                 @ 023868E8 08402de9
    ldr      r1, [pc, #0x28]          @ 023868EC 28109fe5
    ldr      r0, [r1]                 @ 023868F0 000091e5
    cmp      r0, #0                   @ 023868F4 000050e3
    bne      loc_02386910             @ 023868F8 0400001a
    mov      r2, #1                   @ 023868FC 0120a0e3
    mov      r0, #0                   @ 02386900 0000a0e3
    str      r2, [r1]                 @ 02386904 002081e5
    bl       sub_0238F66C             @ 02386908 572300eb
    b        loc_02386910             @ 0238690C ffffffea
loc_02386910:
    bl       os_disable_irq           @ 02386910 b2ffffeb
loc_02386914:
    bl       thunk_02380664           @ 02386914 52e7ffeb
    b        loc_02386914             @ 02386918 fdffffea
    .word    0x03807F24          @ 0238691C

@ ======================================================================
@ thunk_02386920  [arm]  addr=0x02386920 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Contains a loop
@   - Calls: thunk_02380664
@   - Called from 0 known site(s)
@ ======================================================================
thunk_02386920:
    .arm
    push     {r3, lr}                 @ 02386920 08402de9
loc_02386924:
    bl       thunk_02380664           @ 02386924 4ee7ffeb
    b        loc_02386924             @ 02386928 fdffffea

@ ======================================================================
@ sub_0238692C  [arm]  addr=0x0238692C size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238692C:
    .arm
    push     {r4, lr}                 @ 0238692C 10402de9
    mov      r4, r0                   @ 02386930 0040a0e1
    bl       os_disable_irq           @ 02386934 a9ffffeb
    mov      r1, #0xc                 @ 02386938 0c10a0e3
    mul      ip, r4, r1               @ 0238693C 94010ce0
    add      r1, ip, #0xb8            @ 02386940 b8108ce2
    add      r2, r1, #0x4000000       @ 02386944 012381e2
loc_02386948:
    ldr      r1, [r2]                 @ 02386948 001092e5
    tst      r1, #0x80000000          @ 0238694C 020111e3
    bne      loc_02386948             @ 02386950 fcffff1a
    cmp      r4, #0                   @ 02386954 000054e3
    addeq    r2, ip, #0x4000000       @ 02386958 01238c02
    moveq    r3, #0                   @ 0238695C 0030a003
    addeq    r1, ip, #0xb0            @ 02386960 b0108c02
    streq    r3, [r2, #0xb0]          @ 02386964 b0308205
    addeq    r2, r1, #0x4000000       @ 02386968 01238102
    ldreq    r1, [pc, #0x10]          @ 0238696C 10109f05
    streq    r3, [r2, #4]             @ 02386970 04308205
    streq    r1, [r2, #8]             @ 02386974 08108205
    bl       os_restore_irq           @ 02386978 9dffffeb
    pop      {r4, lr}                 @ 0238697C 1040bde8
    bx       lr                       @ 02386980 1eff2fe1
    .word    0x81400001          @ 02386984

@ ======================================================================
@ sub_02386988  [arm]  addr=0x02386988 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
sub_02386988:
    .arm
    push     {r4, lr}                 @ 02386988 10402de9
    mov      r4, r0                   @ 0238698C 0040a0e1
    bl       os_disable_irq           @ 02386990 92ffffeb
    mov      r1, #0xc                 @ 02386994 0c10a0e3
    mul      ip, r4, r1               @ 02386998 94010ce0
    add      r2, ip, #0x4000000       @ 0238699C 01238ce2
    ldr      r1, [r2, #0xb8]          @ 023869A0 b81092e5
    cmp      r4, #0                   @ 023869A4 000054e3
    bic      r1, r1, #0x32000000      @ 023869A8 3214c1e3
    str      r1, [r2, #0xb8]          @ 023869AC b81082e5
    ldr      r1, [r2, #0xb8]          @ 023869B0 b81092e5
    moveq    r3, #0                   @ 023869B4 0030a003
    bic      r1, r1, #0x80000000      @ 023869B8 0211c1e3
    str      r1, [r2, #0xb8]          @ 023869BC b81082e5
    ldr      r1, [r2, #0xb8]          @ 023869C0 b81092e5
    ldr      r1, [r2, #0xb8]          @ 023869C4 b81092e5
    addeq    r1, ip, #0xb0            @ 023869C8 b0108c02
    streq    r3, [r2, #0xb0]          @ 023869CC b0308205
    addeq    r2, r1, #0x4000000       @ 023869D0 01238102
    ldreq    r1, [pc, #0x10]          @ 023869D4 10109f05
    streq    r3, [r2, #4]             @ 023869D8 04308205
    streq    r1, [r2, #8]             @ 023869DC 08108205
    bl       os_restore_irq           @ 023869E0 83ffffeb
    pop      {r4, lr}                 @ 023869E4 1040bde8
    bx       lr                       @ 023869E8 1eff2fe1
    .word    0x81400001          @ 023869EC

@ ======================================================================
@ sub_023869F0  [arm]  addr=0x023869F0 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386988
@   - Called from 1 known site(s)
@ ======================================================================
sub_023869F0:
    .arm
    push     {r3, lr}                 @ 023869F0 08402de9
    mov      r0, #0                   @ 023869F4 0000a0e3
    bl       sub_02386988             @ 023869F8 e2ffffeb
    mov      r0, #1                   @ 023869FC 0100a0e3
    bl       sub_02386988             @ 02386A00 e0ffffeb
    mov      r0, #2                   @ 02386A04 0200a0e3
    bl       sub_02386988             @ 02386A08 deffffeb
    mov      r0, #3                   @ 02386A0C 0300a0e3
    bl       sub_02386988             @ 02386A10 dcffffeb
    pop      {r3, lr}                 @ 02386A14 0840bde8
    bx       lr                       @ 02386A18 1eff2fe1
    .word    0xE3A03000          @ 02386A1C
    .word    0xE1530002          @ 02386A20
    .word    0xB18100B3          @ 02386A24
    .word    0xB2833002          @ 02386A28
    .word    0xBAFFFFFB          @ 02386A2C
    .word    0xE12FFF1E          @ 02386A30
    .word    0xE3A0C000          @ 02386A34
    .word    0xE15C0002          @ 02386A38
    .word    0xB19030BC          @ 02386A3C
    .word    0xB18130BC          @ 02386A40
    .word    0xB28CC002          @ 02386A44
    .word    0xBAFFFFFA          @ 02386A48
    .word    0xE12FFF1E          @ 02386A4C

@ ======================================================================
@ sub_02386A50  [arm]  addr=0x02386A50 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02386A50:
    .arm
    add      ip, r1, r2               @ 02386A50 02c081e0

@ ======================================================================
@ sub_02386A54  [arm]  addr=0x02386A54 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386A54
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386A54:
    .arm
    cmp      r1, ip                   @ 02386A54 0c0051e1
    stmlt    r1!, {r0}                @ 02386A58 0100a1b8
    blt      sub_02386A54             @ 02386A5C fcffffba
    bx       lr                       @ 02386A60 1eff2fe1

@ ======================================================================
@ sub_02386A64  [arm]  addr=0x02386A64 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386A64:
    .arm
    add      ip, r1, r2               @ 02386A64 02c081e0

@ ======================================================================
@ sub_02386A68  [arm]  addr=0x02386A68 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386A68
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386A68:
    .arm
    cmp      r1, ip                   @ 02386A68 0c0051e1
    ldmlt    r0!, {r2}                @ 02386A6C 0400b0b8
    stmlt    r1!, {r2}                @ 02386A70 0400a1b8
    blt      sub_02386A68             @ 02386A74 fbffffba
    bx       lr                       @ 02386A78 1eff2fe1
    .word    0xE92D03F0          @ 02386A7C
    .word    0xE0819002          @ 02386A80
    .word    0xE1A0C2A2          @ 02386A84
    .word    0xE081C28C          @ 02386A88
    .word    0xE1A02000          @ 02386A8C
    .word    0xE1A03002          @ 02386A90
    .word    0xE1A04002          @ 02386A94
    .word    0xE1A05002          @ 02386A98
    .word    0xE1A06002          @ 02386A9C
    .word    0xE1A07002          @ 02386AA0
    .word    0xE1A08002          @ 02386AA4
    .word    0xE151000C          @ 02386AA8
    .word    0xB8A101FD          @ 02386AAC
    .word    0xBAFFFFFC          @ 02386AB0
    .word    0xE1510009          @ 02386AB4
    .word    0xB8A10001          @ 02386AB8
    .word    0xBAFFFFFC          @ 02386ABC
    .word    0xE8BD03F0          @ 02386AC0
    .word    0xE12FFF1E          @ 02386AC4

@ ======================================================================
@ sub_02386AC8  [arm]  addr=0x02386AC8 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386B3C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02386AC8:
    .arm
    cmp      r2, #0                   @ 02386AC8 000052e3
    bxeq     lr                       @ 02386ACC 1eff2f01
    tst      r0, #1                   @ 02386AD0 010010e3
    beq      loc_02386AF4             @ 02386AD4 0600000a
    ldrh     ip, [r0, #-1]            @ 02386AD8 b1c050e1
    and      ip, ip, #0xff            @ 02386ADC ffc00ce2
    orr      r3, ip, r1, lsl #8       @ 02386AE0 01348ce1
    strh     r3, [r0, #-1]            @ 02386AE4 b13040e1
    add      r0, r0, #1               @ 02386AE8 010080e2
    subs     r2, r2, #1               @ 02386AEC 012052e2
    bxeq     lr                       @ 02386AF0 1eff2f01
loc_02386AF4:
    cmp      r2, #2                   @ 02386AF4 020052e3
    blo      sub_02386B3C             @ 02386AF8 0f00003a
    orr      r1, r1, r1, lsl #8       @ 02386AFC 011481e1
    tst      r0, #2                   @ 02386B00 020010e3
    beq      loc_02386B14             @ 02386B04 0200000a
    strh     r1, [r0], #2             @ 02386B08 b210c0e0
    subs     r2, r2, #2               @ 02386B0C 022052e2
    bxeq     lr                       @ 02386B10 1eff2f01
loc_02386B14:
    orr      r1, r1, r1, lsl #16      @ 02386B14 011881e1
    bics     r3, r2, #3               @ 02386B18 0330d2e3
    beq      loc_02386B34             @ 02386B1C 0400000a
    sub      r2, r2, r3               @ 02386B20 032042e0
    add      ip, r3, r0               @ 02386B24 00c083e0

@ ======================================================================
@ sub_02386B28  [arm]  addr=0x02386B28 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386B28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386B28:
    .arm
    str      r1, [r0], #4             @ 02386B28 041080e4
    cmp      r0, ip                   @ 02386B2C 0c0050e1
    blo      sub_02386B28             @ 02386B30 fcffff3a
loc_02386B34:
    tst      r2, #2                   @ 02386B34 020012e3
    strhne   r1, [r0], #2             @ 02386B38 b210c010

@ ======================================================================
@ sub_02386B3C  [arm]  addr=0x02386B3C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386B3C:
    .arm
    tst      r2, #1                   @ 02386B3C 010012e3
    bxeq     lr                       @ 02386B40 1eff2f01
    ldrh     r3, [r0]                 @ 02386B44 b030d0e1
    and      r3, r3, #0xff00          @ 02386B48 ff3c03e2
    and      r1, r1, #0xff            @ 02386B4C ff1001e2
    orr      r1, r1, r3               @ 02386B50 031081e1
    strh     r1, [r0]                 @ 02386B54 b010c0e1
    bx       lr                       @ 02386B58 1eff2fe1

@ ======================================================================
@ sub_02386B5C  [arm]  addr=0x02386B5C size=0x78  category=unknown
@   - Contains a loop
@   - Calls: sub_02386BD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386B5C:
    .arm
    cmp      r2, #0                   @ 02386B5C 000052e3
    bxeq     lr                       @ 02386B60 1eff2f01
    tst      r1, #1                   @ 02386B64 010011e3
    beq      loc_02386B9C             @ 02386B68 0b00000a
    ldrh     ip, [r1, #-1]            @ 02386B6C b1c051e1
    and      ip, ip, #0xff            @ 02386B70 ffc00ce2
    tst      r0, #1                   @ 02386B74 010010e3
    ldrhne   r3, [r0, #-1]            @ 02386B78 b1305011
    lsrne    r3, r3, #8               @ 02386B7C 2334a011
    ldrheq   r3, [r0]                 @ 02386B80 b030d001
    orr      r3, ip, r3, lsl #8       @ 02386B84 03348ce1
    strh     r3, [r1, #-1]            @ 02386B88 b13041e1
    add      r0, r0, #1               @ 02386B8C 010080e2
    add      r1, r1, #1               @ 02386B90 011081e2
    subs     r2, r2, #1               @ 02386B94 012052e2
    bxeq     lr                       @ 02386B98 1eff2f01
loc_02386B9C:
    eor      ip, r1, r0               @ 02386B9C 00c021e0
    tst      ip, #1                   @ 02386BA0 01001ce3
    beq      loc_02386BF0             @ 02386BA4 1100000a
    bic      r0, r0, #1               @ 02386BA8 0100c0e3
    ldrh     ip, [r0], #2             @ 02386BAC b2c0d0e0
    lsr      r3, ip, #8               @ 02386BB0 2c34a0e1
    subs     r2, r2, #2               @ 02386BB4 022052e2
    blo      sub_02386BD4             @ 02386BB8 0500003a
loc_02386BBC:
    ldrh     ip, [r0], #2             @ 02386BBC b2c0d0e0
    orr      ip, r3, ip, lsl #8       @ 02386BC0 0cc483e1
    strh     ip, [r1], #2             @ 02386BC4 b2c0c1e0
    lsr      r3, ip, #0x10            @ 02386BC8 2c38a0e1
    subs     r2, r2, #2               @ 02386BCC 022052e2
    bhs      loc_02386BBC             @ 02386BD0 f9ffff2a

@ ======================================================================
@ sub_02386BD4  [arm]  addr=0x02386BD4 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386BD4:
    .arm
    tst      r2, #1                   @ 02386BD4 010012e3
    bxeq     lr                       @ 02386BD8 1eff2f01
    ldrh     ip, [r1]                 @ 02386BDC b0c0d1e1
    and      ip, ip, #0xff00          @ 02386BE0 ffcc0ce2
    orr      ip, ip, r3               @ 02386BE4 03c08ce1
    strh     ip, [r1]                 @ 02386BE8 b0c0c1e1
    bx       lr                       @ 02386BEC 1eff2fe1
loc_02386BF0:
    tst      ip, #2                   @ 02386BF0 02001ce3
    beq      loc_02386C1C             @ 02386BF4 0800000a
    bics     r3, r2, #1               @ 02386BF8 0130d2e3
    beq      sub_02386C68             @ 02386BFC 1900000a
    sub      r2, r2, r3               @ 02386C00 032042e0
    add      ip, r3, r1               @ 02386C04 01c083e0

@ ======================================================================
@ sub_02386C08  [arm]  addr=0x02386C08 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386C08, sub_02386C68
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386C08:
    .arm
    ldrh     r3, [r0], #2             @ 02386C08 b230d0e0
    strh     r3, [r1], #2             @ 02386C0C b230c1e0
    cmp      r1, ip                   @ 02386C10 0c0051e1
    blo      sub_02386C08             @ 02386C14 fbffff3a
    b        sub_02386C68             @ 02386C18 120000ea
loc_02386C1C:
    cmp      r2, #2                   @ 02386C1C 020052e3
    blo      sub_02386C68             @ 02386C20 1000003a
    tst      r1, #2                   @ 02386C24 020011e3
    beq      loc_02386C3C             @ 02386C28 0300000a
    ldrh     r3, [r0], #2             @ 02386C2C b230d0e0
    strh     r3, [r1], #2             @ 02386C30 b230c1e0
    subs     r2, r2, #2               @ 02386C34 022052e2
    bxeq     lr                       @ 02386C38 1eff2f01
loc_02386C3C:
    bics     r3, r2, #3               @ 02386C3C 0330d2e3
    beq      loc_02386C5C             @ 02386C40 0500000a
    sub      r2, r2, r3               @ 02386C44 032042e0
    add      ip, r3, r1               @ 02386C48 01c083e0

@ ======================================================================
@ sub_02386C4C  [arm]  addr=0x02386C4C size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02386C4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386C4C:
    .arm
    ldr      r3, [r0], #4             @ 02386C4C 043090e4
    str      r3, [r1], #4             @ 02386C50 043081e4
    cmp      r1, ip                   @ 02386C54 0c0051e1
    blo      sub_02386C4C             @ 02386C58 fbffff3a
loc_02386C5C:
    tst      r2, #2                   @ 02386C5C 020012e3
    ldrhne   r3, [r0], #2             @ 02386C60 b230d010
    strhne   r3, [r1], #2             @ 02386C64 b230c110

@ ======================================================================
@ sub_02386C68  [arm]  addr=0x02386C68 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386C68:
    .arm
    tst      r2, #1                   @ 02386C68 010012e3
    bxeq     lr                       @ 02386C6C 1eff2f01
    ldrh     r2, [r1]                 @ 02386C70 b020d1e1
    ldrh     r0, [r0]                 @ 02386C74 b000d0e1
    and      r2, r2, #0xff00          @ 02386C78 ff2c02e2
    and      r0, r0, #0xff            @ 02386C7C ff0000e2
    orr      r0, r2, r0               @ 02386C80 000082e1
    strh     r0, [r1]                 @ 02386C84 b000c1e1
    bx       lr                       @ 02386C88 1eff2fe1

@ ======================================================================
@ thunk_02386C8C  [arm]  addr=0x02386C8C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02386C8C:
    .arm
    swp      r0, r0, [r1]             @ 02386C8C 900001e1
    bx       lr                       @ 02386C90 1eff2fe1

@ ======================================================================
@ sub_02386C94  [arm]  addr=0x02386C94 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02385CC4, thunk_02385EB8, sub_02385EC8, timer_02385D38, timer_02386068
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386C94:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02386C94 78402de9
    sub      sp, sp, #0xc             @ 02386C98 0cd04de2
    mov      r5, #0                   @ 02386C9C 0050a0e3
    bl       thunk_02385CC4           @ 02386CA0 07fcffeb
    cmp      r0, #0                   @ 02386CA4 000050e3
    beq      loc_02386CB8             @ 02386CA8 0200000a
    bl       thunk_02385EB8           @ 02386CAC 81fcffeb
    cmp      r0, #0                   @ 02386CB0 000050e3
    bne      loc_02386CC0             @ 02386CB4 0100001a
loc_02386CB8:
    mov      r0, #0                   @ 02386CB8 0000a0e3
    b        loc_02386D10             @ 02386CBC 130000ea
loc_02386CC0:
    ldr      r4, [pc, #0x54]          @ 02386CC0 54409fe5
    ldr      r0, [r4]                 @ 02386CC4 000094e5
    cmp      r0, #0                   @ 02386CC8 000050e3
    movne    r0, r5                   @ 02386CCC 0500a011
    bne      loc_02386D10             @ 02386CD0 0e00001a
    ldr      r6, [pc, #0x44]          @ 02386CD4 44609fe5
    mov      r0, r6                   @ 02386CD8 0600a0e1
    bl       sub_02385EC8             @ 02386CDC 79fcffeb
    bl       timer_02385D38           @ 02386CE0 14fcffeb
    ldr      r2, [pc, #0x38]          @ 02386CE4 38209fe5
    ldr      r3, [pc, #0x38]          @ 02386CE8 38309fe5
    stmib    sp, {r2, r5}             @ 02386CEC 24008de9
    adds     ip, r0, r3               @ 02386CF0 03c090e0
    adc      r2, r1, r5               @ 02386CF4 0520a1e0
    str      r5, [sp]                 @ 02386CF8 00508de5
    mov      r0, r6                   @ 02386CFC 0600a0e1
    mov      r1, ip                   @ 02386D00 0c10a0e1
    bl       timer_02386068           @ 02386D04 d7fcffeb
    mov      r0, #1                   @ 02386D08 0100a0e3
    str      r0, [r4]                 @ 02386D0C 000084e5
loc_02386D10:
    add      sp, sp, #0xc             @ 02386D10 0cd08de2
    pop      {r3, r4, r5, r6, lr}     @ 02386D14 7840bde8
    bx       lr                       @ 02386D18 1eff2fe1
    .word    0x03807F28          @ 02386D1C
    .word    0x03807F2C          @ 02386D20
    .word    0x037FEA48          @ 02386D24
    .word    0x0000082E          @ 02386D28

@ ======================================================================
@ input_02386D2C  [arm]  addr=0x02386D2C size=0x44  category=input
@   - Accesses hardware: KEYINPUT/KEYCNT
@   - Calls: sub_0238708C
@   - Called from 0 known site(s)
@ ======================================================================
input_02386D2C:
    .arm
    push     {r3, r4, r5, lr}         @ 02386D2C 38402de9
    mov      r4, #0x8000              @ 02386D30 0249a0e3
    mov      r0, r4                   @ 02386D34 0400a0e1
    mov      r5, #0                   @ 02386D38 0050a0e3
    bl       sub_0238708C             @ 02386D3C d20000eb
    ldr      r0, [pc, #0x20]          @ 02386D40 20009fe5 | HW: KEYINPUT/KEYCNT
    ldrh     r1, [r0]                 @ 02386D44 b010d0e1 | HW: KEYINPUT/KEYCNT
    ldr      r0, [pc, #0x1c]          @ 02386D48 1c009fe5
    tst      r1, #0x80                @ 02386D4C 800011e3
    movne    r5, r4                   @ 02386D50 0450a011
    and      r1, r1, #0xb             @ 02386D54 0b1001e2
    orr      r1, r5, r1, lsl #10      @ 02386D58 011585e1
    strh     r1, [r0]                 @ 02386D5C b010c0e1
    pop      {r3, r4, r5, lr}         @ 02386D60 3840bde8
    bx       lr                       @ 02386D64 1eff2fe1
    .word    0x04000136          @ 02386D68 | HW: KEYINPUT/KEYCNT
    .word    0x02FFFFA8          @ 02386D6C

@ ======================================================================
@ thunk_02386D70  [arm]  addr=0x02386D70 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 5 known site(s)
@ ======================================================================
thunk_02386D70:
    .arm
    ldr      ip, [pc]                 @ 02386D70 00c09fe5
    bx       ip                       @ 02386D74 1cff2fe1
    .word    0x037FEA98          @ 02386D78

@ ======================================================================
@ sub_02386D7C  [arm]  addr=0x02386D7C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_02386D7C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02386D7C f0412de9
    bl       os_disable_irq           @ 02386D80 96feffeb
    ldr      r1, [pc, #0xb4]          @ 02386D84 b4109fe5
    mov      r4, r0                   @ 02386D88 0040a0e1
    ldrh     r0, [r1]                 @ 02386D8C b000d1e1
    cmp      r0, #0                   @ 02386D90 000050e3
    bne      loc_02386E30             @ 02386D94 2500001a
    ldr      r0, [pc, #0xa4]          @ 02386D98 a4009fe5
    mov      r2, #1                   @ 02386D9C 0120a0e3
    strh     r2, [r1]                 @ 02386DA0 b020c1e1
    mov      r2, #0                   @ 02386DA4 0020a0e3
    str      r2, [r0, #0x38c]         @ 02386DA8 8c2380e5
    ldr      r0, [pc, #0x94]          @ 02386DAC 94009fe5
    mov      r1, r2                   @ 02386DB0 0210a0e1

@ ======================================================================
@ ipc_02386DB4  [arm]  addr=0x02386DB4 size=0xA4  category=ipc
@   - Accesses hardware: IPC sync/FIFO
@   - Contains a loop
@   - Calls: ipc_02386DB4, irq_023840D4, sub_02383F30, irq_enable_mask, sub_02386844, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02386DB4:
    .arm
    str      r1, [r0, r2, lsl #2]     @ 02386DB4 021180e7
    add      r2, r2, #1               @ 02386DB8 012082e2
    cmp      r2, #0x20                @ 02386DBC 200052e3
    blt      ipc_02386DB4             @ 02386DC0 fbffffba
    ldr      r1, [pc, #0x80]          @ 02386DC4 80109fe5
    ldr      r6, [pc, #0x80]          @ 02386DC8 80609fe5 | HW: IPC sync/FIFO
    mov      r5, #0x40000             @ 02386DCC 0157a0e3
    mov      r0, r5                   @ 02386DD0 0500a0e1
    strh     r1, [r6]                 @ 02386DD4 b010c6e1 | HW: IPC sync/FIFO
    bl       irq_023840D4             @ 02386DD8 bdf4ffeb
    ldr      r1, [pc, #0x70]          @ 02386DDC 70109fe5
    mov      r0, r5                   @ 02386DE0 0500a0e1
    bl       sub_02383F30             @ 02386DE4 51f4ffeb
    mov      r0, r5                   @ 02386DE8 0500a0e1
    bl       irq_enable_mask          @ 02386DEC 9bf4ffeb
    mov      r5, #8                   @ 02386DF0 0850a0e3
    sub      r8, r6, #4               @ 02386DF4 048046e2
    mov      r6, r5                   @ 02386DF8 0560a0e1
    mov      r7, #0x3e8               @ 02386DFC fa7fa0e3
    b        loc_02386E28             @ 02386E00 080000ea
loc_02386E04:
    lsl      r0, r5, #8               @ 02386E04 0504a0e1
    strh     r0, [r8]                 @ 02386E08 b000c8e1
    mov      r0, r7                   @ 02386E0C 0700a0e1
    bl       sub_02386844             @ 02386E10 8bfeffeb
    ldrh     r0, [r8]                 @ 02386E14 b000d8e1
    and      r0, r0, #0xf             @ 02386E18 0f0000e2
    cmp      r0, r5                   @ 02386E1C 050050e1
    movne    r5, r6                   @ 02386E20 0650a011
    sub      r5, r5, #1               @ 02386E24 015045e2
loc_02386E28:
    cmp      r5, #0                   @ 02386E28 000055e3
    bge      loc_02386E04             @ 02386E2C f4ffffaa
loc_02386E30:
    mov      r0, r4                   @ 02386E30 0400a0e1
    bl       os_restore_irq           @ 02386E34 6efeffeb
    pop      {r4, r5, r6, r7, r8, lr} @ 02386E38 f041bde8
    bx       lr                       @ 02386E3C 1eff2fe1
    .word    0x03807F58          @ 02386E40
    .word    0x02FFFC00          @ 02386E44
    .word    0x03807F5C          @ 02386E48
    .word    0x0000C408          @ 02386E4C
    .word    0x04000184          @ 02386E50 | HW: IPC sync/FIFO
    .word    0x037FEC74          @ 02386E54

@ ======================================================================
@ sub_02386E58  [arm]  addr=0x02386E58 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 5 known site(s)
@ ======================================================================
sub_02386E58:
    .arm
    push     {r3, r4, r5, lr}         @ 02386E58 38402de9
    mov      r4, r0                   @ 02386E5C 0040a0e1
    mov      r5, r1                   @ 02386E60 0150a0e1
    bl       os_disable_irq           @ 02386E64 5dfeffeb
    ldr      r1, [pc, #0x2c]          @ 02386E68 2c109fe5
    ldr      r3, [pc, #0x2c]          @ 02386E6C 2c309fe5
    str      r5, [r1, r4, lsl #2]     @ 02386E70 045181e7
    ldr      r2, [r3, #0x38c]         @ 02386E74 8c2393e5
    mov      r1, #1                   @ 02386E78 0110a0e3
    cmp      r5, #0                   @ 02386E7C 000055e3
    orrne    r1, r2, r1, lsl r4       @ 02386E80 11148211
    mvneq    r1, r1, lsl r4           @ 02386E84 1114e001
    andeq    r1, r2, r1               @ 02386E88 01100200
    str      r1, [r3, #0x38c]         @ 02386E8C 8c1383e5
    bl       os_restore_irq           @ 02386E90 57feffeb
    pop      {r3, r4, r5, lr}         @ 02386E94 3840bde8
    bx       lr                       @ 02386E98 1eff2fe1
    .word    0x03807F5C          @ 02386E9C
    .word    0x02FFFC00          @ 02386EA0

@ ======================================================================
@ sub_02386EA4  [arm]  addr=0x02386EA4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02386EA4:
    .arm
    ldr      r2, [pc, #0x18]          @ 02386EA4 18209fe5
    mov      r3, #1                   @ 02386EA8 0130a0e3
    add      r1, r2, r1, lsl #2       @ 02386EAC 011182e0
    ldr      r1, [r1, #0x388]         @ 02386EB0 881391e5
    tst      r1, r3, lsl r0           @ 02386EB4 130011e1
    moveq    r3, #0                   @ 02386EB8 0030a003
    mov      r0, r3                   @ 02386EBC 0300a0e1
    bx       lr                       @ 02386EC0 1eff2fe1
    .word    0x02FFFC00          @ 02386EC4

@ ======================================================================
@ ipc_02386EC8  [arm]  addr=0x02386EC8 size=0x34  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: ipc_02386EFC
@   - Called from 14 known site(s)
@ ======================================================================
ipc_02386EC8:
    .arm
    push     {r3, lr}                 @ 02386EC8 08402de9
    ldr      r3, [sp]                 @ 02386ECC 00309de5
    and      r0, r0, #0x1f            @ 02386ED0 1f0000e2
    bic      r3, r3, #0x1f            @ 02386ED4 1f30c3e3
    orr      r0, r3, r0               @ 02386ED8 000083e1
    bic      r3, r0, #0x20            @ 02386EDC 2030c0e3
    lsl      r0, r2, #0x1f            @ 02386EE0 820fa0e1
    orr      r0, r3, r0, lsr #26      @ 02386EE4 200d83e1
    and      r0, r0, #0x3f            @ 02386EE8 3f0000e2
    orr      r0, r0, r1, lsl #6       @ 02386EEC 010380e1
    bl       ipc_02386EFC             @ 02386EF0 010000eb
    pop      {r3, lr}                 @ 02386EF4 0840bde8
    bx       lr                       @ 02386EF8 1eff2fe1

@ ======================================================================
@ ipc_02386EFC  [arm]  addr=0x02386EFC size=0x5C  category=ipc
@   - Accesses hardware: IPC sync/FIFO
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
ipc_02386EFC:
    .arm
    push     {r3, r4, r5, lr}         @ 02386EFC 38402de9
    ldr      r4, [pc, #0x4c]          @ 02386F00 4c409fe5 | HW: IPC sync/FIFO
    mov      r5, r0                   @ 02386F04 0050a0e1
    ldrh     r0, [r4]                 @ 02386F08 b000d4e1 | HW: IPC sync/FIFO
    tst      r0, #0x4000              @ 02386F0C 010910e3
    ldrhne   r1, [r4]                 @ 02386F10 b010d411 | HW: IPC sync/FIFO
    mvnne    r0, #0                   @ 02386F14 0000e013
    orrne    r1, r1, #0xc000          @ 02386F18 03198113
    strhne   r1, [r4]                 @ 02386F1C b010c411 | HW: IPC sync/FIFO
    bne      loc_02386F4C             @ 02386F20 0900001a
    bl       os_disable_irq           @ 02386F24 2dfeffeb
    ldrh     r1, [r4]                 @ 02386F28 b010d4e1 | HW: IPC sync/FIFO
    tst      r1, #2                   @ 02386F2C 020011e3
    beq      loc_02386F40             @ 02386F30 0200000a
    bl       os_restore_irq           @ 02386F34 2efeffeb
    mvn      r0, #1                   @ 02386F38 0100e0e3
    b        loc_02386F4C             @ 02386F3C 020000ea
loc_02386F40:
    str      r5, [r4, #4]             @ 02386F40 045084e5 | HW: IPC sync/FIFO
    bl       os_restore_irq           @ 02386F44 2afeffeb
    mov      r0, #0                   @ 02386F48 0000a0e3
loc_02386F4C:
    pop      {r3, r4, r5, lr}         @ 02386F4C 3840bde8
    bx       lr                       @ 02386F50 1eff2fe1
    .word    0x04000184          @ 02386F54 | HW: IPC sync/FIFO

@ ======================================================================
@ ipc_02386F58  [arm]  addr=0x02386F58 size=0x114  category=ipc
@   - Accesses hardware: IPC FIFO receive; IPC sync/FIFO
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, ipc_02386EFC
@   - Called from 0 known site(s)
@ ======================================================================
ipc_02386F58:
    .arm
    push     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02386F58 fc472de9
    ldr      r6, [sp]                 @ 02386F5C 00609de5
    mvn      r8, #3                   @ 02386F60 0380e0e3
    ldr      r4, [pc, #0xb4]          @ 02386F64 b4409fe5
    ldr      sb, [pc, #0xb4]          @ 02386F68 b4909fe5 | HW: IPC sync/FIFO
    add      sl, r8, #1               @ 02386F6C 01a088e2
    mov      r7, #0x4100000           @ 02386F70 4176a0e3 | HW: IPC FIFO receive
    mov      r5, #0                   @ 02386F74 0050a0e3
loc_02386F78:
    ldrh     r0, [sb]                 @ 02386F78 b000d9e1 | HW: IPC sync/FIFO
    tst      r0, #0x4000              @ 02386F7C 010910e3
    ldrhne   r0, [sb]                 @ 02386F80 b000d911 | HW: IPC sync/FIFO
    addne    r1, r8, #1               @ 02386F84 01108812
    orrne    r0, r0, #0xc000          @ 02386F88 03098013
    strhne   r0, [sb]                 @ 02386F8C b000c911 | HW: IPC sync/FIFO
    bne      loc_02386FBC             @ 02386F90 0900001a
    bl       os_disable_irq           @ 02386F94 11feffeb
    ldrh     r1, [sb]                 @ 02386F98 b010d9e1 | HW: IPC sync/FIFO
    tst      r1, #0x100               @ 02386F9C 010c11e3
    beq      loc_02386FB0             @ 02386FA0 0200000a
    bl       os_restore_irq           @ 02386FA4 12feffeb
    mov      r1, r8                   @ 02386FA8 0810a0e1
    b        loc_02386FBC             @ 02386FAC 020000ea
loc_02386FB0:
    ldr      r6, [r7]                 @ 02386FB0 006097e5 | HW: IPC FIFO receive
    bl       os_restore_irq           @ 02386FB4 0efeffeb
    mov      r1, r5                   @ 02386FB8 0510a0e1
loc_02386FBC:
    cmp      r1, r8                   @ 02386FBC 080051e1
    beq      loc_02387018             @ 02386FC0 1400000a
    cmp      r1, sl                   @ 02386FC4 0a0051e1
    beq      loc_02386F78             @ 02386FC8 eaffff0a
    lsl      r0, r6, #0x1b            @ 02386FCC 860da0e1
    lsrs     r0, r0, #0x1b            @ 02386FD0 a00db0e1
    beq      loc_02386F78             @ 02386FD4 e7ffff0a
    ldr      r3, [r4, r0, lsl #2]     @ 02386FD8 003194e7
    cmp      r3, #0                   @ 02386FDC 000053e3
    beq      loc_02386FFC             @ 02386FE0 0500000a
    lsl      r2, r6, #0x1a            @ 02386FE4 062da0e1
    lsr      r1, r6, #6               @ 02386FE8 2613a0e1
    lsr      r2, r2, #0x1f            @ 02386FEC a22fa0e1
    mov      lr, pc                   @ 02386FF0 0fe0a0e1
    bx       r3                       @ 02386FF4 13ff2fe1
    .word    0xEAFFFFDE          @ 02386FF8
loc_02386FFC:
    lsl      r0, r6, #0x1a            @ 02386FFC 060da0e1
    lsrs     r0, r0, #0x1f            @ 02387000 a00fb0e1
    bne      loc_02386F78             @ 02387004 dbffff1a
    orr      r6, r6, #0x20            @ 02387008 206086e3
    mov      r0, r6                   @ 0238700C 0600a0e1
    bl       ipc_02386EFC             @ 02387010 b9ffffeb
    b        loc_02386F78             @ 02387014 d7ffffea
loc_02387018:
    pop      {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02387018 fc47bde8
    bx       lr                       @ 0238701C 1eff2fe1
    .word    0x03807F5C          @ 02387020
    .word    0x04000184          @ 02387024 | HW: IPC sync/FIFO
    .word    0xE59F1030          @ 02387028
    .word    0xE59F2030          @ 0238702C
    .word    0xE00110A0          @ 02387030
    .word    0xE0401001          @ 02387034
    .word    0xE59F0028          @ 02387038
    .word    0xE0013002          @ 0238703C
    .word    0xE0021121          @ 02387040
    .word    0xE0831001          @ 02387044
    .word    0xE0811221          @ 02387048
    .word    0xE0010000          @ 0238704C
    .word    0xE0800420          @ 02387050
    .word    0xE0800820          @ 02387054
    .word    0xE20000FF          @ 02387058
    .word    0xE12FFF1E          @ 0238705C
    .word    0x55555555          @ 02387060
    .word    0x33333333          @ 02387064
    .word    0x0F0F0F0F          @ 02387068

@ ======================================================================
@ input_0238706C  [arm]  addr=0x0238706C size=0x20  category=input
@   - Accesses hardware: KEYINPUT/KEYCNT
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
input_0238706C:
    .arm
    ldr      r2, [pc, #0x14]          @ 0238706C 14209fe5 | HW: KEYINPUT/KEYCNT
    mvn      r3, r0                   @ 02387070 0030e0e1
    ldrh     r0, [r2]                 @ 02387074 b000d2e1 | HW: KEYINPUT/KEYCNT
    and      r0, r3, r0               @ 02387078 000003e0
    orr      r0, r1, r0               @ 0238707C 000081e1
    strh     r0, [r2]                 @ 02387080 b000c2e1 | HW: KEYINPUT/KEYCNT
    bx       lr                       @ 02387084 1eff2fe1
    .word    0x04000134          @ 02387088 | HW: KEYINPUT/KEYCNT

@ ======================================================================
@ sub_0238708C  [arm]  addr=0x0238708C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0238708C:
    .arm
    ldr      ip, [pc, #0xc]           @ 0238708C 0cc09fe5
    lsl      r0, r0, #0x10            @ 02387090 0008a0e1
    lsr      r1, r0, #0x10            @ 02387094 2018a0e1
    mov      r0, #0xc000              @ 02387098 0309a0e3
    bx       ip                       @ 0238709C 1cff2fe1
    .word    0x037FED88          @ 023870A0

@ ======================================================================
@ gx3d_023870A4  [arm]  addr=0x023870A4 size=0x18  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_023870A4:
    .arm
    ldr      r1, [pc, #0xc]           @ 023870A4 0c109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldrb     r0, [r1]                 @ 023870A8 0000d1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    orr      r0, r0, #0x80            @ 023870AC 800080e3
    strb     r0, [r1]                 @ 023870B0 0000c1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    bx       lr                       @ 023870B4 1eff2fe1
    .word    0x04000501          @ 023870B8 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ gx3d_023870BC  [arm]  addr=0x023870BC size=0x1C  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_023870BC:
    .arm
    push     {r3, r4, r5, lr}         @ 023870BC 38402de9
    ldr      r1, [pc, #0x40]          @ 023870C0 40109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r5, #0                   @ 023870C4 0050a0e3
    ldrb     r0, [r1]                 @ 023870C8 0000d1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    and      r0, r0, #0x7f            @ 023870CC 7f0000e2
    strb     r0, [r1]                 @ 023870D0 0000c1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r4, #1                   @ 023870D4 0140a0e3

@ ======================================================================
@ gx3d_023870D8  [arm]  addr=0x023870D8 size=0x38  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: sub_02387430, gx3d_023870D8
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_023870D8:
    .arm
    mov      r0, r5                   @ 023870D8 0500a0e1
    mov      r1, r4                   @ 023870DC 0410a0e1
    bl       sub_02387430             @ 023870E0 d20000eb
    add      r5, r5, #1               @ 023870E4 015085e2
    cmp      r5, #0x10                @ 023870E8 100055e3
    blt      gx3d_023870D8            @ 023870EC f9ffffba
    ldr      r0, [pc, #0x14]          @ 023870F0 14009fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r1, #0                   @ 023870F4 0010a0e3
    strb     r1, [r0]                 @ 023870F8 0010c0e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    strb     r1, [r0, #1]             @ 023870FC 0110c0e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    pop      {r3, r4, r5, lr}         @ 02387100 3840bde8
    bx       lr                       @ 02387104 1eff2fe1
    .word    0x04000501          @ 02387108 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x04000508          @ 0238710C | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ gx3d_02387110  [arm]  addr=0x02387110 size=0x54  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT); POSTFLG/POWCNT
@   - Calls: thunk_02387164, sub_02386844, spi_0238B98C
@   - Called from 3 known site(s)
@ ======================================================================
gx3d_02387110:
    .arm
    push     {r3, lr}                 @ 02387110 08402de9
    ldr      r2, [pc, #0x3c]          @ 02387114 3c209fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r0, #0x80                @ 02387118 8000a0e3
    ldrb     r1, [r2]                 @ 0238711C 0010d2e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    and      r1, r1, #0x7f            @ 02387120 7f1001e2
    strb     r1, [r2]                 @ 02387124 0010c2e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    bl       thunk_02387164           @ 02387128 0d0000eb
    mov      r0, #0x40000             @ 0238712C 0107a0e3
    bl       sub_02386844             @ 02387130 c3fdffeb
    mov      r0, #0                   @ 02387134 0000a0e3
    bl       spi_0238B98C             @ 02387138 131200eb
    ldr      r2, [pc, #0x18]          @ 0238713C 18209fe5 | HW: POSTFLG/POWCNT
    ldr      r0, [pc, #0x18]          @ 02387140 18009fe5
    ldrh     r1, [r2]                 @ 02387144 b010d2e1 | HW: POSTFLG/POWCNT
    and      r0, r1, r0               @ 02387148 000001e0
    strh     r0, [r2]                 @ 0238714C b000c2e1 | HW: POSTFLG/POWCNT
    pop      {r3, lr}                 @ 02387150 0840bde8
    bx       lr                       @ 02387154 1eff2fe1
    .word    0x04000501          @ 02387158 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x04000304          @ 0238715C | HW: POSTFLG/POWCNT
    .word    0x0000FFFE          @ 02387160

@ ======================================================================
@ thunk_02387164  [arm]  addr=0x02387164 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02387164:
    .arm
    ldr      ip, [pc]                 @ 02387164 00c09fe5
    bx       ip                       @ 02387168 1cff2fe1
    .word    0x037FB2EF          @ 0238716C

@ ======================================================================
@ power_02387170  [arm]  addr=0x02387170 size=0x50  category=power
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT); POSTFLG/POWCNT
@   - Calls: spi_0238B98C, thunk_023871C0, sub_02386844
@   - Called from 1 known site(s)
@ ======================================================================
power_02387170:
    .arm
    push     {r3, lr}                 @ 02387170 08402de9
    ldr      r2, [pc, #0x38]          @ 02387174 38209fe5 | HW: POSTFLG/POWCNT
    mov      r0, #1                   @ 02387178 0100a0e3
    ldrh     r1, [r2]                 @ 0238717C b010d2e1 | HW: POSTFLG/POWCNT
    orr      r1, r1, #1               @ 02387180 011081e3
    strh     r1, [r2]                 @ 02387184 b010c2e1 | HW: POSTFLG/POWCNT
    bl       spi_0238B98C             @ 02387188 ff1100eb
    mov      r0, #0x100               @ 0238718C 010ca0e3
    bl       thunk_023871C0           @ 02387190 0a0000eb
    ldr      r0, [pc, #0x1c]          @ 02387194 1c009fe5
    bl       sub_02386844             @ 02387198 a9fdffeb
    ldr      r1, [pc, #0x18]          @ 0238719C 18109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldrb     r0, [r1]                 @ 023871A0 0000d1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    orr      r0, r0, #0x80            @ 023871A4 800080e3
    strb     r0, [r1]                 @ 023871A8 0000c1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    pop      {r3, lr}                 @ 023871AC 0840bde8
    bx       lr                       @ 023871B0 1eff2fe1
    .word    0x04000304          @ 023871B4 | HW: POSTFLG/POWCNT
    .word    0x0007AB80          @ 023871B8
    .word    0x04000501          @ 023871BC | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ thunk_023871C0  [arm]  addr=0x023871C0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023871C0:
    .arm
    ldr      ip, [pc]                 @ 023871C0 00c09fe5
    bx       ip                       @ 023871C4 1cff2fe1
    .word    0x037FB2E7          @ 023871C8

@ ======================================================================
@ thunk_023871CC  [arm]  addr=0x023871CC size=0x10  category=gx3d
@   - Thunk/veneer: forwards control to another routine
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023871CC:
    .arm
    ldr      r1, [pc, #4]             @ 023871CC 04109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    strb     r0, [r1]                 @ 023871D0 0000c1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    bx       lr                       @ 023871D4 1eff2fe1
    .word    0x04000500          @ 023871D8 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ gx3d_023871DC  [arm]  addr=0x023871DC size=0x38  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_023871DC:
    .arm
    ldr      ip, [pc, #0x2c]          @ 023871DC 2cc09fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r3, r3, #5               @ 023871E0 8332a0e1
    ldrb     ip, [ip]                 @ 023871E4 00c0dce5
    tst      ip, #0x80                @ 023871E8 80001ce3
    movne    ip, #1                   @ 023871EC 01c0a013
    moveq    ip, #0                   @ 023871F0 00c0a003
    orr      r3, r3, ip, lsl #7       @ 023871F4 8c3383e1
    orr      r2, r3, r2, lsl #4       @ 023871F8 022283e1
    orr      r2, r2, r1, lsl #2       @ 023871FC 012182e1
    ldr      r1, [pc, #8]             @ 02387200 08109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    orr      r0, r0, r2               @ 02387204 020080e1
    strb     r0, [r1]                 @ 02387208 0000c1e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    bx       lr                       @ 0238720C 1eff2fe1
    .word    0x04000501          @ 02387210 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ sub_02387214  [arm]  addr=0x02387214 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02387280, sub_02387650
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387214:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02387214 f0412de9
    ldr      r4, [pc, #0xac]          @ 02387218 ac409fe5
    mov      r8, r1                   @ 0238721C 0180a0e1
    ldr      lr, [r4]                 @ 02387220 00e094e5
    ldr      r1, [pc, #0xa4]          @ 02387224 a4109fe5
    mov      r7, r2                   @ 02387228 0270a0e1
    ldr      r5, [sp, #0x2c]          @ 0238722C 2c509de5
    ldr      r4, [pc, #0x9c]          @ 02387230 9c409fe5
    ldr      ip, [sp, #0x20]          @ 02387234 20c09de5
    ldr      r2, [pc, #0x98]          @ 02387238 98209fe5
    strb     r5, [r4, r0]             @ 0238723C 0050c4e7
    cmp      lr, #0                   @ 02387240 00005ee3
    ldr      r1, [r1]                 @ 02387244 001091e5
    movge    r5, lr                   @ 02387248 0e50a0a1
    mov      r6, r3                   @ 0238724C 0360a0e1
    lsl      r4, r0, #4               @ 02387250 0042a0e1
    strb     ip, [r2, r0]             @ 02387254 00c0c2e7
    cmp      r1, #0                   @ 02387258 000051e3
    ble      sub_02387280             @ 0238725C 070000da
    ldr      r1, [pc, #0x74]          @ 02387260 74109fe5
    mov      r2, #1                   @ 02387264 0120a0e3
    tst      r1, r2, lsl r0           @ 02387268 120011e1
    beq      sub_02387280             @ 0238726C 0300000a
    mov      r0, ip                   @ 02387270 0c00a0e1
    mov      r1, r5                   @ 02387274 0510a0e1
    bl       sub_02387650             @ 02387278 f40000eb
    mov      ip, r0                   @ 0238727C 00c0a0e1

@ ======================================================================
@ sub_02387280  [arm]  addr=0x02387280 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387280:
    .arm
    ldr      r2, [sp, #0x24]          @ 02387280 24209de5
    lsl      r0, r6, #0x1b            @ 02387284 860da0e1
    orr      r0, r0, r7, lsl #29      @ 02387288 870e80e1
    orr      r1, r0, r5, lsl #16      @ 0238728C 051880e1
    ldr      r0, [sp, #0x28]          @ 02387290 28009de5
    orr      r2, r1, r2, lsl #8       @ 02387294 022481e1
    add      r1, r4, #0x4000000       @ 02387298 011384e2
    orr      r2, ip, r2               @ 0238729C 02208ce1
    str      r2, [r1, #0x400]         @ 023872A0 002481e5
    ldr      r3, [sp, #0x18]          @ 023872A4 18309de5
    rsb      r2, r0, #0x10000         @ 023872A8 012860e2
    add      r0, r1, #0x400           @ 023872AC 010b81e2
    strh     r2, [r0, #8]             @ 023872B0 b820c0e1
    ldr      r2, [sp, #0x1c]          @ 023872B4 1c209de5
    strh     r3, [r0, #0xa]           @ 023872B8 ba30c0e1
    str      r2, [r1, #0x40c]         @ 023872BC 0c2481e5
    str      r8, [r1, #0x404]         @ 023872C0 048481e5
    pop      {r4, r5, r6, r7, r8, lr} @ 023872C4 f041bde8
    bx       lr                       @ 023872C8 1eff2fe1
    .word    0x03807B3C          @ 023872CC
    .word    0x03807FDC          @ 023872D0
    .word    0x03807FE0          @ 023872D4
    .word    0x03807FF0          @ 023872D8
    .word    0x0000FFF5          @ 023872DC

@ ======================================================================
@ sub_023872E0  [arm]  addr=0x023872E0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02387344, sub_02387650
@   - Called from 1 known site(s)
@ ======================================================================
sub_023872E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 023872E0 f8402de9
    ldr      r4, [pc, #0x8c]          @ 023872E4 8c409fe5
    mov      r7, r1                   @ 023872E8 0170a0e1
    ldr      ip, [r4]                 @ 023872EC 00c094e5
    ldr      r1, [pc, #0x84]          @ 023872F0 84109fe5
    mov      r6, r3                   @ 023872F4 0360a0e1
    ldr      r3, [pc, #0x80]          @ 023872F8 80309fe5
    ldr      r5, [sp, #0x1c]          @ 023872FC 1c509de5
    ldr      r4, [pc, #0x7c]          @ 02387300 7c409fe5
    ldr      r1, [r1]                 @ 02387304 001091e5
    strb     r5, [r4, r0]             @ 02387308 0050c4e7
    cmp      ip, #0                   @ 0238730C 00005ce3
    movge    r5, ip                   @ 02387310 0c50a0a1
    lsl      r4, r0, #4               @ 02387314 0042a0e1
    strb     r2, [r3, r0]             @ 02387318 0020c3e7
    cmp      r1, #0                   @ 0238731C 000051e3
    ble      sub_02387344             @ 02387320 070000da
    ldr      r1, [pc, #0x5c]          @ 02387324 5c109fe5
    mov      r3, #1                   @ 02387328 0130a0e3
    tst      r1, r3, lsl r0           @ 0238732C 130011e1
    beq      sub_02387344             @ 02387330 0300000a
    mov      r0, r2                   @ 02387334 0200a0e1
    mov      r1, r5                   @ 02387338 0510a0e1
    bl       sub_02387650             @ 0238733C c30000eb
    mov      r2, r0                   @ 02387340 0020a0e1

@ ======================================================================
@ sub_02387344  [arm]  addr=0x02387344 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387344:
    .arm
    lsl      r0, r7, #0x18            @ 02387344 070ca0e1
    orr      r0, r0, #0x60000000      @ 02387348 060280e3
    orr      r0, r0, r5, lsl #16      @ 0238734C 050880e1
    ldr      r1, [sp, #0x18]          @ 02387350 18109de5
    orr      r3, r0, r6, lsl #8       @ 02387354 063480e1
    add      r0, r4, #0x4000000       @ 02387358 010384e2
    orr      r2, r2, r3               @ 0238735C 032082e1
    str      r2, [r0, #0x400]         @ 02387360 002480e5
    rsb      r1, r1, #0x10000         @ 02387364 011861e2
    add      r0, r0, #0x400           @ 02387368 010b80e2
    strh     r1, [r0, #8]             @ 0238736C b810c0e1
    pop      {r3, r4, r5, r6, r7, lr} @ 02387370 f840bde8
    bx       lr                       @ 02387374 1eff2fe1
    .word    0x03807B3C          @ 02387378
    .word    0x03807FDC          @ 0238737C
    .word    0x03807FF0          @ 02387380
    .word    0x03807FE0          @ 02387384
    .word    0x0000FFF5          @ 02387388

@ ======================================================================
@ sub_0238738C  [arm]  addr=0x0238738C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023873F0, sub_02387650
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238738C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0238738C f8402de9
    ldr      r4, [pc, #0x84]          @ 02387390 84409fe5
    mov      r7, r2                   @ 02387394 0270a0e1
    ldr      ip, [r4]                 @ 02387398 00c094e5
    ldr      r2, [pc, #0x7c]          @ 0238739C 7c209fe5
    mov      r6, r3                   @ 023873A0 0360a0e1
    ldr      r3, [pc, #0x78]          @ 023873A4 78309fe5
    ldr      r5, [sp, #0x18]          @ 023873A8 18509de5
    ldr      r4, [pc, #0x74]          @ 023873AC 74409fe5
    ldr      r2, [r2]                 @ 023873B0 002092e5
    strb     r5, [r4, r0]             @ 023873B4 0050c4e7
    cmp      ip, #0                   @ 023873B8 00005ce3
    movge    r5, ip                   @ 023873BC 0c50a0a1
    lsl      r4, r0, #4               @ 023873C0 0042a0e1
    strb     r1, [r3, r0]             @ 023873C4 0010c3e7
    cmp      r2, #0                   @ 023873C8 000052e3
    ble      sub_023873F0             @ 023873CC 070000da
    ldr      r2, [pc, #0x54]          @ 023873D0 54209fe5
    mov      r3, #1                   @ 023873D4 0130a0e3
    tst      r2, r3, lsl r0           @ 023873D8 130012e1
    beq      sub_023873F0             @ 023873DC 0300000a
    mov      r0, r1                   @ 023873E0 0100a0e1
    mov      r1, r5                   @ 023873E4 0510a0e1
    bl       sub_02387650             @ 023873E8 980000eb
    mov      r1, r0                   @ 023873EC 0010a0e1

@ ======================================================================
@ sub_023873F0  [arm]  addr=0x023873F0 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023873F0:
    .arm
    lsl      r0, r5, #0x10            @ 023873F0 0508a0e1
    orr      r0, r0, #0x60000000      @ 023873F4 060280e3
    orr      r2, r0, r7, lsl #8       @ 023873F8 072480e1
    add      r0, r4, #0x4000000       @ 023873FC 010384e2
    orr      r1, r1, r2               @ 02387400 021081e1
    str      r1, [r0, #0x400]         @ 02387404 001480e5
    rsb      r1, r6, #0x10000         @ 02387408 011866e2
    add      r0, r0, #0x400           @ 0238740C 010b80e2
    strh     r1, [r0, #8]             @ 02387410 b810c0e1
    pop      {r3, r4, r5, r6, r7, lr} @ 02387414 f840bde8
    bx       lr                       @ 02387418 1eff2fe1
    .word    0x03807B3C          @ 0238741C
    .word    0x03807FDC          @ 02387420
    .word    0x03807FF0          @ 02387424
    .word    0x03807FE0          @ 02387428
    .word    0x0000FFF5          @ 0238742C

@ ======================================================================
@ sub_02387430  [arm]  addr=0x02387430 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02387430:
    .arm
    lsl      r3, r0, #4               @ 02387430 0032a0e1
    add      r0, r3, #0x4000000       @ 02387434 010383e2
    ldr      r2, [r0, #0x400]         @ 02387438 002490e5
    add      r0, r3, #0x400           @ 0238743C 010b83e2
    tst      r1, #1                   @ 02387440 010011e3
    bic      r1, r2, #0x80000000      @ 02387444 0211c2e3
    add      r0, r0, #0x4000000       @ 02387448 010380e2
    orrne    r1, r1, #0x8000          @ 0238744C 02198113
    str      r1, [r0]                 @ 02387450 001080e5
    bx       lr                       @ 02387454 1eff2fe1

@ ======================================================================
@ sub_02387458  [arm]  addr=0x02387458 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023874A8, sub_02387650
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387458:
    .arm
    push     {r3, r4, r5, lr}         @ 02387458 38402de9
    ldr      r3, [pc, #0x60]          @ 0238745C 60309fe5
    ldr      ip, [pc, #0x60]          @ 02387460 60c09fe5
    ldr      r3, [r3]                 @ 02387464 003093e5
    mov      r5, r0                   @ 02387468 0050a0e1
    mov      r4, r2                   @ 0238746C 0240a0e1
    strb     r1, [ip, r5]             @ 02387470 0510cce7
    cmp      r3, #0                   @ 02387474 000053e3
    ble      sub_023874A8             @ 02387478 0a0000da
    ldr      r0, [pc, #0x48]          @ 0238747C 48009fe5
    mov      r2, #1                   @ 02387480 0120a0e3
    tst      r0, r2, lsl r5           @ 02387484 120510e1
    beq      sub_023874A8             @ 02387488 0600000a
    lsl      r0, r5, #4               @ 0238748C 0502a0e1
    add      r0, r0, #0x4000000       @ 02387490 010380e2
    ldrb     r2, [r0, #0x402]         @ 02387494 0224d0e5
    mov      r0, r1                   @ 02387498 0100a0e1
    mov      r1, r2                   @ 0238749C 0210a0e1
    bl       sub_02387650             @ 023874A0 6a0000eb
    mov      r1, r0                   @ 023874A4 0010a0e1

@ ======================================================================
@ sub_023874A8  [arm]  addr=0x023874A8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023874A8:
    .arm
    lsl      r0, r5, #4               @ 023874A8 0502a0e1
    add      r0, r0, #0x4000000       @ 023874AC 010380e2
    orr      r1, r1, r4, lsl #8       @ 023874B0 041481e1
    add      r0, r0, #0x400           @ 023874B4 010b80e2
    strh     r1, [r0]                 @ 023874B8 b010c0e1
    pop      {r3, r4, r5, lr}         @ 023874BC 3840bde8
    bx       lr                       @ 023874C0 1eff2fe1
    .word    0x03807FDC          @ 023874C4
    .word    0x03807FF0          @ 023874C8
    .word    0x0000FFF5          @ 023874CC

@ ======================================================================
@ sub_023874D0  [arm]  addr=0x023874D0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023874D0:
    .arm
    lsl      r0, r0, #4               @ 023874D0 0002a0e1
    add      r0, r0, #0x4000000       @ 023874D4 010380e2
    rsb      r1, r1, #0x10000         @ 023874D8 011861e2
    add      r0, r0, #0x400           @ 023874DC 010b80e2
    strh     r1, [r0, #8]             @ 023874E0 b810c0e1
    bx       lr                       @ 023874E4 1eff2fe1

@ ======================================================================
@ sub_023874E8  [arm]  addr=0x023874E8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02387544, sub_02387650
@   - Called from 1 known site(s)
@ ======================================================================
sub_023874E8:
    .arm
    push     {r4, lr}                 @ 023874E8 10402de9
    ldr      r2, [pc, #0x58]          @ 023874EC 58209fe5
    ldr      r3, [pc, #0x58]          @ 023874F0 58309fe5
    ldr      r2, [r2]                 @ 023874F4 002092e5
    strb     r1, [r3, r0]             @ 023874F8 0010c3e7
    cmp      r2, #0                   @ 023874FC 000052e3
    ldr      r3, [pc, #0x4c]          @ 02387500 4c309fe5
    lsl      r4, r0, #4               @ 02387504 0042a0e1
    movge    r1, r2                   @ 02387508 0210a0a1
    add      r2, r4, #0x4000000       @ 0238750C 012384e2
    strb     r1, [r2, #0x402]         @ 02387510 0214c2e5
    ldr      r2, [r3]                 @ 02387514 002093e5
    cmp      r2, #0                   @ 02387518 000052e3
    ble      thunk_02387544           @ 0238751C 080000da
    ldr      r2, [pc, #0x30]          @ 02387520 30209fe5
    mov      r3, #1                   @ 02387524 0130a0e3
    tst      r2, r3, lsl r0           @ 02387528 130012e1
    beq      thunk_02387544           @ 0238752C 0400000a
    ldr      r2, [pc, #0x24]          @ 02387530 24209fe5
    ldrb     r0, [r2, r0]             @ 02387534 0000d2e7
    bl       sub_02387650             @ 02387538 440000eb
    add      r1, r4, #0x4000000       @ 0238753C 011384e2
    strb     r0, [r1, #0x400]         @ 02387540 0004c1e5

@ ======================================================================
@ thunk_02387544  [arm]  addr=0x02387544 size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02387544:
    .arm
    pop      {r4, lr}                 @ 02387544 1040bde8
    bx       lr                       @ 02387548 1eff2fe1
    .word    0x03807B3C          @ 0238754C
    .word    0x03807FE0          @ 02387550
    .word    0x03807FDC          @ 02387554
    .word    0x0000FFF5          @ 02387558
    .word    0x03807FF0          @ 0238755C

@ ======================================================================
@ sub_02387560  [arm]  addr=0x02387560 size=0x90  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02387560:
    .arm
    lsl      r0, r0, #4               @ 02387560 0002a0e1
    add      r0, r0, #0x4000000       @ 02387564 010380e2
    ldrb     r0, [r0, #0x403]         @ 02387568 0304d0e5
    tst      r0, #0x80                @ 0238756C 800010e3
    movne    r0, #1                   @ 02387570 0100a013
    moveq    r0, #0                   @ 02387574 0000a003
    bx       lr                       @ 02387578 1eff2fe1
    .word    0xE59F1054          @ 0238757C
    .word    0xE3500000          @ 02387580
    .word    0xE5810000          @ 02387584
    .word    0xBA000008          @ 02387588
    .word    0xE3A02000          @ 0238758C
    .word    0xE20010FF          @ 02387590
    .word    0xE1A00202          @ 02387594
    .word    0xE2800301          @ 02387598
    .word    0xE2822001          @ 0238759C
    .word    0xE5C01402          @ 023875A0
    .word    0xE3520010          @ 023875A4
    .word    0xBAFFFFF9          @ 023875A8
    .word    0xE12FFF1E          @ 023875AC
    .word    0xE59F2024          @ 023875B0
    .word    0xE3A03000          @ 023875B4
    .word    0xE7D21003          @ 023875B8
    .word    0xE1A00203          @ 023875BC
    .word    0xE2800301          @ 023875C0
    .word    0xE2833001          @ 023875C4
    .word    0xE5C01402          @ 023875C8
    .word    0xE3530010          @ 023875CC
    .word    0xBAFFFFF8          @ 023875D0
    .word    0xE12FFF1E          @ 023875D4
    .word    0x03807B3C          @ 023875D8
    .word    0x03807FE0          @ 023875DC
    .word    0xE1A00200          @ 023875E0
    .word    0xE2800301          @ 023875E4
    .word    0xE5900400          @ 023875E8
    .word    0xE12FFF1E          @ 023875EC

@ ======================================================================
@ sub_023875F0  [arm]  addr=0x023875F0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_023875F0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 023875F0 f0412de9
    ldr      r1, [pc, #0x48]          @ 023875F4 48109fe5
    ldr      r5, [pc, #0x48]          @ 023875F8 48509fe5
    ldr      r4, [pc, #0x48]          @ 023875FC 48409fe5
    str      r0, [r1]                 @ 02387600 000081e5
    mov      r7, #0                   @ 02387604 0070a0e3
    mov      r6, #1                   @ 02387608 0160a0e3

@ ======================================================================
@ sub_0238760C  [arm]  addr=0x0238760C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02387650, sub_0238760C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238760C:
    .arm
    tst      r4, r6, lsl r7           @ 0238760C 160714e1
    beq      loc_02387630             @ 02387610 0600000a
    lsl      r8, r7, #4               @ 02387614 0782a0e1
    add      r0, r8, #0x4000000       @ 02387618 010388e2
    ldrb     r1, [r0, #0x402]         @ 0238761C 0214d0e5
    ldrb     r0, [r5, r7]             @ 02387620 0700d5e7
    bl       sub_02387650             @ 02387624 090000eb
    add      r1, r8, #0x4000000       @ 02387628 011388e2
    strb     r0, [r1, #0x400]         @ 0238762C 0004c1e5
loc_02387630:
    add      r7, r7, #1               @ 02387630 017087e2
    cmp      r7, #0x10                @ 02387634 100057e3
    blt      sub_0238760C             @ 02387638 f3ffffba
    pop      {r4, r5, r6, r7, r8, lr} @ 0238763C f041bde8
    bx       lr                       @ 02387640 1eff2fe1
    .word    0x03807FDC          @ 02387644
    .word    0x03807FF0          @ 02387648
    .word    0x0000FFF5          @ 0238764C

@ ======================================================================
@ sub_02387650  [arm]  addr=0x02387650 size=0x6C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02387650:
    .arm
    cmp      r1, #0x18                @ 02387650 180051e3
    bge      loc_02387680             @ 02387654 090000aa
    ldr      r2, [pc, #0x54]          @ 02387658 54209fe5
    add      r3, r1, #0x28            @ 0238765C 283081e2
    ldr      ip, [r2]                 @ 02387660 00c092e5
    ldr      r1, [pc, #0x4c]          @ 02387664 4c109fe5
    mul      r2, ip, r3               @ 02387668 9c0302e0
    sub      r1, r1, ip               @ 0238766C 0c1041e0
    add      r1, r2, r1, lsl #6       @ 02387670 011382e0
    mul      r1, r0, r1               @ 02387674 900101e0
    asr      r0, r1, #0x15            @ 02387678 c10aa0e1
    bx       lr                       @ 0238767C 1eff2fe1
loc_02387680:
    cmp      r1, #0x68                @ 02387680 680051e3
    bxle     lr                       @ 02387684 1eff2fd1
    ldr      r2, [pc, #0x24]          @ 02387688 24209fe5
    sub      r1, r1, #0x28            @ 0238768C 281041e2
    ldr      ip, [r2]                 @ 02387690 00c092e5
    rsb      r2, ip, #0               @ 02387694 00206ce2
    mul      r3, r2, r1               @ 02387698 920103e0
    add      r1, ip, #0xff            @ 0238769C ff108ce2
    add      r1, r1, #0x7f00          @ 023876A0 7f1c81e2
    add      r1, r3, r1, lsl #6       @ 023876A4 011383e0
    mul      r1, r0, r1               @ 023876A8 900101e0
    asr      r0, r1, #0x15            @ 023876AC c10aa0e1
    bx       lr                       @ 023876B0 1eff2fe1
    .word    0x03807FDC          @ 023876B4
    .word    0x00007FFF          @ 023876B8

@ ======================================================================
@ sub_023876BC  [arm]  addr=0x023876BC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023876BC:
    .arm
    push     {r4, r5, r6, lr}         @ 023876BC 70402de9
    mov      r4, #0                   @ 023876C0 0040a0e3
    mov      r6, r0                   @ 023876C4 0060a0e1
    rsb      r0, r1, #0               @ 023876C8 000061e2
    mov      r5, r4                   @ 023876CC 0450a0e1
    b        loc_023876DC             @ 023876D0 010000ea

@ ======================================================================
@ sub_023876D4  [arm]  addr=0x023876D4 size=0xC8  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_023876D4, thunk_023877D4, sub_0238779C
@   - Called from 1 known site(s)
@ ======================================================================
sub_023876D4:
    .arm
    sub      r5, r5, #1               @ 023876D4 015045e2
    add      r0, r0, #0x300           @ 023876D8 030c80e2
loc_023876DC:
    cmp      r0, #0                   @ 023876DC 000050e3
    blt      sub_023876D4             @ 023876E0 fbffffba
    b        loc_023876F0             @ 023876E4 010000ea
loc_023876E8:
    add      r5, r5, #1               @ 023876E8 015085e2
    sub      r0, r0, #0x300           @ 023876EC 030c40e2
loc_023876F0:
    cmp      r0, #0x300               @ 023876F0 030c50e3
    bge      loc_023876E8             @ 023876F4 fbffffaa
    bl       thunk_023877D4           @ 023876F8 350000eb
    adds     r3, r0, #0x10000         @ 023876FC 013890e2
    asr      r0, r6, #0x1f            @ 02387700 c60fa0e1
    umull    r2, r1, r3, r6           @ 02387704 932681e0
    mla      r1, r3, r0, r1           @ 02387708 931021e0
    adc      r3, r4, #0               @ 0238770C 0030a4e2
    sub      r0, r5, #0x10            @ 02387710 100045e2
    mla      r1, r3, r6, r1           @ 02387714 931621e0
    cmp      r0, #0                   @ 02387718 000050e3
    rsble    r3, r0, #0               @ 0238771C 003060d2
    mov      r5, #0x10000             @ 02387720 0158a0e3
    lsrle    r5, r2, r3               @ 02387724 3253a0d1
    rsble    r0, r3, #0x20            @ 02387728 200063d2
    orrle    r5, r5, r1, lsl r0       @ 0238772C 115085d1
    suble    r0, r3, #0x20            @ 02387730 200043d2
    lsrle    r3, r1, r3               @ 02387734 3133a0d1
    orrle    r5, r5, r1, lsr r0       @ 02387738 315085d1
    ble      sub_0238779C             @ 0238773C 160000da
    cmp      r0, #0x20                @ 02387740 200050e3
    bge      loc_02387794             @ 02387744 120000aa
    rsb      r6, r0, #0x20            @ 02387748 206060e2
    sub      ip, r4, #1               @ 0238774C 01c044e2
    lsl      lr, ip, r6               @ 02387750 1ce6a0e1
    rsb      r3, r6, #0x20            @ 02387754 203066e2
    orr      lr, lr, ip, lsr r3       @ 02387758 3ce38ee1
    sub      r3, r6, #0x20            @ 0238775C 203046e2
    orr      lr, lr, ip, lsl r3       @ 02387760 1ce38ee1
    and      r3, r1, lr               @ 02387764 0e3001e0
    and      ip, r2, ip, lsl r6       @ 02387768 1cc602e0
    cmp      r3, r4                   @ 0238776C 040053e1
    cmpeq    ip, r4                   @ 02387770 04005c01
    subne    r0, r5, #1               @ 02387774 01004512
    bne      loc_023877C8             @ 02387778 1200001a
    lsl      r3, r1, r0               @ 0238777C 1130a0e1
    orr      r3, r3, r2, lsr r6       @ 02387780 323683e1
    sub      r1, r0, #0x20            @ 02387784 201040e2
    lsl      r5, r2, r0               @ 02387788 1250a0e1
    orr      r3, r3, r2, lsl r1       @ 0238778C 123183e1
    b        sub_0238779C             @ 02387790 010000ea
loc_02387794:
    sub      r0, r5, #1               @ 02387794 010045e2
    b        loc_023877C8             @ 02387798 0a0000ea

@ ======================================================================
@ sub_0238779C  [arm]  addr=0x0238779C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023877C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238779C:
    .arm
    mov      r0, #0x10                @ 0238779C 1000a0e3
    cmp      r3, r4                   @ 023877A0 040053e1
    cmpeq    r5, #0x10                @ 023877A4 10005503
    movlo    r5, r0                   @ 023877A8 0050a031
    blo      sub_023877C0             @ 023877AC 0300003a
    ldr      r0, [pc, #0x18]          @ 023877B0 18009fe5
    cmp      r3, r4                   @ 023877B4 040053e1
    cmpeq    r5, r0                   @ 023877B8 00005501
    movhi    r5, r0                   @ 023877BC 0050a081

@ ======================================================================
@ sub_023877C0  [arm]  addr=0x023877C0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023877C0:
    .arm
    lsl      r0, r5, #0x10            @ 023877C0 0508a0e1
    lsr      r0, r0, #0x10            @ 023877C4 2008a0e1
loc_023877C8:
    pop      {r4, r5, r6, lr}         @ 023877C8 7040bde8
    bx       lr                       @ 023877CC 1eff2fe1
    .word    0x0000FFFF          @ 023877D0

@ ======================================================================
@ thunk_023877D4  [arm]  addr=0x023877D4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023877D4:
    .arm
    ldr      ip, [pc]                 @ 023877D4 00c09fe5
    bx       ip                       @ 023877D8 1cff2fe1
    .word    0x037FB331          @ 023877DC

@ ======================================================================
@ sub_023877E0  [arm]  addr=0x023877E0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02387800
@   - Called from 1 known site(s)
@ ======================================================================
sub_023877E0:
    .arm
    push     {r4, lr}                 @ 023877E0 10402de9
    ldr      r1, [pc, #0x64]          @ 023877E4 64109fe5
    mov      r4, r0                   @ 023877E8 0040a0e1
    cmp      r4, r1                   @ 023877EC 010054e1
    movlt    r4, r1                   @ 023877F0 0140a0b1
    blt      sub_02387800             @ 023877F4 010000ba
    cmp      r4, #0                   @ 023877F8 000054e3
    movgt    r4, #0                   @ 023877FC 0040a0c3

@ ======================================================================
@ sub_02387800  [arm]  addr=0x02387800 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02387854, sub_0238783C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387800:
    .arm
    add      r0, r4, #0xd3            @ 02387800 d30084e2
    add      r0, r0, #0x200           @ 02387804 020c80e2
    bl       thunk_02387854           @ 02387808 110000eb
    mvn      r2, #0xef                @ 0238780C ef20e0e3
    cmp      r4, r2                   @ 02387810 020054e1
    movlt    r1, #3                   @ 02387814 0310a0b3
    blt      sub_0238783C             @ 02387818 070000ba
    add      r1, r2, #0x78            @ 0238781C 781082e2
    cmp      r4, r1                   @ 02387820 010054e1
    movlt    r1, #2                   @ 02387824 0210a0b3
    blt      sub_0238783C             @ 02387828 030000ba
    add      r1, r2, #0xb4            @ 0238782C b41082e2
    cmp      r4, r1                   @ 02387830 010054e1
    movlt    r1, #1                   @ 02387834 0110a0b3
    movge    r1, #0                   @ 02387838 0010a0a3

@ ======================================================================
@ sub_0238783C  [arm]  addr=0x0238783C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238783C:
    .arm
    orr      r0, r0, r1, lsl #8       @ 0238783C 010480e1
    lsl      r0, r0, #0x10            @ 02387840 0008a0e1
    lsr      r0, r0, #0x10            @ 02387844 2008a0e1
    pop      {r4, lr}                 @ 02387848 1040bde8
    bx       lr                       @ 0238784C 1eff2fe1
    .word    0xFFFFFD2D          @ 02387850

@ ======================================================================
@ thunk_02387854  [arm]  addr=0x02387854 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02387854:
    .arm
    ldr      ip, [pc]                 @ 02387854 00c09fe5
    bx       ip                       @ 02387858 1cff2fe1
    .word    0x037FB349          @ 0238785C

@ ======================================================================
@ sub_02387860  [arm]  addr=0x02387860 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387860:
    .arm
    ldr      r1, [pc, #0x4c]          @ 02387860 4c109fe5
    cmp      r0, #0x20                @ 02387864 200050e3
    ldrsblt  r0, [r1, r0]             @ 02387868 d00091b1
    bxlt     lr                       @ 0238786C 1eff2fb1
    cmp      r0, #0x40                @ 02387870 400050e3
    rsblt    r0, r0, #0x40            @ 02387874 400060b2
    ldrsblt  r0, [r1, r0]             @ 02387878 d00091b1
    bxlt     lr                       @ 0238787C 1eff2fb1
    cmp      r0, #0x60                @ 02387880 600050e3
    sublt    r0, r0, #0x40            @ 02387884 400040b2
    ldrsblt  r0, [r1, r0]             @ 02387888 d00091b1
    rsblt    r0, r0, #0               @ 0238788C 000060b2
    lsllt    r0, r0, #0x18            @ 02387890 000ca0b1
    asrlt    r0, r0, #0x18            @ 02387894 400ca0b1
    subge    r0, r0, #0x60            @ 02387898 600040a2
    rsbge    r0, r0, #0x20            @ 0238789C 200060a2
    ldrsbge  r0, [r1, r0]             @ 023878A0 d00091a1
    rsbge    r0, r0, #0               @ 023878A4 000060a2
    lslge    r0, r0, #0x18            @ 023878A8 000ca0a1
    asrge    r0, r0, #0x18            @ 023878AC 400ca0a1
    bx       lr                       @ 023878B0 1eff2fe1
    .word    0x038076A8          @ 023878B4

@ ======================================================================
@ sub_023878B8  [arm]  addr=0x023878B8 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023878B8:
    .arm
    ldr      r2, [pc, #0x20]          @ 023878B8 20209fe5
    ldr      r0, [pc, #0x20]          @ 023878BC 20009fe5
    ldr      r3, [r2]                 @ 023878C0 003092e5
    ldr      r1, [pc, #0x1c]          @ 023878C4 1c109fe5
    mla      r1, r3, r0, r1           @ 023878C8 931021e0
    lsr      r0, r1, #0x10            @ 023878CC 2108a0e1
    lsl      r0, r0, #0x10            @ 023878D0 0008a0e1
    str      r1, [r2]                 @ 023878D4 001082e5
    lsr      r0, r0, #0x10            @ 023878D8 2008a0e1
    bx       lr                       @ 023878DC 1eff2fe1
    .word    0x03807B40          @ 023878E0
    .word    0x0019660D          @ 023878E4
    .word    0x3C6EF35F          @ 023878E8

@ ======================================================================
@ sub_023878EC  [arm]  addr=0x023878EC size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0238A72C, sub_023848B4, sub_02384BB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_023878EC:
    .arm
    push     {r1, r2, r3, r4, r5, lr} @ 023878EC 3e402de9
    ldr      r1, [pc, #0x4c]          @ 023878F0 4c109fe5
    mov      r5, r0                   @ 023878F4 0050a0e1
    ldr      r0, [r1]                 @ 023878F8 000091e5
    cmp      r0, #0                   @ 023878FC 000050e3
    bne      loc_0238793C             @ 02387900 0d00001a
    mov      r0, #1                   @ 02387904 0100a0e3
    str      r0, [r1]                 @ 02387908 000081e5
    bl       sub_0238A72C             @ 0238790C 860b00eb
    ldr      r4, [pc, #0x30]          @ 02387910 30409fe5
    mov      r0, #0x400               @ 02387914 010ba0e3
    str      r0, [sp]                 @ 02387918 00008de5
    ldr      r1, [pc, #0x28]          @ 0238791C 28109fe5
    ldr      r3, [pc, #0x28]          @ 02387920 28309fe5
    mov      r0, r4                   @ 02387924 0400a0e1
    mov      r2, #0                   @ 02387928 0020a0e3
    str      r5, [sp, #4]             @ 0238792C 04508de5
    bl       sub_023848B4             @ 02387930 dff3ffeb
    mov      r0, r4                   @ 02387934 0400a0e1
    bl       sub_02384BB0             @ 02387938 9cf4ffeb
loc_0238793C:
    pop      {r1, r2, r3, r4, r5, lr} @ 0238793C 3e40bde8
    bx       lr                       @ 02387940 1eff2fe1
    .word    0x03808000          @ 02387944
    .word    0x03808070          @ 02387948
    .word    0x037FF70C          @ 0238794C
    .word    0x03808514          @ 02387950

@ ======================================================================
@ timer_02387954  [arm]  addr=0x02387954 size=0x48  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02385D38, timer_02386068
@   - Called from 1 known site(s)
@ ======================================================================
timer_02387954:
    .arm
    push     {r1, r2, r3, lr}         @ 02387954 0e402de9
    bl       timer_02385D38           @ 02387958 f6f8ffeb
    ldr      r3, [pc, #0x2c]          @ 0238795C 2c309fe5
    adds     ip, r0, #0x10000         @ 02387960 01c890e2
    str      r3, [sp, #4]             @ 02387964 04308de5
    mov      lr, #0                   @ 02387968 00e0a0e3
    str      lr, [sp, #8]             @ 0238796C 08e08de5
    adc      r2, r1, #0               @ 02387970 0020a1e2
    ldr      r3, [pc, #0x18]          @ 02387974 18309fe5
    ldr      r0, [pc, #0x18]          @ 02387978 18009fe5
    mov      r1, ip                   @ 0238797C 0c10a0e1
    str      lr, [sp]                 @ 02387980 00e08de5
    bl       timer_02386068           @ 02387984 b7f9ffeb
    pop      {r1, r2, r3, lr}         @ 02387988 0e40bde8
    bx       lr                       @ 0238798C 1eff2fe1
    .word    0x037FF6F0          @ 02387990
    .word    0x00000AA8          @ 02387994
    .word    0x03808044          @ 02387998

@ ======================================================================
@ thunk_0238799C  [arm]  addr=0x0238799C size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238799C:
    .arm
    ldr      r0, [pc, #4]             @ 0238799C 04009fe5
    ldr      ip, [pc, #4]             @ 023879A0 04c09fe5
    bx       ip                       @ 023879A4 1cff2fe1
    .word    0x03808044          @ 023879A8
    .word    0x037FDDF8          @ 023879AC

@ ======================================================================
@ sub_023879B0  [arm]  addr=0x023879B0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023879B0:
    .arm
    ldr      r0, [pc, #0xc]           @ 023879B0 0c009fe5
    ldr      ip, [pc, #0xc]           @ 023879B4 0cc09fe5
    mov      r1, #2                   @ 023879B8 0210a0e3
    mov      r2, #0                   @ 023879BC 0020a0e3
    bx       ip                       @ 023879C0 1cff2fe1
    .word    0x03808024          @ 023879C4
    .word    0x037FCC30          @ 023879C8

@ ======================================================================
@ thunk_023879CC  [arm]  addr=0x023879CC size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_023879CC:
    .arm
    bx       lr                       @ 023879CC 1eff2fe1

@ ======================================================================
@ thunk_023879D0  [arm]  addr=0x023879D0 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_023879D0:
    .arm
    bx       lr                       @ 023879D0 1eff2fe1
    .word    0xE59F000C          @ 023879D4
    .word    0xE59FC00C          @ 023879D8
    .word    0xE3A01001          @ 023879DC
    .word    0xE3A02000          @ 023879E0
    .word    0xE12FFF1C          @ 023879E4
    .word    0x03808024          @ 023879E8
    .word    0x037FCC30          @ 023879EC

@ ======================================================================
@ sub_023879F0  [arm]  addr=0x023879F0 size=0xE4  category=unknown
@   - Contains a loop
@   - Calls: sub_02384EEC, sub_02385EC8, sub_02387B3C, sub_02388880, sub_0238A528, gx3d_023870A4, gx3d_023871DC, thunk_023871CC ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_023879F0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 023879F0 f0412de9
    sub      sp, sp, #0x10            @ 023879F4 10d04de2
    ldr      r4, [pc, #0xc4]          @ 023879F8 c4409fe5
    mov      r6, #8                   @ 023879FC 0860a0e3
    ldr      r1, [pc, #0xc0]          @ 02387A00 c0109fe5
    mov      r0, r4                   @ 02387A04 0400a0e1
    mov      r2, r6                   @ 02387A08 0620a0e1
    bl       sub_02384EEC             @ 02387A0C 36f5ffeb
    ldr      r5, [pc, #0xb4]          @ 02387A10 b4509fe5
    mov      r0, r5                   @ 02387A14 0500a0e1
    bl       sub_02385EC8             @ 02387A18 2af9ffeb
    bl       sub_02387B3C             @ 02387A1C 460000eb
    bl       sub_02388880             @ 02387A20 960300eb
    bl       sub_0238A528             @ 02387A24 bf0a00eb
    bl       gx3d_023870A4            @ 02387A28 9dfdffeb
    mov      r7, #0                   @ 02387A2C 0070a0e3
    mov      r0, r7                   @ 02387A30 0700a0e1
    mov      r1, r7                   @ 02387A34 0710a0e1
    mov      r2, r7                   @ 02387A38 0720a0e1
    mov      r3, r7                   @ 02387A3C 0730a0e1
    bl       gx3d_023871DC            @ 02387A40 e5fdffeb
    mov      r0, #0x7f                @ 02387A44 7f00a0e3
    bl       thunk_023871CC           @ 02387A48 dffdffeb
    bl       timer_02385D38           @ 02387A4C b9f8ffeb
    add      r3, r6, #0xaa0           @ 02387A50 aa3e86e2
    ldr      r6, [pc, #0x74]          @ 02387A54 74609fe5
    mov      r2, r0                   @ 02387A58 0020a0e1
    stmib    sp, {r6, r7}             @ 02387A5C c0008de9
    mov      r0, r5                   @ 02387A60 0500a0e1
    adds     r5, r2, #0x10000         @ 02387A64 015892e2
    adc      r2, r1, #0               @ 02387A68 0020a1e2
    mov      r1, r5                   @ 02387A6C 0510a0e1
    str      r7, [sp]                 @ 02387A70 00708de5
    bl       timer_02386068           @ 02387A74 7bf9ffeb
    add      r6, sp, #0xc             @ 02387A78 0c608de2
    mov      r5, #1                   @ 02387A7C 0150a0e3
loc_02387A80:
    mov      r0, r4                   @ 02387A80 0400a0e1
    mov      r1, r6                   @ 02387A84 0610a0e1
    mov      r2, r5                   @ 02387A88 0520a0e1
    mov      r8, r7                   @ 02387A8C 0780a0e1
    bl       sub_02384FA0             @ 02387A90 42f5ffeb
    ldr      r0, [sp, #0xc]           @ 02387A94 0c009de5
    cmp      r0, #1                   @ 02387A98 010050e3
    moveq    r8, r5                   @ 02387A9C 0580a001
    bl       sub_02387B90             @ 02387AA0 3a0000eb
    bl       gx3d_0238A770            @ 02387AA4 310b00eb
    mov      r0, r8                   @ 02387AA8 0800a0e1
    bl       sub_023888E4             @ 02387AAC 8c0300eb
    mov      r0, r8                   @ 02387AB0 0800a0e1
    bl       sub_02387D7C             @ 02387AB4 b00000eb
    bl       sub_0238A4A0             @ 02387AB8 780a00eb
    bl       sub_023878B8             @ 02387ABC 7dffffeb
    b        loc_02387A80             @ 02387AC0 eeffffea
    .word    0x03808024          @ 02387AC4
    .word    0x03808004          @ 02387AC8
    .word    0x03808044          @ 02387ACC
    .word    0x037FF6F0          @ 02387AD0

@ ======================================================================
@ sub_02387AD4  [arm]  addr=0x02387AD4 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02387AD4:
    .arm
    push     {r3, r4, r5, lr}         @ 02387AD4 38402de9
    ldr      r4, [sp, #0x10]          @ 02387AD8 10409de5
    lsl      r5, r0, #3               @ 02387ADC 8051a0e1
    cmp      r4, #0                   @ 02387AE0 000054e3
    movne    r4, #0                   @ 02387AE4 0040a013
    moveq    r4, #1                   @ 02387AE8 0140a003
    lsl      ip, r4, #2               @ 02387AEC 04c1a0e1
    ldr      lr, [sp, #0x14]          @ 02387AF0 14e09de5
    orr      r1, ip, r1, lsl #3       @ 02387AF4 81118ce1
    orr      ip, r1, lr, lsl #1       @ 02387AF8 8ec081e1
    ldr      r4, [sp, #0x18]          @ 02387AFC 18409de5
    add      r0, r0, #0x4000000       @ 02387B00 010380e2
    orr      r4, r4, ip               @ 02387B04 0c4084e1
    strb     r4, [r0, #0x508]         @ 02387B08 0845c0e5
    add      r1, r5, #0x4000000       @ 02387B0C 011385e2
    str      r2, [r1, #0x510]         @ 02387B10 102581e5
    add      r0, r1, #0x500           @ 02387B14 050c81e2
    strh     r3, [r0, #0x14]          @ 02387B18 b431c0e1
    pop      {r3, r4, r5, lr}         @ 02387B1C 3840bde8
    bx       lr                       @ 02387B20 1eff2fe1

@ ======================================================================
@ sub_02387B24  [arm]  addr=0x02387B24 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387B24:
    .arm
    add      r0, r0, #0x4000000       @ 02387B24 010380e2
    ldrb     r0, [r0, #0x508]         @ 02387B28 0805d0e5
    tst      r0, #0x80                @ 02387B2C 800010e3
    movne    r0, #1                   @ 02387B30 0100a013
    moveq    r0, #0                   @ 02387B34 0000a003
    bx       lr                       @ 02387B38 1eff2fe1

@ ======================================================================
@ sub_02387B3C  [arm]  addr=0x02387B3C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387B3C:
    .arm
    ldr      r2, [pc, #0x44]          @ 02387B3C 44209fe5
    mov      ip, #0                   @ 02387B40 00c0a0e3
    mov      r0, #0x54                @ 02387B44 5400a0e3

@ ======================================================================
@ sub_02387B48  [arm]  addr=0x02387B48 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02387B48
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387B48:
    .arm
    mul      r1, ip, r0               @ 02387B48 9c0001e0
    strb     ip, [r2, r1]             @ 02387B4C 01c0c2e7
    add      r3, r2, r1               @ 02387B50 013082e0
    ldrb     r1, [r3, #3]             @ 02387B54 0310d3e5
    add      ip, ip, #1               @ 02387B58 01c08ce2
    bic      r1, r1, #0xf8            @ 02387B5C f810c1e3
    and      r1, r1, #0xff            @ 02387B60 ff1001e2
    bic      r1, r1, #1               @ 02387B64 0110c1e3
    strb     r1, [r3, #3]             @ 02387B68 0310c3e5
    cmp      ip, #0x10                @ 02387B6C 10005ce3
    blt      sub_02387B48             @ 02387B70 f4ffffba
    ldr      r0, [pc, #0x10]          @ 02387B74 10009fe5
    mov      r1, #0                   @ 02387B78 0010a0e3
    str      r1, [r0, #4]             @ 02387B7C 041080e5
    str      r1, [r0]                 @ 02387B80 001080e5
    bx       lr                       @ 02387B84 1eff2fe1
    .word    0x0380853C          @ 02387B88
    .word    0x03808514          @ 02387B8C

@ ======================================================================
@ sub_02387B90  [arm]  addr=0x02387B90 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387B90:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02387B90 f0472de9
    sub      sp, sp, #0x18            @ 02387B94 18d04de2
    ldr      r7, [pc, #0x1d8]         @ 02387B98 d8719fe5
    mov      r6, #0                   @ 02387B9C 0060a0e3
    mov      sb, r6                   @ 02387BA0 0690a0e1
    mov      r4, #2                   @ 02387BA4 0240a0e3
    mov      r5, #1                   @ 02387BA8 0150a0e3
    mov      sl, #0x54                @ 02387BAC 54a0a0e3

@ ======================================================================
@ sub_02387BB0  [arm]  addr=0x02387BB0 size=0x178  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02387430, sub_02387214, sub_023872E0, sub_0238738C, sub_023874D0, sub_02387458, sub_023874E8, sub_02387BB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387BB0:
    .arm
    mla      r8, sb, sl, r7           @ 02387BB0 997a28e0
    ldrb     r0, [r8, #3]             @ 02387BB4 0300d8e5
    lsl      r0, r0, #0x18            @ 02387BB8 000ca0e1
    lsrs     r0, r0, #0x1b            @ 02387BBC a00db0e1
    beq      loc_02387D10             @ 02387BC0 5200000a
    tst      r0, #2                   @ 02387BC4 020010e3
    beq      loc_02387BD8             @ 02387BC8 0200000a
    mov      r0, sb                   @ 02387BCC 0900a0e1
    mov      r1, r6                   @ 02387BD0 0610a0e1
    bl       sub_02387430             @ 02387BD4 15feffeb
loc_02387BD8:
    ldrb     r0, [r8, #3]             @ 02387BD8 0300d8e5
    lsl      r0, r0, #0x18            @ 02387BDC 000ca0e1
    lsr      r0, r0, #0x1b            @ 02387BE0 a00da0e1
    tst      r0, #1                   @ 02387BE4 010010e3
    beq      loc_02387CB4             @ 02387BE8 3100000a
    ldrb     r0, [r8, #1]             @ 02387BEC 0100d8e5
    cmp      r0, #0                   @ 02387BF0 000050e3
    beq      loc_02387C0C             @ 02387BF4 0400000a
    cmp      r0, #1                   @ 02387BF8 010050e3
    beq      loc_02387C64             @ 02387BFC 1800000a
    cmp      r0, #2                   @ 02387C00 020050e3
    beq      loc_02387C90             @ 02387C04 2100000a
    b        loc_02387D10             @ 02387C08 400000ea
loc_02387C0C:
    ldrb     r0, [r8, #0x39]          @ 02387C0C 3900d8e5
    ldrh     ip, [r8, #0x24]          @ 02387C10 b4c2d8e1
    cmp      r0, #0                   @ 02387C14 000050e3
    ldrh     r0, [r8, #0x3e]          @ 02387C18 be03d8e1
    mov      r3, r5                   @ 02387C1C 0530a0e1
    str      r0, [sp]                 @ 02387C20 00008de5
    ldr      r2, [r8, #0x40]          @ 02387C24 402098e5
    and      r1, ip, #0xff            @ 02387C28 ff100ce2
    str      r2, [sp, #4]             @ 02387C2C 04208de5
    str      r1, [sp, #8]             @ 02387C30 08108de5
    asr      r0, ip, #8               @ 02387C34 4c04a0e1
    str      r0, [sp, #0xc]           @ 02387C38 0c008de5
    ldrh     r1, [r8, #0x26]          @ 02387C3C b612d8e1
    moveq    r3, r4                   @ 02387C40 0430a001
    str      r1, [sp, #0x10]          @ 02387C44 10108de5
    ldrb     r1, [r8, #0x23]          @ 02387C48 2310d8e5
    mov      r0, sb                   @ 02387C4C 0900a0e1
    str      r1, [sp, #0x14]          @ 02387C50 14108de5
    ldr      r1, [r8, #0x44]          @ 02387C54 441098e5
    ldrb     r2, [r8, #0x38]          @ 02387C58 3820d8e5
    bl       sub_02387214             @ 02387C5C 6cfdffeb
    b        loc_02387D10             @ 02387C60 2a0000ea
loc_02387C64:
    ldrh     r3, [r8, #0x24]          @ 02387C64 b432d8e1
    ldrh     r1, [r8, #0x26]          @ 02387C68 b612d8e1
    mov      r0, sb                   @ 02387C6C 0900a0e1
    str      r1, [sp]                 @ 02387C70 00108de5
    ldrb     r1, [r8, #0x23]          @ 02387C74 2310d8e5
    and      r2, r3, #0xff            @ 02387C78 ff2003e2
    str      r1, [sp, #4]             @ 02387C7C 04108de5
    ldr      r1, [r8, #0x44]          @ 02387C80 441098e5
    asr      r3, r3, #8               @ 02387C84 4334a0e1
    bl       sub_023872E0             @ 02387C88 94fdffeb
    b        loc_02387D10             @ 02387C8C 1f0000ea
loc_02387C90:
    ldrh     r2, [r8, #0x24]          @ 02387C90 b422d8e1
    ldrb     r1, [r8, #0x23]          @ 02387C94 2310d8e5
    mov      r0, sb                   @ 02387C98 0900a0e1
    str      r1, [sp]                 @ 02387C9C 00108de5
    ldrh     r3, [r8, #0x26]          @ 02387CA0 b632d8e1
    and      r1, r2, #0xff            @ 02387CA4 ff1002e2
    asr      r2, r2, #8               @ 02387CA8 4224a0e1
    bl       sub_0238738C             @ 02387CAC b6fdffeb
    b        loc_02387D10             @ 02387CB0 160000ea
loc_02387CB4:
    tst      r0, #4                   @ 02387CB4 040010e3
    beq      loc_02387CC8             @ 02387CB8 0200000a
    ldrh     r1, [r8, #0x26]          @ 02387CBC b612d8e1
    mov      r0, sb                   @ 02387CC0 0900a0e1
    bl       sub_023874D0             @ 02387CC4 01feffeb
loc_02387CC8:
    ldrb     r0, [r8, #3]             @ 02387CC8 0300d8e5
    lsl      r0, r0, #0x18            @ 02387CCC 000ca0e1
    lsr      r0, r0, #0x1b            @ 02387CD0 a00da0e1
    tst      r0, #8                   @ 02387CD4 080010e3
    beq      loc_02387CF0             @ 02387CD8 0400000a
    ldrh     r2, [r8, #0x24]          @ 02387CDC b422d8e1
    mov      r0, sb                   @ 02387CE0 0900a0e1
    and      r1, r2, #0xff            @ 02387CE4 ff1002e2
    asr      r2, r2, #8               @ 02387CE8 4224a0e1
    bl       sub_02387458             @ 02387CEC d9fdffeb
loc_02387CF0:
    ldrb     r0, [r8, #3]             @ 02387CF0 0300d8e5
    lsl      r0, r0, #0x18            @ 02387CF4 000ca0e1
    lsr      r0, r0, #0x1b            @ 02387CF8 a00da0e1
    tst      r0, #0x10                @ 02387CFC 100010e3
    beq      loc_02387D10             @ 02387D00 0200000a
    ldrb     r1, [r8, #0x23]          @ 02387D04 2310d8e5
    mov      r0, sb                   @ 02387D08 0900a0e1
    bl       sub_023874E8             @ 02387D0C f5fdffeb
loc_02387D10:
    add      sb, sb, #1               @ 02387D10 019089e2
    cmp      sb, #0x10                @ 02387D14 100059e3
    blt      sub_02387BB0             @ 02387D18 a4ffffba
    ldr      r3, [pc, #0x54]          @ 02387D1C 54309fe5
    mov      r4, #0                   @ 02387D20 0040a0e3
    mov      r1, #0x54                @ 02387D24 5410a0e3

@ ======================================================================
@ sub_02387D28  [arm]  addr=0x02387D28 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02387D28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387D28:
    .arm
    mla      r5, r4, r1, r3           @ 02387D28 943125e0
    ldrb     r0, [r5, #3]             @ 02387D2C 0300d5e5
    lsl      r0, r0, #0x18            @ 02387D30 000ca0e1
    lsrs     r0, r0, #0x1b            @ 02387D34 a00db0e1
    beq      loc_02387D60             @ 02387D38 0800000a
    tst      r0, #1                   @ 02387D3C 010010e3
    lslne    r0, r4, #4               @ 02387D40 0402a011
    addne    r0, r0, #0x4000000       @ 02387D44 01038012
    ldrbne   r2, [r0, #0x403]         @ 02387D48 0324d015
    orrne    r2, r2, #0x80            @ 02387D4C 80208213
    strbne   r2, [r0, #0x403]         @ 02387D50 0324c015
    ldrb     r0, [r5, #3]             @ 02387D54 0300d5e5
    bic      r0, r0, #0xf8            @ 02387D58 f800c0e3
    strb     r0, [r5, #3]             @ 02387D5C 0300c5e5
loc_02387D60:
    add      r4, r4, #1               @ 02387D60 014084e2
    cmp      r4, #0x10                @ 02387D64 100054e3
    blt      sub_02387D28             @ 02387D68 eeffffba
    add      sp, sp, #0x18            @ 02387D6C 18d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02387D70 f047bde8
    bx       lr                       @ 02387D74 1eff2fe1
    .word    0x0380853C          @ 02387D78

@ ======================================================================
@ sub_02387D7C  [arm]  addr=0x02387D7C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387D7C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02387D7C f84f2de9
    mov      fp, #0x8000              @ 02387D80 02b9a0e3
    mov      sl, r0                   @ 02387D84 00a0a0e1
    mov      r5, #0                   @ 02387D88 0050a0e3
    rsb      fp, fp, #0               @ 02387D8C 00b06be2

@ ======================================================================
@ sub_02387D90  [arm]  addr=0x02387D90 size=0x364  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02387560, sub_023881C0, sub_02383648, sub_023887A4, memcpy_02388738, sub_023877E0, sub_023876BC, sub_02387D90
@   - Called from 1 known site(s)
@ ======================================================================
sub_02387D90:
    .arm
    ldr      r0, [pc, #0x34c]         @ 02387D90 4c039fe5
    mov      r1, #0x54                @ 02387D94 5410a0e3
    mla      r4, r5, r1, r0           @ 02387D98 950124e0
    ldrb     r2, [r4, #3]             @ 02387D9C 0320d4e5
    mov      r6, #0                   @ 02387DA0 0060a0e3
    lsl      r0, r2, #0x1f            @ 02387DA4 820fa0e1
    mov      r7, r6                   @ 02387DA8 0670a0e1
    mov      r8, r6                   @ 02387DAC 0680a0e1
    lsrs     r0, r0, #0x1f            @ 02387DB0 a00fb0e1
    beq      loc_023880D0             @ 02387DB4 c500000a
    lsl      r0, r2, #0x1e            @ 02387DB8 020fa0e1
    lsrs     r0, r0, #0x1f            @ 02387DBC a00fb0e1
    beq      loc_02387DEC             @ 02387DC0 0900000a
    bic      r1, r2, #0xf8            @ 02387DC4 f810c2e3
    lsl      r0, r2, #0x18            @ 02387DC8 020ca0e1
    lsr      r0, r0, #0x1b            @ 02387DCC a00da0e1
    orr      r0, r0, #1               @ 02387DD0 010080e3
    lsl      r0, r0, #0x1b            @ 02387DD4 800da0e1
    orr      r0, r1, r0, lsr #24      @ 02387DD8 200c81e1
    and      r0, r0, #0xff            @ 02387DDC ff0000e2
    bic      r0, r0, #2               @ 02387DE0 0200c0e3
    strb     r0, [r4, #3]             @ 02387DE4 0300c4e5
    b        loc_02387E28             @ 02387DE8 0e0000ea
loc_02387DEC:
    mov      r0, r5                   @ 02387DEC 0500a0e1
    bl       sub_02387560             @ 02387DF0 dafdffeb
    cmp      r0, #0                   @ 02387DF4 000050e3
    bne      loc_02387E28             @ 02387DF8 0a00001a
    ldr      r3, [r4, #0x48]          @ 02387DFC 483094e5
    cmp      r3, #0                   @ 02387E00 000053e3
    moveq    r0, r6                   @ 02387E04 0600a001
    strbeq   r0, [r4, #0x22]          @ 02387E08 2200c405
    beq      loc_02387E24             @ 02387E0C 0400000a
    ldr      r2, [r4, #0x4c]          @ 02387E10 4c2094e5
    mov      r0, r4                   @ 02387E14 0400a0e1
    mov      r1, #1                   @ 02387E18 0110a0e3
    mov      lr, pc                   @ 02387E1C 0fe0a0e1
    bx       r3                       @ 02387E20 13ff2fe1
loc_02387E24:
    b        loc_02387FF0             @ 02387E24 710000ea
loc_02387E28:
    ldrb     r0, [r4, #9]             @ 02387E28 0900d4e5
    ldrb     r1, [r4, #8]             @ 02387E2C 0810d4e5
    lsl      r2, r0, #1               @ 02387E30 8020a0e1
    ldr      r0, [pc, #0x2ac]         @ 02387E34 ac029fe5
    ldrsh    r2, [r0, r2]             @ 02387E38 f22090e1
    ldrb     r0, [r4, #5]             @ 02387E3C 0500d4e5
    add      r6, r6, r2               @ 02387E40 026086e0
    sub      r0, r1, r0               @ 02387E44 000041e0
    add      r7, r7, r0, lsl #6       @ 02387E48 007387e0
    mov      r0, r4                   @ 02387E4C 0400a0e1
    mov      r1, sl                   @ 02387E50 0a10a0e1
    bl       sub_023881C0             @ 02387E54 d90000eb
    ldrsh    r3, [r4, #0x32]          @ 02387E58 f233d4e1
    add      r6, r6, r0               @ 02387E5C 006086e0
    cmp      r3, #0                   @ 02387E60 000053e3
    moveq    r0, #0                   @ 02387E64 0000a003
    beq      loc_02387EB0             @ 02387E68 1000000a
    ldr      r0, [r4, #0x14]          @ 02387E6C 140094e5
    ldr      r2, [r4, #0x18]          @ 02387E70 182094e5
    cmp      r0, r2                   @ 02387E74 020050e1
    movge    r0, #0                   @ 02387E78 0000a0a3
    bge      loc_02387EB0             @ 02387E7C 0b0000aa
    sub      r0, r2, r0               @ 02387E80 000042e0
    smull    r0, r1, r3, r0           @ 02387E84 9300c1e0
    asr      r3, r2, #0x1f            @ 02387E88 c23fa0e1
    bl       sub_02383648             @ 02387E8C ededffeb
    cmp      sl, #0                   @ 02387E90 00005ae3
    beq      loc_02387EB0             @ 02387E94 0500000a
    ldrb     r1, [r4, #3]             @ 02387E98 0310d4e5
    lsl      r1, r1, #0x1d            @ 02387E9C 811ea0e1
    lsrs     r1, r1, #0x1f            @ 02387EA0 a11fb0e1
    ldrne    r1, [r4, #0x14]          @ 02387EA4 14109415
    addne    r1, r1, #1               @ 02387EA8 01108112
    strne    r1, [r4, #0x14]          @ 02387EAC 14108415
loc_02387EB0:
    add      r2, r7, r0               @ 02387EB0 002087e0
    ldrsh    r1, [r4, #0xc]           @ 02387EB4 fc10d4e1
    ldrsh    r0, [r4, #6]             @ 02387EB8 f600d4e1
    add      r1, r6, r1               @ 02387EBC 011086e0
    add      r6, r1, r0               @ 02387EC0 006081e0
    ldrsh    r1, [r4, #0xe]           @ 02387EC4 fe10d4e1
    add      r0, r4, #0x28            @ 02387EC8 280084e2
    add      r7, r2, r1               @ 02387ECC 017082e0
    bl       sub_023887A4             @ 02387ED0 330200eb
    mov      sb, r0                   @ 02387ED4 0090a0e1
    asr      r1, r0, #0x1f            @ 02387ED8 c01fa0e1
    cmp      r1, #0                   @ 02387EDC 000051e3
    cmpeq    r0, #0                   @ 02387EE0 00005003
    beq      loc_02387F3C             @ 02387EE4 1400000a
    ldrb     r2, [r4, #0x28]          @ 02387EE8 2820d4e5
    cmp      r2, #0                   @ 02387EEC 000052e3
    beq      loc_02387F28             @ 02387EF0 0c00000a
    cmp      r2, #1                   @ 02387EF4 010052e3
    beq      loc_02387F10             @ 02387EF8 0400000a
    cmp      r2, #2                   @ 02387EFC 020052e3
    lsleq    r1, r1, #6               @ 02387F00 0113a001
    orreq    r1, r1, r0, lsr #26      @ 02387F04 201d8101
    lsleq    sb, r0, #6               @ 02387F08 0093a001
    b        loc_02387F34             @ 02387F0C 080000ea
loc_02387F10:
    mov      r2, #0x3c                @ 02387F10 3c20a0e3
    umull    sb, r3, r0, r2           @ 02387F14 909283e0
    mov      r0, #0x3c                @ 02387F18 3c00a0e3
    mla      r3, r1, r0, r3           @ 02387F1C 913023e0
    mov      r1, r3                   @ 02387F20 0310a0e1
    b        loc_02387F34             @ 02387F24 020000ea
loc_02387F28:
    lsl      r1, r1, #6               @ 02387F28 0113a0e1
    orr      r1, r1, r0, lsr #26      @ 02387F2C 201d81e1
    lsl      sb, r0, #6               @ 02387F30 0093a0e1
loc_02387F34:
    lsr      sb, sb, #0xe             @ 02387F34 2997a0e1
    orr      sb, sb, r1, lsl #18      @ 02387F38 019989e1
loc_02387F3C:
    cmp      sl, #0                   @ 02387F3C 00005ae3
    beq      loc_02387F4C             @ 02387F40 0100000a
    add      r0, r4, #0x28            @ 02387F44 280084e2
    bl       memcpy_02388738          @ 02387F48 fa0100eb
loc_02387F4C:
    ldrb     r0, [r4, #0x28]          @ 02387F4C 2800d4e5
    cmp      r0, #0                   @ 02387F50 000050e3
    beq      loc_02387F78             @ 02387F54 0700000a
    cmp      r0, #1                   @ 02387F58 010050e3
    beq      loc_02387F6C             @ 02387F5C 0200000a
    cmp      r0, #2                   @ 02387F60 020050e3
    addeq    r8, r8, sb               @ 02387F64 09808800
    b        loc_02387F7C             @ 02387F68 030000ea
loc_02387F6C:
    cmp      r6, fp                   @ 02387F6C 0b0056e1
    addgt    r6, r6, sb               @ 02387F70 096086c0
    b        loc_02387F7C             @ 02387F74 000000ea
loc_02387F78:
    add      r7, r7, sb               @ 02387F78 097087e0
loc_02387F7C:
    ldrsb    r1, [r4, #0xa]           @ 02387F7C da10d4e1
    ldrb     r0, [r4, #4]             @ 02387F80 0400d4e5
    add      r8, r8, r1               @ 02387F84 018088e0
    cmp      r0, #0x7f                @ 02387F88 7f0050e3
    mulne    r0, r8, r0               @ 02387F8C 98000010
    addne    r0, r0, #0x40            @ 02387F90 40008012
    asrne    r8, r0, #7               @ 02387F94 c083a011
    ldrsb    r1, [r4, #0xb]           @ 02387F98 db10d4e1
    ldrb     r0, [r4, #2]             @ 02387F9C 0200d4e5
    add      r8, r8, r1               @ 02387FA0 018088e0
    cmp      r0, #3                   @ 02387FA4 030050e3
    bne      loc_02388004             @ 02387FA8 1500001a
    ldr      r0, [pc, #0x138]         @ 02387FAC 38019fe5
    cmp      r6, r0                   @ 02387FB0 000056e1
    bgt      loc_02388004             @ 02387FB4 120000ca
    ldrb     r0, [r4, #3]             @ 02387FB8 0300d4e5
    bic      r0, r0, #0xf8            @ 02387FBC f800c0e3
    orr      r0, r0, #0x10            @ 02387FC0 100080e3
    strb     r0, [r4, #3]             @ 02387FC4 0300c4e5
    ldr      r3, [r4, #0x48]          @ 02387FC8 483094e5
    cmp      r3, #0                   @ 02387FCC 000053e3
    moveq    r0, #0                   @ 02387FD0 0000a003
    strbeq   r0, [r4, #0x22]          @ 02387FD4 2200c405
    beq      loc_02387FF0             @ 02387FD8 0400000a
    ldr      r2, [r4, #0x4c]          @ 02387FDC 4c2094e5
    mov      r0, r4                   @ 02387FE0 0400a0e1
    mov      r1, #1                   @ 02387FE4 0110a0e3
    mov      lr, pc                   @ 02387FE8 0fe0a0e1
    bx       r3                       @ 02387FEC 13ff2fe1
loc_02387FF0:
    mov      r0, #0                   @ 02387FF0 0000a0e3
    strh     r0, [r4, #0x24]          @ 02387FF4 b402c4e1
    ldrb     r0, [r4, #3]             @ 02387FF8 0300d4e5
    bic      r0, r0, #1               @ 02387FFC 0100c0e3
    b        loc_023880CC             @ 02388000 310000ea
loc_02388004:
    mov      r0, r6                   @ 02388004 0600a0e1
    bl       sub_023877E0             @ 02388008 f4fdffeb
    mov      r6, r0                   @ 0238800C 0060a0e1
    ldrh     r0, [r4, #0x3c]          @ 02388010 bc03d4e1
    mov      r1, r7                   @ 02388014 0710a0e1
    bl       sub_023876BC             @ 02388018 a7fdffeb
    ldrb     r1, [r4, #1]             @ 0238801C 0110d4e5
    cmp      r1, #1                   @ 02388020 010051e3
    ldreq    r1, [pc, #0xc4]          @ 02388024 c4109f05
    andeq    r0, r0, r1               @ 02388028 01000000
    adds     r8, r8, #0x40            @ 0238802C 408098e2
    movmi    r8, #0                   @ 02388030 0080a043
    bmi      loc_02388040             @ 02388034 0100004a
    cmp      r8, #0x7f                @ 02388038 7f0058e3
    movgt    r8, #0x7f                @ 0238803C 7f80a0c3
loc_02388040:
    ldrh     r1, [r4, #0x24]          @ 02388040 b412d4e1
    cmp      r6, r1                   @ 02388044 010056e1
    beq      loc_02388070             @ 02388048 0800000a
    strh     r6, [r4, #0x24]          @ 0238804C b462c4e1
    ldrb     r1, [r4, #3]             @ 02388050 0310d4e5
    bic      r2, r1, #0xf8            @ 02388054 f820c1e3
    lsl      r1, r1, #0x18            @ 02388058 011ca0e1
    lsr      r1, r1, #0x1b            @ 0238805C a11da0e1
    orr      r1, r1, #8               @ 02388060 081081e3
    lsl      r1, r1, #0x1b            @ 02388064 811da0e1
    orr      r1, r2, r1, lsr #24      @ 02388068 211c82e1
    strb     r1, [r4, #3]             @ 0238806C 0310c4e5
loc_02388070:
    ldrh     r1, [r4, #0x26]          @ 02388070 b612d4e1
    cmp      r0, r1                   @ 02388074 010050e1
    beq      loc_023880A0             @ 02388078 0800000a
    strh     r0, [r4, #0x26]          @ 0238807C b602c4e1
    ldrb     r0, [r4, #3]             @ 02388080 0300d4e5
    bic      r1, r0, #0xf8            @ 02388084 f810c0e3
    lsl      r0, r0, #0x18            @ 02388088 000ca0e1
    lsr      r0, r0, #0x1b            @ 0238808C a00da0e1
    orr      r0, r0, #4               @ 02388090 040080e3
    lsl      r0, r0, #0x1b            @ 02388094 800da0e1
    orr      r0, r1, r0, lsr #24      @ 02388098 200c81e1
    strb     r0, [r4, #3]             @ 0238809C 0300c4e5
loc_023880A0:
    ldrb     r0, [r4, #0x23]          @ 023880A0 2300d4e5
    cmp      r8, r0                   @ 023880A4 000058e1
    beq      loc_023880D0             @ 023880A8 0800000a
    strb     r8, [r4, #0x23]          @ 023880AC 2380c4e5
    ldrb     r0, [r4, #3]             @ 023880B0 0300d4e5
    bic      r1, r0, #0xf8            @ 023880B4 f810c0e3
    lsl      r0, r0, #0x18            @ 023880B8 000ca0e1
    lsr      r0, r0, #0x1b            @ 023880BC a00da0e1
    orr      r0, r0, #0x10            @ 023880C0 100080e3
    lsl      r0, r0, #0x1b            @ 023880C4 800da0e1
    orr      r0, r1, r0, lsr #24      @ 023880C8 200c81e1
loc_023880CC:
    strb     r0, [r4, #3]             @ 023880CC 0300c4e5
loc_023880D0:
    add      r5, r5, #1               @ 023880D0 015085e2
    cmp      r5, #0x10                @ 023880D4 100055e3
    blt      sub_02387D90             @ 023880D8 2cffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023880DC f84fbde8
    bx       lr                       @ 023880E0 1eff2fe1
    .word    0x0380853C          @ 023880E4
    .word    0x038076CC          @ 023880E8
    .word    0xFFFFFD2D          @ 023880EC
    .word    0x0000FFFC          @ 023880F0

@ ======================================================================
@ sub_023880F4  [arm]  addr=0x023880F4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02388848
@   - Called from 0 known site(s)
@ ======================================================================
sub_023880F4:
    .arm
    push     {r4, lr}                 @ 023880F4 10402de9
    mov      r4, r0                   @ 023880F8 0040a0e1
    mov      r0, #0                   @ 023880FC 0000a0e3
    strb     r0, [r4, #1]             @ 02388100 0100c4e5
    mov      lr, r2                   @ 02388104 02e0a0e1
    add      ip, r4, #0x38            @ 02388108 38c084e2
    ldm      r1, {r0, r1, r2}         @ 0238810C 070091e8
    stm      ip, {r0, r1, r2}         @ 02388110 07008ce8
    mov      r0, r4                   @ 02388114 0400a0e1
    mov      r1, r3                   @ 02388118 0310a0e1
    str      lr, [r4, #0x44]          @ 0238811C 44e084e5
    bl       sub_02388848             @ 02388120 c80100eb
    mov      r0, #1                   @ 02388124 0100a0e3
    pop      {r4, lr}                 @ 02388128 1040bde8
    bx       lr                       @ 0238812C 1eff2fe1

@ ======================================================================
@ sub_02388130  [arm]  addr=0x02388130 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02388170, sub_02388848
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388130:
    .arm
    push     {r4, lr}                 @ 02388130 10402de9
    ldrb     r3, [r0]                 @ 02388134 0030d0e5
    cmp      r3, #8                   @ 02388138 080053e3
    movlo    r0, #0                   @ 0238813C 0000a033
    blo      thunk_02388170           @ 02388140 0a00003a
    cmp      r3, #0xd                 @ 02388144 0d0053e3
    movhi    r0, #0                   @ 02388148 0000a083
    bhi      thunk_02388170           @ 0238814C 0700008a
    ldr      r3, [pc, #0x20]          @ 02388150 20309fe5
    str      r1, [r0, #0x44]          @ 02388154 441080e5
    mov      r4, #1                   @ 02388158 0140a0e3
    mov      r1, r2                   @ 0238815C 0210a0e1
    strb     r4, [r0, #1]             @ 02388160 0140c0e5
    strh     r3, [r0, #0x3c]          @ 02388164 bc33c0e1
    bl       sub_02388848             @ 02388168 b60100eb
    mov      r0, r4                   @ 0238816C 0400a0e1

@ ======================================================================
@ thunk_02388170  [arm]  addr=0x02388170 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02388170:
    .arm
    pop      {r4, lr}                 @ 02388170 1040bde8
    bx       lr                       @ 02388174 1eff2fe1
    .word    0x00001F46          @ 02388178

@ ======================================================================
@ sub_0238817C  [arm]  addr=0x0238817C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_023881B4, sub_02388848
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238817C:
    .arm
    push     {r3, lr}                 @ 0238817C 08402de9
    ldrb     r2, [r0]                 @ 02388180 0020d0e5
    cmp      r2, #0xe                 @ 02388184 0e0052e3
    movlo    r0, #0                   @ 02388188 0000a033
    blo      thunk_023881B4           @ 0238818C 0800003a
    cmp      r2, #0xf                 @ 02388190 0f0052e3
    movhi    r0, #0                   @ 02388194 0000a083
    bhi      thunk_023881B4           @ 02388198 0500008a
    ldr      r2, [pc, #0x18]          @ 0238819C 18209fe5
    mov      r3, #2                   @ 023881A0 0230a0e3
    strb     r3, [r0, #1]             @ 023881A4 0130c0e5
    strh     r2, [r0, #0x3c]          @ 023881A8 bc23c0e1
    bl       sub_02388848             @ 023881AC a50100eb
    mov      r0, #1                   @ 023881B0 0100a0e3

@ ======================================================================
@ thunk_023881B4  [arm]  addr=0x023881B4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023881B4:
    .arm
    pop      {r3, lr}                 @ 023881B4 0840bde8
    bx       lr                       @ 023881B8 1eff2fe1
    .word    0x00001F46          @ 023881BC

@ ======================================================================
@ sub_023881C0  [arm]  addr=0x023881C0 size=0xA8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023881C0:
    .arm
    cmp      r1, #0                   @ 023881C0 000051e3
    beq      loc_02388258             @ 023881C4 2300000a
    ldrb     r1, [r0, #2]             @ 023881C8 0210d0e5
    cmp      r1, #3                   @ 023881CC 030051e3
    bhi      loc_02388258             @ 023881D0 2000008a
    add      r1, pc, r1, lsl #1       @ 023881D4 81108fe0
    ldrh     r1, [r1, #4]             @ 023881D8 b410d1e1
    add      pc, pc, r1               @ 023881DC 01f08fe0
    .word    0x002C0004          @ 023881E0
    .word    0x00640074          @ 023881E4
    .word    0xE5902010          @ 023881E8
    .word    0xE5D0101C          @ 023881EC
    .word    0xE2622000          @ 023881F0
    .word    0xE0010192          @ 023881F4
    .word    0xE1A01441          @ 023881F8
    .word    0xE2711000          @ 023881FC
    .word    0xE5801010          @ 02388200
    .word    0x03A01001          @ 02388204
    .word    0x05C01002          @ 02388208
    .word    0xEA000011          @ 0238820C
    .word    0xE5D0201D          @ 02388210
    .word    0xE59F1048          @ 02388214
    .word    0xE1A02082          @ 02388218
    .word    0xE19130F2          @ 0238821C
    .word    0xE5902010          @ 02388220
    .word    0xE1D011BE          @ 02388224
    .word    0xE1A0C383          @ 02388228
    .word    0xE0421001          @ 0238822C
    .word    0xE5801010          @ 02388230
    .word    0xE1510383          @ 02388234
    .word    0xD3A01002          @ 02388238
    .word    0xD580C010          @ 0238823C
    .word    0xD5C01002          @ 02388240
    .word    0xEA000003          @ 02388244
    .word    0xE5902010          @ 02388248
    .word    0xE1D012B0          @ 0238824C
    .word    0xE0421001          @ 02388250
    .word    0xE5801010          @ 02388254
loc_02388258:
    ldr      r0, [r0, #0x10]          @ 02388258 100090e5
    asr      r0, r0, #7               @ 0238825C c003a0e1
    bx       lr                       @ 02388260 1eff2fe1
    .word    0x038076CC          @ 02388264

@ ======================================================================
@ sub_02388268  [arm]  addr=0x02388268 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02388268:
    .arm
    cmp      r1, #0x6d                @ 02388268 6d0051e3
    ldrge    r2, [pc, #0x10]          @ 0238826C 10209fa5
    rsblt    r1, r1, #0xff            @ 02388270 ff1061b2
    rsbge    r1, r1, #0x7f            @ 02388274 7f1061a2
    ldrbge   r1, [r2, r1]             @ 02388278 0110d2a7
    strb     r1, [r0, #0x1c]          @ 0238827C 1c10c0e5
    bx       lr                       @ 02388280 1eff2fe1
    .word    0x038077E0          @ 02388284

@ ======================================================================
@ sub_02388288  [arm]  addr=0x02388288 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023887F4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02388288:
    .arm
    push     {r4, lr}                 @ 02388288 10402de9
    mov      r4, r0                   @ 0238828C 0040a0e1
    mov      r0, r1                   @ 02388290 0100a0e1
    bl       sub_023887F4             @ 02388294 560100eb
    strh     r0, [r4, #0x1e]          @ 02388298 be01c4e1
    pop      {r4, lr}                 @ 0238829C 1040bde8
    bx       lr                       @ 023882A0 1eff2fe1

@ ======================================================================
@ thunk_023882A4  [arm]  addr=0x023882A4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_023882A4:
    .arm
    strb     r1, [r0, #0x1d]          @ 023882A4 1d10c0e5
    bx       lr                       @ 023882A8 1eff2fe1

@ ======================================================================
@ sub_023882AC  [arm]  addr=0x023882AC size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023887F4
@   - Called from 3 known site(s)
@ ======================================================================
sub_023882AC:
    .arm
    push     {r4, lr}                 @ 023882AC 10402de9
    mov      r4, r0                   @ 023882B0 0040a0e1
    mov      r0, r1                   @ 023882B4 0100a0e1
    bl       sub_023887F4             @ 023882B8 4d0100eb
    strh     r0, [r4, #0x20]          @ 023882BC b002c4e1
    pop      {r4, lr}                 @ 023882C0 1040bde8
    bx       lr                       @ 023882C4 1eff2fe1

@ ======================================================================
@ thunk_023882C8  [arm]  addr=0x023882C8 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_023882C8:
    .arm
    mov      r1, #3                   @ 023882C8 0310a0e3
    strb     r1, [r0, #2]             @ 023882CC 0210c0e5
    bx       lr                       @ 023882D0 1eff2fe1

@ ======================================================================
@ sub_023882D4  [arm]  addr=0x023882D4 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023882D4:
    .arm
    ldrb     r0, [r0, #3]             @ 023882D4 0300d0e5
    lsl      r0, r0, #0x1f            @ 023882D8 800fa0e1
    lsr      r0, r0, #0x1f            @ 023882DC a00fa0e1
    bx       lr                       @ 023882E0 1eff2fe1

@ ======================================================================
@ sub_023882E4  [arm]  addr=0x023882E4 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_023882E4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023882E4 f84f2de9
    ldr      r4, [pc, #0x1ac]         @ 023882E8 ac419fe5
    mov      r6, r1                   @ 023882EC 0160a0e1
    ldr      r1, [r4, #4]             @ 023882F0 041094e5
    mov      r5, r3                   @ 023882F4 0350a0e1
    mvn      r1, r1                   @ 023882F8 0110e0e1
    cmp      r2, #0                   @ 023882FC 000052e3
    and      r0, r0, r1               @ 02388300 010000e0
    ldreq    r1, [r4]                 @ 02388304 00109405
    mov      r4, #0                   @ 02388308 0040a0e3
    mvneq    r1, r1                   @ 0238830C 0110e001
    andeq    r0, r0, r1               @ 02388310 01000000
    ldr      r3, [pc, #0x184]         @ 02388314 84319fe5
    ldr      fp, [pc, #0x184]         @ 02388318 84b19fe5
    mov      r7, #0                   @ 0238831C 0070a0e3
    mov      sb, r4                   @ 02388320 0490a0e1
    mvn      r1, #0                   @ 02388324 0010e0e3

@ ======================================================================
@ sub_02388328  [arm]  addr=0x02388328 size=0x16C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02388328, thunk_02388494, sub_02388714
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388328:
    .arm
    ldrb     r2, [fp, sb]             @ 02388328 0920dbe7
    mov      r8, #1                   @ 0238832C 0180a0e3
    tst      r0, r8, lsl r2           @ 02388330 180210e1
    beq      loc_023883AC             @ 02388334 1c00000a
    ldr      r8, [pc, #0x168]         @ 02388338 68819fe5
    mov      sl, #0x54                @ 0238833C 54a0a0e3
    mla      sl, r2, sl, r8           @ 02388340 928a2ae0
    cmp      r4, #0                   @ 02388344 000054e3
    moveq    r4, sl                   @ 02388348 0a40a001
    beq      loc_023883AC             @ 0238834C 1600000a
    ldrb     r8, [r4, #0x22]          @ 02388350 2280d4e5
    ldrb     r2, [sl, #0x22]          @ 02388354 2220dae5
    cmp      r2, r8                   @ 02388358 080052e1
    bhi      loc_023883AC             @ 0238835C 1200008a
    bne      loc_023883A8             @ 02388360 1000001a
    ldrh     r2, [r4, #0x24]          @ 02388364 b422d4e1
    ldrh     r8, [sl, #0x24]          @ 02388368 b482dae1
    lsl      ip, r2, #0x18            @ 0238836C 02cca0e1
    lsr      ip, ip, #0x14            @ 02388370 2ccaa0e1
    ldrb     r2, [r3, r2, asr #8]     @ 02388374 4224d3e7
    lsl      lr, r8, #0x18            @ 02388378 08eca0e1
    asr      r2, ip, r2               @ 0238837C 5c22a0e1
    lsr      ip, lr, #0x14            @ 02388380 2ecaa0e1
    ldrb     r8, [r3, r8, asr #8]     @ 02388384 4884d3e7
    cmp      r2, ip, asr r8           @ 02388388 5c0852e1
    beq      loc_0238839C             @ 0238838C 0200000a
    movlt    r2, #1                   @ 02388390 0120a0b3
    movge    r2, r1                   @ 02388394 0120a0a1
    b        loc_023883A0             @ 02388398 000000ea
loc_0238839C:
    mov      r2, r7                   @ 0238839C 0720a0e1
loc_023883A0:
    cmp      r2, #0                   @ 023883A0 000052e3
    bge      loc_023883AC             @ 023883A4 000000aa
loc_023883A8:
    mov      r4, sl                   @ 023883A8 0a40a0e1
loc_023883AC:
    add      sb, sb, #1               @ 023883AC 019089e2
    cmp      sb, #0x10                @ 023883B0 100059e3
    blt      sub_02388328             @ 023883B4 dbffffba
    cmp      r4, #0                   @ 023883B8 000054e3
    moveq    r0, #0                   @ 023883BC 0000a003
    beq      thunk_02388494           @ 023883C0 3300000a
    ldrb     r0, [r4, #0x22]          @ 023883C4 2200d4e5
    cmp      r6, r0                   @ 023883C8 000056e1
    movlt    r0, #0                   @ 023883CC 0000a0b3
    blt      thunk_02388494           @ 023883D0 2f0000ba
    ldr      r3, [r4, #0x48]          @ 023883D4 483094e5
    cmp      r3, #0                   @ 023883D8 000053e3
    beq      loc_023883F4             @ 023883DC 0400000a
    ldr      r2, [r4, #0x4c]          @ 023883E0 4c2094e5
    mov      r0, r4                   @ 023883E4 0400a0e1
    mov      r1, #0                   @ 023883E8 0010a0e3
    mov      lr, pc                   @ 023883EC 0fe0a0e1
    bx       r3                       @ 023883F0 13ff2fe1
loc_023883F4:
    ldrb     r0, [r4, #3]             @ 023883F4 0300d4e5
    mov      r2, #0x7f                @ 023883F8 7f20a0e3
    bic      r0, r0, #0xf8            @ 023883FC f800c0e3
    orr      r0, r0, #0x10            @ 02388400 100080e3
    and      r0, r0, #0xff            @ 02388404 ff0000e2
    bic      r1, r0, #1               @ 02388408 0110c0e3
    strb     r1, [r4, #3]             @ 0238840C 0310c4e5
    str      r7, [r4, #0x50]          @ 02388410 507084e5
    ldr      r0, [sp, #0x28]          @ 02388414 28009de5
    str      r5, [r4, #0x48]          @ 02388418 485084e5
    str      r0, [r4, #0x4c]          @ 0238841C 4c0084e5
    and      r0, r1, #0xff            @ 02388420 ff0001e2
    str      r7, [r4, #0x34]          @ 02388424 347084e5
    strb     r6, [r4, #0x22]          @ 02388428 2260c4e5
    bic      r0, r0, #2               @ 0238842C 0200c0e3
    and      r0, r0, #0xff            @ 02388430 ff0000e2
    strh     r2, [r4, #0x24]          @ 02388434 b422c4e1
    orr      r0, r0, #4               @ 02388438 040080e3
    strb     r0, [r4, #3]             @ 0238843C 0300c4e5
    mov      r0, #0x3c                @ 02388440 3c00a0e3
    strb     r0, [r4, #8]             @ 02388444 0800c4e5
    strb     r0, [r4, #5]             @ 02388448 0500c4e5
    strb     r2, [r4, #9]             @ 0238844C 0920c4e5
    strb     r7, [r4, #0xa]           @ 02388450 0a70c4e5
    strh     r7, [r4, #0xc]           @ 02388454 bc70c4e1
    strh     r7, [r4, #6]             @ 02388458 b670c4e1
    strh     r7, [r4, #0xe]           @ 0238845C be70c4e1
    strb     r7, [r4, #0xb]           @ 02388460 0b70c4e5
    strb     r2, [r4, #4]             @ 02388464 0420c4e5
    strh     r7, [r4, #0x32]          @ 02388468 b273c4e1
    str      r7, [r4, #0x18]          @ 0238846C 187084e5
    str      r7, [r4, #0x14]          @ 02388470 147084e5
    ldr      r1, [pc, #0x30]          @ 02388474 30109fe5
    strb     r7, [r4, #0x1c]          @ 02388478 1c70c4e5
    strh     r1, [r4, #0x1e]          @ 0238847C be11c4e1
    strb     r2, [r4, #0x1d]          @ 02388480 1d20c4e5
    add      r0, r4, #0x28            @ 02388484 280084e2
    strh     r1, [r4, #0x20]          @ 02388488 b012c4e1
    bl       sub_02388714             @ 0238848C a00000eb
    mov      r0, r4                   @ 02388490 0400a0e1

@ ======================================================================
@ thunk_02388494  [arm]  addr=0x02388494 size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02388494:
    .arm
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02388494 f84fbde8
    bx       lr                       @ 02388498 1eff2fe1
    .word    0x03808514          @ 0238849C
    .word    0x038077CC          @ 023884A0
    .word    0x038077D0          @ 023884A4
    .word    0x0380853C          @ 023884A8
    .word    0x0000FFFF          @ 023884AC

@ ======================================================================
@ sub_023884B0  [arm]  addr=0x023884B0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_023884B0:
    .arm
    cmp      r0, #0                   @ 023884B0 000050e3
    movne    r1, #0                   @ 023884B4 0010a013
    strne    r1, [r0, #0x48]          @ 023884B8 48108015
    strne    r1, [r0, #0x4c]          @ 023884BC 4c108015
    bx       lr                       @ 023884C0 1eff2fe1

@ ======================================================================
@ sub_023884C4  [arm]  addr=0x023884C4 size=0xB0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02387430, sub_023884B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_023884C4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 023884C4 f84f2de9
    mov      r5, #0                   @ 023884C8 0050a0e3
    ldr      r7, [pc, #0x98]          @ 023884CC 98709fe5
    ldr      r4, [pc, #0x98]          @ 023884D0 98409fe5
    mov      sl, r0                   @ 023884D4 00a0a0e1
    mov      sb, r5                   @ 023884D8 0590a0e1
    mov      r6, #1                   @ 023884DC 0160a0e3
    mov      fp, #0x54                @ 023884E0 54b0a0e3
    b        loc_02388554             @ 023884E4 1a0000ea
loc_023884E8:
    tst      sl, #1                   @ 023884E8 01001ae3
    beq      loc_0238854C             @ 023884EC 1600000a
    ldr      r0, [r4, #4]             @ 023884F0 040094e5
    mla      r8, sb, fp, r7           @ 023884F4 997b28e0
    tst      r0, r6, lsl sb           @ 023884F8 160910e1
    bne      loc_0238854C             @ 023884FC 1200001a
    ldr      r3, [r8, #0x48]          @ 02388500 483098e5
    cmp      r3, #0                   @ 02388504 000053e3
    beq      loc_02388520             @ 02388508 0400000a
    ldr      r2, [r8, #0x4c]          @ 0238850C 4c2098e5
    mov      r0, r8                   @ 02388510 0800a0e1
    mov      r1, #0                   @ 02388514 0010a0e3
    mov      lr, pc                   @ 02388518 0fe0a0e1
    bx       r3                       @ 0238851C 13ff2fe1
loc_02388520:
    mov      r0, sb                   @ 02388520 0900a0e1
    mov      r1, r5                   @ 02388524 0510a0e1
    bl       sub_02387430             @ 02388528 c0fbffeb
    strb     r5, [r8, #0x22]          @ 0238852C 2250c8e5
    mov      r0, r8                   @ 02388530 0800a0e1
    bl       sub_023884B0             @ 02388534 ddffffeb
    ldrb     r0, [r8, #3]             @ 02388538 0300d8e5
    bic      r0, r0, #0xf8            @ 0238853C f800c0e3
    and      r0, r0, #0xff            @ 02388540 ff0000e2
    bic      r0, r0, #1               @ 02388544 0100c0e3
    strb     r0, [r8, #3]             @ 02388548 0300c8e5
loc_0238854C:
    add      sb, sb, #1               @ 0238854C 019089e2
    lsr      sl, sl, #1               @ 02388550 aaa0a0e1
loc_02388554:
    cmp      sb, #0x10                @ 02388554 100059e3
    bge      loc_02388564             @ 02388558 010000aa
    cmp      sl, #0                   @ 0238855C 00005ae3
    bne      loc_023884E8             @ 02388560 e0ffff1a
loc_02388564:
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02388564 f84fbde8
    bx       lr                       @ 02388568 1eff2fe1
    .word    0x0380853C          @ 0238856C
    .word    0x03808514          @ 02388570

@ ======================================================================
@ sub_02388574  [arm]  addr=0x02388574 size=0x124  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02387430, sub_023884B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388574:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02388574 f84f2de9
    mov      sl, r0                   @ 02388578 00a0a0e1
    ldr      r4, [pc, #0xbc]          @ 0238857C bc409fe5
    ldr      r5, [pc, #0xbc]          @ 02388580 bc509fe5
    mov      sb, r1                   @ 02388584 0190a0e1
    mov      r7, sl                   @ 02388588 0a70a0e1
    mov      r8, #0                   @ 0238858C 0080a0e3
    mov      fp, #1                   @ 02388590 01b0a0e3
    b        loc_0238860C             @ 02388594 1c0000ea
loc_02388598:
    tst      r7, #1                   @ 02388598 010017e3
    beq      loc_02388604             @ 0238859C 1800000a
    mov      r0, #0x54                @ 023885A0 5400a0e3
    ldr      r1, [r4, #4]             @ 023885A4 041094e5
    mla      r6, r8, r0, r5           @ 023885A8 985026e0
    tst      r1, fp, lsl r8           @ 023885AC 1b0811e1
    bne      loc_02388604             @ 023885B0 1300001a
    ldr      r3, [r6, #0x48]          @ 023885B4 483096e5
    cmp      r3, #0                   @ 023885B8 000053e3
    beq      loc_023885D4             @ 023885BC 0400000a
    ldr      r2, [r6, #0x4c]          @ 023885C0 4c2096e5
    mov      r0, r6                   @ 023885C4 0600a0e1
    mov      r1, #0                   @ 023885C8 0010a0e3
    mov      lr, pc                   @ 023885CC 0fe0a0e1
    bx       r3                       @ 023885D0 13ff2fe1
loc_023885D4:
    mov      r0, r8                   @ 023885D4 0800a0e1
    mov      r1, #0                   @ 023885D8 0010a0e3
    bl       sub_02387430             @ 023885DC 93fbffeb
    mov      r0, #0                   @ 023885E0 0000a0e3
    strb     r0, [r6, #0x22]          @ 023885E4 2200c6e5
    mov      r0, r6                   @ 023885E8 0600a0e1
    bl       sub_023884B0             @ 023885EC afffffeb
    ldrb     r0, [r6, #3]             @ 023885F0 0300d6e5
    bic      r0, r0, #0xf8            @ 023885F4 f800c0e3
    and      r0, r0, #0xff            @ 023885F8 ff0000e2
    bic      r0, r0, #1               @ 023885FC 0100c0e3
    strb     r0, [r6, #3]             @ 02388600 0300c6e5
loc_02388604:
    add      r8, r8, #1               @ 02388604 018088e2
    lsr      r7, r7, #1               @ 02388608 a770a0e1
loc_0238860C:
    cmp      r8, #0x10                @ 0238860C 100058e3
    bge      loc_0238861C             @ 02388610 010000aa
    cmp      r7, #0                   @ 02388614 000057e3
    bne      loc_02388598             @ 02388618 deffff1a
loc_0238861C:
    tst      sb, #1                   @ 0238861C 010019e3
    ldrne    r0, [r4]                 @ 02388620 00009415
    orrne    r0, r0, sl               @ 02388624 0a008011
    strne    r0, [r4]                 @ 02388628 00008415
    ldreq    r0, [r4, #4]             @ 0238862C 04009405
    orreq    r0, r0, sl               @ 02388630 0a008001
    streq    r0, [r4, #4]             @ 02388634 04008405
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02388638 f84fbde8
    bx       lr                       @ 0238863C 1eff2fe1
    .word    0x03808514          @ 02388640
    .word    0x0380853C          @ 02388644
    .word    0xE3110001          @ 02388648
    .word    0x159F1024          @ 0238864C
    .word    0x11E00000          @ 02388650
    .word    0x15912000          @ 02388654
    .word    0x10020000          @ 02388658
    .word    0x15810000          @ 0238865C
    .word    0x059F1010          @ 02388660
    .word    0x01E00000          @ 02388664
    .word    0x05912004          @ 02388668
    .word    0x00020000          @ 0238866C
    .word    0x05810004          @ 02388670
    .word    0xE12FFF1E          @ 02388674
    .word    0x03808514          @ 02388678
    .word    0xE3100001          @ 0238867C
    .word    0x159F000C          @ 02388680
    .word    0x15900000          @ 02388684
    .word    0x059F0004          @ 02388688
    .word    0x05900004          @ 0238868C
    .word    0xE12FFF1E          @ 02388690
    .word    0x03808514          @ 02388694

@ ======================================================================
@ sub_02388698  [arm]  addr=0x02388698 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388698:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02388698 f8432de9
    ldr      r5, [pc, #0x6c]          @ 0238869C 6c509fe5
    mov      r6, #0                   @ 023886A0 0060a0e3
    mov      r8, r0                   @ 023886A4 0080a0e1
    mov      r7, r1                   @ 023886A8 0170a0e1
    mov      r4, r6                   @ 023886AC 0640a0e1
    mov      sb, #0x54                @ 023886B0 5490a0e3

@ ======================================================================
@ sub_023886B4  [arm]  addr=0x023886B4 size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02387430, sub_023886B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_023886B4:
    .arm
    mla      r2, r6, sb, r5           @ 023886B4 965922e0
    ldrb     r1, [r2, #3]             @ 023886B8 0310d2e5
    lsl      r0, r1, #0x1f            @ 023886BC 810fa0e1
    lsrs     r0, r0, #0x1f            @ 023886C0 a00fb0e1
    beq      loc_023886F8             @ 023886C4 0b00000a
    ldrb     r0, [r2, #1]             @ 023886C8 0100d2e5
    cmp      r0, #0                   @ 023886CC 000050e3
    bne      loc_023886F8             @ 023886D0 0800001a
    ldr      r0, [r2, #0x44]          @ 023886D4 440092e5
    cmp      r8, r0                   @ 023886D8 000058e1
    cmpls    r0, r7                   @ 023886DC 07005091
    bhi      loc_023886F8             @ 023886E0 0400008a
    bic      r3, r1, #2               @ 023886E4 0230c1e3
    mov      r0, r6                   @ 023886E8 0600a0e1
    mov      r1, r4                   @ 023886EC 0410a0e1
    strb     r3, [r2, #3]             @ 023886F0 0330c2e5
    bl       sub_02387430             @ 023886F4 4dfbffeb
loc_023886F8:
    add      r0, r6, #1               @ 023886F8 010086e2
    and      r6, r0, #0xff            @ 023886FC ff6000e2
    cmp      r6, #0x10                @ 02388700 100056e3
    blo      sub_023886B4             @ 02388704 eaffff3a
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 02388708 f843bde8
    bx       lr                       @ 0238870C 1eff2fe1
    .word    0x0380853C          @ 02388710

@ ======================================================================
@ sub_02388714  [arm]  addr=0x02388714 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02388714:
    .arm
    mov      r3, #0                   @ 02388714 0030a0e3
    mov      r2, #1                   @ 02388718 0120a0e3
    mov      r1, #0x10                @ 0238871C 1010a0e3
    strb     r3, [r0]                 @ 02388720 0030c0e5
    strb     r3, [r0, #2]             @ 02388724 0230c0e5
    strb     r2, [r0, #3]             @ 02388728 0320c0e5
    strb     r1, [r0, #1]             @ 0238872C 0110c0e5
    strh     r3, [r0, #4]             @ 02388730 b430c0e1
    bx       lr                       @ 02388734 1eff2fe1

@ ======================================================================
@ memcpy_02388738  [arm]  addr=0x02388738 size=0x6C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02388738:
    .arm
    ldrh     r2, [r0, #6]             @ 02388738 b620d0e1
    ldrh     r1, [r0, #4]             @ 0238873C b410d0e1
    cmp      r2, r1                   @ 02388740 010052e1
    addlo    r1, r2, #1               @ 02388744 01108232
    strhlo   r1, [r0, #6]             @ 02388748 b610c031
    bxlo     lr                       @ 0238874C 1eff2f31
    ldrb     r1, [r0, #1]             @ 02388750 0110d0e5
    ldrh     r2, [r0, #8]             @ 02388754 b820d0e1
    lsl      ip, r1, #6               @ 02388758 01c3a0e1
    add      r1, r2, r1, lsl #6       @ 0238875C 011382e0
    lsr      r3, r1, #8               @ 02388760 2134a0e1
    b        loc_0238876C             @ 02388764 000000ea
loc_02388768:
    sub      r3, r3, #0x80            @ 02388768 803043e2
loc_0238876C:
    cmp      r3, #0x80                @ 0238876C 800053e3
    bhs      loc_02388768             @ 02388770 fcffff2a
    ldrh     r2, [r0, #8]             @ 02388774 b820d0e1
    lsl      r1, ip, #0x10            @ 02388778 0c18a0e1
    add      r1, r2, r1, lsr #16      @ 0238877C 211882e0
    strh     r1, [r0, #8]             @ 02388780 b810c0e1
    ldrh     r2, [r0, #8]             @ 02388784 b820d0e1
    lsl      r1, r3, #0x18            @ 02388788 031ca0e1
    and      r2, r2, #0xff            @ 0238878C ff2002e2
    strh     r2, [r0, #8]             @ 02388790 b820c0e1
    ldrh     r2, [r0, #8]             @ 02388794 b820d0e1
    orr      r1, r2, r1, lsr #16      @ 02388798 211882e1
    strh     r1, [r0, #8]             @ 0238879C b810c0e1
    bx       lr                       @ 023887A0 1eff2fe1

@ ======================================================================
@ sub_023887A4  [arm]  addr=0x023887A4 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_023887EC, sub_02387860
@   - Called from 1 known site(s)
@ ======================================================================
sub_023887A4:
    .arm
    push     {r4, lr}                 @ 023887A4 10402de9
    mov      r4, r0                   @ 023887A8 0040a0e1
    ldrb     r0, [r4, #2]             @ 023887AC 0200d4e5
    cmp      r0, #0                   @ 023887B0 000050e3
    moveq    r0, #0                   @ 023887B4 0000a003
    beq      thunk_023887EC           @ 023887B8 0b00000a
    ldrh     r1, [r4, #6]             @ 023887BC b610d4e1
    ldrh     r0, [r4, #4]             @ 023887C0 b400d4e1
    cmp      r1, r0                   @ 023887C4 000051e1
    movlo    r0, #0                   @ 023887C8 0000a033
    blo      thunk_023887EC           @ 023887CC 0600003a
    ldrh     r0, [r4, #8]             @ 023887D0 b800d4e1
    lsr      r0, r0, #8               @ 023887D4 2004a0e1
    bl       sub_02387860             @ 023887D8 20fcffeb
    ldrb     r1, [r4, #2]             @ 023887DC 0210d4e5
    ldrb     r2, [r4, #3]             @ 023887E0 0320d4e5
    mul      r0, r1, r0               @ 023887E4 910000e0
    mul      r0, r2, r0               @ 023887E8 920000e0

@ ======================================================================
@ thunk_023887EC  [arm]  addr=0x023887EC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_023887EC:
    .arm
    pop      {r4, lr}                 @ 023887EC 1040bde8
    bx       lr                       @ 023887F0 1eff2fe1

@ ======================================================================
@ sub_023887F4  [arm]  addr=0x023887F4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0238883C, sub_02383840
@   - Called from 2 known site(s)
@ ======================================================================
sub_023887F4:
    .arm
    push     {r3, lr}                 @ 023887F4 08402de9
    cmp      r0, #0x7f                @ 023887F8 7f0050e3
    ldreq    r0, [pc, #0x40]          @ 023887FC 40009f05
    beq      thunk_0238883C           @ 02388800 0d00000a
    cmp      r0, #0x7e                @ 02388804 7e0050e3
    moveq    r0, #0x3c00              @ 02388808 0f0ba003
    beq      thunk_0238883C           @ 0238880C 0a00000a
    cmp      r0, #0x32                @ 02388810 320050e3
    lsllt    r0, r0, #1               @ 02388814 8000a0b1
    addlt    r0, r0, #1               @ 02388818 010080b2
    lsllt    r0, r0, #0x10            @ 0238881C 0008a0b1
    lsrlt    r0, r0, #0x10            @ 02388820 2008a0b1
    blt      thunk_0238883C           @ 02388824 040000ba
    rsb      r1, r0, #0x7e            @ 02388828 7e1060e2
    mov      r0, #0x1e00              @ 0238882C 1e0ca0e3
    bl       sub_02383840             @ 02388830 02ecffeb
    lsl      r0, r0, #0x10            @ 02388834 0008a0e1
    lsr      r0, r0, #0x10            @ 02388838 2008a0e1

@ ======================================================================
@ thunk_0238883C  [arm]  addr=0x0238883C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238883C:
    .arm
    pop      {r3, lr}                 @ 0238883C 0840bde8
    bx       lr                       @ 02388840 1eff2fe1
    .word    0x0000FFFF          @ 02388844

@ ======================================================================
@ sub_02388848  [arm]  addr=0x02388848 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02388848:
    .arm
    ldrb     r2, [r0, #3]             @ 02388848 0320d0e5
    ldr      ip, [pc, #0x28]          @ 0238884C 28c09fe5
    mov      r3, #0                   @ 02388850 0030a0e3
    orr      r2, r2, #2               @ 02388854 022082e3
    bic      r2, r2, #1               @ 02388858 0120c2e3
    orr      r2, r2, #1               @ 0238885C 012082e3
    str      ip, [r0, #0x10]          @ 02388860 10c080e5
    strb     r3, [r0, #2]             @ 02388864 0230c0e5
    str      r1, [r0, #0x34]          @ 02388868 341080e5
    strh     r3, [r0, #0x30]          @ 0238886C b033c0e1
    strh     r3, [r0, #0x2e]          @ 02388870 be32c0e1
    strb     r2, [r0, #3]             @ 02388874 0320c0e5
    bx       lr                       @ 02388878 1eff2fe1
    .word    0xFFFE9680          @ 0238887C

@ ======================================================================
@ sub_02388880  [arm]  addr=0x02388880 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388880:
    .arm
    push     {r3, lr}                 @ 02388880 08402de9
    ldr      r3, [pc, #0x50]          @ 02388884 50309fe5
    mov      lr, #0                   @ 02388888 00e0a0e3
    mov      r0, #0x24                @ 0238888C 2400a0e3

@ ======================================================================
@ sub_02388890  [arm]  addr=0x02388890 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02388890
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388890:
    .arm
    mul      r2, lr, r0               @ 02388890 9e0002e0
    ldrb     r1, [r3, r2]             @ 02388894 0210d3e7
    add      ip, r3, r2               @ 02388898 02c083e0
    bic      r1, r1, #1               @ 0238889C 0110c1e3
    strb     r1, [r3, r2]             @ 023888A0 0210c3e7
    strb     lr, [ip, #1]             @ 023888A4 01e0cce5
    add      lr, lr, #1               @ 023888A8 01e08ee2
    cmp      lr, #0x10                @ 023888AC 10005ee3
    blt      sub_02388890             @ 023888B0 f6ffffba
    ldr      r1, [pc, #0x24]          @ 023888B4 24109fe5
    mov      r2, #0                   @ 023888B8 0020a0e3

@ ======================================================================
@ sub_023888BC  [arm]  addr=0x023888BC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023888BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_023888BC:
    .arm
    ldrb     r0, [r1, r2, lsl #6]     @ 023888BC 0203d1e7
    bic      r0, r0, #1               @ 023888C0 0100c0e3
    strb     r0, [r1, r2, lsl #6]     @ 023888C4 0203c1e7
    add      r2, r2, #1               @ 023888C8 012082e2
    cmp      r2, #0x20                @ 023888CC 200052e3
    blt      sub_023888BC             @ 023888D0 f9ffffba
    pop      {r3, lr}                 @ 023888D4 0840bde8
    bx       lr                       @ 023888D8 1eff2fe1
    .word    0x03808A7C          @ 023888DC
    .word    0x03808CBC          @ 023888E0

@ ======================================================================
@ sub_023888E4  [arm]  addr=0x023888E4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_023888E4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 023888E4 f0472de9
    mov      r7, #0                   @ 023888E8 0070a0e3
    mov      sl, r0                   @ 023888EC 00a0a0e1
    mov      r6, r7                   @ 023888F0 0760a0e1
    mov      r4, #1                   @ 023888F4 0140a0e3

@ ======================================================================
@ memcpy_023888F8  [arm]  addr=0x023888F8 size=0x6C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_023888F8:
    .arm
    mov      r0, #0x24                @ 023888F8 2400a0e3
    mul      r0, r6, r0               @ 023888FC 960000e0
    ldr      r2, [pc, #0x12c]         @ 02388900 2c219fe5
    ldrb     r1, [r2, r0]             @ 02388904 0010d2e7
    add      r5, r2, r0               @ 02388908 005082e0
    lsl      r0, r1, #0x1f            @ 0238890C 810fa0e1
    lsrs     r0, r0, #0x1f            @ 02388910 a00fb0e1
    beq      loc_02388A10             @ 02388914 3d00000a
    lsl      r0, r1, #0x1e            @ 02388918 010fa0e1
    lsrs     r0, r0, #0x1f            @ 0238891C a00fb0e1
    beq      loc_02388A00             @ 02388920 3600000a
    cmp      sl, #0                   @ 02388924 00005ae3
    beq      loc_023889D0             @ 02388928 2800000a
    lsl      r0, r1, #0x1d            @ 0238892C 810ea0e1
    lsrs     r0, r0, #0x1f            @ 02388930 a00fb0e1
    bne      loc_023889D0             @ 02388934 2500001a
    mov      sb, #0                   @ 02388938 0090a0e3
    b        loc_02388950             @ 0238893C 030000ea
loc_02388940:
    ldrh     r0, [r5, #0x1c]          @ 02388940 bc01d5e1
    add      sb, sb, #1               @ 02388944 019089e2
    sub      r0, r0, #0xf0            @ 02388948 f00040e2
    strh     r0, [r5, #0x1c]          @ 0238894C bc01c5e1
loc_02388950:
    ldrh     r0, [r5, #0x1c]          @ 02388950 bc01d5e1
    cmp      r0, #0xf0                @ 02388954 f00050e3
    bhs      loc_02388940             @ 02388958 f8ffff2a
    mov      r8, #0                   @ 0238895C 0080a0e3
    b        loc_02388988             @ 02388960 080000ea

@ ======================================================================
@ sub_02388964  [arm]  addr=0x02388964 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02389624, sub_02389434, sub_02388964
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388964:
    .arm
    mov      r0, r5                   @ 02388964 0500a0e1
    mov      r1, r4                   @ 02388968 0410a0e1
    bl       sub_02389624             @ 0238896C 2c0300eb
    cmp      r0, #0                   @ 02388970 000050e3
    beq      loc_02388984             @ 02388974 0200000a
    mov      r0, r5                   @ 02388978 0500a0e1
    bl       sub_02389434             @ 0238897C ac0200eb
    b        loc_02388990             @ 02388980 020000ea
loc_02388984:
    add      r8, r8, #1               @ 02388984 018088e2
loc_02388988:
    cmp      r8, sb                   @ 02388988 090058e1
    blt      sub_02388964             @ 0238898C f4ffffba
loc_02388990:
    ldr      r0, [pc, #0xa0]          @ 02388990 a0009fe5
    ldr      r2, [r0]                 @ 02388994 002090e5
    cmp      r2, #0                   @ 02388998 000052e3
    ldrbne   r1, [r5, #1]             @ 0238899C 0110d515
    movne    r0, #0x24                @ 023889A0 2400a013
    mlane    r2, r1, r0, r2           @ 023889A4 91202210
    ldrne    r0, [r2, #0x40]          @ 023889A8 40009215
    addne    r0, r0, r8               @ 023889AC 08008010
    strne    r0, [r2, #0x40]          @ 023889B0 40008215
    ldrh     r2, [r5, #0x18]          @ 023889B4 b821d5e1
    ldrh     r0, [r5, #0x1a]          @ 023889B8 ba01d5e1
    ldrh     r1, [r5, #0x1c]          @ 023889BC bc11d5e1
    mul      r0, r2, r0               @ 023889C0 920000e0
    lsl      r0, r0, #8               @ 023889C4 0004a0e1
    add      r0, r1, r0, lsr #16      @ 023889C8 200881e0
    strh     r0, [r5, #0x1c]          @ 023889CC bc01c5e1
loc_023889D0:
    mov      r8, #0                   @ 023889D0 0080a0e3

@ ======================================================================
@ sub_023889D4  [arm]  addr=0x023889D4 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023893B0, sub_023894CC, sub_023889D4, memcpy_023888F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_023889D4:
    .arm
    mov      r0, r5                   @ 023889D4 0500a0e1
    mov      r1, r8                   @ 023889D8 0810a0e1
    bl       sub_023893B0             @ 023889DC 730200eb
    cmp      r0, #0                   @ 023889E0 000050e3
    beq      loc_023889F4             @ 023889E4 0200000a
    mov      r1, r5                   @ 023889E8 0510a0e1
    mov      r2, r4                   @ 023889EC 0420a0e1
    bl       sub_023894CC             @ 023889F0 b50200eb
loc_023889F4:
    add      r8, r8, #1               @ 023889F4 018088e2
    cmp      r8, #0x10                @ 023889F8 100058e3
    blt      sub_023889D4             @ 023889FC f4ffffba
loc_02388A00:
    ldrb     r0, [r5]                 @ 02388A00 0000d5e5
    lsl      r0, r0, #0x1f            @ 02388A04 800fa0e1
    lsrs     r0, r0, #0x1f            @ 02388A08 a00fb0e1
    orrne    r7, r7, r4, lsl r6       @ 02388A0C 14768711
loc_02388A10:
    add      r6, r6, #1               @ 02388A10 016086e2
    cmp      r6, #0x10                @ 02388A14 100056e3
    blt      memcpy_023888F8          @ 02388A18 b6ffffba
    ldr      r0, [pc, #0x14]          @ 02388A1C 14009fe5
    ldr      r0, [r0]                 @ 02388A20 000090e5
    cmp      r0, #0                   @ 02388A24 000050e3
    strne    r7, [r0, #4]             @ 02388A28 04708015
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02388A2C f047bde8
    bx       lr                       @ 02388A30 1eff2fe1
    .word    0x03808A7C          @ 02388A34
    .word    0x03808538          @ 02388A38

@ ======================================================================
@ sub_02388A3C  [arm]  addr=0x02388A3C size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02389434
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388A3C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02388A3C f0472de9
    mov      r6, r0                   @ 02388A40 0060a0e1
    mov      r8, #0x24                @ 02388A44 2480a0e3
    mul      sb, r6, r8               @ 02388A48 960809e0
    ldr      sl, [pc, #0x19c]         @ 02388A4C 9ca19fe5
    mov      r5, r1                   @ 02388A50 0150a0e1
    ldrb     r0, [sl, sb]             @ 02388A54 0900dae7
    mov      r4, r2                   @ 02388A58 0240a0e1
    lsl      r0, r0, #0x1f            @ 02388A5C 800fa0e1
    mov      r7, r3                   @ 02388A60 0370a0e1
    add      sb, sl, sb               @ 02388A64 09908ae0
    lsrs     r0, r0, #0x1f            @ 02388A68 a00fb0e1
    beq      loc_02388A78             @ 02388A6C 0100000a
    mov      r0, sb                   @ 02388A70 0900a0e1
    bl       sub_02389434             @ 02388A74 6e0200eb
loc_02388A78:
    ldrb     r1, [sb]                 @ 02388A78 0010d9e5
    mov      r0, #0x78                @ 02388A7C 7800a0e3
    bic      r1, r1, #4               @ 02388A80 0410c1e3
    strb     r1, [sb]                 @ 02388A84 0010c9e5
    str      r7, [sb, #0x20]          @ 02388A88 207089e5
    strh     r0, [sb, #0x18]          @ 02388A8C b801c9e1
    mov      r0, #0x100               @ 02388A90 010ca0e3
    strh     r0, [sb, #0x1a]          @ 02388A94 ba01c9e1
    mov      r0, #0xf0                @ 02388A98 f000a0e3
    strh     r0, [sb, #0x1c]          @ 02388A9C bc01c9e1
    mov      r0, #0x7f                @ 02388AA0 7f00a0e3
    strb     r0, [sb, #5]             @ 02388AA4 0500c9e5
    mov      r2, #0                   @ 02388AA8 0020a0e3
    strh     r2, [sb, #6]             @ 02388AAC b620c9e1
    mov      r0, #0x40                @ 02388AB0 4000a0e3
    strb     r0, [sb, #4]             @ 02388AB4 0400c9e5
    mov      r1, #0xff                @ 02388AB8 ff10a0e3

@ ======================================================================
@ sub_02388ABC  [arm]  addr=0x02388ABC size=0x38  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02388ABC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388ABC:
    .arm
    add      r0, sb, r2               @ 02388ABC 020089e0
    add      r2, r2, #1               @ 02388AC0 012082e2
    strb     r1, [r0, #8]             @ 02388AC4 0810c0e5
    cmp      r2, #0x10                @ 02388AC8 100052e3
    blt      sub_02388ABC             @ 02388ACC faffffba
    ldr      r0, [pc, #0x11c]         @ 02388AD0 1c019fe5
    ldr      r1, [r0]                 @ 02388AD4 001090e5
    cmp      r1, #0                   @ 02388AD8 000051e3
    beq      loc_02388B14             @ 02388ADC 0c00000a
    ldrb     r2, [sb, #1]             @ 02388AE0 0120d9e5
    mov      r7, #0                   @ 02388AE4 0070a0e3
    mla      r1, r2, r8, r1           @ 02388AE8 921821e0
    str      r7, [r1, #0x40]          @ 02388AEC 407081e5
    mvn      r3, #0                   @ 02388AF0 0030e0e3

@ ======================================================================
@ sub_02388AF4  [arm]  addr=0x02388AF4 size=0x108  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02388AF4, thunk_0238A0D8, sub_02389238, sub_023890EC, sub_02388BFC, sub_02389128
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388AF4:
    .arm
    ldr      r1, [r0]                 @ 02388AF4 001090e5
    ldrb     r2, [sb, #1]             @ 02388AF8 0120d9e5
    mla      r1, r2, r8, r1           @ 02388AFC 921821e0
    add      r1, r1, r7, lsl #1       @ 02388B00 871081e0
    add      r7, r7, #1               @ 02388B04 017087e2
    strh     r3, [r1, #0x20]          @ 02388B08 b032c1e1
    cmp      r7, #0x10                @ 02388B0C 100057e3
    blt      sub_02388AF4             @ 02388B10 f7ffffba
loc_02388B14:
    bl       thunk_0238A0D8           @ 02388B14 6f0500eb
    movs     r8, r0                   @ 02388B18 0080b0e1
    bmi      loc_02388BE8             @ 02388B1C 3100004a
    ldr      r7, [pc, #0xd0]          @ 02388B20 d0709fe5
    add      sl, r7, r8, lsl #6       @ 02388B24 08a387e0
    mov      r0, sl                   @ 02388B28 0a00a0e1
    bl       sub_02389238             @ 02388B2C c10100eb
    str      r5, [sl, #0x24]          @ 02388B30 24508ae5
    add      r0, r5, r4               @ 02388B34 040085e0
    str      r0, [sl, #0x28]          @ 02388B38 28008ae5
    strb     r8, [sb, #8]             @ 02388B3C 0880c9e5
    ldr      r0, [sl, #0x28]          @ 02388B40 28009ae5
    bl       sub_023890EC             @ 02388B44 680100eb
    mov      r0, sl                   @ 02388B48 0a00a0e1
    bl       sub_02388BFC             @ 02388B4C 2a0000eb
    cmp      r0, #0xfe                @ 02388B50 fe0050e3
    ldrne    r0, [sl, #0x28]          @ 02388B54 28009a15
    subne    r0, r0, #1               @ 02388B58 01004012
    strne    r0, [sl, #0x28]          @ 02388B5C 28008a15
    bne      loc_02388BB4             @ 02388B60 1300001a
    mov      r0, sl                   @ 02388B64 0a00a0e1
    bl       sub_02389128             @ 02388B68 6e0100eb
    lsl      r0, r0, #0xf             @ 02388B6C 8007a0e1
    lsr      r8, r0, #0x10            @ 02388B70 2088a0e1
    mov      r5, #1                   @ 02388B74 0150a0e3
    b        loc_02388BAC             @ 02388B78 0b0000ea
loc_02388B7C:
    tst      r8, #1                   @ 02388B7C 010018e3
    beq      loc_02388BA0             @ 02388B80 0600000a
    bl       thunk_0238A0D8           @ 02388B84 530500eb
    movs     r4, r0                   @ 02388B88 0040b0e1
    bmi      loc_02388BB4             @ 02388B8C 0800004a
    add      r0, r7, r4, lsl #6       @ 02388B90 040387e0
    bl       sub_02389238             @ 02388B94 a70100eb
    add      r0, sb, r5               @ 02388B98 050089e0
    strb     r4, [r0, #8]             @ 02388B9C 0840c0e5
loc_02388BA0:
    lsl      r0, r8, #0xf             @ 02388BA0 8807a0e1
    add      r5, r5, #1               @ 02388BA4 015085e2
    lsr      r8, r0, #0x10            @ 02388BA8 2088a0e1
loc_02388BAC:
    cmp      r8, #0                   @ 02388BAC 000058e3
    bne      loc_02388B7C             @ 02388BB0 f1ffff1a
loc_02388BB4:
    ldrb     r1, [sb]                 @ 02388BB4 0010d9e5
    ldr      r0, [pc, #0x34]          @ 02388BB8 34009fe5
    bic      r1, r1, #1               @ 02388BBC 0110c1e3
    ldr      r2, [r0]                 @ 02388BC0 002090e5
    orr      r0, r1, #1               @ 02388BC4 010081e3
    and      r0, r0, #0xff            @ 02388BC8 ff0000e2
    bic      r0, r0, #2               @ 02388BCC 0200c0e3
    strb     r0, [sb]                 @ 02388BD0 0000c9e5
    cmp      r2, #0                   @ 02388BD4 000052e3
    ldrne    r1, [r2, #4]             @ 02388BD8 04109215
    movne    r0, #1                   @ 02388BDC 0100a013
    orrne    r0, r1, r0, lsl r6       @ 02388BE0 10068111
    strne    r0, [r2, #4]             @ 02388BE4 04008215
loc_02388BE8:
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02388BE8 f047bde8
    bx       lr                       @ 02388BEC 1eff2fe1
    .word    0x03808A7C          @ 02388BF0
    .word    0x03808538          @ 02388BF4
    .word    0x03808CBC          @ 02388BF8

@ ======================================================================
@ sub_02388BFC  [arm]  addr=0x02388BFC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02388C24, sub_02388C2C
@   - Called from 5 known site(s)
@ ======================================================================
sub_02388BFC:
    .arm
    push     {r3, r4, r5, lr}         @ 02388BFC 38402de9
    ldr      r1, [pc, #0x4c]          @ 02388C00 4c109fe5
    mov      r5, r0                   @ 02388C04 0050a0e1
    ldr      r4, [r5, #0x28]          @ 02388C08 284095e5
    ldr      r0, [r1, #4]             @ 02388C0C 040091e5
    cmp      r4, r0                   @ 02388C10 000054e1
    blo      sub_02388C24             @ 02388C14 0200003a
    ldr      r0, [r1, #8]             @ 02388C18 080091e5
    cmp      r4, r0                   @ 02388C1C 000054e1
    blo      sub_02388C2C             @ 02388C20 0100003a

@ ======================================================================
@ sub_02388C24  [arm]  addr=0x02388C24 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023890EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388C24:
    .arm
    mov      r0, r4                   @ 02388C24 0400a0e1
    bl       sub_023890EC             @ 02388C28 2f0100eb

@ ======================================================================
@ sub_02388C2C  [arm]  addr=0x02388C2C size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388C2C:
    .arm
    ldr      r0, [pc, #0x20]          @ 02388C2C 20009fe5
    ldr      r1, [r5, #0x28]          @ 02388C30 281095e5
    ldr      r2, [r0, #4]             @ 02388C34 042090e5
    ldr      r0, [pc, #0x18]          @ 02388C38 18009fe5
    sub      r2, r4, r2               @ 02388C3C 022044e0
    ldrb     r0, [r0, r2]             @ 02388C40 0200d0e7
    add      r1, r1, #1               @ 02388C44 011081e2
    str      r1, [r5, #0x28]          @ 02388C48 281085e5
    pop      {r3, r4, r5, lr}         @ 02388C4C 3840bde8
    bx       lr                       @ 02388C50 1eff2fe1
    .word    0x0380851C          @ 02388C54
    .word    0x03808528          @ 02388C58
    .word    0xE3A01024          @ 02388C5C
    .word    0xE0010190          @ 02388C60
    .word    0xE59F200C          @ 02388C64
    .word    0xE7D20001          @ 02388C68
    .word    0xE3800002          @ 02388C6C
    .word    0xE7C20001          @ 02388C70
    .word    0xE12FFF1E          @ 02388C74
    .word    0x03808A7C          @ 02388C78

@ ======================================================================
@ sub_02388C7C  [arm]  addr=0x02388C7C size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02388A3C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388C7C:
    .arm
    push     {r4, lr}                 @ 02388C7C 10402de9
    mov      r4, r0                   @ 02388C80 0040a0e1
    bl       sub_02388A3C             @ 02388C84 6cffffeb
    mov      r0, #0x24                @ 02388C88 2400a0e3
    mul      r1, r4, r0               @ 02388C8C 940001e0
    ldr      r2, [pc, #0x10]          @ 02388C90 10209fe5
    ldrb     r0, [r2, r1]             @ 02388C94 0100d2e7
    orr      r0, r0, #2               @ 02388C98 020080e3
    strb     r0, [r2, r1]             @ 02388C9C 0100c2e7
    pop      {r4, lr}                 @ 02388CA0 1040bde8
    bx       lr                       @ 02388CA4 1eff2fe1
    .word    0x03808A7C          @ 02388CA8

@ ======================================================================
@ sub_02388CAC  [arm]  addr=0x02388CAC size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02389434
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388CAC:
    .arm
    push     {r4, lr}                 @ 02388CAC 10402de9
    mov      r4, r0                   @ 02388CB0 0040a0e1
    mov      r0, #0x24                @ 02388CB4 2400a0e3
    mul      r1, r4, r0               @ 02388CB8 940001e0
    ldr      r2, [pc, #0x3c]          @ 02388CBC 3c209fe5
    ldrb     r0, [r2, r1]             @ 02388CC0 0100d2e7
    lsl      r0, r0, #0x1f            @ 02388CC4 800fa0e1
    lsrs     r0, r0, #0x1f            @ 02388CC8 a00fb0e1
    beq      loc_02388CF8             @ 02388CCC 0900000a
    add      r0, r2, r1               @ 02388CD0 010082e0
    bl       sub_02389434             @ 02388CD4 d60100eb
    ldr      r0, [pc, #0x24]          @ 02388CD8 24009fe5
    ldr      r2, [r0]                 @ 02388CDC 002090e5
    cmp      r2, #0                   @ 02388CE0 000052e3
    movne    r0, #1                   @ 02388CE4 0100a013
    ldrne    r1, [r2, #4]             @ 02388CE8 04109215
    mvnne    r0, r0, lsl r4           @ 02388CEC 1004e011
    andne    r0, r1, r0               @ 02388CF0 00000110
    strne    r0, [r2, #4]             @ 02388CF4 04008215
loc_02388CF8:
    pop      {r4, lr}                 @ 02388CF8 1040bde8
    bx       lr                       @ 02388CFC 1eff2fe1
    .word    0x03808A7C          @ 02388D00
    .word    0x03808538          @ 02388D04

@ ======================================================================
@ sub_02388D08  [arm]  addr=0x02388D08 size=0x38  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388D08:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02388D08 f0412de9
    mov      r2, #0x24                @ 02388D0C 2420a0e3
    mul      r4, r0, r2               @ 02388D10 900204e0
    ldr      r5, [pc, #0x60]          @ 02388D14 60509fe5
    and      r0, r1, #0xff            @ 02388D18 ff0001e2
    ldrb     r2, [r5, r4]             @ 02388D1C 0420d5e7
    lsl      r0, r0, #0x1f            @ 02388D20 800fa0e1
    bic      r2, r2, #4               @ 02388D24 0420c2e3
    orr      r0, r2, r0, lsr #29      @ 02388D28 a00e82e1
    strb     r0, [r5, r4]             @ 02388D2C 0400c5e7
    cmp      r1, #0                   @ 02388D30 000051e3
    beq      loc_02388D74             @ 02388D34 0e00000a
    mov      r8, #0                   @ 02388D38 0080a0e3
    mov      r6, #0x7f                @ 02388D3C 7f60a0e3

@ ======================================================================
@ sub_02388D40  [arm]  addr=0x02388D40 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023893B0, sub_02389314, sub_0238937C, sub_02388D40
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388D40:
    .arm
    mov      r1, r8                   @ 02388D40 0810a0e1
    add      r0, r5, r4               @ 02388D44 040085e0
    bl       sub_023893B0             @ 02388D48 980100eb
    movs     r7, r0                   @ 02388D4C 0070b0e1
    beq      loc_02388D68             @ 02388D50 0400000a
    mov      r2, r6                   @ 02388D54 0620a0e1
    add      r1, r5, r4               @ 02388D58 041085e0
    bl       sub_02389314             @ 02388D5C 6c0100eb
    mov      r0, r7                   @ 02388D60 0700a0e1
    bl       sub_0238937C             @ 02388D64 840100eb
loc_02388D68:
    add      r8, r8, #1               @ 02388D68 018088e2
    cmp      r8, #0x10                @ 02388D6C 100058e3
    blt      sub_02388D40             @ 02388D70 f2ffffba
loc_02388D74:
    pop      {r4, r5, r6, r7, r8, lr} @ 02388D74 f041bde8
    bx       lr                       @ 02388D78 1eff2fe1
    .word    0x03808A7C          @ 02388D7C

@ ======================================================================
@ sub_02388D80  [arm]  addr=0x02388D80 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02388D80:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02388D80 f8432de9
    ldr      r3, [pc, #0xb4]          @ 02388D84 b4309fe5
    mov      r2, #0x24                @ 02388D88 2420a0e3
    mla      r7, r0, r2, r3           @ 02388D8C 903227e0
    mov      r5, #0                   @ 02388D90 0050a0e3
    mov      sb, r1                   @ 02388D94 0190a0e1
    mov      r8, r5                   @ 02388D98 0580a0e1
    mov      r4, #0x7f                @ 02388D9C 7f40a0e3

@ ======================================================================
@ sub_02388DA0  [arm]  addr=0x02388DA0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_023893B0, sub_02389314, sub_0238937C, sub_02388DA0, thunk_0238799C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02388DA0:
    .arm
    mov      r0, r7                   @ 02388DA0 0700a0e1
    mov      r1, r8                   @ 02388DA4 0810a0e1
    bl       sub_023893B0             @ 02388DA8 800100eb
    movs     r6, r0                   @ 02388DAC 0060b0e1
    beq      loc_02388DC8             @ 02388DB0 0400000a
    mov      r1, r7                   @ 02388DB4 0710a0e1
    mov      r2, r4                   @ 02388DB8 0420a0e1
    bl       sub_02389314             @ 02388DBC 540100eb
    mov      r0, r6                   @ 02388DC0 0600a0e1
    bl       sub_0238937C             @ 02388DC4 6c0100eb
loc_02388DC8:
    add      r8, r8, #1               @ 02388DC8 018088e2
    cmp      r8, #0x10                @ 02388DCC 100058e3
    blt      sub_02388DA0             @ 02388DD0 f2ffffba
    bl       thunk_0238799C           @ 02388DD4 f0faffeb
    mov      r4, #0                   @ 02388DD8 0040a0e3
    b        loc_02388E04             @ 02388DDC 080000ea

@ ======================================================================
@ timer_02388DE0  [arm]  addr=0x02388DE0 size=0x68  category=timer (inferred)
@   - Uses multiply instructions
@   - Calls: sub_02389624, sub_02389434, timer_02388DE0, timer_02387954
@   - Called from 1 known site(s)
@ ======================================================================
timer_02388DE0:
    .arm
    mov      r0, r7                   @ 02388DE0 0700a0e1
    mov      r1, r5                   @ 02388DE4 0510a0e1
    bl       sub_02389624             @ 02388DE8 0d0200eb
    cmp      r0, #0                   @ 02388DEC 000050e3
    beq      loc_02388E00             @ 02388DF0 0200000a
    mov      r0, r7                   @ 02388DF4 0700a0e1
    bl       sub_02389434             @ 02388DF8 8d0100eb
    b        loc_02388E0C             @ 02388DFC 020000ea
loc_02388E00:
    add      r4, r4, #1               @ 02388E00 014084e2
loc_02388E04:
    cmp      r4, sb                   @ 02388E04 090054e1
    blo      timer_02388DE0           @ 02388E08 f4ffff3a
loc_02388E0C:
    bl       timer_02387954           @ 02388E0C d0faffeb
    ldr      r0, [pc, #0x2c]          @ 02388E10 2c009fe5
    ldr      r3, [r0]                 @ 02388E14 003090e5
    cmp      r3, #0                   @ 02388E18 000053e3
    ldrbne   r1, [r7, #1]             @ 02388E1C 0110d715
    movne    r0, #0x24                @ 02388E20 2400a013
    mulne    r2, r1, r0               @ 02388E24 91000210
    addne    r1, r3, #0x40            @ 02388E28 40108312
    ldrne    r0, [r1, r2]             @ 02388E2C 02009117
    addne    r0, r0, r4               @ 02388E30 04008010
    strne    r0, [r1, r2]             @ 02388E34 02008117
    pop      {r3, r4, r5, r6, r7, r8, sb, lr} @ 02388E38 f843bde8
    bx       lr                       @ 02388E3C 1eff2fe1
    .word    0x03808A7C          @ 02388E40
    .word    0x03808538          @ 02388E44

