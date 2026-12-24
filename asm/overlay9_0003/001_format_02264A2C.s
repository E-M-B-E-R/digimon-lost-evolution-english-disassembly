@ FILE 001_format_02264A2C.s  addr=0x02264A2C-0x02265114  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ WH_StateOutStartScan  [arm]  addr=0x02264A2C size=0xC4  category=format
@   - References strings: "WH_StateOutStartScan : bssDescCount=%d\n" | "pictochat parent find\n" | " parent: MAC=%02x%02x%02x%02x%02x%02x "
@   - Calls: format_022641C4, wh_log_state_transition, format_02264D28
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateOutStartScan:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02264A2C f84f2de9
    sub      sp, sp, #0x10            @ 02264A30 10d04de2
    mov      sl, r0                   @ 02264A34 00a0a0e1
    ldrh     r0, [sl, #2]             @ 02264A38 b200dae1
    ldr      r5, [pc, #0x288]         @ 02264A3C 88529fe5
    cmp      r0, #0                   @ 02264A40 000050e3
    beq      loc_02264A5C             @ 02264A44 0400000a
    bl       format_022641C4          @ 02264A48 ddfdffeb
    mov      r0, #9                   @ 02264A4C 0900a0e3
    bl       wh_log_state_transition  @ 02264A50 bbfdffeb
    add      sp, sp, #0x10            @ 02264A54 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02264A58 f88fbde8
loc_02264A5C:
    ldr      r0, [r5, #0x4c]          @ 02264A5C 4c0095e5
    cmp      r0, #2                   @ 02264A60 020050e3
    beq      loc_02264A90             @ 02264A64 0900000a
    mov      r0, #0                   @ 02264A68 0000a0e3
    strh     r0, [r5, #4]             @ 02264A6C b400c5e1
    bl       format_02264D28          @ 02264A70 ac0000eb
    cmp      r0, #0                   @ 02264A74 000050e3
    addne    sp, sp, #0x10            @ 02264A78 10d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02264A7C f88fbd18
    mov      r0, #9                   @ 02264A80 0900a0e3
    bl       wh_log_state_transition  @ 02264A84 aefdffeb
    add      sp, sp, #0x10            @ 02264A88 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02264A8C f88fbde8
loc_02264A90:
    ldrh     r0, [sl, #8]             @ 02264A90 b800dae1
    cmp      r0, #4                   @ 02264A94 040050e3
    beq      loc_02264CAC             @ 02264A98 8300000a
    cmp      r0, #5                   @ 02264A9C 050050e3
    bne      loc_02264CAC             @ 02264AA0 8100001a
    ldr      r2, [r5, #0x24]          @ 02264AA4 242095e5
    cmp      r2, #0                   @ 02264AA8 000052e3
    beq      loc_02264ABC             @ 02264AAC 0200000a
    ldrh     r1, [sl, #0xe]           @ 02264AB0 be10dae1
    ldr      r0, [pc, #0x214]         @ 02264AB4 14029fe5 | string "WH_StateOutStartScan : bssDescCount=%d\n"
    blx      r2                       @ 02264AB8 32ff2fe1
loc_02264ABC:
    ldrh     r0, [sl, #0xe]           @ 02264ABC be00dae1
    cmp      r0, #0                   @ 02264AC0 000050e3
    beq      loc_02264AD4             @ 02264AC4 0200000a
    ldr      r0, [pc, #0x204]         @ 02264AC8 04029fe5
    mov      r1, #0x400               @ 02264ACC 011ba0e3
    bl       cache_mpu_0200611C       @ 02264AD0 9185f6eb
loc_02264AD4:
    mov      r8, #0                   @ 02264AD4 0080a0e3
    str      r8, [sp, #0xc]           @ 02264AD8 0c808de5
    ldr      r6, [pc, #0x1f4]         @ 02264ADC f4619fe5 | string "pictochat parent find\n"
    ldr      r7, [pc, #0x1f4]         @ 02264AE0 f4719fe5 | string " parent: MAC=%02x%02x%02x%02x%02x%02x "
    mov      fp, #1                   @ 02264AE4 01b0a0e3
    ldr      r4, [pc, #0x1f0]         @ 02264AE8 f0419fe5
    b        loc_02264C50             @ 02264AEC 570000ea

@ ======================================================================
@ format_02264AF0  [arm]  addr=0x02264AF0 size=0xAC  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02264B9C
@   - Called from 1 known site(s)
@ ======================================================================
format_02264AF0:
    .arm
    ldr      r0, [r5, #0x24]          @ 02264AF0 240095e5
    add      r1, sl, r8, lsl #2       @ 02264AF4 08118ae0
    cmp      r0, #0                   @ 02264AF8 000050e3
    ldr      sb, [r1, #0x10]          @ 02264AFC 109091e5
    beq      loc_02264B34             @ 02264B00 0b00000a
    ldrb     r1, [sb, #7]             @ 02264B04 0710d9e5
    mov      r0, r7                   @ 02264B08 0700a0e1
    str      r1, [sp]                 @ 02264B0C 00108de5
    ldrb     r1, [sb, #8]             @ 02264B10 0810d9e5
    str      r1, [sp, #4]             @ 02264B14 04108de5
    ldrb     r1, [sb, #9]             @ 02264B18 0910d9e5
    str      r1, [sp, #8]             @ 02264B1C 08108de5
    ldrb     r1, [sb, #4]             @ 02264B20 0410d9e5
    ldrb     r2, [sb, #5]             @ 02264B24 0520d9e5
    ldrb     r3, [sb, #6]             @ 02264B28 0630d9e5
    ldr      ip, [r5, #0x24]          @ 02264B2C 24c095e5
    blx      ip                       @ 02264B30 3cff2fe1
loc_02264B34:
    ldr      r0, [r5, #0x28]          @ 02264B34 280095e5
    cmp      r0, #0                   @ 02264B38 000050e3
    beq      loc_02264B7C             @ 02264B3C 0e00000a
    mov      r0, sb                   @ 02264B40 0900a0e1
    bl       sub_0201AB9C             @ 02264B44 14d8f6eb
    cmp      r0, #0                   @ 02264B48 000050e3
    beq      loc_02264B7C             @ 02264B4C 0a00000a
    ldr      r1, [r5, #0x24]          @ 02264B50 241095e5
    cmp      r1, #0                   @ 02264B54 000051e3
    beq      loc_02264B64             @ 02264B58 0100000a
    mov      r0, r6                   @ 02264B5C 0600a0e1
    blx      r1                       @ 02264B60 31ff2fe1
loc_02264B64:
    ldr      r1, [r5, #0x30]          @ 02264B64 301095e5
    cmp      r1, #0                   @ 02264B68 000051e3
    beq      loc_02264C4C             @ 02264B6C 3600000a
    mov      r0, sb                   @ 02264B70 0900a0e1
loc_02264B74:
    blx      r1                       @ 02264B74 31ff2fe1
    b        loc_02264C4C             @ 02264B78 330000ea
loc_02264B7C:
    ldrh     r1, [sb, #0x3c]          @ 02264B7C bc13d9e1
    mov      r2, #0                   @ 02264B80 0020a0e3
    mov      r3, r2                   @ 02264B84 0230a0e1
    cmp      r1, #0x10                @ 02264B88 100051e3
    mov      r0, r2                   @ 02264B8C 0200a0e1
    blo      format_02264B9C          @ 02264B90 0100003a
    cmp      r1, #0x80                @ 02264B94 800051e3
    movls    r0, fp                   @ 02264B98 0b00a091

@ ======================================================================
@ format_02264B9C  [arm]  addr=0x02264B9C size=0x158  category=format (inferred)
@   - References strings: "not my parent ggid \n" | "not recieve entry\n" | "parent find\n"
@   - Calls: format_02264AF0, format_02264D28, wh_log_state_transition, sub_02264900
@   - Called from 1 known site(s)
@ ======================================================================
format_02264B9C:
    .arm
    cmp      r0, #0                   @ 02264B9C 000050e3
    beq      loc_02264BB4             @ 02264BA0 0300000a
    ldrb     r0, [sb, #0x4a]          @ 02264BA4 4a00d9e5
    add      r0, r0, #0x10            @ 02264BA8 100080e2
    cmp      r1, r0                   @ 02264BAC 000051e1
    moveq    r3, #1                   @ 02264BB0 0130a003
loc_02264BB4:
    cmp      r3, #0                   @ 02264BB4 000053e3
    beq      loc_02264BC8             @ 02264BB8 0200000a
    ldrh     r0, [sb, #0x40]          @ 02264BBC b004d9e1
    cmp      r0, #1                   @ 02264BC0 010050e3
    moveq    r2, #1                   @ 02264BC4 0120a003
loc_02264BC8:
    cmp      r2, #0                   @ 02264BC8 000052e3
    beq      loc_02264BE0             @ 02264BCC 0300000a
    ldr      r1, [sb, #0x44]          @ 02264BD0 441099e5
    ldr      r0, [r4, #8]             @ 02264BD4 080094e5
    cmp      r1, r0                   @ 02264BD8 000051e1
    beq      loc_02264BF4             @ 02264BDC 0400000a
loc_02264BE0:
    ldr      r1, [r5, #0x24]          @ 02264BE0 241095e5
    cmp      r1, #0                   @ 02264BE4 000051e3
    beq      loc_02264C4C             @ 02264BE8 1700000a
    ldr      r0, [pc, #0xf0]          @ 02264BEC f0009fe5 | string "not my parent ggid \n"
    b        loc_02264B74             @ 02264BF0 dfffffea
loc_02264BF4:
    ldrb     r0, [sb, #0x4b]          @ 02264BF4 4b00d9e5
    and      r0, r0, #3               @ 02264BF8 030000e2
    cmp      r0, #1                   @ 02264BFC 010050e3
    beq      loc_02264C18             @ 02264C00 0400000a
    ldr      r1, [r5, #0x24]          @ 02264C04 241095e5
    cmp      r1, #0                   @ 02264C08 000051e3
    beq      loc_02264C4C             @ 02264C0C 0e00000a
    ldr      r0, [pc, #0xd0]          @ 02264C10 d0009fe5 | string "not recieve entry\n"
    b        loc_02264B74             @ 02264C14 d6ffffea
loc_02264C18:
    ldr      r0, [pc, #0xac]          @ 02264C18 ac009fe5
    ldr      r1, [r0, #0x24]          @ 02264C1C 241090e5
    cmp      r1, #0                   @ 02264C20 000051e3
    beq      loc_02264C30             @ 02264C24 0100000a
    ldr      r0, [pc, #0xbc]          @ 02264C28 bc009fe5 | string "parent find\n"
    blx      r1                       @ 02264C2C 31ff2fe1
loc_02264C30:
    ldr      r1, [pc, #0xb8]          @ 02264C30 b8109fe5
    mov      r0, sb                   @ 02264C34 0900a0e1
    mov      r2, #0xc0                @ 02264C38 c020a0e3
    bl       mi_cpu_copy8             @ 02264C3C 2f8df6eb
    mov      r0, #1                   @ 02264C40 0100a0e3
    str      r0, [sp, #0xc]           @ 02264C44 0c008de5
    b        loc_02264C5C             @ 02264C48 030000ea
loc_02264C4C:
    add      r8, r8, #1               @ 02264C4C 018088e2
loc_02264C50:
    ldrh     r0, [sl, #0xe]           @ 02264C50 be00dae1
    cmp      r8, r0                   @ 02264C54 000058e1
    blt      format_02264AF0          @ 02264C58 a4ffffba
loc_02264C5C:
    ldr      r0, [sp, #0xc]           @ 02264C5C 0c009de5
    ldr      r4, [pc, #0x64]          @ 02264C60 64409fe5
    cmp      r0, #0                   @ 02264C64 000050e3
    beq      loc_02264CAC             @ 02264C68 0f00000a
    ldr      r1, [r4, #0x30]          @ 02264C6C 301094e5
    cmp      r1, #0                   @ 02264C70 000051e3
    beq      loc_02264C80             @ 02264C74 0100000a
    ldr      r0, [pc, #0x70]          @ 02264C78 70009fe5
    blx      r1                       @ 02264C7C 31ff2fe1
loc_02264C80:
    ldrh     r0, [r4, #4]             @ 02264C80 b400d4e1
    cmp      r0, #0                   @ 02264C84 000050e3
    beq      loc_02264CAC             @ 02264C88 0700000a
    bl       format_02264D28          @ 02264C8C 250000eb
    cmp      r0, #0                   @ 02264C90 000050e3
    addne    sp, sp, #0x10            @ 02264C94 10d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02264C98 f88fbd18
    mov      r0, #9                   @ 02264C9C 0900a0e3
    bl       wh_log_state_transition  @ 02264CA0 27fdffeb
    add      sp, sp, #0x10            @ 02264CA4 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02264CA8 f88fbde8
loc_02264CAC:
    bl       sub_02264900             @ 02264CAC 13ffffeb
    cmp      r0, #0                   @ 02264CB0 000050e3
    addne    sp, sp, #0x10            @ 02264CB4 10d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02264CB8 f88fbd18
    mov      r0, #9                   @ 02264CBC 0900a0e3
    bl       wh_log_state_transition  @ 02264CC0 1ffdffeb
    add      sp, sp, #0x10            @ 02264CC4 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02264CC8 f88fbde8
    .word    0x022759C0          @ 02264CCC
    .word    0x022753C8          @ 02264CD0 | ptr to string "WH_StateOutStartScan : bssDescCount=%d\n"
    .word    0x02275F60          @ 02264CD4
    .word    0x02275418          @ 02264CD8 | ptr to string "pictochat parent find\n"
    .word    0x022753F0          @ 02264CDC | ptr to string " parent: MAC=%02x%02x%02x%02x%02x%02x "
    .word    0x02275A60          @ 02264CE0
    .word    0x02275430          @ 02264CE4 | ptr to string "not my parent ggid \n"
    .word    0x02275448          @ 02264CE8 | ptr to string "not recieve entry\n"
    .word    0x0227545C          @ 02264CEC | ptr to string "parent find\n"
    .word    0x02275B00          @ 02264CF0

@ ======================================================================
@ format_02264CF4  [arm]  addr=0x02264CF4 size=0x34  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition
@   - Called from 1 known site(s)
@ ======================================================================
format_02264CF4:
    .arm
    push     {r3, lr}                 @ 02264CF4 08402de9
    ldr      r1, [pc, #0x24]          @ 02264CF8 24109fe5
    ldr      r0, [r1, #0x4c]          @ 02264CFC 4c0091e5
    cmp      r0, #2                   @ 02264D00 020050e3
    movne    r0, #0                   @ 02264D04 0000a013
    popne    {r3, pc}                 @ 02264D08 0880bd18
    mov      r2, #0                   @ 02264D0C 0020a0e3
    mov      r0, #3                   @ 02264D10 0300a0e3
    strh     r2, [r1, #4]             @ 02264D14 b420c1e1
    bl       wh_log_state_transition  @ 02264D18 09fdffeb
    mov      r0, #1                   @ 02264D1C 0100a0e3
    pop      {r3, pc}                 @ 02264D20 0880bde8
    .word    0x022759C0          @ 02264D24

@ ======================================================================
@ format_02264D28  [arm]  addr=0x02264D28 size=0x28  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_022641C4
@   - Called from 2 known site(s)
@ ======================================================================
format_02264D28:
    .arm
    push     {r3, lr}                 @ 02264D28 08402de9
    ldr      r0, [pc, #0x18]          @ 02264D2C 18009fe5 | func pointer
    bl       sub_020129C4             @ 02264D30 23b7f6eb
    cmp      r0, #2                   @ 02264D34 020050e3
    moveq    r0, #1                   @ 02264D38 0100a003
    popeq    {r3, pc}                 @ 02264D3C 0880bd08
    bl       format_022641C4          @ 02264D40 1ffdffeb
    mov      r0, #0                   @ 02264D44 0000a0e3
    pop      {r3, pc}                 @ 02264D48 0880bde8
    .word    0x02264D50          @ 02264D4C | func pointer -> WH_StateOutEndScan

@ ======================================================================
@ WH_StateOutEndScan  [arm]  addr=0x02264D50 size=0x90  category=format (inferred)
@   - References strings: "WH_StateOutEndScan : startchild failed\n"
@   - Calls: format_022641C4, wh_log_state_transition, format_02264DE0, WH_StateInStartChild
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateOutEndScan:
    .arm
    push     {r4, lr}                 @ 02264D50 10402de9
    ldrh     r0, [r0, #2]             @ 02264D54 b200d0e1
    cmp      r0, #0                   @ 02264D58 000050e3
    beq      loc_02264D68             @ 02264D5C 0100000a
    bl       format_022641C4          @ 02264D60 17fdffeb
    pop      {r4, pc}                 @ 02264D64 1080bde8
loc_02264D68:
    mov      r0, #1                   @ 02264D68 0100a0e3
    bl       wh_log_state_transition  @ 02264D6C f4fcffeb
    ldr      r4, [pc, #0x60]          @ 02264D70 60409fe5
    ldrh     r0, [r4, #4]             @ 02264D74 b400d4e1
    cmp      r0, #0                   @ 02264D78 000050e3
    popeq    {r4, pc}                 @ 02264D7C 1080bd08
    mov      r0, #0                   @ 02264D80 0000a0e3
    strh     r0, [r4, #4]             @ 02264D84 b400c4e1
    ldr      r0, [r4, #0x1c]          @ 02264D88 1c0094e5
    cmp      r0, #0                   @ 02264D8C 000050e3
    beq      loc_02264DAC             @ 02264D90 0500000a
    bl       format_02264DE0          @ 02264D94 110000eb
    cmp      r0, #0                   @ 02264D98 000050e3
    popne    {r4, pc}                 @ 02264D9C 1080bd18
    mov      r0, #9                   @ 02264DA0 0900a0e3
    bl       wh_log_state_transition  @ 02264DA4 e6fcffeb
    pop      {r4, pc}                 @ 02264DA8 1080bde8
loc_02264DAC:
    bl       WH_StateInStartChild     @ 02264DAC 3a0000eb
    cmp      r0, #0                   @ 02264DB0 000050e3
    popne    {r4, pc}                 @ 02264DB4 1080bd18
    ldr      r1, [r4, #0x24]          @ 02264DB8 241094e5
    cmp      r1, #0                   @ 02264DBC 000051e3
    beq      loc_02264DCC             @ 02264DC0 0100000a
    ldr      r0, [pc, #0x10]          @ 02264DC4 10009fe5 | string "WH_StateOutEndScan : startchild failed\n"
    blx      r1                       @ 02264DC8 31ff2fe1
loc_02264DCC:
    mov      r0, #9                   @ 02264DCC 0900a0e3
    bl       wh_log_state_transition  @ 02264DD0 dbfcffeb
    pop      {r4, pc}                 @ 02264DD4 1080bde8
    .word    0x022759C0          @ 02264DD8
    .word    0x0227546C          @ 02264DDC | ptr to string "WH_StateOutEndScan : startchild failed\n"

@ ======================================================================
@ format_02264DE0  [arm]  addr=0x02264DE0 size=0x64  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 2 known site(s)
@ ======================================================================
format_02264DE0:
    .arm
    push     {r4, lr}                 @ 02264DE0 10402de9
    mov      r0, #3                   @ 02264DE4 0300a0e3
    bl       wh_log_state_transition  @ 02264DE8 d5fcffeb
    ldr      r0, [pc, #0x40]          @ 02264DEC 40009fe5
    ldr      r4, [pc, #0x40]          @ 02264DF0 40409fe5
    ldr      r2, [r0, #0x1c]          @ 02264DF4 1c2090e5
    ldr      r1, [pc, #0x3c]          @ 02264DF8 3c109fe5
    mov      r0, r4                   @ 02264DFC 0400a0e1
    blx      r2                       @ 02264E00 32ff2fe1
    mov      r1, r0                   @ 02264E04 0010a0e1
    ldr      r0, [pc, #0x30]          @ 02264E08 30009fe5 | func pointer
    mov      r2, r4                   @ 02264E0C 0420a0e1
    bl       sub_02013D60             @ 02264E10 d2bbf6eb
    cmp      r0, #2                   @ 02264E14 020050e3
    moveq    r0, #1                   @ 02264E18 0100a003
    popeq    {r4, pc}                 @ 02264E1C 1080bd08
    bl       format_022641C4          @ 02264E20 e7fcffeb
    mov      r0, #9                   @ 02264E24 0900a0e3
    bl       wh_log_state_transition  @ 02264E28 c5fcffeb
    mov      r0, #0                   @ 02264E2C 0000a0e3
    pop      {r4, pc}                 @ 02264E30 1080bde8
    .word    0x022759C0          @ 02264E34
    .word    0x02275A20          @ 02264E38
    .word    0x02275B00          @ 02264E3C
    .word    0x02264E44          @ 02264E40 | func pointer -> WH_StateOutSetChildWEPKey

@ ======================================================================
@ WH_StateOutSetChildWEPKey  [arm]  addr=0x02264E44 size=0x58  category=format (inferred)
@   - References strings: "WH_StateOutSetChildWEPKey : startchild f"
@   - Calls: format_022641C4, wh_log_state_transition, WH_StateInStartChild
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateOutSetChildWEPKey:
    .arm
    push     {r3, lr}                 @ 02264E44 08402de9
    ldrh     r0, [r0, #2]             @ 02264E48 b200d0e1
    cmp      r0, #0                   @ 02264E4C 000050e3
    beq      loc_02264E64             @ 02264E50 0300000a
    bl       format_022641C4          @ 02264E54 dafcffeb
    mov      r0, #9                   @ 02264E58 0900a0e3
    bl       wh_log_state_transition  @ 02264E5C b8fcffeb
    pop      {r3, pc}                 @ 02264E60 0880bde8
loc_02264E64:
    bl       WH_StateInStartChild     @ 02264E64 0c0000eb
    cmp      r0, #0                   @ 02264E68 000050e3
    popne    {r3, pc}                 @ 02264E6C 0880bd18
    ldr      r0, [pc, #0x1c]          @ 02264E70 1c009fe5
    ldr      r1, [r0, #0x24]          @ 02264E74 241090e5
    cmp      r1, #0                   @ 02264E78 000051e3
    beq      loc_02264E88             @ 02264E7C 0100000a
    ldr      r0, [pc, #0x10]          @ 02264E80 10009fe5 | string "WH_StateOutSetChildWEPKey : startchild failed\n"
    blx      r1                       @ 02264E84 31ff2fe1
loc_02264E88:
    mov      r0, #9                   @ 02264E88 0900a0e3
    bl       wh_log_state_transition  @ 02264E8C acfcffeb
    pop      {r3, pc}                 @ 02264E90 0880bde8
    .word    0x022759C0          @ 02264E94
    .word    0x02275494          @ 02264E98 | ptr to string "WH_StateOutSetChildWEPKey : startchild failed\n"

@ ======================================================================
@ WH_StateInStartChild  [arm]  addr=0x02264E9C size=0xB8  category=format (inferred)
@   - References strings: "WH_StateInStartChild : already connected"
@   - Calls: wh_log_state_transition, format_022641C4
@   - Called from 3 known site(s)
@ ======================================================================
WH_StateInStartChild:
    .arm
    push     {r3, r4, lr}             @ 02264E9C 18402de9
    sub      sp, sp, #4               @ 02264EA0 04d04de2
    ldr      r4, [pc, #0x94]          @ 02264EA4 94409fe5
    ldr      r0, [r4, #0x4c]          @ 02264EA8 4c0094e5
    cmp      r0, #4                   @ 02264EAC 040050e3
    cmpne    r0, #6                   @ 02264EB0 06005013
    beq      loc_02264EC0             @ 02264EB4 0100000a
    cmp      r0, #5                   @ 02264EB8 050050e3
    bne      loc_02264EE4             @ 02264EBC 0800001a
loc_02264EC0:
    ldr      r0, [pc, #0x78]          @ 02264EC0 78009fe5
    ldr      r1, [r0, #0x24]          @ 02264EC4 241090e5
    cmp      r1, #0                   @ 02264EC8 000051e3
    beq      loc_02264ED8             @ 02264ECC 0100000a
    ldr      r0, [pc, #0x6c]          @ 02264ED0 6c009fe5 | string "WH_StateInStartChild : already connected?\n"
    blx      r1                       @ 02264ED4 31ff2fe1
loc_02264ED8:
    add      sp, sp, #4               @ 02264ED8 04d08de2
    mov      r0, #1                   @ 02264EDC 0100a0e3
    pop      {r3, r4, pc}             @ 02264EE0 1880bde8
loc_02264EE4:
    mov      r0, #3                   @ 02264EE4 0300a0e3
    bl       wh_log_state_transition  @ 02264EE8 95fcffeb
    ldr      r0, [r4, #0x1c]          @ 02264EEC 1c0094e5
    mov      r4, #1                   @ 02264EF0 0140a0e3
    cmp      r0, #0                   @ 02264EF4 000050e3
    movne    r0, #1                   @ 02264EF8 0100a013
    moveq    r0, #0                   @ 02264EFC 0000a003
    lsl      r0, r0, #0x10            @ 02264F00 0008a0e1
    lsr      ip, r0, #0x10            @ 02264F04 20c8a0e1
    ldr      r0, [pc, #0x38]          @ 02264F08 38009fe5 | func pointer
    ldr      r1, [pc, #0x38]          @ 02264F0C 38109fe5
    ldr      r2, [pc, #0x38]          @ 02264F10 38209fe5
    mov      r3, r4                   @ 02264F14 0430a0e1
    str      ip, [sp]                 @ 02264F18 00c08de5
    bl       sub_02012A08             @ 02264F1C b9b6f6eb
    cmp      r0, #2                   @ 02264F20 020050e3
    addeq    sp, sp, #4               @ 02264F24 04d08d02
    moveq    r0, r4                   @ 02264F28 0400a001
    popeq    {r3, r4, pc}             @ 02264F2C 1880bd08
    bl       format_022641C4          @ 02264F30 a3fcffeb
    mov      r0, #0                   @ 02264F34 0000a0e3
    add      sp, sp, #4               @ 02264F38 04d08de2
    pop      {r3, r4, pc}             @ 02264F3C 1880bde8
    .word    0x022759C0          @ 02264F40
    .word    0x022754C4          @ 02264F44 | ptr to string "WH_StateInStartChild : already connected?\n"
    .word    0x02264F54          @ 02264F48 | func pointer -> WH_StateInStartChildMP
    .word    0x02275B00          @ 02264F4C
    .word    0x02275A34          @ 02264F50

@ ======================================================================
@ WH_StateInStartChildMP  [arm]  addr=0x02264F54 size=0x154  category=filesys
@   - References strings: "Connect to Parent\n" | "WH_StateInStartChildMP failed\n" | "Disconnected from Parent\n"
@   - Calls: format_022641C4, wh_log_state_transition, sub_022650A8, sub_02264128
@   - Called from 0 known site(s)
@ ======================================================================
WH_StateInStartChildMP:
    .arm
    push     {r3, r4, r5, lr}         @ 02264F54 38402de9
    mov      r5, r0                   @ 02264F58 0050a0e1
    ldrh     r0, [r5, #2]             @ 02264F5C b200d5e1
    ldr      r4, [pc, #0x12c]         @ 02264F60 2c419fe5
    cmp      r0, #0                   @ 02264F64 000050e3
    beq      loc_02264FBC             @ 02264F68 1300000a
    bl       format_022641C4          @ 02264F6C 94fcffeb
    ldrh     r0, [r5, #2]             @ 02264F70 b200d5e1
    cmp      r0, #0xc                 @ 02264F74 0c0050e3
    bne      loc_02264F88             @ 02264F78 0200001a
    mov      r0, #9                   @ 02264F7C 0900a0e3
    bl       wh_log_state_transition  @ 02264F80 6ffcffeb
    pop      {r3, r4, r5, pc}         @ 02264F84 3880bde8
loc_02264F88:
    cmp      r0, #0xb                 @ 02264F88 0b0050e3
    bne      loc_02264F9C             @ 02264F8C 0200001a
    mov      r0, #9                   @ 02264F90 0900a0e3
    bl       wh_log_state_transition  @ 02264F94 6afcffeb
    pop      {r3, r4, r5, pc}         @ 02264F98 3880bde8
loc_02264F9C:
    cmp      r0, #1                   @ 02264F9C 010050e3
    bne      loc_02264FB0             @ 02264FA0 0200001a
    mov      r0, #8                   @ 02264FA4 0800a0e3
    bl       wh_log_state_transition  @ 02264FA8 65fcffeb
    pop      {r3, r4, r5, pc}         @ 02264FAC 3880bde8
loc_02264FB0:
    mov      r0, #9                   @ 02264FB0 0900a0e3
    bl       wh_log_state_transition  @ 02264FB4 62fcffeb
    pop      {r3, r4, r5, pc}         @ 02264FB8 3880bde8
loc_02264FBC:
    ldrh     r0, [r5, #8]             @ 02264FBC b800d5e1
    cmp      r0, #8                   @ 02264FC0 080050e3
    popeq    {r3, r4, r5, pc}         @ 02264FC4 3880bd08
    cmp      r0, #7                   @ 02264FC8 070050e3
    bne      loc_02265024             @ 02264FCC 1400001a
    ldr      r1, [r4, #0x24]          @ 02264FD0 241094e5
    cmp      r1, #0                   @ 02264FD4 000051e3
    beq      loc_02264FE4             @ 02264FD8 0100000a
    ldr      r0, [pc, #0xb4]          @ 02264FDC b4009fe5 | string "Connect to Parent\n"
    blx      r1                       @ 02264FE0 31ff2fe1
loc_02264FE4:
    mov      r0, #4                   @ 02264FE4 0400a0e3
    bl       wh_log_state_transition  @ 02264FE8 55fcffeb
    bl       sub_022650A8             @ 02264FEC 2d0000eb
    cmp      r0, #0                   @ 02264FF0 000050e3
    bne      loc_02265018             @ 02264FF4 0700001a
    ldr      r1, [r4, #0x24]          @ 02264FF8 241094e5
    cmp      r1, #0                   @ 02264FFC 000051e3
    beq      loc_0226500C             @ 02265000 0100000a
    ldr      r0, [pc, #0x90]          @ 02265004 90009fe5 | string "WH_StateInStartChildMP failed\n"
    blx      r1                       @ 02265008 31ff2fe1
loc_0226500C:
    mov      r0, #3                   @ 0226500C 0300a0e3
    bl       wh_log_state_transition  @ 02265010 4bfcffeb
    pop      {r3, r4, r5, pc}         @ 02265014 3880bde8
loc_02265018:
    ldrh     r0, [r5, #0xa]           @ 02265018 ba00d5e1
    strh     r0, [r4]                 @ 0226501C b000c4e1
    pop      {r3, r4, r5, pc}         @ 02265020 3880bde8
loc_02265024:
    cmp      r0, #6                   @ 02265024 060050e3
    popeq    {r3, r4, r5, pc}         @ 02265028 3880bd08
    cmp      r0, #9                   @ 0226502C 090050e3
    bne      loc_0226505C             @ 02265030 0900001a
    ldr      r1, [r4, #0x24]          @ 02265034 241094e5
    cmp      r1, #0                   @ 02265038 000051e3
    beq      loc_02265048             @ 0226503C 0100000a
    ldr      r0, [pc, #0x58]          @ 02265040 58009fe5 | string "Disconnected from Parent\n"
    blx      r1                       @ 02265044 31ff2fe1
loc_02265048:
    mov      r0, #0x14                @ 02265048 1400a0e3
    bl       format_022641C4          @ 0226504C 5cfcffeb
    mov      r0, #9                   @ 02265050 0900a0e3
    bl       wh_log_state_transition  @ 02265054 3afcffeb
    pop      {r3, r4, r5, pc}         @ 02265058 3880bde8
loc_0226505C:
    cmp      r0, #0x1a                @ 0226505C 1a0050e3
    popeq    {r3, r4, r5, pc}         @ 02265060 3880bd08
    ldr      r1, [r4, #0x24]          @ 02265064 241094e5
    cmp      r1, #0                   @ 02265068 000051e3
    beq      loc_02265088             @ 0226506C 0500000a
    bl       sub_02264128             @ 02265070 2cfcffeb
    mov      r2, r0                   @ 02265074 0020a0e1
    ldrh     r1, [r5, #8]             @ 02265078 b810d5e1
    ldr      r3, [r4, #0x24]          @ 0226507C 243094e5
    ldr      r0, [pc, #0x1c]          @ 02265080 1c009fe5 | string "unknown state %d, %s\n"
    blx      r3                       @ 02265084 33ff2fe1
loc_02265088:
    mov      r0, #9                   @ 02265088 0900a0e3
    bl       wh_log_state_transition  @ 0226508C 2cfcffeb
    pop      {r3, r4, r5, pc}         @ 02265090 3880bde8
    .word    0x022759C0          @ 02265094
    .word    0x022754F0          @ 02265098 | ptr to string "Connect to Parent\n"
    .word    0x02275504          @ 0226509C | ptr to string "WH_StateInStartChildMP failed\n"
    .word    0x02275524          @ 022650A0 | ptr to string "Disconnected from Parent\n"
    .word    0x02275540          @ 022650A4 | ptr to string "unknown state %d, %s\n"

@ ======================================================================
@ sub_022650A8  [arm]  addr=0x022650A8 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_022641C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_022650A8:
    .arm
    push     {r4, lr}                 @ 022650A8 10402de9
    sub      sp, sp, #8               @ 022650AC 08d04de2
    ldr      r2, [pc, #0x4c]          @ 022650B0 4c209fe5
    mov      r4, #1                   @ 022650B4 0140a0e3
    ldr      r1, [r2, #0x18]          @ 022650B8 181092e5
    ldr      r0, [pc, #0x44]          @ 022650BC 44009fe5 | func pointer
    lsl      r1, r1, #0x10            @ 022650C0 0118a0e1
    lsr      r1, r1, #0x10            @ 022650C4 2118a0e1
    stm      sp, {r1, r4}             @ 022650C8 12008de8
    ldr      r2, [r2, #0x10]          @ 022650CC 102092e5
    ldr      r1, [pc, #0x34]          @ 022650D0 34109fe5
    lsl      r2, r2, #0x10            @ 022650D4 0228a0e1
    ldr      r3, [pc, #0x30]          @ 022650D8 30309fe5
    lsr      r2, r2, #0x10            @ 022650DC 2228a0e1
    bl       sub_02012DE8             @ 022650E0 40b7f6eb
    cmp      r0, #2                   @ 022650E4 020050e3
    addeq    sp, sp, #8               @ 022650E8 08d08d02
    moveq    r0, r4                   @ 022650EC 0400a001
    popeq    {r4, pc}                 @ 022650F0 1080bd08
    bl       format_022641C4          @ 022650F4 32fcffeb
    mov      r0, #0                   @ 022650F8 0000a0e3
    add      sp, sp, #8               @ 022650FC 08d08de2
    pop      {r4, pc}                 @ 02265100 1080bde8
    .word    0x022759C0          @ 02265104
    .word    0x02265114          @ 02265108 | func pointer -> WH_StateInStartChildKeyShare
    .word    0x02275CE0          @ 0226510C
    .word    0x02275BC0          @ 02265110

