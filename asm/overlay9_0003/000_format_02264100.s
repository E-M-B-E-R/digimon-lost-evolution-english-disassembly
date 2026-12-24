@ FILE 000_format_02264100.s  addr=0x02264100-0x02264A2C  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02264100  [arm]  addr=0x02264100 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02264118
@   - Called from 1 known site(s)
@ ======================================================================
sub_02264100:
    .arm
    cmp      r0, #0                   @ 02264100 000050e3
    blt      thunk_02264118           @ 02264104 030000ba
    cmp      r0, #0x17                @ 02264108 170050e3
    ldrlo    r1, [pc, #0xc]           @ 0226410C 0c109f35 | ptr 0x022751AC
    ldrlo    r0, [r1, r0, lsl #2]     @ 02264110 00019137
    bxlo     lr                       @ 02264114 1eff2f31

@ ======================================================================
@ thunk_02264118  [arm]  addr=0x02264118 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02264118:
    .arm
    ldr      r0, [pc, #4]             @ 02264118 04009fe5 | ptr 0x02275274
    bx       lr                       @ 0226411C 1eff2fe1
    .word    0x022751AC          @ 02264120
    .word    0x02275274          @ 02264124

@ ======================================================================
@ sub_02264128  [arm]  addr=0x02264128 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02264128:
    .arm
    cmp      r0, #0x1b                @ 02264128 1b0050e3
    ldrlo    r1, [pc, #8]             @ 0226412C 08109f35 | ptr 0x02275208
    ldrlo    r0, [r1, r0, lsl #2]     @ 02264130 00019137
    ldrhs    r0, [pc, #4]             @ 02264134 04009f25 | ptr 0x02275278
    bx       lr                       @ 02264138 1eff2fe1
    .word    0x02275208          @ 0226413C
    .word    0x02275278          @ 02264140

@ ======================================================================
@ wh_log_state_transition  [arm]  addr=0x02264144 size=0x80  category=format
@   - References strings: "%s -> "
@   - Leaf function (calls nothing)
@   - Called from 43 known site(s)
@ ======================================================================
wh_log_state_transition:
    .arm
    push     {r3, r4, r5, lr}         @ 02264144 38402de9
    ldr      r1, [pc, #0x64]          @ 02264148 64109fe5
    mov      r5, r0                   @ 0226414C 0050a0e1
    ldr      r2, [r1, #0x24]          @ 02264150 242091e5
    ldr      r4, [r1, #0x4c]          @ 02264154 4c4091e5
    cmp      r2, #0                   @ 02264158 000052e3
    beq      loc_02264170             @ 0226415C 0300000a
    ldr      r1, [pc, #0x50]          @ 02264160 50109fe5 | ptr 0x02274BA4
    ldr      r0, [pc, #0x50]          @ 02264164 50009fe5 | string "%s -> "
    ldr      r1, [r1, r4, lsl #2]     @ 02264168 041191e7
    blx      r2                       @ 0226416C 32ff2fe1
loc_02264170:
    ldr      r0, [pc, #0x3c]          @ 02264170 3c009fe5
    str      r5, [r0, #0x4c]          @ 02264174 4c5080e5
    ldr      r2, [r0, #0x24]          @ 02264178 242090e5
    cmp      r2, #0                   @ 0226417C 000052e3
    beq      loc_02264194             @ 02264180 0300000a
    ldr      r1, [pc, #0x2c]          @ 02264184 2c109fe5 | ptr 0x02274BA4
    ldr      r0, [pc, #0x30]          @ 02264188 30009fe5 | ptr 0x02275284
    ldr      r1, [r1, r5, lsl #2]     @ 0226418C 051191e7
    blx      r2                       @ 02264190 32ff2fe1
loc_02264194:
    ldr      r0, [pc, #0x18]          @ 02264194 18009fe5
    ldr      r2, [r0, #0x2c]          @ 02264198 2c2090e5
    cmp      r2, #0                   @ 0226419C 000052e3
    popeq    {r3, r4, r5, pc}         @ 022641A0 3880bd08
    ldr      r0, [r0, #0x4c]          @ 022641A4 4c0090e5
    mov      r1, r4                   @ 022641A8 0410a0e1
    blx      r2                       @ 022641AC 32ff2fe1
    pop      {r3, r4, r5, pc}         @ 022641B0 3880bde8
    .word    0x022759C0          @ 022641B4
    .word    0x02274BA4          @ 022641B8
    .word    0x0227527C          @ 022641BC | ptr to string "%s -> "
    .word    0x02275284          @ 022641C0

@ ======================================================================
@ format_022641C4  [arm]  addr=0x022641C4 size=0x1C  category=format (inferred)
@   - Leaf function (calls nothing)
@   - Called from 38 known site(s)
@ ======================================================================
format_022641C4:
    .arm
    ldr      r1, [pc, #0x10]          @ 022641C4 10109fe5
    ldr      r2, [r1, #0x4c]          @ 022641C8 4c2091e5
    sub      r2, r2, #9               @ 022641CC 092042e2
    cmp      r2, #1                   @ 022641D0 010052e3
    strhi    r0, [r1, #0x44]          @ 022641D4 44008185
    bx       lr                       @ 022641D8 1eff2fe1
    .word    0x022759C0          @ 022641DC

@ ======================================================================
@ format_022641E0  [arm]  addr=0x022641E0 size=0x40  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
format_022641E0:
    .arm
    push     {r3, lr}                 @ 022641E0 08402de9
    mov      r0, #3                   @ 022641E4 0300a0e3
    bl       wh_log_state_transition  @ 022641E8 d5ffffeb
    ldr      r0, [pc, #0x24]          @ 022641EC 24009fe5 | func pointer
    ldr      r1, [pc, #0x24]          @ 022641F0 24109fe5
    bl       sub_0201268C             @ 022641F4 24b9f6eb
    cmp      r0, #2                   @ 022641F8 020050e3
    moveq    r0, #1                   @ 022641FC 0100a003
    popeq    {r3, pc}                 @ 02264200 0880bd08
    bl       format_022641C4          @ 02264204 eeffffeb
    mov      r0, #9                   @ 02264208 0900a0e3
    bl       wh_log_state_transition  @ 0226420C ccffffeb
    mov      r0, #0                   @ 02264210 0000a0e3
    pop      {r3, pc}                 @ 02264214 0880bde8
    .word    0x02264220          @ 02264218 | func pointer -> format_02264220
    .word    0x02275A60          @ 0226421C

@ ======================================================================
@ format_02264220  [arm]  addr=0x02264220 size=0x64  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4, wh_log_state_transition, format_02264284, sub_02264320
@   - Called from 0 known site(s)
@ ======================================================================
format_02264220:
    .arm
    push     {r3, lr}                 @ 02264220 08402de9
    ldrh     r0, [r0, #2]             @ 02264224 b200d0e1
    cmp      r0, #0                   @ 02264228 000050e3
    beq      loc_02264240             @ 0226422C 0300000a
    bl       format_022641C4          @ 02264230 e3ffffeb
    mov      r0, #9                   @ 02264234 0900a0e3
    bl       wh_log_state_transition  @ 02264238 c1ffffeb
    pop      {r3, pc}                 @ 0226423C 0880bde8
loc_02264240:
    ldr      r0, [pc, #0x38]          @ 02264240 38009fe5
    ldr      r0, [r0, #0x48]          @ 02264244 480090e5
    cmp      r0, #0                   @ 02264248 000050e3
    beq      loc_02264268             @ 0226424C 0500000a
    bl       format_02264284          @ 02264250 0b0000eb
    cmp      r0, #0                   @ 02264254 000050e3
    popne    {r3, pc}                 @ 02264258 0880bd18
    mov      r0, #9                   @ 0226425C 0900a0e3
    bl       wh_log_state_transition  @ 02264260 b7ffffeb
    pop      {r3, pc}                 @ 02264264 0880bde8
loc_02264268:
    bl       sub_02264320             @ 02264268 2c0000eb
    cmp      r0, #0                   @ 0226426C 000050e3
    popne    {r3, pc}                 @ 02264270 0880bd18
    mov      r0, #9                   @ 02264274 0900a0e3
    bl       wh_log_state_transition  @ 02264278 b1ffffeb
    pop      {r3, pc}                 @ 0226427C 0880bde8
    .word    0x022759C0          @ 02264280

@ ======================================================================
@ format_02264284  [arm]  addr=0x02264284 size=0x64  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
format_02264284:
    .arm
    push     {r4, lr}                 @ 02264284 10402de9
    mov      r0, #3                   @ 02264288 0300a0e3
    bl       wh_log_state_transition  @ 0226428C acffffeb
    ldr      r0, [pc, #0x40]          @ 02264290 40009fe5
    ldr      r4, [pc, #0x40]          @ 02264294 40409fe5
    ldr      r2, [r0, #0x48]          @ 02264298 482090e5
    ldr      r1, [pc, #0x3c]          @ 0226429C 3c109fe5
    mov      r0, r4                   @ 022642A0 0400a0e1
    blx      r2                       @ 022642A4 32ff2fe1
    mov      r1, r0                   @ 022642A8 0010a0e1
    ldr      r0, [pc, #0x30]          @ 022642AC 30009fe5 | func pointer
    mov      r2, r4                   @ 022642B0 0420a0e1
    bl       sub_02013D60             @ 022642B4 a9bef6eb
    cmp      r0, #2                   @ 022642B8 020050e3
    moveq    r0, #1                   @ 022642BC 0100a003
    popeq    {r4, pc}                 @ 022642C0 1080bd08
    bl       format_022641C4          @ 022642C4 beffffeb
    mov      r0, #9                   @ 022642C8 0900a0e3
    bl       wh_log_state_transition  @ 022642CC 9cffffeb
    mov      r0, #0                   @ 022642D0 0000a0e3
    pop      {r4, pc}                 @ 022642D4 1080bde8
    .word    0x022759C0          @ 022642D8
    .word    0x02275A20          @ 022642DC
    .word    0x02275A60          @ 022642E0
    .word    0x022642E8          @ 022642E4 | func pointer -> format_022642E8

@ ======================================================================
@ format_022642E8  [arm]  addr=0x022642E8 size=0x38  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4, wh_log_state_transition, sub_02264320
@   - Called from 0 known site(s)
@ ======================================================================
format_022642E8:
    .arm
    push     {r3, lr}                 @ 022642E8 08402de9
    ldrh     r0, [r0, #2]             @ 022642EC b200d0e1
    cmp      r0, #0                   @ 022642F0 000050e3
    beq      loc_02264308             @ 022642F4 0300000a
    bl       format_022641C4          @ 022642F8 b1ffffeb
    mov      r0, #9                   @ 022642FC 0900a0e3
    bl       wh_log_state_transition  @ 02264300 8fffffeb
    pop      {r3, pc}                 @ 02264304 0880bde8
loc_02264308:
    bl       sub_02264320             @ 02264308 040000eb
    cmp      r0, #0                   @ 0226430C 000050e3
    popne    {r3, pc}                 @ 02264310 0880bd18
    mov      r0, #9                   @ 02264314 0900a0e3
    bl       wh_log_state_transition  @ 02264318 89ffffeb
    pop      {r3, pc}                 @ 0226431C 0880bde8

@ ======================================================================
@ sub_02264320  [arm]  addr=0x02264320 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_022641C4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02264320:
    .arm
    push     {r4, lr}                 @ 02264320 10402de9
    ldr      r4, [pc, #0x3c]          @ 02264324 3c409fe5
    ldr      r0, [r4, #0x4c]          @ 02264328 4c0094e5
    sub      r0, r0, #4               @ 0226432C 040040e2
    cmp      r0, #2                   @ 02264330 020050e3
    movls    r0, #1                   @ 02264334 0100a093
    popls    {r4, pc}                 @ 02264338 1080bd98
    ldr      r0, [pc, #0x28]          @ 0226433C 28009fe5 | func pointer
    bl       #0x2012820               @ 02264340 36b9f6eb
    cmp      r0, #2                   @ 02264344 020050e3
    moveq    r0, #0                   @ 02264348 0000a003
    strheq   r0, [r4]                 @ 0226434C b000c401
    moveq    r0, #1                   @ 02264350 0100a003
    strheq   r0, [r4, #0xa]           @ 02264354 ba00c401
    popeq    {r4, pc}                 @ 02264358 1080bd08
    bl       format_022641C4          @ 0226435C 98ffffeb
    mov      r0, #0                   @ 02264360 0000a0e3
    pop      {r4, pc}                 @ 02264364 1080bde8
    .word    0x022759C0          @ 02264368
    .word    0x02264370          @ 0226436C | func pointer -> WH_StateInStartParent_indicate

@ ======================================================================
@ WH_StateInStartParent_indicate  [arm]  addr=0x02264370 size=0x16C  category=filesys
@   - References strings: "StartParent - new child (aid 0x%x) conne" | "StartParent - child (aid 0x%x) disconnec" | "StartParent - child (aid 0x%x) disconnec"
@   - Calls: format_022641C4, wh_log_state_transition, format_022644DC, format_0226450C
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateInStartParent_indicate:
    .arm
    push     {r4, r5, r6, lr}         @ 02264370 70402de9
    mov      r4, r0                   @ 02264374 0040a0e1
    ldrh     r1, [r4, #0x10]          @ 02264378 b011d4e1
    ldrh     r0, [r4, #2]             @ 0226437C b200d4e1
    mov      r2, #1                   @ 02264380 0120a0e3
    lsl      r2, r2, r1               @ 02264384 1221a0e1
    cmp      r0, #0                   @ 02264388 000050e3
    lsl      r5, r2, #0x10            @ 0226438C 0258a0e1
    ldr      r6, [pc, #0x160]         @ 02264390 60619fe5
    beq      loc_022643A8             @ 02264394 0300000a
    bl       format_022641C4          @ 02264398 89ffffeb
    mov      r0, #9                   @ 0226439C 0900a0e3
    bl       wh_log_state_transition  @ 022643A0 67ffffeb
    pop      {r4, r5, r6, pc}         @ 022643A4 7080bde8
loc_022643A8:
    ldrh     r3, [r4, #8]             @ 022643A8 b830d4e1
    cmp      r3, #7                   @ 022643AC 070053e3
    bgt      loc_022643D8             @ 022643B0 080000ca
    bge      loc_022643F4             @ 022643B4 0e0000aa
    cmp      r3, #2                   @ 022643B8 020053e3
    bgt      format_022644DC          @ 022643BC 460000ca
    cmp      r3, #0                   @ 022643C0 000053e3
    blt      format_022644DC          @ 022643C4 440000ba
    beq      loc_022644C4             @ 022643C8 3d00000a
    cmp      r3, #2                   @ 022643CC 020053e3
    popeq    {r4, r5, r6, pc}         @ 022643D0 7080bd08
    b        format_022644DC          @ 022643D4 400000ea
loc_022643D8:
    cmp      r3, #9                   @ 022643D8 090053e3
    bgt      loc_022643E8             @ 022643DC 010000ca
    beq      loc_0226446C             @ 022643E0 2100000a
    b        format_022644DC          @ 022643E4 3c0000ea
loc_022643E8:
    cmp      r3, #0x1a                @ 022643E8 1a0053e3
    beq      loc_022644AC             @ 022643EC 2e00000a
    b        format_022644DC          @ 022643F0 390000ea
loc_022643F4:
    ldr      r2, [r6, #0x24]          @ 022643F4 242096e5
    cmp      r2, #0                   @ 022643F8 000052e3
    beq      loc_02264408             @ 022643FC 0100000a
    ldr      r0, [pc, #0xf4]          @ 02264400 f4009fe5 | string "StartParent - new child (aid 0x%x) connected\n"
    blx      r2                       @ 02264404 32ff2fe1
loc_02264408:
    ldr      r1, [r6, #0x14]          @ 02264408 141096e5
    cmp      r1, #0                   @ 0226440C 000051e3
    beq      loc_02264448             @ 02264410 0c00000a
    mov      r0, r4                   @ 02264414 0400a0e1
    blx      r1                       @ 02264418 31ff2fe1
    cmp      r0, #0                   @ 0226441C 000050e3
    bne      loc_02264448             @ 02264420 0800001a
    ldrh     r1, [r4, #0x10]          @ 02264424 b011d4e1
    mov      r0, #0                   @ 02264428 0000a0e3
    bl       sub_02012AD4             @ 0226442C a8b9f6eb
    cmp      r0, #2                   @ 02264430 020050e3
    popeq    {r4, r5, r6, pc}         @ 02264434 7080bd08
    bl       format_022641C4          @ 02264438 61ffffeb
    mov      r0, #9                   @ 0226443C 0900a0e3
    bl       wh_log_state_transition  @ 02264440 3fffffeb
    pop      {r4, r5, r6, pc}         @ 02264444 7080bde8
loc_02264448:
    ldrh     r0, [r6, #0xa]           @ 02264448 ba00d6e1
    orr      r0, r0, r5, lsr #16      @ 0226444C 250880e1
    strh     r0, [r6, #0xa]           @ 02264450 ba00c6e1
    ldr      r1, [r6, #0x3c]          @ 02264454 3c1096e5
    cmp      r1, #0                   @ 02264458 000051e3
    popeq    {r4, r5, r6, pc}         @ 0226445C 7080bd08
    mov      r0, r4                   @ 02264460 0400a0e1
    blx      r1                       @ 02264464 31ff2fe1
    pop      {r4, r5, r6, pc}         @ 02264468 7080bde8
loc_0226446C:
    ldr      r2, [r6, #0x24]          @ 0226446C 242096e5
    cmp      r2, #0                   @ 02264470 000052e3
    beq      loc_02264480             @ 02264474 0100000a
    ldr      r0, [pc, #0x80]          @ 02264478 80009fe5 | string "StartParent - child (aid 0x%x) disconnected\n"
    blx      r2                       @ 0226447C 32ff2fe1
loc_02264480:
    ldrh     r1, [r6, #0xa]           @ 02264480 ba10d6e1
    mvn      r0, r5, lsr #16          @ 02264484 2508e0e1
    lsl      r0, r0, #0x10            @ 02264488 0008a0e1
    and      r0, r1, r0, lsr #16      @ 0226448C 200801e0
    strh     r0, [r6, #0xa]           @ 02264490 ba00c6e1
    ldr      r1, [r6, #0x3c]          @ 02264494 3c1096e5
    cmp      r1, #0                   @ 02264498 000051e3
    popeq    {r4, r5, r6, pc}         @ 0226449C 7080bd08
    mov      r0, r4                   @ 022644A0 0400a0e1
    blx      r1                       @ 022644A4 31ff2fe1
    pop      {r4, r5, r6, pc}         @ 022644A8 7080bde8
loc_022644AC:
    ldr      r2, [r6, #0x24]          @ 022644AC 242096e5
    cmp      r2, #0                   @ 022644B0 000052e3
    popeq    {r4, r5, r6, pc}         @ 022644B4 7080bd08
    ldr      r0, [pc, #0x44]          @ 022644B8 44009fe5 | string "StartParent - child (aid 0x%x) disconnected from"
    blx      r2                       @ 022644BC 32ff2fe1
    pop      {r4, r5, r6, pc}         @ 022644C0 7080bde8
loc_022644C4:
    bl       format_0226450C          @ 022644C4 100000eb
    cmp      r0, #0                   @ 022644C8 000050e3
    popne    {r4, r5, r6, pc}         @ 022644CC 7080bd18
    mov      r0, #9                   @ 022644D0 0900a0e3
    bl       wh_log_state_transition  @ 022644D4 1affffeb
    pop      {r4, r5, r6, pc}         @ 022644D8 7080bde8

@ ======================================================================
@ format_022644DC  [arm]  addr=0x022644DC size=0x30  category=format
@   - References strings: "unknown indicate, state = %d\n"
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
format_022644DC:
    .arm
    ldr      r2, [r6, #0x24]          @ 022644DC 242096e5
    cmp      r2, #0                   @ 022644E0 000052e3
    popeq    {r4, r5, r6, pc}         @ 022644E4 7080bd08
    ldr      r0, [pc, #0x18]          @ 022644E8 18009fe5 | string "unknown indicate, state = %d\n"
    mov      r1, r3                   @ 022644EC 0310a0e1
    blx      r2                       @ 022644F0 32ff2fe1
    pop      {r4, r5, r6, pc}         @ 022644F4 7080bde8
    .word    0x022759C0          @ 022644F8
    .word    0x02275288          @ 022644FC | ptr to string "StartParent - new child (aid 0x%x) connected\n"
    .word    0x022752B8          @ 02264500 | ptr to string "StartParent - child (aid 0x%x) disconnected\n"
    .word    0x022752E8          @ 02264504 | ptr to string "StartParent - child (aid 0x%x) disconnected from"
    .word    0x02275324          @ 02264508 | ptr to string "unknown indicate, state = %d\n"

@ ======================================================================
@ format_0226450C  [arm]  addr=0x0226450C size=0x90  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
format_0226450C:
    .arm
    push     {r3, r4, r5, lr}         @ 0226450C 38402de9
    sub      sp, sp, #8               @ 02264510 08d04de2
    ldr      r4, [pc, #0x70]          @ 02264514 70409fe5
    ldr      r0, [r4, #0x4c]          @ 02264518 4c0094e5
    cmp      r0, #4                   @ 0226451C 040050e3
    cmpne    r0, #6                   @ 02264520 06005013
    cmpne    r0, #5                   @ 02264524 05005013
    addeq    sp, sp, #8               @ 02264528 08d08d02
    moveq    r0, #1                   @ 0226452C 0100a003
    popeq    {r3, r4, r5, pc}         @ 02264530 3880bd08
    mov      r0, #4                   @ 02264534 0400a0e3
    bl       wh_log_state_transition  @ 02264538 01ffffeb
    ldr      r0, [r4, #0x18]          @ 0226453C 180094e5
    mov      r5, #1                   @ 02264540 0150a0e3
    lsl      r0, r0, #0x10            @ 02264544 0008a0e1
    lsr      r0, r0, #0x10            @ 02264548 2008a0e1
    stm      sp, {r0, r5}             @ 0226454C 21008de8
    ldr      r1, [r4, #0x10]          @ 02264550 101094e5
    ldr      r0, [pc, #0x34]          @ 02264554 34009fe5 | func pointer
    lsl      r2, r1, #0x10            @ 02264558 0128a0e1
    ldr      r1, [pc, #0x30]          @ 0226455C 30109fe5
    ldr      r3, [pc, #0x30]          @ 02264560 30309fe5
    lsr      r2, r2, #0x10            @ 02264564 2228a0e1
    bl       sub_02012DE8             @ 02264568 1ebaf6eb
    cmp      r0, #2                   @ 0226456C 020050e3
    addeq    sp, sp, #8               @ 02264570 08d08d02
    moveq    r0, r5                   @ 02264574 0500a001
    popeq    {r3, r4, r5, pc}         @ 02264578 3880bd08
    bl       format_022641C4          @ 0226457C 10ffffeb
    mov      r0, #0                   @ 02264580 0000a0e3
    add      sp, sp, #8               @ 02264584 08d08de2
    pop      {r3, r4, r5, pc}         @ 02264588 3880bde8
    .word    0x022759C0          @ 0226458C
    .word    0x0226459C          @ 02264590 | func pointer -> WH_StateInStartParentKeyShare
    .word    0x02275CE0          @ 02264594
    .word    0x02275BC0          @ 02264598

@ ======================================================================
@ WH_StateInStartParentKeyShare  [arm]  addr=0x0226459C size=0x154  category=format
@   - References strings: "unknown indicate, state = %d\n"
@   - Calls: format_022641C4, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateInStartParentKeyShare:
    .arm
    push     {r3, r4, r5, lr}         @ 0226459C 38402de9
    mov      r4, r0                   @ 022645A0 0040a0e1
    ldrh     r0, [r4, #2]             @ 022645A4 b200d4e1
    cmp      r0, #0                   @ 022645A8 000050e3
    beq      loc_022645C0             @ 022645AC 0300000a
    bl       format_022641C4          @ 022645B0 03ffffeb
    mov      r0, #9                   @ 022645B4 0900a0e3
    bl       wh_log_state_transition  @ 022645B8 e1feffeb
    pop      {r3, r4, r5, pc}         @ 022645BC 3880bde8
loc_022645C0:
    ldrh     r0, [r4, #4]             @ 022645C0 b400d4e1
    sub      r0, r0, #0xa             @ 022645C4 0a0040e2
    cmp      r0, #3                   @ 022645C8 030050e3
    addls    pc, pc, r0, lsl #2       @ 022645CC 00f18f90
    b        loc_022646BC             @ 022645D0 390000ea
    .word    0xEA000002          @ 022645D4
    .word    0xE8BD8038          @ 022645D8
    .word    0xEA000036          @ 022645DC
    .word    0xEA000035          @ 022645E0
    .word    0xE59F50F0          @ 022645E4
    .word    0xE5950034          @ 022645E8
    .word    0xE3500002          @ 022645EC
    .word    0x1A000010          @ 022645F0
    .word    0xE595004C          @ 022645F4
    .word    0xE3500004          @ 022645F8
    .word    0x1A00000A          @ 022645FC
    .word    0xEB00003A          @ 02264600
    .word    0xE3500000          @ 02264604
    .word    0x18BD8038          @ 02264608
    .word    0xE5951024          @ 0226460C
    .word    0xE3510000          @ 02264610
    .word    0x0A000001          @ 02264614
    .word    0xE59F00C0          @ 02264618
    .word    0xE12FFF31          @ 0226461C
    .word    0xE3A00009          @ 02264620
    .word    0xEBFFFEC6          @ 02264624
    .word    0xE8BD8038          @ 02264628
    .word    0xE3500006          @ 0226462C
    .word    0x1A000018          @ 02264630
    .word    0xE8BD8038          @ 02264634
    .word    0xE3500004          @ 02264638
    .word    0x1A000015          @ 0226463C
    .word    0xE59F109C          @ 02264640
    .word    0xE59F009C          @ 02264644
    .word    0xE591C000          @ 02264648
    .word    0xE3A02003          @ 0226464C
    .word    0xE3A0100D          @ 02264650
    .word    0xE3A03080          @ 02264654
    .word    0xE58DC000          @ 02264658
    .word    0xEBF6BAE1          @ 0226465C
    .word    0xE3500000          @ 02264660
    .word    0x0A000003          @ 02264664
    .word    0xEBFFFED5          @ 02264668
    .word    0xE3A00009          @ 0226466C
    .word    0xEBFFFEB3          @ 02264670
    .word    0xE8BD8038          @ 02264674
    .word    0xE3A00005          @ 02264678
    .word    0xEBFFFEB0          @ 0226467C
    .word    0xE595103C          @ 02264680
    .word    0xE3510000          @ 02264684
    .word    0x08BD8038          @ 02264688
    .word    0xE1A00004          @ 0226468C
    .word    0xE12FFF31          @ 02264690
    .word    0xE8BD8038          @ 02264694
    .word    0xE3A00004          @ 02264698
    .word    0xEBFFFEA8          @ 0226469C
    .word    0xE59F0034          @ 022646A0
    .word    0xE590103C          @ 022646A4
    .word    0xE3510000          @ 022646A8
    .word    0x08BD8038          @ 022646AC
    .word    0xE1A00004          @ 022646B0
    .word    0xE12FFF31          @ 022646B4
    .word    0xE8BD8038          @ 022646B8
loc_022646BC:
    ldr      r0, [pc, #0x18]          @ 022646BC 18009fe5
    ldr      r2, [r0, #0x24]          @ 022646C0 242090e5
    cmp      r2, #0                   @ 022646C4 000052e3
    popeq    {r3, r4, r5, pc}         @ 022646C8 3880bd08
    ldrh     r1, [r4, #4]             @ 022646CC b410d4e1
    ldr      r0, [pc, #0x14]          @ 022646D0 14009fe5 | string "unknown indicate, state = %d\n"
    blx      r2                       @ 022646D4 32ff2fe1
    pop      {r3, r4, r5, pc}         @ 022646D8 3880bde8
    .word    0x022759C0          @ 022646DC
    .word    0x02275344          @ 022646E0 | ptr to string "WH_StateInStartParentKeyShare failed\n"
    .word    0x02274BA0          @ 022646E4
    .word    0x02276B80          @ 022646E8
    .word    0x0227536C          @ 022646EC | ptr to string "unknown indicate, state = %d\n"

@ ======================================================================
@ format_022646F0  [arm]  addr=0x022646F0 size=0x34  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 0 known site(s)
@ ======================================================================
format_022646F0:
    .arm
    push     {r3, lr}                 @ 022646F0 08402de9
    mov      r0, #6                   @ 022646F4 0600a0e3
    bl       wh_log_state_transition  @ 022646F8 91feffeb
    ldr      r0, [pc, #0x1c]          @ 022646FC 1c009fe5
    mov      r1, #0xd                 @ 02264700 0d10a0e3
    bl       sub_02013D38             @ 02264704 8bbdf6eb
    cmp      r0, #0                   @ 02264708 000050e3
    moveq    r0, #1                   @ 0226470C 0100a003
    popeq    {r3, pc}                 @ 02264710 0880bd08
    bl       format_022641C4          @ 02264714 aafeffeb
    mov      r0, #0                   @ 02264718 0000a0e3
    pop      {r3, pc}                 @ 0226471C 0880bde8
    .word    0x02276360          @ 02264720

@ ======================================================================
@ WH_StateInEndParentMP  [arm]  addr=0x02264724 size=0x64  category=format (inferred)
@   - References strings: "WH_StateInEndParentMP failed\n"
@   - Calls: format_022641C4, format_02264788, sub_02265D98
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateInEndParentMP:
    .arm
    push     {r3, lr}                 @ 02264724 08402de9
    ldr      r0, [pc, #0x4c]          @ 02264728 4c009fe5
    bl       #0x2013d54               @ 0226472C 88bdf6eb
    cmp      r0, #0                   @ 02264730 000050e3
    beq      loc_02264744             @ 02264734 0200000a
    bl       format_022641C4          @ 02264738 a1feffeb
    mov      r0, #0                   @ 0226473C 0000a0e3
    pop      {r3, pc}                 @ 02264740 0880bde8
loc_02264744:
    bl       format_02264788          @ 02264744 0f0000eb
    cmp      r0, #0                   @ 02264748 000050e3
    bne      loc_02264774             @ 0226474C 0800001a
    ldr      r0, [pc, #0x28]          @ 02264750 28009fe5
    ldr      r1, [r0, #0x24]          @ 02264754 241090e5
    cmp      r1, #0                   @ 02264758 000051e3
    beq      loc_02264768             @ 0226475C 0100000a
    ldr      r0, [pc, #0x1c]          @ 02264760 1c009fe5 | string "WH_StateInEndParentMP failed\n"
    blx      r1                       @ 02264764 31ff2fe1
loc_02264768:
    bl       sub_02265D98             @ 02264768 8a0500eb
    mov      r0, #0                   @ 0226476C 0000a0e3
    pop      {r3, pc}                 @ 02264770 0880bde8
loc_02264774:
    mov      r0, #1                   @ 02264774 0100a0e3
    pop      {r3, pc}                 @ 02264778 0880bde8
    .word    0x02276360          @ 0226477C
    .word    0x022759C0          @ 02264780
    .word    0x0227538C          @ 02264784 | ptr to string "WH_StateInEndParentMP failed\n"

@ ======================================================================
@ format_02264788  [arm]  addr=0x02264788 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
format_02264788:
    .arm
    push     {r3, lr}                 @ 02264788 08402de9
    mov      r0, #3                   @ 0226478C 0300a0e3
    bl       wh_log_state_transition  @ 02264790 6bfeffeb
    ldr      r0, [pc, #0x18]          @ 02264794 18009fe5 | func pointer
    bl       sub_02012F88             @ 02264798 fab9f6eb
    cmp      r0, #2                   @ 0226479C 020050e3
    moveq    r0, #1                   @ 022647A0 0100a003
    popeq    {r3, pc}                 @ 022647A4 0880bd08
    bl       format_022641C4          @ 022647A8 85feffeb
    mov      r0, #0                   @ 022647AC 0000a0e3
    pop      {r3, pc}                 @ 022647B0 0880bde8
    .word    0x022647B8          @ 022647B4 | func pointer -> WH_StateInEndParent

@ ======================================================================
@ WH_StateInEndParent  [arm]  addr=0x022647B8 size=0x50  category=unknown
@   - References strings: "WH_StateInEndParent failed\n"
@   - Calls: format_022641C4, sub_02265D98, sub_02264808
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateInEndParent:
    .arm
    push     {r3, lr}                 @ 022647B8 08402de9
    ldrh     r0, [r0, #2]             @ 022647BC b200d0e1
    cmp      r0, #0                   @ 022647C0 000050e3
    beq      loc_022647D4             @ 022647C4 0200000a
    bl       format_022641C4          @ 022647C8 7dfeffeb
    bl       sub_02265D98             @ 022647CC 710500eb
    pop      {r3, pc}                 @ 022647D0 0880bde8
loc_022647D4:
    bl       sub_02264808             @ 022647D4 0b0000eb
    cmp      r0, #0                   @ 022647D8 000050e3
    popne    {r3, pc}                 @ 022647DC 0880bd18
    ldr      r0, [pc, #0x18]          @ 022647E0 18009fe5
    ldr      r1, [r0, #0x24]          @ 022647E4 241090e5
    cmp      r1, #0                   @ 022647E8 000051e3
    beq      loc_022647F8             @ 022647EC 0100000a
    ldr      r0, [pc, #0xc]           @ 022647F0 0c009fe5 | string "WH_StateInEndParent failed\n"
    blx      r1                       @ 022647F4 31ff2fe1
loc_022647F8:
    bl       sub_02265D98             @ 022647F8 660500eb
    pop      {r3, pc}                 @ 022647FC 0880bde8
    .word    0x022759C0          @ 02264800
    .word    0x022753AC          @ 02264804 | ptr to string "WH_StateInEndParent failed\n"

@ ======================================================================
@ sub_02264808  [arm]  addr=0x02264808 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02264808:
    .arm
    push     {r3, lr}                 @ 02264808 08402de9
    ldr      r0, [pc, #0x18]          @ 0226480C 18009fe5 | func pointer
    bl       sub_02012830             @ 02264810 06b8f6eb
    cmp      r0, #2                   @ 02264814 020050e3
    moveq    r0, #1                   @ 02264818 0100a003
    popeq    {r3, pc}                 @ 0226481C 0880bd08
    bl       format_022641C4          @ 02264820 67feffeb
    mov      r0, #0                   @ 02264824 0000a0e3
    pop      {r3, pc}                 @ 02264828 0880bde8
    .word    0x02264830          @ 0226482C | func pointer -> format_02264830

@ ======================================================================
@ format_02264830  [arm]  addr=0x02264830 size=0x24  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4, wh_log_state_transition
@   - Called from 0 known site(s)
@ ======================================================================
format_02264830:
    .arm
    push     {r3, lr}                 @ 02264830 08402de9
    ldrh     r0, [r0, #2]             @ 02264834 b200d0e1
    cmp      r0, #0                   @ 02264838 000050e3
    beq      loc_02264848             @ 0226483C 0100000a
    bl       format_022641C4          @ 02264840 5ffeffeb
    pop      {r3, pc}                 @ 02264844 0880bde8
loc_02264848:
    mov      r0, #1                   @ 02264848 0100a0e3
    bl       wh_log_state_transition  @ 0226484C 3cfeffeb
    pop      {r3, pc}                 @ 02264850 0880bde8

@ ======================================================================
@ format_02264854  [arm]  addr=0x02264854 size=0xAC  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, sub_02264900
@   - Called from 0 known site(s)
@ ======================================================================
format_02264854:
    .arm
    push     {r4, r5, r6, lr}         @ 02264854 70402de9
    ldr      r3, [pc, #0x94]          @ 02264858 94309fe5
    mov      r5, r0                   @ 0226485C 0050a0e1
    ldr      r0, [r3, #0x4c]          @ 02264860 4c0093e5
    mov      r4, r1                   @ 02264864 0140a0e1
    mov      r6, r2                   @ 02264868 0260a0e1
    cmp      r0, #1                   @ 0226486C 010050e3
    beq      loc_02264878             @ 02264870 0000000a
    bl       cache_mpu_020076A4       @ 02264874 8a8bf6eb
loc_02264878:
    mov      r0, #2                   @ 02264878 0200a0e3
    bl       wh_log_state_transition  @ 0226487C 30feffeb
    ldr      r1, [pc, #0x6c]          @ 02264880 6c109fe5
    ldr      r0, [pc, #0x6c]          @ 02264884 6c009fe5
    str      r5, [r1, #0x30]          @ 02264888 305081e5
    strh     r6, [r1, #0xe]           @ 0226488C be60c1e1
    mov      r2, #1                   @ 02264890 0120a0e3
    strh     r2, [r0, #6]             @ 02264894 b620c0e1
    mov      r2, #0                   @ 02264898 0020a0e3
    strh     r2, [r1, #4]             @ 0226489C b420c1e1
    cmp      r4, #0                   @ 022648A0 000054e3
    beq      loc_022648C4             @ 022648A4 0600000a
    ldrh     r3, [r4, #4]             @ 022648A8 b430d4e1
    ldrh     r2, [r4, #2]             @ 022648AC b220d4e1
    ldrh     r1, [r4]                 @ 022648B0 b010d4e1
    strh     r3, [r0, #0xe]           @ 022648B4 be30c0e1
    strh     r2, [r0, #0xc]           @ 022648B8 bc20c0e1
    strh     r1, [r0, #0xa]           @ 022648BC ba10c0e1
    b        loc_022648D4             @ 022648C0 030000ea
loc_022648C4:
    ldr      r0, [pc, #0x30]          @ 022648C4 30009fe5
    mov      r1, #0xff                @ 022648C8 ff10a0e3
    mov      r2, #6                   @ 022648CC 0620a0e3
    bl       mi_cpu_fill8             @ 022648D0 ac8df6eb
loc_022648D4:
    bl       sub_02264900             @ 022648D4 090000eb
    cmp      r0, #0                   @ 022648D8 000050e3
    movne    r0, #1                   @ 022648DC 0100a013
    popne    {r4, r5, r6, pc}         @ 022648E0 7080bd18
    mov      r0, #9                   @ 022648E4 0900a0e3
    bl       wh_log_state_transition  @ 022648E8 15feffeb
    mov      r0, #0                   @ 022648EC 0000a0e3
    pop      {r4, r5, r6, pc}         @ 022648F0 7080bde8
    .word    0x022759C0          @ 022648F4
    .word    0x02275AA0          @ 022648F8
    .word    0x02275AAA          @ 022648FC

@ ======================================================================
@ sub_02264900  [arm]  addr=0x02264900 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02264900:
    .arm
    push     {r4, r5, r6, lr}         @ 02264900 70402de9
    ldr      r0, [pc, #0x10c]         @ 02264904 0c019fe5
    ldr      r0, [r0, #0x4c]          @ 02264908 4c0090e5
    cmp      r0, #2                   @ 0226490C 020050e3
    beq      sub_02264918             @ 02264910 0000000a
    bl       cache_mpu_020076A4       @ 02264914 628bf6eb

@ ======================================================================
@ sub_02264918  [thumb]  addr=0x02264918 size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02264918:
    .thumb
    push     {r5, r6, r7, lr}         @ 02264918 e0b5
    .hword   0xEBF6              @ 0226491A
    .word    0xE3500902          @ 0226491C
    .word    0x1A000003          @ 02264920
    .word    0xE3A00003          @ 02264924
    .word    0xEBFFFE25          @ 02264928
    .word    0xE3A00000          @ 0226492C
    .word    0xE8BD8070          @ 02264930
    .word    0xE3500000          @ 02264934
    .word    0x1A000003          @ 02264938
    .word    0xE3A00016          @ 0226493C
    .word    0xEBFFFE1F          @ 02264940
    .word    0xE3A00000          @ 02264944
    .word    0xE8BD8070          @ 02264948
    .word    0xE59F10C4          @ 0226494C
    .word    0xE1D110BE          @ 02264950
    .word    0xE3510000          @ 02264954
    .word    0x1A000011          @ 02264958
    .word    0xE59F10B8          @ 0226495C
    .word    0xE1D110B6          @ 02264960
    .word    0xE1E02001          @ 02264964
    .word    0xE2411001          @ 02264968
    .word    0xE0021001          @ 0226496C
    .word    0xE16F1F11          @ 02264970
    .word    0xE2611020          @ 02264974
    .word    0xE3A03001          @ 02264978
    .word    0xE2814001          @ 0226497C
    .word    0xE1A02003          @ 02264980
    .word    0xE2844001          @ 02264984
    .word    0xE3540010          @ 02264988
    .word    0x81A04003          @ 0226498C
    .word    0xE2441001          @ 02264990
    .word    0xE1100112          @ 02264994
    .word    0xE1A01112          @ 02264998
    .word    0x0AFFFFF8          @ 0226499C
    .word    0xEA000002          @ 022649A0
    .word    0xE2410001          @ 022649A4
    .word    0xE3A01001          @ 022649A8
    .word    0xE1A01011          @ 022649AC
    .word    0xE59F0064          @ 022649B0
    .word    0xE1C010B6          @ 022649B4
    .word    0xEBF6B60A          @ 022649B8
    .word    0xE59F4058          @ 022649BC
    .word    0xE59F1058          @ 022649C0
    .word    0xE1C400B8          @ 022649C4
    .word    0xE5841000          @ 022649C8
    .word    0xE3A00B01          @ 022649CC
    .word    0xE1C400B4          @ 022649D0
    .word    0xE3A06001          @ 022649D4
    .word    0xE59F0044          @ 022649D8
    .word    0xE1C461B0          @ 022649DC
    .word    0xE3A05000          @ 022649E0
    .word    0xE3A010FF          @ 022649E4
    .word    0xE3A02020          @ 022649E8
    .word    0xE1C451B2          @ 022649EC
    .word    0xEBF68D64          @ 022649F0
    .word    0xE59F002C          @ 022649F4
    .word    0xE1A01004          @ 022649F8
    .word    0xEBF6B79C          @ 022649FC
    .word    0xE3500002          @ 02264A00
    .word    0x01A00006          @ 02264A04
    .word    0x08BD8070          @ 02264A08
    .word    0xEBFFFDEC          @ 02264A0C
    .word    0xE1A00005          @ 02264A10
    .word    0xE8BD8070          @ 02264A14
    .word    0x022759C0          @ 02264A18
    .word    0x02275AA0          @ 02264A1C
    .word    0x02275F60          @ 02264A20
    .word    0x02275AB4          @ 02264A24
    .word    0x02264A2C          @ 02264A28 | func pointer -> WH_StateOutStartScan

