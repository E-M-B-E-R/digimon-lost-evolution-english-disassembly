@ FILE 002_format_02265114.s  addr=0x02265114-0x02266000  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ WH_StateInStartChildKeyShare  [arm]  addr=0x02265114 size=0x174  category=format
@   - References strings: "unknown indicate, state = %d\n"
@   - Calls: format_022641C4, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateInStartChildKeyShare:
    .arm
    push     {r3, r4, r5, lr}         @ 02265114 38402de9
    mov      r4, r0                   @ 02265118 0040a0e1
    ldrh     r0, [r4, #2]             @ 0226511C b200d4e1
    cmp      r0, #0                   @ 02265120 000050e3
    beq      loc_02265148             @ 02265124 0700000a
    cmp      r0, #0xf                 @ 02265128 0f0050e3
    cmpne    r0, #9                   @ 0226512C 09005013
    cmpne    r0, #0xd                 @ 02265130 0d005013
    popeq    {r3, r4, r5, pc}         @ 02265134 3880bd08
    bl       format_022641C4          @ 02265138 21fcffeb
    mov      r0, #9                   @ 0226513C 0900a0e3
    bl       wh_log_state_transition  @ 02265140 fffbffeb
    pop      {r3, r4, r5, pc}         @ 02265144 3880bde8
loc_02265148:
    ldrh     r0, [r4, #4]             @ 02265148 b400d4e1
    sub      r0, r0, #0xa             @ 0226514C 0a0040e2
    cmp      r0, #3                   @ 02265150 030050e3
    addls    pc, pc, r0, lsl #2       @ 02265154 00f18f90
    b        loc_02265250             @ 02265158 3c0000ea
    .word    0xEA000002          @ 0226515C
    .word    0xEA00003A          @ 02265160
    .word    0xE8BD8038          @ 02265164
    .word    0xE8BD8038          @ 02265168
    .word    0xE59F50FC          @ 0226516C
    .word    0xE5950034          @ 02265170
    .word    0xE3500003          @ 02265174
    .word    0x1A00000E          @ 02265178
    .word    0xE595004C          @ 0226517C
    .word    0xE3500006          @ 02265180
    .word    0x08BD8038          @ 02265184
    .word    0xE3500004          @ 02265188
    .word    0x1A000026          @ 0226518C
    .word    0xEB00003C          @ 02265190
    .word    0xE3500000          @ 02265194
    .word    0x18BD8038          @ 02265198
    .word    0xE5951024          @ 0226519C
    .word    0xE3510000          @ 022651A0
    .word    0x0A000001          @ 022651A4
    .word    0xE59F00C4          @ 022651A8
    .word    0xE12FFF31          @ 022651AC
    .word    0xEB00030A          @ 022651B0
    .word    0xE8BD8038          @ 022651B4
    .word    0xE3500005          @ 022651B8
    .word    0x1A00001A          @ 022651BC
    .word    0xE59F10B0          @ 022651C0
    .word    0xE59F00B0          @ 022651C4
    .word    0xE591C000          @ 022651C8
    .word    0xE3A02003          @ 022651CC
    .word    0xE3A0100D          @ 022651D0
    .word    0xE3A03080          @ 022651D4
    .word    0xE58DC000          @ 022651D8
    .word    0xEBF6B801          @ 022651DC
    .word    0xE3500000          @ 022651E0
    .word    0x0A000002          @ 022651E4
    .word    0xEBFFFBF5          @ 022651E8
    .word    0xEB0002FB          @ 022651EC
    .word    0xE8BD8038          @ 022651F0
    .word    0xE5951024          @ 022651F4
    .word    0xE3510000          @ 022651F8
    .word    0x0A000001          @ 022651FC
    .word    0xE59F0078          @ 02265200
    .word    0xE12FFF31          @ 02265204
    .word    0xE3A00005          @ 02265208
    .word    0xEBFFFBCC          @ 0226520C
    .word    0xE59F0058          @ 02265210
    .word    0xE590103C          @ 02265214
    .word    0xE3510000          @ 02265218
    .word    0x08BD8038          @ 0226521C
    .word    0xE1A00004          @ 02265220
    .word    0xE12FFF31          @ 02265224
    .word    0xE8BD8038          @ 02265228
    .word    0xE3A00004          @ 0226522C
    .word    0xEBFFFBC3          @ 02265230
    .word    0xE59F0034          @ 02265234
    .word    0xE590103C          @ 02265238
    .word    0xE3510000          @ 0226523C
    .word    0x08BD8038          @ 02265240
    .word    0xE1A00004          @ 02265244
    .word    0xE12FFF31          @ 02265248
    .word    0xE8BD8038          @ 0226524C
loc_02265250:
    ldr      r0, [pc, #0x18]          @ 02265250 18009fe5
    ldr      r2, [r0, #0x24]          @ 02265254 242090e5
    cmp      r2, #0                   @ 02265258 000052e3
    popeq    {r3, r4, r5, pc}         @ 0226525C 3880bd08
    ldrh     r1, [r4, #4]             @ 02265260 b410d4e1
    ldr      r0, [pc, #0x18]          @ 02265264 18009fe5 | string "unknown indicate, state = %d\n"
    blx      r2                       @ 02265268 32ff2fe1
    pop      {r3, r4, r5, pc}         @ 0226526C 3880bde8
    .word    0x022759C0          @ 02265270
    .word    0x02275558          @ 02265274 | ptr to string "WH_StateInStartChildKeyShare failed\n"
    .word    0x02274BA0          @ 02265278
    .word    0x02276B80          @ 0226527C
    .word    0x02275580          @ 02265280 | ptr to string "WH_StateOutStartChildMP : WM_StartDataSharing OK"
    .word    0x022755B4          @ 02265284 | ptr to string "unknown indicate, state = %d\n"

@ ======================================================================
@ format_02265288  [arm]  addr=0x02265288 size=0x58  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 0 known site(s)
@ ======================================================================
format_02265288:
    .arm
    push     {r3, lr}                 @ 02265288 08402de9
    ldr      r0, [pc, #0x44]          @ 0226528C 44009fe5
    ldr      r0, [r0, #0x4c]          @ 02265290 4c0090e5
    cmp      r0, #6                   @ 02265294 060050e3
    moveq    r0, #1                   @ 02265298 0100a003
    popeq    {r3, pc}                 @ 0226529C 0880bd08
    cmp      r0, #4                   @ 022652A0 040050e3
    movne    r0, #0                   @ 022652A4 0000a013
    popne    {r3, pc}                 @ 022652A8 0880bd18
    mov      r0, #6                   @ 022652AC 0600a0e3
    bl       wh_log_state_transition  @ 022652B0 a3fbffeb
    ldr      r0, [pc, #0x20]          @ 022652B4 20009fe5
    mov      r1, #0xd                 @ 022652B8 0d10a0e3
    bl       sub_02013D38             @ 022652BC 9dbaf6eb
    cmp      r0, #0                   @ 022652C0 000050e3
    moveq    r0, #1                   @ 022652C4 0100a003
    popeq    {r3, pc}                 @ 022652C8 0880bd08
    bl       format_022641C4          @ 022652CC bcfbffeb
    mov      r0, #0                   @ 022652D0 0000a0e3
    pop      {r3, pc}                 @ 022652D4 0880bde8
    .word    0x022759C0          @ 022652D8
    .word    0x02276360          @ 022652DC

@ ======================================================================
@ format_022652E0  [arm]  addr=0x022652E0 size=0x58  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4, format_02265338
@   - Called from 0 known site(s)
@ ======================================================================
format_022652E0:
    .arm
    push     {r3, lr}                 @ 022652E0 08402de9
    ldr      r0, [pc, #0x44]          @ 022652E4 44009fe5
    ldr      r0, [r0, #0x4c]          @ 022652E8 4c0090e5
    cmp      r0, #6                   @ 022652EC 060050e3
    movne    r0, #0                   @ 022652F0 0000a013
    popne    {r3, pc}                 @ 022652F4 0880bd18
    mov      r0, #3                   @ 022652F8 0300a0e3
    bl       wh_log_state_transition  @ 022652FC 90fbffeb
    ldr      r0, [pc, #0x2c]          @ 02265300 2c009fe5
    bl       #0x2013d54               @ 02265304 92baf6eb
    cmp      r0, #0                   @ 02265308 000050e3
    beq      loc_0226531C             @ 0226530C 0200000a
    bl       format_022641C4          @ 02265310 abfbffeb
    mov      r0, #0                   @ 02265314 0000a0e3
    pop      {r3, pc}                 @ 02265318 0880bde8
loc_0226531C:
    bl       format_02265338          @ 0226531C 050000eb
    cmp      r0, #0                   @ 02265320 000050e3
    moveq    r0, #0                   @ 02265324 0000a003
    movne    r0, #1                   @ 02265328 0100a013
    pop      {r3, pc}                 @ 0226532C 0880bde8
    .word    0x022759C0          @ 02265330
    .word    0x02276360          @ 02265334

@ ======================================================================
@ format_02265338  [arm]  addr=0x02265338 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
format_02265338:
    .arm
    push     {r3, lr}                 @ 02265338 08402de9
    mov      r0, #3                   @ 0226533C 0300a0e3
    bl       wh_log_state_transition  @ 02265340 7ffbffeb
    ldr      r0, [pc, #0x18]          @ 02265344 18009fe5 | func pointer
    bl       sub_02012F88             @ 02265348 0eb7f6eb
    cmp      r0, #2                   @ 0226534C 020050e3
    moveq    r0, #1                   @ 02265350 0100a003
    popeq    {r3, pc}                 @ 02265354 0880bd08
    bl       format_022641C4          @ 02265358 99fbffeb
    mov      r0, #0                   @ 0226535C 0000a0e3
    pop      {r3, pc}                 @ 02265360 0880bde8
    .word    0x02265368          @ 02265364 | func pointer -> format_02265368

@ ======================================================================
@ format_02265368  [arm]  addr=0x02265368 size=0x34  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4, WH_Finalize, format_0226539C, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_02265368:
    .arm
    push     {r3, lr}                 @ 02265368 08402de9
    ldrh     r0, [r0, #2]             @ 0226536C b200d0e1
    cmp      r0, #0                   @ 02265370 000050e3
    beq      loc_02265384             @ 02265374 0200000a
    bl       format_022641C4          @ 02265378 91fbffeb
    bl       WH_Finalize              @ 0226537C 970200eb
    pop      {r3, pc}                 @ 02265380 0880bde8
loc_02265384:
    bl       format_0226539C          @ 02265384 040000eb
    cmp      r0, #0                   @ 02265388 000050e3
    popne    {r3, pc}                 @ 0226538C 0880bd18
    mov      r0, #9                   @ 02265390 0900a0e3
    bl       wh_log_state_transition  @ 02265394 6afbffeb
    pop      {r3, pc}                 @ 02265398 0880bde8

@ ======================================================================
@ format_0226539C  [arm]  addr=0x0226539C size=0x18  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition
@   - Called from 1 known site(s)
@ ======================================================================
format_0226539C:
    .arm
    push     {r4, lr}                 @ 0226539C 10402de9
    mov      r0, #3                   @ 022653A0 0300a0e3
    bl       wh_log_state_transition  @ 022653A4 66fbffeb
    mov      r4, #0                   @ 022653A8 0040a0e3
    ldr      r0, [pc, #0x20]          @ 022653AC 20009fe5 | func pointer
    mov      r1, r4                   @ 022653B0 0410a0e1

@ ======================================================================
@ format_022653B4  [thumb]  addr=0x022653B4 size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
format_022653B4:
    .thumb
    push     {r1, r2, r6, r7, lr}     @ 022653B4 c6b5
    .hword   0xEBF6              @ 022653B6
    .word    0xE3500002          @ 022653B8
    .word    0x03A00001          @ 022653BC
    .word    0x08BD8010          @ 022653C0
    .word    0xEBFFFB7E          @ 022653C4
    .word    0xEB000272          @ 022653C8
    .word    0xE1A00004          @ 022653CC
    .word    0xE8BD8010          @ 022653D0
    .word    0x022653D8          @ 022653D4 | func pointer -> format_022653D8

@ ======================================================================
@ format_022653D8  [arm]  addr=0x022653D8 size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_022653D8:
    .arm
    push     {r3, lr}                 @ 022653D8 08402de9
    ldrh     r0, [r0, #2]             @ 022653DC b200d0e1
    cmp      r0, #0                   @ 022653E0 000050e3
    beq      loc_022653F0             @ 022653E4 0100000a
    bl       format_022641C4          @ 022653E8 75fbffeb
    pop      {r3, pc}                 @ 022653EC 0880bde8
loc_022653F0:
    mov      r0, #1                   @ 022653F0 0100a0e3
    bl       wh_log_state_transition  @ 022653F4 52fbffeb
    pop      {r3, pc}                 @ 022653F8 0880bde8

@ ======================================================================
@ format_022653FC  [arm]  addr=0x022653FC size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
format_022653FC:
    .arm
    push     {r3, lr}                 @ 022653FC 08402de9
    mov      r0, #3                   @ 02265400 0300a0e3
    bl       wh_log_state_transition  @ 02265404 4efbffeb
    ldr      r0, [pc, #0x18]          @ 02265408 18009fe5 | func pointer
    bl       sub_0201260C             @ 0226540C 7eb4f6eb
    cmp      r0, #2                   @ 02265410 020050e3
    moveq    r0, #1                   @ 02265414 0100a003
    popeq    {r3, pc}                 @ 02265418 0880bd08
    bl       format_022641C4          @ 0226541C 68fbffeb
    mov      r0, #0                   @ 02265420 0000a0e3
    pop      {r3, pc}                 @ 02265424 0880bde8
    .word    0x0226542C          @ 02265428 | func pointer -> format_0226542C

@ ======================================================================
@ format_0226542C  [arm]  addr=0x0226542C size=0x4C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 0 known site(s)
@ ======================================================================
format_0226542C:
    .arm
    push     {r4, lr}                 @ 0226542C 10402de9
    mov      r4, r0                   @ 02265430 0040a0e1
    ldrh     r1, [r4, #2]             @ 02265434 b210d4e1
    cmp      r1, #0                   @ 02265438 000051e3
    beq      loc_02265454             @ 0226543C 0400000a
    mov      r0, #9                   @ 02265440 0900a0e3
    bl       wh_log_state_transition  @ 02265444 3efbffeb
    ldrh     r0, [r4, #2]             @ 02265448 b200d4e1
    bl       format_022641C4          @ 0226544C 5cfbffeb
    pop      {r4, pc}                 @ 02265450 1080bde8
loc_02265454:
    ldr      r1, [pc, #0x18]          @ 02265454 18109fe5
    ldr      r1, [r1, #0x3c]          @ 02265458 3c1091e5
    cmp      r1, #0                   @ 0226545C 000051e3
    beq      loc_02265468             @ 02265460 0000000a
    blx      r1                       @ 02265464 31ff2fe1
loc_02265468:
    mov      r0, #1                   @ 02265468 0100a0e3
    bl       wh_log_state_transition  @ 0226546C 34fbffeb
    pop      {r4, pc}                 @ 02265470 1080bde8
    .word    0x022759C0          @ 02265474

@ ======================================================================
@ format_02265478  [arm]  addr=0x02265478 size=0xA4  category=format
@   - References strings: "WH_StateInSetMPData failed - %s\n"
@   - Calls: sub_02264100
@   - Called from 0 known site(s)
@ ======================================================================
format_02265478:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02265478 f0402de9
    sub      sp, sp, #0xc             @ 0226547C 0cd04de2
    ldr      r4, [pc, #0x80]          @ 02265480 80409fe5
    mov      r7, r0                   @ 02265484 0070a0e1
    mov      r6, r1                   @ 02265488 0160a0e1
    ldr      r1, [r4, #0x18]          @ 0226548C 181094e5
    ldr      r0, [pc, #0x74]          @ 02265490 74009fe5
    mov      r5, r2                   @ 02265494 0250a0e1
    bl       cache_mpu_02006154       @ 02265498 2d83f6eb
    ldr      r0, [pc, #0x6c]          @ 0226549C 6c009fe5
    mov      ip, #0xe                 @ 022654A0 0ec0a0e3
    str      r0, [sp]                 @ 022654A4 00008de5
    ldr      r0, [pc, #0x64]          @ 022654A8 64009fe5 | func pointer
    mov      r1, r5                   @ 022654AC 0510a0e1
    mov      r2, r7                   @ 022654B0 0720a0e1
    mov      r3, r6                   @ 022654B4 0630a0e1
    str      ip, [sp, #4]             @ 022654B8 04c08de5
    mov      ip, #2                   @ 022654BC 02c0a0e3
    str      ip, [sp, #8]             @ 022654C0 08c08de5
    bl       sub_02012E50             @ 022654C4 61b6f6eb
    cmp      r0, #2                   @ 022654C8 020050e3
    beq      loc_022654FC             @ 022654CC 0a00000a
    ldr      r1, [r4, #0x24]          @ 022654D0 241094e5
    cmp      r1, #0                   @ 022654D4 000051e3
    beq      loc_022654F0             @ 022654D8 0400000a
    bl       sub_02264100             @ 022654DC 07fbffeb
    mov      r1, r0                   @ 022654E0 0010a0e1
    ldr      r2, [r4, #0x24]          @ 022654E4 242094e5
    ldr      r0, [pc, #0x28]          @ 022654E8 28009fe5 | string "WH_StateInSetMPData failed - %s\n"
    blx      r2                       @ 022654EC 32ff2fe1
loc_022654F0:
    add      sp, sp, #0xc             @ 022654F0 0cd08de2
    mov      r0, #0                   @ 022654F4 0000a0e3
    pop      {r4, r5, r6, r7, pc}     @ 022654F8 f080bde8
loc_022654FC:
    mov      r0, #1                   @ 022654FC 0100a0e3
    add      sp, sp, #0xc             @ 02265500 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 02265504 f080bde8
    .word    0x022759C0          @ 02265508
    .word    0x02275BC0          @ 0226550C
    .word    0x0000FFFF          @ 02265510
    .word    0x0226551C          @ 02265514 | func pointer -> sub_0226551C
    .word    0x022755D4          @ 02265518 | ptr to string "WH_StateInSetMPData failed - %s\n"

@ ======================================================================
@ sub_0226551C  [arm]  addr=0x0226551C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_022641C4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0226551C:
    .arm
    push     {r4, lr}                 @ 0226551C 10402de9
    ldr      r1, [pc, #0x48]          @ 02265520 48109fe5
    mov      r4, r0                   @ 02265524 0040a0e1
    ldr      r1, [r1, #0x3c]          @ 02265528 3c1091e5
    cmp      r1, #0                   @ 0226552C 000051e3
    beq      loc_02265538             @ 02265530 0000000a
    blx      r1                       @ 02265534 31ff2fe1
loc_02265538:
    ldrh     r0, [r4, #2]             @ 02265538 b200d4e1
    cmp      r0, #0                   @ 0226553C 000050e3
    cmpne    r0, #0xf                 @ 02265540 0f005013
    beq      loc_02265550             @ 02265544 0100000a
    bl       format_022641C4          @ 02265548 1dfbffeb
    pop      {r4, pc}                 @ 0226554C 1080bde8
loc_02265550:
    ldr      r1, [r4, #0x20]          @ 02265550 201094e5
    cmp      r1, #0                   @ 02265554 000051e3
    popeq    {r4, pc}                 @ 02265558 1080bd08
    cmp      r0, #0                   @ 0226555C 000050e3
    moveq    r0, #1                   @ 02265560 0100a003
    movne    r0, #0                   @ 02265564 0000a013
    blx      r1                       @ 02265568 31ff2fe1
    pop      {r4, pc}                 @ 0226556C 1080bde8
    .word    0x022759C0          @ 02265570

@ ======================================================================
@ sub_02265574  [arm]  addr=0x02265574 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_022641C4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02265574:
    .arm
    push     {r3, lr}                 @ 02265574 08402de9
    mov      r1, r0                   @ 02265578 0010a0e1
    ldrh     r0, [r1, #2]             @ 0226557C b200d1e1
    cmp      r0, #0                   @ 02265580 000050e3
    beq      loc_02265590             @ 02265584 0100000a
    bl       format_022641C4          @ 02265588 0dfbffeb
    pop      {r3, pc}                 @ 0226558C 0880bde8
loc_02265590:
    ldr      r0, [pc, #0x44]          @ 02265590 44009fe5
    ldr      r3, [r0, #0x40]          @ 02265594 403090e5
    cmp      r3, #0                   @ 02265598 000053e3
    popeq    {r3, pc}                 @ 0226559C 0880bd08
    ldrh     r0, [r1, #4]             @ 022655A0 b400d1e1
    cmp      r0, #0x15                @ 022655A4 150050e3
    bne      loc_022655C0             @ 022655A8 0400001a
    ldrh     r0, [r1, #0x12]          @ 022655AC b201d1e1
    ldrh     r2, [r1, #0x10]          @ 022655B0 b021d1e1
    ldr      r1, [r1, #0xc]           @ 022655B4 0c1091e5
    blx      r3                       @ 022655B8 33ff2fe1
    pop      {r3, pc}                 @ 022655BC 0880bde8
loc_022655C0:
    cmp      r0, #9                   @ 022655C0 090050e3
    popne    {r3, pc}                 @ 022655C4 0880bd18
    ldrh     r0, [r1, #0x12]          @ 022655C8 b201d1e1
    mov      r1, #0                   @ 022655CC 0010a0e3
    mov      r2, r1                   @ 022655D0 0120a0e1
    blx      r3                       @ 022655D4 33ff2fe1
    pop      {r3, pc}                 @ 022655D8 0880bde8
    .word    0x022759C0          @ 022655DC

@ ======================================================================
@ format_022655E0  [arm]  addr=0x022655E0 size=0x38  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_022655E0:
    .arm
    push     {r3, lr}                 @ 022655E0 08402de9
    ldrh     r0, [r0, #2]             @ 022655E4 b200d0e1
    cmp      r0, #0                   @ 022655E8 000050e3
    beq      loc_022655FC             @ 022655EC 0200000a
    mov      r0, #0xa                 @ 022655F0 0a00a0e3
    bl       wh_log_state_transition  @ 022655F4 d2faffeb
    pop      {r3, pc}                 @ 022655F8 0880bde8
loc_022655FC:
    mov      r0, #0                   @ 022655FC 0000a0e3
    bl       wh_log_state_transition  @ 02265600 cffaffeb
    pop      {r3, pc}                 @ 02265604 0880bde8
    .word    0xE59F1004          @ 02265608
    .word    0xE5810008          @ 0226560C
    .word    0xE12FFF1E          @ 02265610
    .word    0x02275A60          @ 02265614

@ ======================================================================
@ thunk_02265618  [arm]  addr=0x02265618 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02265618:
    .arm
    ldr      r0, [pc, #4]             @ 02265618 04009fe5
    ldrh     r0, [r0, #0xa]           @ 0226561C ba00d0e1
    bx       lr                       @ 02265620 1eff2fe1
    .word    0x022759C0          @ 02265624

@ ======================================================================
@ thunk_02265628  [arm]  addr=0x02265628 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 8 known site(s)
@ ======================================================================
thunk_02265628:
    .arm
    ldr      r0, [pc, #4]             @ 02265628 04009fe5
    ldr      r0, [r0, #0x4c]          @ 0226562C 4c0090e5
    bx       lr                       @ 02265630 1eff2fe1
    .word    0x022759C0          @ 02265634

@ ======================================================================
@ thunk_02265638  [arm]  addr=0x02265638 size=0x24  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_02265638:
    .arm
    ldr      r0, [pc, #4]             @ 02265638 04009fe5
    ldr      r0, [r0, #0x34]          @ 0226563C 340090e5
    bx       lr                       @ 02265640 1eff2fe1
    .word    0x022759C0          @ 02265644
    .word    0xE59F0004          @ 02265648
    .word    0xE5900044          @ 0226564C
    .word    0xE12FFF1E          @ 02265650
    .word    0x022759C0          @ 02265654
    .word    0xE12FFF1E          @ 02265658

@ ======================================================================
@ format_0226565C  [arm]  addr=0x0226565C size=0xC4  category=format (inferred)
@   - Uses multiply instructions
@   - Calls: wh_log_state_transition, format_02265720, format_022641C4
@   - Called from 0 known site(s)
@ ======================================================================
format_0226565C:
    .arm
    push     {r3, r4, r5, lr}         @ 0226565C 38402de9
    sub      sp, sp, #8               @ 02265660 08d04de2
    add      r0, sp, #0               @ 02265664 00008de2
    bl       sub_0200747C             @ 02265668 8387f6eb
    ldr      r1, [pc, #0xa0]          @ 0226566C a0109fe5
    ldrh     r0, [sp]                 @ 02265670 b000dde1
    ldr      r2, [r1]                 @ 02265674 002091e5
    ldrh     r1, [sp, #2]             @ 02265678 b210dde1
    add      r0, r0, r2               @ 0226567C 020080e0
    ldrh     r2, [sp, #4]             @ 02265680 b420dde1
    add      r1, r1, r0               @ 02265684 001081e0
    ldr      r0, [pc, #0x88]          @ 02265688 88009fe5
    add      r1, r2, r1               @ 0226568C 011082e0
    mul      r0, r1, r0               @ 02265690 910000e0
    add      r0, r0, #0x39            @ 02265694 390080e2
    ldr      r1, [pc, #0x7c]          @ 02265698 7c109fe5
    add      r0, r0, #0x3000          @ 0226569C 030a80e2
    str      r0, [r1, #0x20]          @ 022656A0 200081e5
    mov      r5, #0                   @ 022656A4 0050a0e3
    strh     r5, [r1, #0xc]           @ 022656A8 bc50c1e1
    mov      r2, #0x65                @ 022656AC 6520a0e3
    mov      r0, #3                   @ 022656B0 0300a0e3
    strh     r2, [r1, #2]             @ 022656B4 b220c1e1
    bl       wh_log_state_transition  @ 022656B8 a1faffeb
    mov      r4, #1                   @ 022656BC 0140a0e3
    mov      r0, r4                   @ 022656C0 0400a0e1
    bl       format_02265720          @ 022656C4 150000eb
    cmp      r0, #0x18                @ 022656C8 180050e3
    bne      loc_022656EC             @ 022656CC 0600001a
    mov      r0, #0x18                @ 022656D0 1800a0e3
    bl       format_022641C4          @ 022656D4 bafaffeb
    mov      r0, #9                   @ 022656D8 0900a0e3
    bl       wh_log_state_transition  @ 022656DC 98faffeb
    add      sp, sp, #8               @ 022656E0 08d08de2
    mov      r0, r5                   @ 022656E4 0500a0e1
    pop      {r3, r4, r5, pc}         @ 022656E8 3880bde8
loc_022656EC:
    cmp      r0, #2                   @ 022656EC 020050e3
    addeq    sp, sp, #8               @ 022656F0 08d08d02
    moveq    r0, r4                   @ 022656F4 0400a001
    popeq    {r3, r4, r5, pc}         @ 022656F8 3880bd08
    bl       format_022641C4          @ 022656FC b0faffeb
    mov      r0, #9                   @ 02265700 0900a0e3
    bl       wh_log_state_transition  @ 02265704 8efaffeb
    mov      r0, r5                   @ 02265708 0500a0e1
    add      sp, sp, #8               @ 0226570C 08d08de2
    pop      {r3, r4, r5, pc}         @ 02265710 3880bde8
    .word    0x02FFFC3C          @ 02265714
    .word    0x00010DCD          @ 02265718
    .word    0x022759C0          @ 0226571C

@ ======================================================================
@ format_02265720  [arm]  addr=0x02265720 size=0xA0  category=format (inferred)
@   - Contains a loop
@   - Calls: format_022641C4, wh_log_state_transition, format_02265890
@   - Called from 2 known site(s)
@ ======================================================================
format_02265720:
    .arm
    push     {r4, lr}                 @ 02265720 10402de9
    mov      r4, r0                   @ 02265724 0040a0e1
    bl       sub_020120A0             @ 02265728 5cb2f6eb
    cmp      r0, #0x8000              @ 0226572C 020950e3
    bne      loc_02265750             @ 02265730 0600001a
    mov      r4, #3                   @ 02265734 0340a0e3
    mov      r0, r4                   @ 02265738 0400a0e1
    bl       format_022641C4          @ 0226573C a0faffeb
    mov      r0, #9                   @ 02265740 0900a0e3
    bl       wh_log_state_transition  @ 02265744 7efaffeb
    mov      r0, r4                   @ 02265748 0400a0e1
    pop      {r4, pc}                 @ 0226574C 1080bde8
loc_02265750:
    cmp      r0, #0                   @ 02265750 000050e3
    bne      loc_02265770             @ 02265754 0500001a
    mov      r0, #0x16                @ 02265758 1600a0e3
    bl       format_022641C4          @ 0226575C 98faffeb
    mov      r0, #9                   @ 02265760 0900a0e3
    bl       wh_log_state_transition  @ 02265764 76faffeb
    mov      r0, #0x18                @ 02265768 1800a0e3
    pop      {r4, pc}                 @ 0226576C 1080bde8
loc_02265770:
    sub      r1, r4, #1               @ 02265770 011044e2
    mov      r2, #1                   @ 02265774 0120a0e3
    tst      r0, r2, lsl r1           @ 02265778 120110e1
    bne      loc_022657A4             @ 0226577C 0800001a
loc_02265780:
    add      r1, r4, #1               @ 02265780 011084e2
    lsl      r1, r1, #0x10            @ 02265784 0118a0e1
    lsr      r4, r1, #0x10            @ 02265788 2148a0e1
    cmp      r4, #0x10                @ 0226578C 100054e3
    movhi    r0, #0x18                @ 02265790 1800a083
    pophi    {r4, pc}                 @ 02265794 1080bd88
    sub      r1, r4, #1               @ 02265798 011044e2
    tst      r0, r2, lsl r1           @ 0226579C 120110e1
    beq      loc_02265780             @ 022657A0 f6ffff0a
loc_022657A4:
    ldr      r0, [pc, #0x10]          @ 022657A4 10009fe5 | func pointer
    mov      r1, r4                   @ 022657A8 0410a0e1
    bl       format_02265890          @ 022657AC 370000eb
    lsl      r0, r0, #0x10            @ 022657B0 0008a0e1
    lsr      r0, r0, #0x10            @ 022657B4 2008a0e1
    pop      {r4, pc}                 @ 022657B8 1080bde8
    .word    0x022657C0          @ 022657BC | func pointer -> wh_measure_channel

@ ======================================================================
@ wh_measure_channel  [arm]  addr=0x022657C0 size=0x70  category=format
@   - References strings: "channel %d bratio = 0x%x\n"
@   - Calls: format_022641C4, wh_log_state_transition, format_02265830
@   - Called from 0 known site(s)
@ ======================================================================
wh_measure_channel:
    .arm
    push     {r4, lr}                 @ 022657C0 10402de9
    mov      r4, r0                   @ 022657C4 0040a0e1
    ldrh     r0, [r4, #2]             @ 022657C8 b200d4e1
    cmp      r0, #0                   @ 022657CC 000050e3
    beq      loc_022657E4             @ 022657D0 0300000a
    bl       format_022641C4          @ 022657D4 7afaffeb
    mov      r0, #9                   @ 022657D8 0900a0e3
    bl       wh_log_state_transition  @ 022657DC 58faffeb
    pop      {r4, pc}                 @ 022657E0 1080bde8
loc_022657E4:
    ldr      r0, [pc, #0x9c]          @ 022657E4 9c009fe5
    ldr      r3, [r0, #0x24]          @ 022657E8 243090e5
    cmp      r3, #0                   @ 022657EC 000053e3
    beq      loc_02265804             @ 022657F0 0300000a
    ldrh     r1, [r4, #8]             @ 022657F4 b810d4e1
    ldrh     r2, [r4, #0xa]           @ 022657F8 ba20d4e1
    ldr      r0, [pc, #0x88]          @ 022657FC 88009fe5 | string "channel %d bratio = 0x%x\n"
    blx      r3                       @ 02265800 33ff2fe1
loc_02265804:
    ldr      r1, [pc, #0x7c]          @ 02265804 7c109fe5
    ldrh     r3, [r4, #0xa]           @ 02265808 ba30d4e1
    ldrh     r0, [r1, #2]             @ 0226580C b200d1e1
    ldrh     ip, [r4, #8]             @ 02265810 b8c0d4e1
    cmp      r0, r3                   @ 02265814 030050e1
    bls      format_02265830          @ 02265818 0400009a
    sub      r0, ip, #1               @ 0226581C 01004ce2
    mov      r2, #1                   @ 02265820 0120a0e3
    lsl      r0, r2, r0               @ 02265824 1200a0e1
    strh     r3, [r1, #2]             @ 02265828 b230c1e1
    b        loc_0226584C             @ 0226582C 060000ea

@ ======================================================================
@ format_02265830  [arm]  addr=0x02265830 size=0x60  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02265720, wh_log_state_transition
@   - Called from 1 known site(s)
@ ======================================================================
format_02265830:
    .arm
    bne      loc_02265850             @ 02265830 0600001a
    sub      r0, ip, #1               @ 02265834 01004ce2
    mov      r2, #1                   @ 02265838 0120a0e3
    lsl      r0, r2, r0               @ 0226583C 1200a0e1
    ldrh     r2, [r1, #6]             @ 02265840 b620d1e1
    lsl      r0, r0, #0x10            @ 02265844 0008a0e1
    orr      r0, r2, r0, lsr #16      @ 02265848 200882e1
loc_0226584C:
    strh     r0, [r1, #6]             @ 0226584C b600c1e1
loc_02265850:
    add      r0, ip, #1               @ 02265850 01008ce2
    lsl      r0, r0, #0x10            @ 02265854 0008a0e1
    lsr      r0, r0, #0x10            @ 02265858 2008a0e1
    bl       format_02265720          @ 0226585C afffffeb
    cmp      r0, #0x18                @ 02265860 180050e3
    bne      loc_02265874             @ 02265864 0200001a
    mov      r0, #7                   @ 02265868 0700a0e3
    bl       wh_log_state_transition  @ 0226586C 34faffeb
    pop      {r4, pc}                 @ 02265870 1080bde8
loc_02265874:
    cmp      r0, #2                   @ 02265874 020050e3
    popeq    {r4, pc}                 @ 02265878 1080bd08
    mov      r0, #9                   @ 0226587C 0900a0e3
    bl       wh_log_state_transition  @ 02265880 2ffaffeb
    pop      {r4, pc}                 @ 02265884 1080bde8
    .word    0x022759C0          @ 02265888
    .word    0x022755F8          @ 0226588C | ptr to string "channel %d bratio = 0x%x\n"

@ ======================================================================
@ format_02265890  [arm]  addr=0x02265890 size=0x20  category=format (inferred)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
format_02265890:
    .arm
    push     {r3, lr}                 @ 02265890 08402de9
    mov      r3, r1                   @ 02265894 0130a0e1
    mov      ip, #0x1e                @ 02265898 1ec0a0e3
    mov      r1, #3                   @ 0226589C 0310a0e3
    mov      r2, #0x11                @ 022658A0 1120a0e3
    str      ip, [sp]                 @ 022658A4 00c08de5
    bl       sub_02013FEC             @ 022658A8 cfb9f6eb
    pop      {r3, pc}                 @ 022658AC 0880bde8

@ ======================================================================
@ wh_decide_channel  [arm]  addr=0x022658B0 size=0x5C  category=format
@   - References strings: "decided channel = %d\n"
@   - Calls: wh_log_state_transition, sub_0226590C
@   - Called from 0 known site(s)
@ ======================================================================
wh_decide_channel:
    .arm
    push     {r4, lr}                 @ 022658B0 10402de9
    ldr      r0, [pc, #0x48]          @ 022658B4 48009fe5
    ldr      r0, [r0, #0x4c]          @ 022658B8 4c0090e5
    cmp      r0, #7                   @ 022658BC 070050e3
    beq      loc_022658C8             @ 022658C0 0000000a
    bl       cache_mpu_020076A4       @ 022658C4 7687f6eb
loc_022658C8:
    mov      r0, #1                   @ 022658C8 0100a0e3
    bl       wh_log_state_transition  @ 022658CC 1cfaffeb
    ldr      r4, [pc, #0x2c]          @ 022658D0 2c409fe5
    ldrh     r0, [r4, #6]             @ 022658D4 b600d4e1
    bl       sub_0226590C             @ 022658D8 0b0000eb
    strh     r0, [r4, #0xc]           @ 022658DC bc00c4e1
    ldr      r2, [r4, #0x24]          @ 022658E0 242094e5
    cmp      r2, #0                   @ 022658E4 000052e3
    beq      loc_022658F8             @ 022658E8 0200000a
    ldrh     r1, [r4, #0xc]           @ 022658EC bc10d4e1
    ldr      r0, [pc, #0x10]          @ 022658F0 10009fe5 | string "decided channel = %d\n"
    blx      r2                       @ 022658F4 32ff2fe1
loc_022658F8:
    ldr      r0, [pc, #4]             @ 022658F8 04009fe5
    ldrh     r0, [r0, #0xc]           @ 022658FC bc00d0e1
    pop      {r4, pc}                 @ 02265900 1080bde8
    .word    0x022759C0          @ 02265904
    .word    0x02275614          @ 02265908 | ptr to string "decided channel = %d\n"

@ ======================================================================
@ sub_0226590C  [arm]  addr=0x0226590C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0226590C:
    .arm
    push     {r3, lr}                 @ 0226590C 08402de9
    mov      r3, #0                   @ 02265910 0030a0e3
    mov      r1, r3                   @ 02265914 0310a0e1
    mov      lr, r3                   @ 02265918 03e0a0e1
    mov      ip, #1                   @ 0226591C 01c0a0e3

@ ======================================================================
@ sub_02265920  [arm]  addr=0x02265920 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02265920
@   - Called from 1 known site(s)
@ ======================================================================
sub_02265920:
    .arm
    tst      r0, ip, lsl lr           @ 02265920 1c0e10e1
    beq      loc_02265940             @ 02265924 0500000a
    add      r3, lr, #1               @ 02265928 01308ee2
    add      r2, r1, #1               @ 0226592C 012081e2
    lsl      r1, r3, #0x10            @ 02265930 0318a0e1
    lsl      r2, r2, #0x10            @ 02265934 0228a0e1
    asr      r3, r1, #0x10            @ 02265938 4138a0e1
    lsr      r1, r2, #0x10            @ 0226593C 2218a0e1
loc_02265940:
    add      r2, lr, #1               @ 02265940 01208ee2
    lsl      r2, r2, #0x10            @ 02265944 0228a0e1
    asr      lr, r2, #0x10            @ 02265948 42e8a0e1
    cmp      lr, #0x10                @ 0226594C 10005ee3
    blt      sub_02265920             @ 02265950 f2ffffba
    cmp      r1, #1                   @ 02265954 010051e3
    movls    r0, r3                   @ 02265958 0300a091
    popls    {r3, pc}                 @ 0226595C 0880bd98
    ldr      ip, [pc, #0x74]          @ 02265960 74c09fe5
    ldr      r3, [pc, #0x74]          @ 02265964 74309fe5
    ldr      lr, [ip, #0x20]          @ 02265968 20e09ce5
    mov      r2, #0                   @ 0226596C 0020a0e3
    mul      r3, lr, r3               @ 02265970 9e0303e0
    add      r3, r3, #0x39            @ 02265974 393083e2
    add      lr, r3, #0x3000          @ 02265978 03ea83e2
    and      r3, lr, #0xff            @ 0226597C ff300ee2
    mul      r3, r1, r3               @ 02265980 910303e0
    lsl      r1, r3, #8               @ 02265984 0314a0e1
    str      lr, [ip, #0x20]          @ 02265988 20e08ce5
    lsr      r3, r1, #0x10            @ 0226598C 2138a0e1

@ ======================================================================
@ sub_02265990  [arm]  addr=0x02265990 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02265990
@   - Called from 1 known site(s)
@ ======================================================================
sub_02265990:
    .arm
    tst      r0, #1                   @ 02265990 010010e3
    beq      loc_022659B8             @ 02265994 0700000a
    cmp      r3, #0                   @ 02265998 000053e3
    addeq    r0, r2, #1               @ 0226599C 01008202
    lsleq    r0, r0, #0x10            @ 022659A0 0008a001
    asreq    r0, r0, #0x10            @ 022659A4 4008a001
    popeq    {r3, pc}                 @ 022659A8 0880bd08
    sub      r1, r3, #1               @ 022659AC 011043e2
    lsl      r1, r1, #0x10            @ 022659B0 0118a0e1
    lsr      r3, r1, #0x10            @ 022659B4 2138a0e1
loc_022659B8:
    add      r1, r2, #1               @ 022659B8 011082e2
    lsl      r1, r1, #0x10            @ 022659BC 0118a0e1
    lsl      r0, r0, #0xf             @ 022659C0 8007a0e1
    asr      r2, r1, #0x10            @ 022659C4 4128a0e1
    cmp      r2, #0x10                @ 022659C8 100052e3
    lsr      r0, r0, #0x10            @ 022659CC 2008a0e1
    blt      sub_02265990             @ 022659D0 eeffffba
    mov      r0, #0                   @ 022659D4 0000a0e3
    pop      {r3, pc}                 @ 022659D8 0880bde8
    .word    0x022759C0          @ 022659DC
    .word    0x00010DCD          @ 022659E0

@ ======================================================================
@ format_022659E4  [arm]  addr=0x022659E4 size=0xBC  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02265AC4
@   - Called from 0 known site(s)
@ ======================================================================
format_022659E4:
    .arm
    push     {r4, r5, r6, lr}         @ 022659E4 70402de9
    ldr      r0, [pc, #0x98]          @ 022659E8 98009fe5
    ldrh     r1, [r0, #8]             @ 022659EC b810d0e1
    cmp      r1, #0                   @ 022659F0 000051e3
    movne    r0, #0                   @ 022659F4 0000a013
    popne    {r4, r5, r6, pc}         @ 022659F8 7080bd18
    ldr      r1, [r0, #0x38]          @ 022659FC 381090e5
    ldr      r4, [pc, #0x80]          @ 02265A00 80409fe5
    cmp      r1, #0                   @ 02265A04 000051e3
    ldreq    r1, [pc, #0x7c]          @ 02265A08 7c109f05 | func pointer
    mov      r6, #0                   @ 02265A0C 0060a0e3
    streq    r1, [r0, #0x38]          @ 02265A10 38108005
    str      r6, [r4, #0x10]          @ 02265A14 106084e5
    str      r6, [r4, #0x18]          @ 02265A18 186084e5
    str      r6, [r4, #0x40]          @ 02265A1C 406084e5
    strh     r6, [r4]                 @ 02265A20 b060c4e1
    mov      r5, #1                   @ 02265A24 0150a0e3
    strh     r5, [r4, #0xa]           @ 02265A28 ba50c4e1
    ldr      r3, [pc, #0x5c]          @ 02265A2C 5c309fe5
    str      r6, [r4, #0x44]          @ 02265A30 446084e5
    str      r6, [r3]                 @ 02265A34 006083e5
    ldr      r0, [pc, #0x54]          @ 02265A38 54009fe5
    mov      r1, r6                   @ 02265A3C 0610a0e1
    mov      r2, #0x400               @ 02265A40 012ba0e3
    strh     r6, [r3, #4]             @ 02265A44 b460c3e1
    bl       mi_cpu_fill8             @ 02265A48 4e89f6eb
    ldr      r0, [pc, #0x44]          @ 02265A4C 44009fe5
    mov      r1, r6                   @ 02265A50 0610a0e1
    mov      r2, #0xc0                @ 02265A54 c020a0e3
    bl       mi_cpu_fill8             @ 02265A58 4a89f6eb
    ldr      r0, [pc, #0x38]          @ 02265A5C 38009fe5
    mov      r1, r6                   @ 02265A60 0610a0e1
    mov      r2, #0x18                @ 02265A64 1820a0e3
    bl       mi_cpu_fill8             @ 02265A68 4689f6eb
    str      r6, [r4, #0x14]          @ 02265A6C 146084e5
    bl       format_02265AC4          @ 02265A70 130000eb
    cmp      r0, #0                   @ 02265A74 000050e3
    moveq    r0, r6                   @ 02265A78 0600a001
    movne    r0, r5                   @ 02265A7C 0500a011
    strhne   r5, [r4, #8]             @ 02265A80 b850c411
    pop      {r4, r5, r6, pc}         @ 02265A84 7080bde8
    .word    0x022759C0          @ 02265A88
    .word    0x02265AA0          @ 02265A8C | func pointer -> format_02265AA0
    .word    0x02275A60          @ 02265A90
    .word    0x02275F60          @ 02265A94
    .word    0x02275B00          @ 02265A98
    .word    0x02275A34          @ 02265A9C

@ ======================================================================
@ format_02265AA0  [arm]  addr=0x02265AA0 size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_02265AA0:
    .arm
    push     {r3, lr}                 @ 02265AA0 08402de9
    ldrh     r0, [r0, #2]             @ 02265AA4 b200d0e1
    cmp      r0, #8                   @ 02265AA8 080050e3
    popne    {r3, pc}                 @ 02265AAC 0880bd18
    mov      r0, #8                   @ 02265AB0 0800a0e3
    bl       format_022641C4          @ 02265AB4 c2f9ffeb
    mov      r0, #0xa                 @ 02265AB8 0a00a0e3
    bl       wh_log_state_transition  @ 02265ABC a0f9ffeb
    pop      {r3, pc}                 @ 02265AC0 0880bde8

@ ======================================================================
@ format_02265AC4  [arm]  addr=0x02265AC4 size=0x44  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
format_02265AC4:
    .arm
    push     {r3, lr}                 @ 02265AC4 08402de9
    mov      r0, #3                   @ 02265AC8 0300a0e3
    bl       wh_log_state_transition  @ 02265ACC 9cf9ffeb
    ldr      r0, [pc, #0x28]          @ 02265AD0 28009fe5
    ldr      r1, [pc, #0x28]          @ 02265AD4 28109fe5 | func pointer
    mov      r2, #2                   @ 02265AD8 0220a0e3
    bl       thunk_02012594           @ 02265ADC acb2f6eb
    cmp      r0, #2                   @ 02265AE0 020050e3
    moveq    r0, #1                   @ 02265AE4 0100a003
    popeq    {r3, pc}                 @ 02265AE8 0880bd08
    bl       format_022641C4          @ 02265AEC b4f9ffeb
    mov      r0, #0xa                 @ 02265AF0 0a00a0e3
    bl       wh_log_state_transition  @ 02265AF4 92f9ffeb
    mov      r0, #0                   @ 02265AF8 0000a0e3
    pop      {r3, pc}                 @ 02265AFC 0880bde8
    .word    0x022773A0          @ 02265B00
    .word    0x02265B08          @ 02265B04 | func pointer -> format_02265B08

@ ======================================================================
@ format_02265B08  [arm]  addr=0x02265B08 size=0x54  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_02265B08:
    .arm
    push     {r3, lr}                 @ 02265B08 08402de9
    ldrh     r0, [r0, #2]             @ 02265B0C b200d0e1
    cmp      r0, #0                   @ 02265B10 000050e3
    beq      loc_02265B28             @ 02265B14 0300000a
    bl       format_022641C4          @ 02265B18 a9f9ffeb
    mov      r0, #0xa                 @ 02265B1C 0a00a0e3
    bl       wh_log_state_transition  @ 02265B20 87f9ffeb
    pop      {r3, pc}                 @ 02265B24 0880bde8
loc_02265B28:
    ldr      r0, [pc, #0x28]          @ 02265B28 28009fe5
    ldr      r0, [r0, #0x38]          @ 02265B2C 380090e5
    bl       sub_02011D08             @ 02265B30 74b0f6eb
    cmp      r0, #0                   @ 02265B34 000050e3
    beq      loc_02265B4C             @ 02265B38 0300000a
    bl       format_022641C4          @ 02265B3C a0f9ffeb
    mov      r0, #0xa                 @ 02265B40 0a00a0e3
    bl       wh_log_state_transition  @ 02265B44 7ef9ffeb
    pop      {r3, pc}                 @ 02265B48 0880bde8
loc_02265B4C:
    mov      r0, #1                   @ 02265B4C 0100a0e3
    bl       wh_log_state_transition  @ 02265B50 7bf9ffeb
    pop      {r3, pc}                 @ 02265B54 0880bde8
    .word    0x022759C0          @ 02265B58

@ ======================================================================
@ wh_setup_connection_a  [arm]  addr=0x02265B5C size=0x104  category=format
@   - References strings: "recv buffer size = %d\n" | "send buffer size = %d\n" | "unknown connect mode %d\n"
@   - Calls: wh_log_state_transition, format_022641E0
@   - Called from 0 known site(s)
@ ======================================================================
wh_setup_connection_a:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02265B5C f0412de9
    ldr      r8, [pc, #0xe4]          @ 02265B60 e4809fe5
    mov      r6, r0                   @ 02265B64 0060a0e1
    ldr      r0, [r8, #0x4c]          @ 02265B68 4c0098e5
    mov      r5, r1                   @ 02265B6C 0150a0e1
    mov      r4, r2                   @ 02265B70 0240a0e1
    cmp      r0, #1                   @ 02265B74 010050e3
    beq      loc_02265B80             @ 02265B78 0000000a
    bl       cache_mpu_020076A4       @ 02265B7C c886f6eb
loc_02265B80:
    mov      r1, #0x140               @ 02265B80 051da0e3
    str      r1, [r8, #0x10]          @ 02265B84 101088e5
    mov      r0, #0x120               @ 02265B88 120ea0e3
    str      r0, [r8, #0x18]          @ 02265B8C 180088e5
    ldr      r2, [r8, #0x24]          @ 02265B90 242098e5
    cmp      r2, #0                   @ 02265B94 000052e3
    beq      loc_02265BA4             @ 02265B98 0100000a
    ldr      r0, [pc, #0xac]          @ 02265B9C ac009fe5 | string "recv buffer size = %d\n"
    blx      r2                       @ 02265BA0 32ff2fe1
loc_02265BA4:
    ldr      r2, [r8, #0x24]          @ 02265BA4 242098e5
    cmp      r2, #0                   @ 02265BA8 000052e3
    beq      loc_02265BBC             @ 02265BAC 0200000a
    ldr      r1, [r8, #0x18]          @ 02265BB0 181098e5
    ldr      r0, [pc, #0x98]          @ 02265BB4 98009fe5 | string "send buffer size = %d\n"
    blx      r2                       @ 02265BB8 32ff2fe1
loc_02265BBC:
    mov      r0, #3                   @ 02265BBC 0300a0e3
    str      r6, [r8, #0x34]          @ 02265BC0 346088e5
    bl       wh_log_state_transition  @ 02265BC4 5ef9ffeb
    ldr      r7, [pc, #0x88]          @ 02265BC8 88709fe5
    strh     r5, [r7, #0xc]           @ 02265BCC bc50c7e1
    strh     r4, [r7, #0x32]          @ 02265BD0 b243c7e1
    bl       sub_02012154             @ 02265BD4 5eb1f6eb
    strh     r0, [r7, #0x18]          @ 02265BD8 b801c7e1
    mov      r0, #0x104               @ 02265BDC 410fa0e3
    strh     r0, [r7, #0x34]          @ 02265BE0 b403c7e1
    mov      r0, #0x80                @ 02265BE4 8000a0e3
    strh     r0, [r7, #0x36]          @ 02265BE8 b603c7e1
    mov      r1, #1                   @ 02265BEC 0110a0e3
    strh     r1, [r7, #0x10]          @ 02265BF0 b011c7e1
    mov      r0, #0                   @ 02265BF4 0000a0e3
    strh     r0, [r7, #0x16]          @ 02265BF8 b601c7e1
    strh     r0, [r7, #0x12]          @ 02265BFC b201c7e1
    strh     r1, [r7, #0xe]           @ 02265C00 be10c7e1
    cmp      r6, #2                   @ 02265C04 020056e3
    movne    r1, r0                   @ 02265C08 0010a011
    ldr      r0, [pc, #0x44]          @ 02265C0C 44009fe5
    cmp      r6, #0                   @ 02265C10 000056e3
    cmpne    r6, #2                   @ 02265C14 02005613
    strh     r1, [r0, #0x14]          @ 02265C18 b411c0e1
    cmpne    r6, #4                   @ 02265C1C 04005613
    bne      loc_02265C2C             @ 02265C20 0100001a
    bl       format_022641E0          @ 02265C24 6df9ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02265C28 f081bde8
loc_02265C2C:
    ldr      r2, [r8, #0x24]          @ 02265C2C 242098e5
    cmp      r2, #0                   @ 02265C30 000052e3
    beq      loc_02265C44             @ 02265C34 0200000a
    ldr      r0, [pc, #0x1c]          @ 02265C38 1c009fe5 | string "unknown connect mode %d\n"
    mov      r1, r6                   @ 02265C3C 0610a0e1
    blx      r2                       @ 02265C40 32ff2fe1
loc_02265C44:
    mov      r0, #0                   @ 02265C44 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02265C48 f081bde8
    .word    0x022759C0          @ 02265C4C
    .word    0x0227562C          @ 02265C50 | ptr to string "recv buffer size = %d\n"
    .word    0x02275644          @ 02265C54 | ptr to string "send buffer size = %d\n"
    .word    0x02275A60          @ 02265C58
    .word    0x0227565C          @ 02265C5C | ptr to string "unknown connect mode %d\n"

@ ======================================================================
@ wh_setup_connection_b  [arm]  addr=0x02265C60 size=0xDC  category=format
@   - References strings: "recv buffer size = %d\n" | "send buffer size = %d\n" | "unknown connect mode %d\n"
@   - Calls: wh_log_state_transition, format_02264DE0, WH_StateInStartChild
@   - Called from 0 known site(s)
@ ======================================================================
wh_setup_connection_b:
    .arm
    push     {r4, r5, r6, lr}         @ 02265C60 70402de9
    ldr      r6, [pc, #0xbc]          @ 02265C64 bc609fe5
    mov      r5, r0                   @ 02265C68 0050a0e1
    ldr      r0, [r6, #0x4c]          @ 02265C6C 4c0096e5
    mov      r4, r1                   @ 02265C70 0140a0e1
    cmp      r0, #1                   @ 02265C74 010050e3
    beq      loc_02265C80             @ 02265C78 0000000a
    bl       cache_mpu_020076A4       @ 02265C7C 8886f6eb
loc_02265C80:
    mov      r1, #0x280               @ 02265C80 0a1da0e3
    str      r1, [r6, #0x10]          @ 02265C84 101086e5
    mov      r0, #0xa0                @ 02265C88 a000a0e3
    str      r0, [r6, #0x18]          @ 02265C8C 180086e5
    ldr      r2, [r6, #0x24]          @ 02265C90 242096e5
    cmp      r2, #0                   @ 02265C94 000052e3
    beq      loc_02265CA4             @ 02265C98 0100000a
    ldr      r0, [pc, #0x88]          @ 02265C9C 88009fe5 | string "recv buffer size = %d\n"
    blx      r2                       @ 02265CA0 32ff2fe1
loc_02265CA4:
    ldr      r2, [r6, #0x24]          @ 02265CA4 242096e5
    cmp      r2, #0                   @ 02265CA8 000052e3
    beq      loc_02265CBC             @ 02265CAC 0200000a
    ldr      r1, [r6, #0x18]          @ 02265CB0 181096e5
    ldr      r0, [pc, #0x74]          @ 02265CB4 74009fe5 | string "send buffer size = %d\n"
    blx      r2                       @ 02265CB8 32ff2fe1
loc_02265CBC:
    mov      r0, #3                   @ 02265CBC 0300a0e3
    str      r5, [r6, #0x34]          @ 02265CC0 345086e5
    bl       wh_log_state_transition  @ 02265CC4 1ef9ffeb
    cmp      r5, #1                   @ 02265CC8 010055e3
    cmpne    r5, #3                   @ 02265CCC 03005513
    beq      loc_02265CDC             @ 02265CD0 0100000a
    cmp      r5, #5                   @ 02265CD4 050055e3
    bne      loc_02265D08             @ 02265CD8 0a00001a
loc_02265CDC:
    ldr      r1, [pc, #0x50]          @ 02265CDC 50109fe5
    mov      r0, r4                   @ 02265CE0 0400a0e1
    mov      r2, #0xc0                @ 02265CE4 c020a0e3
    bl       mi_cpu_copy8             @ 02265CE8 0489f6eb
    ldr      r0, [r6, #0x1c]          @ 02265CEC 1c0096e5
    cmp      r0, #0                   @ 02265CF0 000050e3
    beq      loc_02265D00             @ 02265CF4 0100000a
    bl       format_02264DE0          @ 02265CF8 38fcffeb
    pop      {r4, r5, r6, pc}         @ 02265CFC 7080bde8
loc_02265D00:
    bl       WH_StateInStartChild     @ 02265D00 65fcffeb
    pop      {r4, r5, r6, pc}         @ 02265D04 7080bde8
loc_02265D08:
    ldr      r2, [r6, #0x24]          @ 02265D08 242096e5
    cmp      r2, #0                   @ 02265D0C 000052e3
    beq      loc_02265D20             @ 02265D10 0200000a
    ldr      r0, [pc, #0x1c]          @ 02265D14 1c009fe5 | string "unknown connect mode %d\n"
    mov      r1, r5                   @ 02265D18 0510a0e1
    blx      r2                       @ 02265D1C 32ff2fe1
loc_02265D20:
    mov      r0, #0                   @ 02265D20 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02265D24 7080bde8
    .word    0x022759C0          @ 02265D28
    .word    0x02275678          @ 02265D2C | ptr to string "recv buffer size = %d\n"
    .word    0x02275690          @ 02265D30 | ptr to string "send buffer size = %d\n"
    .word    0x02275B00          @ 02265D34
    .word    0x022756A8          @ 02265D38 | ptr to string "unknown connect mode %d\n"

@ ======================================================================
@ wh_check_initialized  [arm]  addr=0x02265D3C size=0x50  category=format (inferred)
@   - References strings: "WM not Initialized\n"
@   - Calls: wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
wh_check_initialized:
    .arm
    push     {r4, lr}                 @ 02265D3C 10402de9
    ldr      r4, [pc, #0x38]          @ 02265D40 38409fe5
    ldr      r1, [pc, #0x38]          @ 02265D44 38109fe5 | func pointer
    str      r0, [r4, #0x40]          @ 02265D48 400084e5
    mov      r0, #0xe                 @ 02265D4C 0e00a0e3
    mov      r2, #0                   @ 02265D50 0020a0e3
    bl       sub_02011D4C             @ 02265D54 fcaff6eb
    cmp      r0, #0                   @ 02265D58 000050e3
    popeq    {r4, pc}                 @ 02265D5C 1080bd08
    mov      r0, #9                   @ 02265D60 0900a0e3
    bl       wh_log_state_transition  @ 02265D64 f6f8ffeb
    ldr      r1, [r4, #0x24]          @ 02265D68 241094e5
    cmp      r1, #0                   @ 02265D6C 000051e3
    popeq    {r4, pc}                 @ 02265D70 1080bd08
    ldr      r0, [pc, #0xc]           @ 02265D74 0c009fe5 | string "WM not Initialized\n"
    blx      r1                       @ 02265D78 31ff2fe1
    pop      {r4, pc}                 @ 02265D7C 1080bde8
    .word    0x022759C0          @ 02265D80
    .word    0x02265574          @ 02265D84 | func pointer -> sub_02265574
    .word    0x022756C4          @ 02265D88 | ptr to string "WM not Initialized\n"

@ ======================================================================
@ thunk_02265D8C  [arm]  addr=0x02265D8C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 6 known site(s)
@ ======================================================================
thunk_02265D8C:
    .arm
    ldr      ip, [pc]                 @ 02265D8C 00c09fe5 | func pointer
    bx       ip                       @ 02265D90 1cff2fe1
    .word    0x02265478          @ 02265D94 | func pointer -> format_02265478

@ ======================================================================
@ sub_02265D98  [arm]  addr=0x02265D98 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02265D98:
    .arm
    push     {r3, lr}                 @ 02265D98 08402de9
    ldr      r0, [pc, #0x34]          @ 02265D9C 34009fe5
    ldr      r0, [r0, #0x4c]          @ 02265DA0 4c0090e5
    cmp      r0, #5                   @ 02265DA4 050050e3
    bne      loc_02265DC0             @ 02265DA8 0400001a
    ldr      r0, [pc, #0x28]          @ 02265DAC 28009fe5

@ ======================================================================
@ format_02265DB0  [thumb]  addr=0x02265DB0 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022653FC, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_02265DB0:
    .thumb
    push     {r2, r3, r4, r7, lr}     @ 02265DB0 9cb5
    .hword   0xEBF6              @ 02265DB2
    .word    0xE3500000          @ 02265DB4
    .word    0x0A000000          @ 02265DB8
    .word    0xEBFFF900          @ 02265DBC
    .arm
loc_02265DC0:
    bl       format_022653FC          @ 02265DC0 8dfdffeb
    cmp      r0, #0                   @ 02265DC4 000050e3
    popne    {r3, pc}                 @ 02265DC8 0880bd18
    mov      r0, #0xa                 @ 02265DCC 0a00a0e3
    bl       wh_log_state_transition  @ 02265DD0 dbf8ffeb
    pop      {r3, pc}                 @ 02265DD4 0880bde8
    .word    0x022759C0          @ 02265DD8
    .word    0x02276B80          @ 02265DDC

@ ======================================================================
@ WH_Finalize  [arm]  addr=0x02265DE0 size=0xCC  category=format
@   - References strings: "already WH_SYSSTATE_IDLE\n" | "WH_Finalize, state = %d\n"
@   - Calls: format_02264CF4, sub_02265D98, wh_log_state_transition
@   - Called from 2 known site(s)
@ ======================================================================
WH_Finalize:
    .arm
    push     {r3, lr}                 @ 02265DE0 08402de9
    ldr      r0, [pc, #0x128]         @ 02265DE4 28019fe5
    ldr      r1, [r0, #0x4c]          @ 02265DE8 4c1090e5
    cmp      r1, #1                   @ 02265DEC 010051e3
    bne      loc_02265E0C             @ 02265DF0 0500001a
    ldr      r1, [r0, #0x24]          @ 02265DF4 241090e5
    cmp      r1, #0                   @ 02265DF8 000051e3
    popeq    {r3, pc}                 @ 02265DFC 0880bd08
    ldr      r0, [pc, #0x110]         @ 02265E00 10019fe5 | string "already WH_SYSSTATE_IDLE\n"
    blx      r1                       @ 02265E04 31ff2fe1
    pop      {r3, pc}                 @ 02265E08 0880bde8
loc_02265E0C:
    ldr      r2, [r0, #0x24]          @ 02265E0C 242090e5
    cmp      r2, #0                   @ 02265E10 000052e3
    beq      loc_02265E20             @ 02265E14 0100000a
    ldr      r0, [pc, #0xfc]          @ 02265E18 fc009fe5 | string "WH_Finalize, state = %d\n"
    blx      r2                       @ 02265E1C 32ff2fe1
loc_02265E20:
    ldr      r0, [pc, #0xec]          @ 02265E20 ec009fe5
    ldr      r0, [r0, #0x4c]          @ 02265E24 4c0090e5
    cmp      r0, #2                   @ 02265E28 020050e3
    bne      loc_02265E44             @ 02265E2C 0400001a
    bl       format_02264CF4          @ 02265E30 affbffeb
    cmp      r0, #0                   @ 02265E34 000050e3
    popne    {r3, pc}                 @ 02265E38 0880bd18
    bl       sub_02265D98             @ 02265E3C d5ffffeb
    pop      {r3, pc}                 @ 02265E40 0880bde8
loc_02265E44:
    cmp      r0, #6                   @ 02265E44 060050e3
    cmpne    r0, #5                   @ 02265E48 05005013
    cmpne    r0, #4                   @ 02265E4C 04005013
    mov      r0, #3                   @ 02265E50 0300a0e3
    beq      loc_02265E64             @ 02265E54 0200000a
    bl       wh_log_state_transition  @ 02265E58 b9f8ffeb
    bl       sub_02265D98             @ 02265E5C cdffffeb
    pop      {r3, pc}                 @ 02265E60 0880bde8
loc_02265E64:
    bl       wh_log_state_transition  @ 02265E64 b6f8ffeb
    ldr      r0, [pc, #0xa4]          @ 02265E68 a4009fe5
    ldr      r0, [r0, #0x34]          @ 02265E6C 340090e5
    cmp      r0, #5                   @ 02265E70 050050e3
    addls    pc, pc, r0, lsl #2       @ 02265E74 00f18f90
    pop      {r3, pc}                 @ 02265E78 0880bde8
    .word    0xEA00001F          @ 02265E7C
    .word    0xEA00000E          @ 02265E80
    .word    0xEA000012          @ 02265E84
    .word    0xEA000001          @ 02265E88
    .word    0xEA000015          @ 02265E8C
    .word    0xEA000004          @ 02265E90
    .word    0xEBFFFD11          @ 02265E94
    .word    0xE3500000          @ 02265E98
    .word    0x18BD8008          @ 02265E9C
    .word    0xEBFFFFBC          @ 02265EA0
    .word    0xE8BD8008          @ 02265EA4
    .word    0xE59F0070          @ 02265EA8

@ ======================================================================
@ sub_02265EAC  [thumb]  addr=0x02265EAC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02265EAC:
    .thumb
    push     {r0, r2, r3, r4, r6, lr} @ 02265EAC 5db5
    .hword   0xEBF6              @ 02265EAE
    .word    0xE3500000          @ 02265EB0
    .word    0x0A000001          @ 02265EB4
    .word    0xEBFFFFB6          @ 02265EB8
    .word    0xE8BD8008          @ 02265EBC
    .word    0xEBFFFD1C          @ 02265EC0
    .word    0xE3500000          @ 02265EC4
    .word    0x18BD8008          @ 02265EC8
    .word    0xEBFFFFB1          @ 02265ECC
    .word    0xE8BD8008          @ 02265ED0
    .word    0xEBFFFA12          @ 02265ED4
    .word    0xE3500000          @ 02265ED8
    .word    0x18BD8008          @ 02265EDC
    .word    0xEBFFFFAC          @ 02265EE0
    .word    0xE8BD8008          @ 02265EE4
    .word    0xE59F0030          @ 02265EE8

@ ======================================================================
@ sub_02265EEC  [thumb]  addr=0x02265EEC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02265EEC:
    .thumb
    push     {r0, r2, r3, r6, lr}     @ 02265EEC 4db5
    .hword   0xEBF6              @ 02265EEE
    .word    0xE3500000          @ 02265EF0
    .word    0x0A000001          @ 02265EF4
    .word    0xEBFFFFA6          @ 02265EF8
    .word    0xE8BD8008          @ 02265EFC
    .word    0xEBFFFA20          @ 02265F00
    .word    0xE3500000          @ 02265F04
    .word    0x18BD8008          @ 02265F08
    .word    0xEBFFFFA1          @ 02265F0C
    .word    0xE8BD8008          @ 02265F10
    .word    0x022759C0          @ 02265F14
    .word    0x022756D8          @ 02265F18 | ptr to string "already WH_SYSSTATE_IDLE\n"
    .word    0x022756F4          @ 02265F1C | ptr to string "WH_Finalize, state = %d\n"
    .word    0x02276B80          @ 02265F20

@ ======================================================================
@ format_02265F24  [arm]  addr=0x02265F24 size=0x58  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_02265F24:
    .arm
    push     {r3, lr}                 @ 02265F24 08402de9
    ldr      r0, [pc, #0x44]          @ 02265F28 44009fe5
    ldr      r0, [r0, #0x4c]          @ 02265F2C 4c0090e5
    cmp      r0, #1                   @ 02265F30 010050e3
    beq      loc_02265F3C             @ 02265F34 0000000a
    bl       cache_mpu_020076A4       @ 02265F38 d985f6eb
loc_02265F3C:
    mov      r0, #3                   @ 02265F3C 0300a0e3
    bl       wh_log_state_transition  @ 02265F40 7ff8ffeb
    ldr      r0, [pc, #0x2c]          @ 02265F44 2c009fe5 | func pointer
    bl       sub_02012648             @ 02265F48 beb1f6eb
    cmp      r0, #2                   @ 02265F4C 020050e3
    ldreq    r0, [pc, #0x1c]          @ 02265F50 1c009f05
    moveq    r1, #0                   @ 02265F54 0010a003
    strheq   r1, [r0, #8]             @ 02265F58 b810c001
    moveq    r0, #1                   @ 02265F5C 0100a003
    popeq    {r3, pc}                 @ 02265F60 0880bd08
    mov      r0, #9                   @ 02265F64 0900a0e3
    bl       wh_log_state_transition  @ 02265F68 75f8ffeb
    mov      r0, #0                   @ 02265F6C 0000a0e3
    pop      {r3, pc}                 @ 02265F70 0880bde8
    .word    0x022759C0          @ 02265F74
    .word    0x022655E0          @ 02265F78 | func pointer -> format_022655E0

@ ======================================================================
@ sub_02265F7C  [arm]  addr=0x02265F7C size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02267070
@   - Called from 0 known site(s)
@ ======================================================================
sub_02265F7C:
    .arm
    push     {r3, r4, r5, lr}         @ 02265F7C 38402de9
    ldr      r0, [pc, #0x50]          @ 02265F80 50009fe5 | func pointer
    ldr      r1, [pc, #0x50]          @ 02265F84 50109fe5 | func pointer
    mov      r2, #0x200               @ 02265F88 022ca0e3
    bl       cache_mpu_02079040       @ 02265F8C 2b4cf8eb
    mov      r5, r0                   @ 02265F90 0050a0e1
    ldr      r2, [r5, #0x14]          @ 02265F94 142095e5
    ldr      r1, [pc, #0x40]          @ 02265F98 40109fe5
    mov      r0, #0x40000             @ 02265F9C 0107a0e3
    str      r2, [r1]                 @ 02265FA0 002081e5
    mov      r1, #0x20                @ 02265FA4 2010a0e3
    bl       sub_02267070             @ 02265FA8 300400eb
    str      r0, [r5, #0x24]          @ 02265FAC 240085e5
    mov      r4, #0                   @ 02265FB0 0040a0e3
    str      r4, [r5, #0x1c]          @ 02265FB4 1c4085e5
    bl       sub_0208C118             @ 02265FB8 5698f8eb
    str      r0, [r5, #0x34]          @ 02265FBC 340085e5
    bl       sub_0208C0BC             @ 02265FC0 3d98f8eb
    sub      r0, r4, #1               @ 02265FC4 010044e2
    bl       sub_0208C2DC             @ 02265FC8 c398f8eb
    mov      r0, #0x1e                @ 02265FCC 1e00a0e3
    str      r0, [r5, #0x20]          @ 02265FD0 200085e5
    pop      {r3, r4, r5, pc}         @ 02265FD4 3880bde8
    .word    0x02266000          @ 02265FD8 | func pointer -> display_02266000
    .word    0x022660F4          @ 02265FDC | func pointer -> sub_022660F4
    .word    0x022782A0          @ 02265FE0
    .word    0xE59F0010          @ 02265FE4
    .word    0xE5900000          @ 02265FE8
    .word    0xE3500000          @ 02265FEC
    .word    0x03A00001          @ 02265FF0
    .word    0x13A00000          @ 02265FF4
    .word    0xE12FFF1E          @ 02265FF8
    .word    0x022782A0          @ 02265FFC

