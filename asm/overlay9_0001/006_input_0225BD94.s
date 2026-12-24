@ FILE 006_input_0225BD94.s  addr=0x0225BD94-0x0225CDF0  category=input
@ Mostly: Key input (buttons) polling. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0225BD94  [arm]  addr=0x0225BD94 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BD94:
    .arm
    push     {r4, r5, r6, lr}         @ 0225BD94 70402de9
    mov      r5, #0                   @ 0225BD98 0050a0e3
    mov      r4, #0x40000             @ 0225BD9C 0147a0e3
    mov      r6, r0                   @ 0225BDA0 0060a0e1
    mov      r1, r5                   @ 0225BDA4 0510a0e1
    mov      r2, r4                   @ 0225BDA8 0420a0e1
    bl       mi_cpu_fill8             @ 0225BDAC 75b0f6eb
    mov      r0, r6                   @ 0225BDB0 0600a0e1
    mov      r1, r4                   @ 0225BDB4 0410a0e1
    mov      r2, r5                   @ 0225BDB8 0520a0e1
    bl       sub_02028688             @ 0225BDBC 3132f7eb
    ldr      r1, [pc, #0x10]          @ 0225BDC0 10109fe5
    cmp      r0, #0                   @ 0225BDC4 000050e3
    str      r0, [r1]                 @ 0225BDC8 000081e5
    popne    {r4, r5, r6, pc}         @ 0225BDCC 7080bd18
    bl       cache_mpu_020076A4       @ 0225BDD0 33aef6eb
    pop      {r4, r5, r6, pc}         @ 0225BDD4 7080bde8
    .word    0x02264084          @ 0225BDD8

@ ======================================================================
@ sub_0225BDDC  [arm]  addr=0x0225BDDC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BDDC:
    .arm
    push     {r4, lr}                 @ 0225BDDC 10402de9
    ldr      r4, [pc, #0x10]          @ 0225BDE0 10409fe5
    ldr      r0, [r4]                 @ 0225BDE4 000094e5
    bl       #0x20286c0               @ 0225BDE8 3432f7eb
    mov      r0, #0                   @ 0225BDEC 0000a0e3
    str      r0, [r4]                 @ 0225BDF0 000084e5
    pop      {r4, pc}                 @ 0225BDF4 1080bde8
    .word    0x02264084          @ 0225BDF8

@ ======================================================================
@ sub_0225BDFC  [arm]  addr=0x0225BDFC size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BDFC:
    .arm
    push     {r4, r5, r6, lr}         @ 0225BDFC 70402de9
    mov      r6, r0                   @ 0225BE00 0060a0e1
    mov      r0, #1                   @ 0225BE04 0100a0e3
    mov      r4, r1                   @ 0225BE08 0140a0e1
    bl       irq_02004AB0             @ 0225BE0C 27a3f6eb
    ldr      r1, [pc, #0x2c]          @ 0225BE10 2c109fe5
    mov      r5, r0                   @ 0225BE14 0050a0e1
    ldr      r0, [r1]                 @ 0225BE18 000091e5
    mov      r1, r6                   @ 0225BE1C 0610a0e1
    mov      r2, r4                   @ 0225BE20 0420a0e1
    bl       heap_alloc               @ 0225BE24 2832f7eb
    movs     r4, r0                   @ 0225BE28 0040b0e1
    bne      loc_0225BE34             @ 0225BE2C 0000001a
    bl       cache_mpu_020076A4       @ 0225BE30 1baef6eb
loc_0225BE34:
    mov      r0, r5                   @ 0225BE34 0500a0e1
    bl       irq_02004A80             @ 0225BE38 10a3f6eb
    mov      r0, r4                   @ 0225BE3C 0400a0e1
    pop      {r4, r5, r6, pc}         @ 0225BE40 7080bde8
    .word    0x02264084          @ 0225BE44

@ ======================================================================
@ sub_0225BE48  [arm]  addr=0x0225BE48 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BDFC
@   - Called from 38 known site(s)
@ ======================================================================
sub_0225BE48:
    .arm
    push     {r4, lr}                 @ 0225BE48 10402de9
    mov      r4, r0                   @ 0225BE4C 0040a0e1
    bl       sub_0225BDFC             @ 0225BE50 e9ffffeb
    mov      r2, r4                   @ 0225BE54 0420a0e1
    mov      r1, #0                   @ 0225BE58 0010a0e3
    mov      r4, r0                   @ 0225BE5C 0040a0e1
    bl       mi_cpu_fill8             @ 0225BE60 48b0f6eb
    mov      r0, r4                   @ 0225BE64 0400a0e1
    pop      {r4, pc}                 @ 0225BE68 1080bde8

@ ======================================================================
@ sub_0225BE6C  [arm]  addr=0x0225BE6C size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 35 known site(s)
@ ======================================================================
sub_0225BE6C:
    .arm
    push     {r3, r4, r5, lr}         @ 0225BE6C 38402de9
    mov      r5, r0                   @ 0225BE70 0050a0e1
    mov      r0, #1                   @ 0225BE74 0100a0e3
    bl       irq_02004AB0             @ 0225BE78 0ca3f6eb
    ldr      r1, [r5]                 @ 0225BE7C 001095e5
    mov      r4, r0                   @ 0225BE80 0040a0e1
    cmp      r1, #0                   @ 0225BE84 000051e3
    popeq    {r3, r4, r5, pc}         @ 0225BE88 3880bd08
    ldr      r0, [pc, #0x18]          @ 0225BE8C 18009fe5
    ldr      r0, [r0]                 @ 0225BE90 000090e5
    bl       heap_free                @ 0225BE94 1832f7eb
    mov      r0, r4                   @ 0225BE98 0400a0e1
    bl       irq_02004A80             @ 0225BE9C f7a2f6eb
    mov      r0, #0                   @ 0225BEA0 0000a0e3
    str      r0, [r5]                 @ 0225BEA4 000085e5
    pop      {r3, r4, r5, pc}         @ 0225BEA8 3880bde8
    .word    0x02264084          @ 0225BEAC

@ ======================================================================
@ sub_0225BEB0  [arm]  addr=0x0225BEB0 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225BEB0:
    .arm
    push     {r3, r4, r5, lr}         @ 0225BEB0 38402de9
    mov      r5, r0                   @ 0225BEB4 0050a0e1
    mov      r0, #1                   @ 0225BEB8 0100a0e3
    bl       irq_02004AB0             @ 0225BEBC fba2f6eb
    mov      r4, r0                   @ 0225BEC0 0040a0e1
    cmp      r5, #0                   @ 0225BEC4 000055e3
    popeq    {r3, r4, r5, pc}         @ 0225BEC8 3880bd08
    ldr      r0, [pc, #0x14]          @ 0225BECC 14009fe5
    mov      r1, r5                   @ 0225BED0 0510a0e1
    ldr      r0, [r0]                 @ 0225BED4 000090e5
    bl       heap_free                @ 0225BED8 0732f7eb
    mov      r0, r4                   @ 0225BEDC 0400a0e1
    bl       irq_02004A80             @ 0225BEE0 e6a2f6eb
    pop      {r3, r4, r5, pc}         @ 0225BEE4 3880bde8
    .word    0x02264084          @ 0225BEE8

@ ======================================================================
@ input_0225BEEC  [arm]  addr=0x0225BEEC size=0x80  category=input (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48, input_0225BFA0
@   - Called from 1 known site(s)
@ ======================================================================
input_0225BEEC:
    .arm
    push     {r4, lr}                 @ 0225BEEC 10402de9
    sub      sp, sp, #8               @ 0225BEF0 08d04de2
    mov      r0, #0x3a                @ 0225BEF4 3a00a0e3
    mov      r1, #4                   @ 0225BEF8 0410a0e3
    bl       sub_0225BE48             @ 0225BEFC d1ffffeb
    ldr      r1, [pc, #0x60]          @ 0225BF00 60109fe5
    str      r0, [r1, #4]             @ 0225BF04 040081e5
    add      r0, sp, #0               @ 0225BF08 00008de2
    bl       math_0200D7CC            @ 0225BF0C 2ec6f6eb
    cmp      r0, #0                   @ 0225BF10 000050e3
    bne      loc_0225BF1C             @ 0225BF14 0000001a
    bl       cache_mpu_020076A4       @ 0225BF18 e1adf6eb
loc_0225BF1C:
    add      r0, sp, #0               @ 0225BF1C 00008de2
    bl       math_0200D860            @ 0225BF20 4ec6f6eb
    ldr      r1, [pc, #0x3c]          @ 0225BF24 3c109fe5
    mov      r0, #0                   @ 0225BF28 0000a0e3
    ldr      r2, [r1, #4]             @ 0225BF2C 042091e5
    mov      r1, #4                   @ 0225BF30 0410a0e3
    mov      r3, #5                   @ 0225BF34 0530a0e3
    bl       ipc_0200DA40             @ 0225BF38 c0c6f6eb
    mov      r4, #2                   @ 0225BF3C 0240a0e3
    mov      r0, r4                   @ 0225BF40 0400a0e1
    bl       strlen_0200DF00          @ 0225BF44 edc7f6eb
    mov      r0, r4                   @ 0225BF48 0400a0e1
    bl       #0x200df18               @ 0225BF4C f1c7f6eb
    cmp      r0, #0                   @ 0225BF50 000050e3
    beq      loc_0225BF5C             @ 0225BF54 0000000a
    bl       cache_mpu_020076A4       @ 0225BF58 d1adf6eb
loc_0225BF5C:
    bl       input_0225BFA0           @ 0225BF5C 0f0000eb
    add      sp, sp, #8               @ 0225BF60 08d08de2
    pop      {r4, pc}                 @ 0225BF64 1080bde8
    .word    0x02264088          @ 0225BF68

@ ======================================================================
@ input_0225BF6C  [arm]  addr=0x0225BF6C size=0x34  category=input (inferred)
@   - Contains a loop
@   - Calls: sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
input_0225BF6C:
    .arm
    push     {r4, lr}                 @ 0225BF6C 10402de9
    mov      r4, #4                   @ 0225BF70 0440a0e3
loc_0225BF74:
    bl       ipc_0200DB48             @ 0225BF74 f3c6f6eb
    mov      r0, r4                   @ 0225BF78 0400a0e1
    bl       strlen_0200DF00          @ 0225BF7C dfc7f6eb
    mov      r0, r4                   @ 0225BF80 0400a0e1
    bl       #0x200df18               @ 0225BF84 e3c7f6eb
    cmp      r0, #0                   @ 0225BF88 000050e3
    bne      loc_0225BF74             @ 0225BF8C f8ffff1a
    ldr      r0, [pc, #4]             @ 0225BF90 04009fe5
    bl       sub_0225BE6C             @ 0225BF94 b4ffffeb
    pop      {r4, pc}                 @ 0225BF98 1080bde8
    .word    0x0226408C          @ 0225BF9C

@ ======================================================================
@ input_0225BFA0  [arm]  addr=0x0225BFA0 size=0x10  category=input (inferred)
@   - General logic (not yet identified)
@   - Calls: input_0225BFB0, sub_0225C0C0
@   - Called from 3 known site(s)
@ ======================================================================
input_0225BFA0:
    .arm
    push     {r3, lr}                 @ 0225BFA0 08402de9
    bl       input_0225BFB0           @ 0225BFA4 010000eb
    bl       sub_0225C0C0             @ 0225BFA8 440000eb
    pop      {r3, pc}                 @ 0225BFAC 0880bde8

@ ======================================================================
@ input_0225BFB0  [arm]  addr=0x0225BFB0 size=0x9C  category=input
@   - Accesses hardware: KEYINPUT/KEYCNT
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
input_0225BFB0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225BFB0 f8402de9
    ldr      r0, [pc, #0xf4]          @ 0225BFB4 f4009fe5 | HW: KEYINPUT/KEYCNT
    ldr      r1, [pc, #0xf4]          @ 0225BFB8 f4109fe5
    ldrh     r2, [r0]                 @ 0225BFBC b020d0e1 | HW: KEYINPUT/KEYCNT
    ldrh     r0, [r1]                 @ 0225BFC0 b000d1e1
    ldr      r4, [pc, #0xec]          @ 0225BFC4 ec409fe5
    mov      r3, #0                   @ 0225BFC8 0030a0e3
    orr      r0, r2, r0               @ 0225BFCC 000082e1
    eor      r0, r0, r1, lsr #12      @ 0225BFD0 210620e0
    and      r0, r0, r1, lsr #12      @ 0225BFD4 210600e0
    lsl      r1, r0, #0x10            @ 0225BFD8 0018a0e1
    lsr      r5, r1, #0x10            @ 0225BFDC 2158a0e1
    and      r2, r5, #0x40            @ 0225BFE0 402005e2
    and      r5, r5, #0x20            @ 0225BFE4 205005e2
    mvn      r2, r2, lsl #1           @ 0225BFE8 8220e0e1
    ldr      r0, [r4, #4]             @ 0225BFEC 040094e5
    and      r1, r2, r1, lsr #16      @ 0225BFF0 211802e0
    mvn      r5, r5, asr #1           @ 0225BFF4 c550e0e1
    and      r1, r5, r1               @ 0225BFF8 011005e0
    lsl      r1, r1, #0x10            @ 0225BFFC 0118a0e1
    ldrh     r2, [r0, #0x30]          @ 0225C000 b023d0e1
    lsr      ip, r1, #0x10            @ 0225C004 21c8a0e1
    mov      r5, #0x28                @ 0225C008 2850a0e3
    eor      r2, r2, r1, lsr #16      @ 0225C00C 212822e0
    and      r2, r2, r1, lsr #16      @ 0225C010 212802e0
    strh     r2, [r0, #0x32]          @ 0225C014 b223c0e1
    ldrh     r2, [r0, #0x30]          @ 0225C018 b023d0e1
    ldr      r0, [r4, #4]             @ 0225C01C 040094e5
    eor      r1, r2, r1, lsr #16      @ 0225C020 211822e0
    and      r1, r2, r1               @ 0225C024 011002e0
    strh     r1, [r0, #0x36]          @ 0225C028 b613c0e1
    ldr      r0, [r4, #4]             @ 0225C02C 040094e5
    mov      r2, #1                   @ 0225C030 0120a0e3
    strh     ip, [r0, #0x30]          @ 0225C034 b0c3c0e1
    ldr      r1, [r4, #4]             @ 0225C038 041094e5
    ldrh     r0, [r1, #0x32]          @ 0225C03C b203d1e1
    strh     r0, [r1, #0x34]          @ 0225C040 b403c1e1
    ldr      r0, [pc, #0x70]          @ 0225C044 70009fe5
    mov      r1, r3                   @ 0225C048 0310a0e1

@ ======================================================================
@ sub_0225C04C  [arm]  addr=0x0225C04C size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C04C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C04C:
    .arm
    lsl      r6, r2, r3               @ 0225C04C 1263a0e1
    lsl      lr, r6, #0x10            @ 0225C050 06e8a0e1
    tst      ip, lr, lsr #16          @ 0225C054 2e081ce1
    strbeq   r1, [r0, r3]             @ 0225C058 0310c007
    beq      loc_0225C0A0             @ 0225C05C 0f00000a
    ldrb     r6, [r0, r3]             @ 0225C060 0360d0e7
    add      r7, r6, #1               @ 0225C064 017086e2
    and      r6, r7, #0xff            @ 0225C068 ff6007e2
    strb     r7, [r0, r3]             @ 0225C06C 0370c0e7
    cmp      r6, #0x28                @ 0225C070 280056e3
    ldreq    r7, [r4, #4]             @ 0225C074 04709405
    ldrheq   r6, [r7, #0x34]          @ 0225C078 b463d701
    orreq    r6, r6, lr, lsr #16      @ 0225C07C 2e688601
    strheq   r6, [r7, #0x34]          @ 0225C080 b463c701
    beq      loc_0225C0A0             @ 0225C084 0500000a
    cmp      r6, #0x2f                @ 0225C088 2f0056e3
    ldreq    r7, [r4, #4]             @ 0225C08C 04709405
    strbeq   r5, [r0, r3]             @ 0225C090 0350c007
    ldrheq   r6, [r7, #0x34]          @ 0225C094 b463d701
    orreq    r6, r6, lr, lsr #16      @ 0225C098 2e688601
    strheq   r6, [r7, #0x34]          @ 0225C09C b463c701
loc_0225C0A0:
    add      r3, r3, #1               @ 0225C0A0 013083e2
    cmp      r3, #0xe                 @ 0225C0A4 0e0053e3
    blt      sub_0225C04C             @ 0225C0A8 e7ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 0225C0AC f880bde8
    .word    0x04000130          @ 0225C0B0 | HW: KEYINPUT/KEYCNT
    .word    0x02FFFFA8          @ 0225C0B4
    .word    0x02264088          @ 0225C0B8
    .word    0x02264090          @ 0225C0BC

@ ======================================================================
@ sub_0225C0C0  [arm]  addr=0x0225C0C0 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C0C0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225C0C0 f0412de9
    sub      sp, sp, #8               @ 0225C0C4 08d04de2
    ldr      r0, [pc, #0x184]         @ 0225C0C8 84019fe5
    mov      r5, #0                   @ 0225C0CC 0050a0e3
    ldr      r0, [r0, #4]             @ 0225C0D0 040090e5
    ldrb     r0, [r0, #0x38]          @ 0225C0D4 3800d0e5
    lsl      r0, r0, #0x1f            @ 0225C0D8 800fa0e1
    lsrs     r0, r0, #0x1f            @ 0225C0DC a00fb0e1
    movne    r6, #1                   @ 0225C0E0 0160a013
    moveq    r6, #0                   @ 0225C0E4 0060a003
    bl       #0x200dbe8               @ 0225C0E8 bec6f6eb
    ldr      r7, [pc, #0x160]         @ 0225C0EC 60719fe5
    mov      r4, r5                   @ 0225C0F0 0540a0e1
    ldr      r3, [r7, #4]             @ 0225C0F4 043097e5
    mov      r8, #5                   @ 0225C0F8 0580a0e3
    ldrh     r2, [r3, #0x28]          @ 0225C0FC b822d3e1
    ldrh     r1, [r3, #0x2a]          @ 0225C100 ba12d3e1
    strh     r2, [r3, #0x2c]          @ 0225C104 bc22c3e1
    strh     r1, [r3, #0x2e]          @ 0225C108 be12c3e1

@ ======================================================================
@ sub_0225C10C  [arm]  addr=0x0225C10C size=0x14C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225BA1C, sub_0225C10C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C10C:
    .arm
    ldr      r1, [r7, #4]             @ 0225C10C 041097e5
    add      r1, r1, r0, lsl #3       @ 0225C110 801181e0
    ldrh     r2, [r1, #4]             @ 0225C114 b420d1e1
    cmp      r2, #1                   @ 0225C118 010052e3
    ldrheq   r2, [r1, #6]             @ 0225C11C b620d101
    cmpeq    r2, #0                   @ 0225C120 00005203
    bne      loc_0225C150             @ 0225C124 0900001a
    add      r0, sp, #0               @ 0225C128 00008de2
    mov      r5, #1                   @ 0225C12C 0150a0e3
    bl       sub_0200DDE4             @ 0225C130 2bc7f6eb
    ldr      r1, [pc, #0x118]         @ 0225C134 18119fe5
    ldrh     r0, [sp]                 @ 0225C138 b000dde1
    ldr      r2, [r1, #4]             @ 0225C13C 042091e5
    ldrh     r1, [sp, #2]             @ 0225C140 b210dde1
    add      r2, r2, #0x28            @ 0225C144 282082e2
    bl       thunk_0225BA1C           @ 0225C148 33feffeb
    b        loc_0225C168             @ 0225C14C 050000ea
loc_0225C150:
    mov      r1, r8                   @ 0225C150 0810a0e1
    add      r4, r4, #1               @ 0225C154 014084e2
    add      r0, r0, #4               @ 0225C158 040080e2
    bl       #0x20012f4               @ 0225C15C 6494f6eb
    cmp      r4, #4                   @ 0225C160 040054e3
    blt      sub_0225C10C             @ 0225C164 e8ffffba
loc_0225C168:
    ldr      r0, [pc, #0xe4]          @ 0225C168 e4009fe5
    eor      r7, r5, r6               @ 0225C16C 067025e0
    ldr      r4, [r0, #4]             @ 0225C170 044090e5
    and      r1, r5, r7               @ 0225C174 071005e0
    ldrb     r3, [r4, #0x38]          @ 0225C178 3830d4e5
    and      r2, r1, #0xff            @ 0225C17C ff2001e2
    and      r1, r6, r7               @ 0225C180 071006e0
    bic      r3, r3, #2               @ 0225C184 0230c3e3
    lsl      r2, r2, #0x1f            @ 0225C188 822fa0e1
    orr      r2, r3, r2, lsr #30      @ 0225C18C 222f83e1
    strb     r2, [r4, #0x38]          @ 0225C190 3820c4e5
    ldr      r4, [r0, #4]             @ 0225C194 044090e5
    and      r1, r1, #0xff            @ 0225C198 ff1001e2
    ldrb     r3, [r4, #0x38]          @ 0225C19C 3830d4e5
    lsl      r2, r1, #0x1f            @ 0225C1A0 812fa0e1
    cmp      r5, #0                   @ 0225C1A4 000055e3
    bic      r3, r3, #8               @ 0225C1A8 0830c3e3
    orr      r2, r3, r2, lsr #28      @ 0225C1AC 222e83e1
    strb     r2, [r4, #0x38]          @ 0225C1B0 3820c4e5
    ldr      r3, [r0, #4]             @ 0225C1B4 043090e5
    and      r1, r5, #1               @ 0225C1B8 011005e2
    ldrb     r2, [r3, #0x38]          @ 0225C1BC 3820d3e5
    addeq    sp, sp, #8               @ 0225C1C0 08d08d02
    bic      r2, r2, #1               @ 0225C1C4 0120c2e3
    orr      r1, r2, r1               @ 0225C1C8 011082e1
    strb     r1, [r3, #0x38]          @ 0225C1CC 3810c3e5
    ldr      r3, [r0, #4]             @ 0225C1D0 043090e5
    ldrb     r2, [r3, #0x38]          @ 0225C1D4 3820d3e5
    lsl      r1, r2, #0x1e            @ 0225C1D8 021fa0e1
    lsr      r1, r1, #0x1f            @ 0225C1DC a11fa0e1
    bic      r2, r2, #4               @ 0225C1E0 0420c2e3
    lsl      r1, r1, #0x1f            @ 0225C1E4 811fa0e1
    orr      r1, r2, r1, lsr #29      @ 0225C1E8 a11e82e1
    strb     r1, [r3, #0x38]          @ 0225C1EC 3810c3e5
    moveq    r1, #0                   @ 0225C1F0 0010a003
    strbeq   r1, [r0, #1]             @ 0225C1F4 0110c005
    popeq    {r4, r5, r6, r7, r8, pc} @ 0225C1F8 f081bd08
    ldrb     r1, [r0, #1]             @ 0225C1FC 0110d0e5
    add      r2, r1, #1               @ 0225C200 012081e2
    and      r1, r2, #0xff            @ 0225C204 ff1002e2
    cmp      r1, #0x28                @ 0225C208 280051e3
    strb     r2, [r0, #1]             @ 0225C20C 0120c0e5
    ldreq    r1, [r0, #4]             @ 0225C210 04109005
    addeq    sp, sp, #8               @ 0225C214 08d08d02
    ldrbeq   r0, [r1, #0x38]          @ 0225C218 3800d105
    orreq    r0, r0, #4               @ 0225C21C 04008003
    strbeq   r0, [r1, #0x38]          @ 0225C220 3800c105
    popeq    {r4, r5, r6, r7, r8, pc} @ 0225C224 f081bd08
    cmp      r1, #0x2f                @ 0225C228 2f0051e3
    addne    sp, sp, #8               @ 0225C22C 08d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 0225C230 f081bd18
    ldr      r3, [r0, #4]             @ 0225C234 043090e5
    mov      r1, #0x28                @ 0225C238 2810a0e3
    ldrb     r2, [r3, #0x38]          @ 0225C23C 3820d3e5
    orr      r2, r2, #4               @ 0225C240 042082e3
    strb     r2, [r3, #0x38]          @ 0225C244 3820c3e5
    strb     r1, [r0, #1]             @ 0225C248 0110c0e5
    add      sp, sp, #8               @ 0225C24C 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0225C250 f081bde8
    .word    0x02264088          @ 0225C254

@ ======================================================================
@ sub_0225C258  [arm]  addr=0x0225C258 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 24 known site(s)
@ ======================================================================
sub_0225C258:
    .arm
    ldr      r1, [pc, #0x30]          @ 0225C258 30109fe5
    ldrh     r1, [r1]                 @ 0225C25C b010d1e1
    and      r1, r1, #0x8000          @ 0225C260 021901e2
    asrs     r1, r1, #0xf             @ 0225C264 c117b0e1
    movne    r0, #0                   @ 0225C268 0000a013
    bxne     lr                       @ 0225C26C 1eff2f11
    ldr      r1, [pc, #0x1c]          @ 0225C270 1c109fe5
    ldr      r1, [r1, #4]             @ 0225C274 041091e5
    ldrh     r1, [r1, #0x32]          @ 0225C278 b213d1e1
    and      r1, r0, r1               @ 0225C27C 011000e0
    cmp      r0, r1                   @ 0225C280 010050e1
    moveq    r0, #1                   @ 0225C284 0100a003
    movne    r0, #0                   @ 0225C288 0000a013
    bx       lr                       @ 0225C28C 1eff2fe1
    .word    0x02FFFFA8          @ 0225C290
    .word    0x02264088          @ 0225C294

@ ======================================================================
@ sub_0225C298  [arm]  addr=0x0225C298 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_0225C298:
    .arm
    ldr      r1, [pc, #0x30]          @ 0225C298 30109fe5
    ldrh     r1, [r1]                 @ 0225C29C b010d1e1
    and      r1, r1, #0x8000          @ 0225C2A0 021901e2
    asrs     r1, r1, #0xf             @ 0225C2A4 c117b0e1
    movne    r0, #0                   @ 0225C2A8 0000a013
    bxne     lr                       @ 0225C2AC 1eff2f11
    ldr      r1, [pc, #0x1c]          @ 0225C2B0 1c109fe5
    ldr      r1, [r1, #4]             @ 0225C2B4 041091e5
    ldrh     r1, [r1, #0x34]          @ 0225C2B8 b413d1e1
    and      r1, r0, r1               @ 0225C2BC 011000e0
    cmp      r0, r1                   @ 0225C2C0 010050e1
    moveq    r0, #1                   @ 0225C2C4 0100a003
    movne    r0, #0                   @ 0225C2C8 0000a013
    bx       lr                       @ 0225C2CC 1eff2fe1
    .word    0x02FFFFA8          @ 0225C2D0
    .word    0x02264088          @ 0225C2D4

@ ======================================================================
@ sub_0225C2D8  [arm]  addr=0x0225C2D8 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225C2D8:
    .arm
    ldr      r1, [pc, #0x30]          @ 0225C2D8 30109fe5
    ldrh     r1, [r1]                 @ 0225C2DC b010d1e1
    and      r1, r1, #0x8000          @ 0225C2E0 021901e2
    asrs     r1, r1, #0xf             @ 0225C2E4 c117b0e1
    movne    r0, #0                   @ 0225C2E8 0000a013
    bxne     lr                       @ 0225C2EC 1eff2f11
    ldr      r1, [pc, #0x1c]          @ 0225C2F0 1c109fe5
    ldr      r1, [r1, #4]             @ 0225C2F4 041091e5
    ldrh     r1, [r1, #0x36]          @ 0225C2F8 b613d1e1
    and      r1, r0, r1               @ 0225C2FC 011000e0
    cmp      r0, r1                   @ 0225C300 010050e1
    moveq    r0, #1                   @ 0225C304 0100a003
    movne    r0, #0                   @ 0225C308 0000a013
    bx       lr                       @ 0225C30C 1eff2fe1
    .word    0x02FFFFA8          @ 0225C310
    .word    0x02264088          @ 0225C314

@ ======================================================================
@ sub_0225C318  [arm]  addr=0x0225C318 size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_0225C318:
    .arm
    ldr      r1, [pc, #0x78]          @ 0225C318 78109fe5
    ldrh     r1, [r1]                 @ 0225C31C b010d1e1
    and      r1, r1, #0x8000          @ 0225C320 021901e2
    asrs     r1, r1, #0xf             @ 0225C324 c117b0e1
    movne    r0, #0                   @ 0225C328 0000a013
    bxne     lr                       @ 0225C32C 1eff2f11
    ldr      r1, [pc, #0x64]          @ 0225C330 64109fe5
    ldr      r3, [r1, #4]             @ 0225C334 043091e5
    ldrb     r1, [r3, #0x38]          @ 0225C338 3810d3e5
    lsl      r1, r1, #0x1f            @ 0225C33C 811fa0e1
    lsrs     r1, r1, #0x1f            @ 0225C340 a11fb0e1
    moveq    r0, #0                   @ 0225C344 0000a003
    bxeq     lr                       @ 0225C348 1eff2f01
    ldrh     r2, [r3, #0x28]          @ 0225C34C b822d3e1
    ldrh     r1, [r0]                 @ 0225C350 b010d0e1
    cmp      r1, r2                   @ 0225C354 020051e1
    movhi    r0, #0                   @ 0225C358 0000a083
    bxhi     lr                       @ 0225C35C 1eff2f81
    ldrh     r1, [r0, #4]             @ 0225C360 b410d0e1
    cmp      r1, r2                   @ 0225C364 020051e1
    movlo    r0, #0                   @ 0225C368 0000a033
    bxlo     lr                       @ 0225C36C 1eff2f31
    ldrh     r2, [r3, #0x2a]          @ 0225C370 ba22d3e1
    ldrh     r1, [r0, #2]             @ 0225C374 b210d0e1
    cmp      r1, r2                   @ 0225C378 020051e1
    movhi    r0, #0                   @ 0225C37C 0000a083
    bxhi     lr                       @ 0225C380 1eff2f81
    ldrh     r0, [r0, #6]             @ 0225C384 b600d0e1
    cmp      r0, r2                   @ 0225C388 020050e1
    movhs    r0, #1                   @ 0225C38C 0100a023
    movlo    r0, #0                   @ 0225C390 0000a033
    bx       lr                       @ 0225C394 1eff2fe1
    .word    0x02FFFFA8          @ 0225C398
    .word    0x02264088          @ 0225C39C

@ ======================================================================
@ sub_0225C3A0  [arm]  addr=0x0225C3A0 size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 20 known site(s)
@ ======================================================================
sub_0225C3A0:
    .arm
    ldr      r1, [pc, #0x78]          @ 0225C3A0 78109fe5
    ldrh     r1, [r1]                 @ 0225C3A4 b010d1e1
    and      r1, r1, #0x8000          @ 0225C3A8 021901e2
    asrs     r1, r1, #0xf             @ 0225C3AC c117b0e1
    movne    r0, #0                   @ 0225C3B0 0000a013
    bxne     lr                       @ 0225C3B4 1eff2f11
    ldr      r1, [pc, #0x64]          @ 0225C3B8 64109fe5
    ldr      r3, [r1, #4]             @ 0225C3BC 043091e5
    ldrb     r1, [r3, #0x38]          @ 0225C3C0 3810d3e5
    lsl      r1, r1, #0x1e            @ 0225C3C4 011fa0e1
    lsrs     r1, r1, #0x1f            @ 0225C3C8 a11fb0e1
    moveq    r0, #0                   @ 0225C3CC 0000a003
    bxeq     lr                       @ 0225C3D0 1eff2f01
    ldrh     r2, [r3, #0x28]          @ 0225C3D4 b822d3e1
    ldrh     r1, [r0]                 @ 0225C3D8 b010d0e1
    cmp      r1, r2                   @ 0225C3DC 020051e1
    movhi    r0, #0                   @ 0225C3E0 0000a083
    bxhi     lr                       @ 0225C3E4 1eff2f81
    ldrh     r1, [r0, #4]             @ 0225C3E8 b410d0e1
    cmp      r1, r2                   @ 0225C3EC 020051e1
    movlo    r0, #0                   @ 0225C3F0 0000a033
    bxlo     lr                       @ 0225C3F4 1eff2f31
    ldrh     r2, [r3, #0x2a]          @ 0225C3F8 ba22d3e1
    ldrh     r1, [r0, #2]             @ 0225C3FC b210d0e1
    cmp      r1, r2                   @ 0225C400 020051e1
    movhi    r0, #0                   @ 0225C404 0000a083
    bxhi     lr                       @ 0225C408 1eff2f81
    ldrh     r0, [r0, #6]             @ 0225C40C b600d0e1
    cmp      r0, r2                   @ 0225C410 020050e1
    movhs    r0, #1                   @ 0225C414 0100a023
    movlo    r0, #0                   @ 0225C418 0000a033
    bx       lr                       @ 0225C41C 1eff2fe1
    .word    0x02FFFFA8          @ 0225C420
    .word    0x02264088          @ 0225C424

@ ======================================================================
@ sub_0225C428  [arm]  addr=0x0225C428 size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225C428:
    .arm
    ldr      r1, [pc, #0x78]          @ 0225C428 78109fe5
    ldrh     r1, [r1]                 @ 0225C42C b010d1e1
    and      r1, r1, #0x8000          @ 0225C430 021901e2
    asrs     r1, r1, #0xf             @ 0225C434 c117b0e1
    movne    r0, #0                   @ 0225C438 0000a013
    bxne     lr                       @ 0225C43C 1eff2f11
    ldr      r1, [pc, #0x64]          @ 0225C440 64109fe5
    ldr      r3, [r1, #4]             @ 0225C444 043091e5
    ldrb     r1, [r3, #0x38]          @ 0225C448 3810d3e5
    lsl      r1, r1, #0x1d            @ 0225C44C 811ea0e1
    lsrs     r1, r1, #0x1f            @ 0225C450 a11fb0e1
    moveq    r0, #0                   @ 0225C454 0000a003
    bxeq     lr                       @ 0225C458 1eff2f01
    ldrh     r2, [r3, #0x28]          @ 0225C45C b822d3e1
    ldrh     r1, [r0]                 @ 0225C460 b010d0e1
    cmp      r1, r2                   @ 0225C464 020051e1
    movhi    r0, #0                   @ 0225C468 0000a083
    bxhi     lr                       @ 0225C46C 1eff2f81
    ldrh     r1, [r0, #4]             @ 0225C470 b410d0e1
    cmp      r1, r2                   @ 0225C474 020051e1
    movlo    r0, #0                   @ 0225C478 0000a033
    bxlo     lr                       @ 0225C47C 1eff2f31
    ldrh     r2, [r3, #0x2a]          @ 0225C480 ba22d3e1
    ldrh     r1, [r0, #2]             @ 0225C484 b210d0e1
    cmp      r1, r2                   @ 0225C488 020051e1
    movhi    r0, #0                   @ 0225C48C 0000a083
    bxhi     lr                       @ 0225C490 1eff2f81
    ldrh     r0, [r0, #6]             @ 0225C494 b600d0e1
    cmp      r0, r2                   @ 0225C498 020050e1
    movhs    r0, #1                   @ 0225C49C 0100a023
    movlo    r0, #0                   @ 0225C4A0 0000a033
    bx       lr                       @ 0225C4A4 1eff2fe1
    .word    0x02FFFFA8          @ 0225C4A8
    .word    0x02264088          @ 0225C4AC

@ ======================================================================
@ sub_0225C4B0  [arm]  addr=0x0225C4B0 size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_0225C4B0:
    .arm
    ldr      r1, [pc, #0x78]          @ 0225C4B0 78109fe5
    ldrh     r1, [r1]                 @ 0225C4B4 b010d1e1
    and      r1, r1, #0x8000          @ 0225C4B8 021901e2
    asrs     r1, r1, #0xf             @ 0225C4BC c117b0e1
    movne    r0, #0                   @ 0225C4C0 0000a013
    bxne     lr                       @ 0225C4C4 1eff2f11
    ldr      r1, [pc, #0x64]          @ 0225C4C8 64109fe5
    ldr      r3, [r1, #4]             @ 0225C4CC 043091e5
    ldrb     r1, [r3, #0x38]          @ 0225C4D0 3810d3e5
    lsl      r1, r1, #0x1c            @ 0225C4D4 011ea0e1
    lsrs     r1, r1, #0x1f            @ 0225C4D8 a11fb0e1
    moveq    r0, #0                   @ 0225C4DC 0000a003
    bxeq     lr                       @ 0225C4E0 1eff2f01
    ldrh     r2, [r3, #0x28]          @ 0225C4E4 b822d3e1
    ldrh     r1, [r0]                 @ 0225C4E8 b010d0e1
    cmp      r1, r2                   @ 0225C4EC 020051e1
    movhi    r0, #0                   @ 0225C4F0 0000a083
    bxhi     lr                       @ 0225C4F4 1eff2f81
    ldrh     r1, [r0, #4]             @ 0225C4F8 b410d0e1
    cmp      r1, r2                   @ 0225C4FC 020051e1
    movlo    r0, #0                   @ 0225C500 0000a033
    bxlo     lr                       @ 0225C504 1eff2f31
    ldrh     r2, [r3, #0x2a]          @ 0225C508 ba22d3e1
    ldrh     r1, [r0, #2]             @ 0225C50C b210d0e1
    cmp      r1, r2                   @ 0225C510 020051e1
    movhi    r0, #0                   @ 0225C514 0000a083
    bxhi     lr                       @ 0225C518 1eff2f81
    ldrh     r0, [r0, #6]             @ 0225C51C b600d0e1
    cmp      r0, r2                   @ 0225C520 020050e1
    movhs    r0, #1                   @ 0225C524 0100a023
    movlo    r0, #0                   @ 0225C528 0000a033
    bx       lr                       @ 0225C52C 1eff2fe1
    .word    0x02FFFFA8          @ 0225C530
    .word    0x02264088          @ 0225C534

@ ======================================================================
@ sub_0225C538  [arm]  addr=0x0225C538 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C3A0
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225C538:
    .arm
    push     {r3, lr}                 @ 0225C538 08402de9
    sub      sp, sp, #8               @ 0225C53C 08d04de2
    ldr      r1, [pc, #0x4c]          @ 0225C540 4c109fe5
    ldrh     r1, [r1]                 @ 0225C544 b010d1e1
    and      r1, r1, #0x8000          @ 0225C548 021901e2
    asrs     r1, r1, #0xf             @ 0225C54C c117b0e1
    addne    sp, sp, #8               @ 0225C550 08d08d12
    movne    r0, #0                   @ 0225C554 0000a013
    popne    {r3, pc}                 @ 0225C558 0880bd18
    ldrh     ip, [r0]                 @ 0225C55C b0c0d0e1
    ldrh     r3, [r0, #2]             @ 0225C560 b230d0e1
    ldrh     r2, [r0, #4]             @ 0225C564 b420d0e1
    ldrh     r1, [r0, #6]             @ 0225C568 b610d0e1
    add      r0, sp, #0               @ 0225C56C 00008de2
    add      r2, ip, r2               @ 0225C570 02208ce0
    add      r1, r3, r1               @ 0225C574 011083e0
    strh     ip, [sp]                 @ 0225C578 b0c0cde1
    strh     r3, [sp, #2]             @ 0225C57C b230cde1
    strh     r2, [sp, #4]             @ 0225C580 b420cde1
    strh     r1, [sp, #6]             @ 0225C584 b610cde1
    bl       sub_0225C3A0             @ 0225C588 84ffffeb
    add      sp, sp, #8               @ 0225C58C 08d08de2
    pop      {r3, pc}                 @ 0225C590 0880bde8
    .word    0x02FFFFA8          @ 0225C594

@ ======================================================================
@ sub_0225C598  [arm]  addr=0x0225C598 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225C598:
    .arm
    ldr      r1, [pc, #0x54]          @ 0225C598 54109fe5
    ldrh     r1, [r1]                 @ 0225C59C b010d1e1
    and      r1, r1, #0x8000          @ 0225C5A0 021901e2
    asrs     r1, r1, #0xf             @ 0225C5A4 c117b0e1
    movne    r0, #0                   @ 0225C5A8 0000a013
    bxne     lr                       @ 0225C5AC 1eff2f11
    ldr      r1, [pc, #0x40]          @ 0225C5B0 40109fe5
    ldr      r3, [r1, #4]             @ 0225C5B4 043091e5
    ldrb     r1, [r3, #0x38]          @ 0225C5B8 3810d3e5
    lsl      r1, r1, #0x1f            @ 0225C5BC 811fa0e1
    lsrs     r1, r1, #0x1f            @ 0225C5C0 a11fb0e1
    ldrhne   r2, [r3, #0x28]          @ 0225C5C4 b822d311
    ldrhne   r1, [r3, #0x2a]          @ 0225C5C8 ba12d311
    strhne   r2, [r0]                 @ 0225C5CC b020c011
    strhne   r1, [r0, #2]             @ 0225C5D0 b210c011
    movne    r0, #1                   @ 0225C5D4 0100a013
    bxne     lr                       @ 0225C5D8 1eff2f11
    ldrh     r2, [r3, #0x2c]          @ 0225C5DC bc22d3e1
    ldrh     r1, [r3, #0x2e]          @ 0225C5E0 be12d3e1
    strh     r2, [r0]                 @ 0225C5E4 b020c0e1
    strh     r1, [r0, #2]             @ 0225C5E8 b210c0e1
    mov      r0, #0                   @ 0225C5EC 0000a0e3
    bx       lr                       @ 0225C5F0 1eff2fe1
    .word    0x02FFFFA8          @ 0225C5F4
    .word    0x02264088          @ 0225C5F8

@ ======================================================================
@ display_0225C5FC  [arm]  addr=0x0225C5FC size=0xB0  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_0225C5FC:
    .arm
    push     {r4, lr}                 @ 0225C5FC 10402de9
    ldr      r4, [pc, #0x98]          @ 0225C600 98409fe5
    ldrb     r0, [r4]                 @ 0225C604 0000d4e5
    cmp      r0, #0                   @ 0225C608 000050e3
    ldr      r0, [pc, #0x90]          @ 0225C60C 90009fe5
    beq      loc_0225C65C             @ 0225C610 1100000a
    ldrh     r0, [r0]                 @ 0225C614 b000d0e1
    and      r0, r0, #0x8000          @ 0225C618 020900e2
    asrs     r0, r0, #0xf             @ 0225C61C c007b0e1
    popne    {r4, pc}                 @ 0225C620 1080bd18
    mov      r0, #1                   @ 0225C624 0100a0e3
    bl       power_0200EBBC           @ 0225C628 63c9f6eb
    cmp      r0, #0                   @ 0225C62C 000050e3
    popeq    {r4, pc}                 @ 0225C630 1080bd08
    bl       timing_0200738C          @ 0225C634 54abf6eb
    bl       display_02001974         @ 0225C638 cd94f6eb
    ldr      r1, [pc, #0x64]          @ 0225C63C 64109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 0225C640 000091e5 | HW: Engine B display regs
    orr      r0, r0, #0x10000         @ 0225C644 010880e3
    str      r0, [r1]                 @ 0225C648 000081e5 | HW: Engine B display regs
    bl       timing_0200738C          @ 0225C64C 4eabf6eb
    mov      r0, #0                   @ 0225C650 0000a0e3
    strb     r0, [r4]                 @ 0225C654 0000c4e5
    pop      {r4, pc}                 @ 0225C658 1080bde8
loc_0225C65C:
    ldrh     r0, [r0]                 @ 0225C65C b000d0e1
    and      r0, r0, #0x8000          @ 0225C660 020900e2
    asrs     r0, r0, #0xf             @ 0225C664 c007b0e1
    popeq    {r4, pc}                 @ 0225C668 1080bd08
    bl       timing_0200738C          @ 0225C66C 46abf6eb
    bl       display_02001934         @ 0225C670 af94f6eb
    ldr      r1, [pc, #0x2c]          @ 0225C674 2c109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 0225C678 000091e5 | HW: Engine B display regs
    bic      r0, r0, #0x10000         @ 0225C67C 0108c0e3
    str      r0, [r1]                 @ 0225C680 000081e5 | HW: Engine B display regs
    bl       timing_0200738C          @ 0225C684 40abf6eb
    mov      r0, #0                   @ 0225C688 0000a0e3
    bl       power_0200EBBC           @ 0225C68C 4ac9f6eb
    cmp      r0, #0                   @ 0225C690 000050e3
    movne    r0, #1                   @ 0225C694 0100a013
    strbne   r0, [r4]                 @ 0225C698 0000c415
    pop      {r4, pc}                 @ 0225C69C 1080bde8
    .word    0x02264088          @ 0225C6A0
    .word    0x02FFFFA8          @ 0225C6A4
    .word    0x04001000          @ 0225C6A8 | HW: Engine B display regs

@ ======================================================================
@ irq_0225C6AC  [arm]  addr=0x0225C6AC size=0x6C  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
irq_0225C6AC:
    .arm
    push     {r4, r5, r6, lr}         @ 0225C6AC 70402de9
    ldr      r6, [pc, #0x50]          @ 0225C6B0 50609fe5 | HW: IME/IE/IF interrupt regs
    ldr      r4, [pc, #0x50]          @ 0225C6B4 50409fe5
    ldr      r1, [r6]                 @ 0225C6B8 001096e5 | HW: IME/IE/IF interrupt regs
    ldr      r0, [pc, #0x4c]          @ 0225C6BC 4c009fe5
    str      r1, [r4, #4]             @ 0225C6C0 041084e5
    bl       irq_02004A54             @ 0225C6C4 e2a0f6eb
    mov      r5, #1                   @ 0225C6C8 0150a0e3
    mov      r0, r5                   @ 0225C6CC 0500a0e1
    bl       irq_02004A80             @ 0225C6D0 eaa0f6eb
    mov      r0, r5                   @ 0225C6D4 0500a0e1
    bl       sub_0200493C             @ 0225C6D8 97a0f6eb
    str      r0, [r4]                 @ 0225C6DC 000084e5
    ldr      r1, [pc, #0x2c]          @ 0225C6E0 2c109fe5 | func pointer
    mov      r0, r5                   @ 0225C6E4 0500a0e1
    bl       sub_020048B4             @ 0225C6E8 71a0f6eb
    mov      r0, r5                   @ 0225C6EC 0500a0e1
    bl       irq_02004AE0             @ 0225C6F0 faa0f6eb
    sub      r1, r6, #8               @ 0225C6F4 081046e2
    ldrh     r0, [r1]                 @ 0225C6F8 b000d1e1
    strh     r5, [r1]                 @ 0225C6FC b050c1e1
    bl       sub_020072E0             @ 0225C700 f6aaf6eb
    pop      {r4, r5, r6, pc}         @ 0225C704 7080bde8
    .word    0x04000210          @ 0225C708 | HW: IME/IE/IF interrupt regs
    .word    0x022640A0          @ 0225C70C
    .word    0x00040018          @ 0225C710
    .word    0x0225C750          @ 0225C714 | func pointer -> sub_0225C750

@ ======================================================================
@ irq_0225C718  [arm]  addr=0x0225C718 size=0x38  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
irq_0225C718:
    .arm
    push     {r4, lr}                 @ 0225C718 10402de9
    ldr      r2, [pc, #0x24]          @ 0225C71C 24209fe5 | HW: IME/IE/IF interrupt regs
    mov      r0, #0                   @ 0225C720 0000a0e3
    ldrh     r1, [r2]                 @ 0225C724 b010d2e1 | HW: IME/IE/IF interrupt regs
    ldr      r4, [pc, #0x1c]          @ 0225C728 1c409fe5
    strh     r0, [r2]                 @ 0225C72C b000c2e1 | HW: IME/IE/IF interrupt regs
    ldr      r0, [r4, #4]             @ 0225C730 040094e5
    bl       irq_02004A54             @ 0225C734 c6a0f6eb
    ldr      r1, [r4]                 @ 0225C738 001094e5
    mov      r0, #1                   @ 0225C73C 0100a0e3
    bl       sub_020048B4             @ 0225C740 5ba0f6eb
    pop      {r4, pc}                 @ 0225C744 1080bde8
    .word    0x04000208          @ 0225C748 | HW: IME/IE/IF interrupt regs
    .word    0x022640A0          @ 0225C74C

@ ======================================================================
@ sub_0225C750  [arm]  addr=0x0225C750 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_0225D004
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225C750:
    .arm
    push     {r3, lr}                 @ 0225C750 08402de9
    mov      r0, #1                   @ 0225C754 0100a0e3
    bl       memcpy_0225D004          @ 0225C758 290200eb
    ldr      r0, [pc, #0x10]          @ 0225C75C 10009fe5
    add      r0, r0, #0x3000          @ 0225C760 030a80e2
    ldr      r1, [r0, #0xff8]         @ 0225C764 f81f90e5
    orr      r1, r1, #1               @ 0225C768 011081e3
    str      r1, [r0, #0xff8]         @ 0225C76C f81f80e5
    pop      {r3, pc}                 @ 0225C770 0880bde8
    .word    0x027E0000          @ 0225C774

@ ======================================================================
@ sub_0225C778  [arm]  addr=0x0225C778 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225C778:
    .arm
    push     {r3, lr}                 @ 0225C778 08402de9
    mov      r0, #0x10                @ 0225C77C 1000a0e3
    mov      r1, #4                   @ 0225C780 0410a0e3
    bl       sub_0225BE48             @ 0225C784 affdffeb
    mov      r2, #0                   @ 0225C788 0020a0e3
    str      r2, [r0]                 @ 0225C78C 002080e5
    add      r1, r0, #8               @ 0225C790 081080e2
    str      r1, [r0, #4]             @ 0225C794 041080e5
    str      r0, [r0, #8]             @ 0225C798 080080e5
    str      r2, [r0, #0xc]           @ 0225C79C 0c2080e5
    pop      {r3, pc}                 @ 0225C7A0 0880bde8

@ ======================================================================
@ sub_0225C7A4  [arm]  addr=0x0225C7A4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225C7A4:
    .arm
    push     {r0, r1, r2, r3}         @ 0225C7A4 0f002de9

@ ======================================================================
@ sub_0225C7A8  [arm]  addr=0x0225C7A8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE6C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225C7A8:
    .arm
    push     {r3, lr}                 @ 0225C7A8 08402de9
    add      r0, sp, #8               @ 0225C7AC 08008de2
    bl       sub_0225BE6C             @ 0225C7B0 adfdffeb
    pop      {r3, lr}                 @ 0225C7B4 0840bde8
    add      sp, sp, #0x10            @ 0225C7B8 10d08de2
    bx       lr                       @ 0225C7BC 1eff2fe1

@ ======================================================================
@ sub_0225C7C0  [arm]  addr=0x0225C7C0 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225C7C0:
    .arm
    push     {r4, lr}                 @ 0225C7C0 10402de9
    mov      r4, r0                   @ 0225C7C4 0040a0e1
    mov      r0, #1                   @ 0225C7C8 0100a0e3
    bl       irq_02004AB0             @ 0225C7CC b7a0f6eb
    ldm      r4, {r2, r3}             @ 0225C7D0 0c0094e8
    str      r3, [r2, #4]             @ 0225C7D4 043082e5
    ldr      r3, [r4]                 @ 0225C7D8 003094e5
    ldr      r2, [r4, #4]             @ 0225C7DC 042094e5
    mov      r1, #0                   @ 0225C7E0 0010a0e3
    str      r3, [r2]                 @ 0225C7E4 003082e5
    str      r1, [r4, #4]             @ 0225C7E8 041084e5
    str      r1, [r4]                 @ 0225C7EC 001084e5
    bl       irq_02004A80             @ 0225C7F0 a2a0f6eb
    pop      {r4, pc}                 @ 0225C7F4 1080bde8

@ ======================================================================
@ sub_0225C7F8  [arm]  addr=0x0225C7F8 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225C7F8:
    .arm
    push     {r3, r4, r5, lr}         @ 0225C7F8 38402de9
    mov      r5, r0                   @ 0225C7FC 0050a0e1
    mov      r0, #1                   @ 0225C800 0100a0e3
    mov      r4, r1                   @ 0225C804 0140a0e1
    bl       irq_02004AB0             @ 0225C808 a8a0f6eb
    ldr      r1, [r5]                 @ 0225C80C 001095e5
    str      r4, [r1, #4]             @ 0225C810 044081e5
    ldr      r1, [r5]                 @ 0225C814 001095e5
    stm      r4, {r1, r5}             @ 0225C818 220084e8
    str      r4, [r5]                 @ 0225C81C 004085e5
    bl       irq_02004A80             @ 0225C820 96a0f6eb
    pop      {r3, r4, r5, pc}         @ 0225C824 3880bde8

@ ======================================================================
@ thunk_0225C828  [arm]  addr=0x0225C828 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_0225C828:
    .arm
    ldr      ip, [pc, #4]             @ 0225C828 04c09fe5 | func pointer
    add      r0, r0, #8               @ 0225C82C 080080e2
    bx       ip                       @ 0225C830 1cff2fe1
    .word    0x0225C7F8          @ 0225C834 | func pointer -> sub_0225C7F8

@ ======================================================================
@ thunk_0225C838  [arm]  addr=0x0225C838 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_0225C838:
    .arm
    ldr      r0, [r0, #4]             @ 0225C838 040090e5
    ldr      ip, [pc]                 @ 0225C83C 00c09fe5 | func pointer
    bx       ip                       @ 0225C840 1cff2fe1
    .word    0x0225C7F8          @ 0225C844 | func pointer -> sub_0225C7F8

@ ======================================================================
@ sub_0225C848  [arm]  addr=0x0225C848 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C848:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225C848 f8402de9
    ldr      r0, [pc, #0x78]          @ 0225C84C 78009fe5
    mov      r1, #4                   @ 0225C850 0410a0e3
    bl       sub_0225BE48             @ 0225C854 7bfdffeb
    mov      r1, r0                   @ 0225C858 0010a0e1
    ldr      r4, [pc, #0x6c]          @ 0225C85C 6c409fe5
    mov      r0, #0x200               @ 0225C860 020ca0e3
    mov      r2, #0x800               @ 0225C864 022ba0e3
    str      r1, [r4]                 @ 0225C868 001084e5
    bl       sub_02007EF0             @ 0225C86C 9fadf6eb
    mov      r7, #0                   @ 0225C870 0070a0e3
    mov      r6, #0x40                @ 0225C874 4060a0e3
    mov      r5, #8                   @ 0225C878 0850a0e3

@ ======================================================================
@ sub_0225C87C  [arm]  addr=0x0225C87C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AE44, sub_0225C87C, sub_0225D0B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C87C:
    .arm
    ldr      r1, [r4]                 @ 0225C87C 001094e5
    mov      r0, r6                   @ 0225C880 0600a0e1
    mov      r2, r5                   @ 0225C884 0520a0e1
    add      r1, r1, r7, lsl #10      @ 0225C888 071581e0
    bl       sub_0225AE44             @ 0225C88C 6cf9ffeb
    ldr      r1, [r4]                 @ 0225C890 001094e5
    add      r1, r1, r7, lsl #2       @ 0225C894 071181e0
    add      r7, r7, #1               @ 0225C898 017087e2
    str      r0, [r1, #0x800]         @ 0225C89C 000881e5
    cmp      r7, #2                   @ 0225C8A0 020057e3
    blt      sub_0225C87C             @ 0225C8A4 f4ffffba
    ldr      r1, [pc, #0x24]          @ 0225C8A8 24109fe5 | func pointer
    mov      r0, #1                   @ 0225C8AC 0100a0e3
    mov      r2, #0                   @ 0225C8B0 0020a0e3
    mov      r3, #0xc8                @ 0225C8B4 c830a0e3
    bl       sub_0225D0B4             @ 0225C8B8 fd0100eb
    ldr      r1, [pc, #0xc]           @ 0225C8BC 0c109fe5
    ldr      r1, [r1]                 @ 0225C8C0 001091e5
    str      r0, [r1, #0x808]         @ 0225C8C4 080881e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0225C8C8 f880bde8
    .word    0x0000080C          @ 0225C8CC
    .word    0x022640A8          @ 0225C8D0
    .word    0x0225C8D8          @ 0225C8D4 | func pointer -> sub_0225C8D8

@ ======================================================================
@ sub_0225C8D8  [arm]  addr=0x0225C8D8 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225C8D8:
    .arm
    push     {r4, r5, r6, lr}         @ 0225C8D8 70402de9
    ldr      r4, [pc, #0x38]          @ 0225C8DC 38409fe5
    mov      r1, #0x800               @ 0225C8E0 021ba0e3
    ldr      r0, [r4]                 @ 0225C8E4 000094e5
    bl       cache_mpu_02006154       @ 0225C8E8 19a6f6eb
    mov      r6, #0                   @ 0225C8EC 0060a0e3
    mov      r5, #0x400               @ 0225C8F0 015ba0e3
    ldr      r0, [r4]                 @ 0225C8F4 000094e5
    mov      r1, r6                   @ 0225C8F8 0610a0e1
    mov      r2, r5                   @ 0225C8FC 0520a0e1
    bl       sub_020025B8             @ 0225C900 2c97f6eb
    ldr      r0, [r4]                 @ 0225C904 000094e5
    mov      r1, r6                   @ 0225C908 0610a0e1
    mov      r2, r5                   @ 0225C90C 0520a0e1
    add      r0, r0, #0x400           @ 0225C910 010b80e2
    bl       sub_0200261C             @ 0225C914 4097f6eb
    pop      {r4, r5, r6, pc}         @ 0225C918 7080bde8
    .word    0x022640A8          @ 0225C91C

@ ======================================================================
@ sub_0225C920  [arm]  addr=0x0225C920 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225D178, sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C920:
    .arm
    push     {r3, lr}                 @ 0225C920 08402de9
    ldr      r1, [pc, #0x18]          @ 0225C924 18109fe5
    mov      r0, #1                   @ 0225C928 0100a0e3
    ldr      r1, [r1]                 @ 0225C92C 001091e5
    ldr      r1, [r1, #0x808]         @ 0225C930 081891e5
    bl       thunk_0225D178           @ 0225C934 0f0200eb
    ldr      r0, [pc, #8]             @ 0225C938 08009fe5
    bl       sub_0225BE6C             @ 0225C93C 4afdffeb
    pop      {r3, pc}                 @ 0225C940 0880bde8
    .word    0x022640A8          @ 0225C944
    .word    0x022640A8          @ 0225C948

@ ======================================================================
@ sub_0225C94C  [arm]  addr=0x0225C94C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C94C:
    .arm
    ldr      r1, [pc, #0x10]          @ 0225C94C 10109fe5
    ldr      ip, [pc, #0x10]          @ 0225C950 10c09fe5 | func pointer
    ldr      r1, [r1]                 @ 0225C954 001091e5
    add      r0, r1, r0, lsl #2       @ 0225C958 000181e0
    ldr      r0, [r0, #0x800]         @ 0225C95C 000890e5
    bx       ip                       @ 0225C960 1cff2fe1
    .word    0x022640A8          @ 0225C964
    .word    0x0225AEF8          @ 0225C968 | func pointer -> sub_0225AEF8

@ ======================================================================
@ sub_0225C96C  [arm]  addr=0x0225C96C size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_0225C96C:
    .arm
    mov      r1, r0                   @ 0225C96C 0010a0e1
    ldr      r3, [r1]                 @ 0225C970 003091e5
    ldr      r0, [pc, #0x30]          @ 0225C974 30009fe5
    ldr      r2, [pc, #0x30]          @ 0225C978 30209fe5
    and      r0, r3, r0               @ 0225C97C 000003e0
    orr      r0, r0, #0x200           @ 0225C980 020c80e3
    str      r0, [r1]                 @ 0225C984 000081e5
    ldr      r3, [r2]                 @ 0225C988 003092e5
    mov      r2, #0                   @ 0225C98C 0020a0e3
    add      r0, r3, #0x400           @ 0225C990 010b83e2
    cmp      r1, r0                   @ 0225C994 000051e1
    movhs    r2, #1                   @ 0225C998 0120a023
    add      r0, r3, r2, lsl #2       @ 0225C99C 020183e0
    ldr      r0, [r0, #0x800]         @ 0225C9A0 000890e5
    ldr      ip, [pc, #8]             @ 0225C9A4 08c09fe5 | func pointer
    bx       ip                       @ 0225C9A8 1cff2fe1
    .word    0xC1FFFCFF          @ 0225C9AC
    .word    0x022640A8          @ 0225C9B0
    .word    0x0225AEA0          @ 0225C9B4 | func pointer -> sub_0225AEA0

@ ======================================================================
@ sub_0225C9B8  [arm]  addr=0x0225C9B8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C9B8:
    .arm
    ldr      r2, [pc, #0xc]           @ 0225C9B8 0c209fe5
    ldr      r2, [r2]                 @ 0225C9BC 002092e5
    add      r0, r2, r0, lsl #10      @ 0225C9C0 000582e0
    add      r0, r0, r1, lsl #3       @ 0225C9C4 810180e0
    bx       lr                       @ 0225C9C8 1eff2fe1
    .word    0x022640A8          @ 0225C9CC

@ ======================================================================
@ sub_0225C9D0  [arm]  addr=0x0225C9D0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C9D0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225C9D0 f84f2de9
    mov      r0, #0x340               @ 0225C9D4 0d0da0e3
    mov      r1, #4                   @ 0225C9D8 0410a0e3
    bl       sub_0225BE48             @ 0225C9DC 19fdffeb
    ldr      r5, [pc, #0xa4]          @ 0225C9E0 a4509fe5
    mov      sb, #0                   @ 0225C9E4 0090a0e3
    str      r0, [r5]                 @ 0225C9E8 000085e5
    mov      r8, #0x20                @ 0225C9EC 2080a0e3
    mov      fp, #0xc                 @ 0225C9F0 0cb0a0e3
    mov      r7, #0x300               @ 0225C9F4 037ca0e3
    mov      r6, #0x400               @ 0225C9F8 016ba0e3
    mov      r4, #0x1a0               @ 0225C9FC 1a4ea0e3

@ ======================================================================
@ sub_0225CA00  [arm]  addr=0x0225CA00 size=0x90  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225AE44, sub_0225C778, thunk_0225C838, thunk_0225C828, sub_0225CA00
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CA00:
    .arm
    mul      sl, sb, r4               @ 0225CA00 99040ae0
    ldr      r1, [r5]                 @ 0225CA04 001095e5
    mov      r0, r8                   @ 0225CA08 0800a0e1
    mov      r2, fp                   @ 0225CA0C 0b20a0e1
    add      r1, r1, sl               @ 0225CA10 0a1081e0
    bl       sub_0225AE44             @ 0225CA14 0af9ffeb
    ldr      r1, [r5]                 @ 0225CA18 001095e5
    add      r1, r1, sl               @ 0225CA1C 0a1081e0
    str      r0, [r1, #0x19c]         @ 0225CA20 9c0181e5
    bl       sub_0225C778             @ 0225CA24 53ffffeb
    ldr      r1, [r5]                 @ 0225CA28 001095e5
    add      r1, r1, sl               @ 0225CA2C 0a1081e0
    str      r0, [r1, #0x198]         @ 0225CA30 980181e5
    ldr      r0, [r5]                 @ 0225CA34 000095e5
    add      r0, r0, sl               @ 0225CA38 0a0080e0
    add      r0, r0, #0x100           @ 0225CA3C 010c80e2
    strh     r7, [r0, #0x88]          @ 0225CA40 b878c0e1
    ldr      r0, [r5]                 @ 0225CA44 000095e5
    add      r0, r0, sl               @ 0225CA48 0a0080e0
    add      r0, r0, #0x100           @ 0225CA4C 010c80e2
    strh     r6, [r0, #0x94]          @ 0225CA50 b469c0e1
    ldr      r0, [r5]                 @ 0225CA54 000095e5
    add      r1, r0, sl               @ 0225CA58 0a1080e0
    ldr      r0, [r1, #0x198]         @ 0225CA5C 980191e5
    add      r1, r1, #0x180           @ 0225CA60 061d81e2
    bl       thunk_0225C838           @ 0225CA64 73ffffeb
    ldr      r0, [r5]                 @ 0225CA68 000095e5
    add      r1, r0, sl               @ 0225CA6C 0a1080e0
    ldr      r0, [r1, #0x198]         @ 0225CA70 980191e5
    add      r1, r1, #0x18c           @ 0225CA74 631f81e2
    bl       thunk_0225C828           @ 0225CA78 6affffeb
    add      sb, sb, #1               @ 0225CA7C 019089e2
    cmp      sb, #2                   @ 0225CA80 020059e3
    blt      sub_0225CA00             @ 0225CA84 ddffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225CA88 f88fbde8
    .word    0x022640AC          @ 0225CA8C

@ ======================================================================
@ sub_0225CA90  [arm]  addr=0x0225CA90 size=0x120  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0225AEF8, sub_0225C7F8, sub_0225CBB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CA90:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225CA90 f84f2de9
    mov      sl, r0                   @ 0225CA94 00a0a0e1
    mov      r0, #0x1a0               @ 0225CA98 1a0ea0e3
    mul      r7, sl, r0               @ 0225CA9C 9a0007e0
    ldr      r4, [pc, #0x148]         @ 0225CAA0 48419fe5
    mov      r5, r1                   @ 0225CAA4 0150a0e1
    ldr      r0, [r4]                 @ 0225CAA8 000094e5
    mov      sb, r2                   @ 0225CAAC 0290a0e1
    add      r0, r0, r7               @ 0225CAB0 070080e0
    ldr      r0, [r0, #0x19c]         @ 0225CAB4 9c0190e5
    mov      r8, r3                   @ 0225CAB8 0380a0e1
    bl       sub_0225AEF8             @ 0225CABC 0df9ffeb
    add      r1, r5, #3               @ 0225CAC0 031085e2
    bic      r1, r1, #3               @ 0225CAC4 0310c1e3
    mov      r5, r0                   @ 0225CAC8 0050a0e1
    asr      r6, r1, #2               @ 0225CACC 4161a0e1
    mov      r0, #1                   @ 0225CAD0 0100a0e3
    strh     r6, [r5, #0xa]           @ 0225CAD4 ba60c5e1
    bl       irq_02004AB0             @ 0225CAD8 f49ff6eb
    mov      fp, r0                   @ 0225CADC 00b0a0e1
    ldr      r1, [r4]                 @ 0225CAE0 001094e5
    mov      r0, #0x1a0               @ 0225CAE4 1a0ea0e3
    mla      r0, sl, r0, r1           @ 0225CAE8 9a1020e0
    cmp      sb, #0                   @ 0225CAEC 000059e3
    beq      loc_0225CB64             @ 0225CAF0 1b00000a
    add      r4, r0, #0x180           @ 0225CAF4 064d80e2
    add      r0, r0, #0x18c           @ 0225CAF8 630f80e2
    cmp      r4, r0                   @ 0225CAFC 000054e1
    beq      loc_0225CB48             @ 0225CB00 1000000a
    add      r0, r1, r7               @ 0225CB04 070081e0
    add      r1, r0, #0x18c           @ 0225CB08 631f80e2
loc_0225CB0C:
    ldr      r0, [r4, #4]             @ 0225CB0C 040094e5
    ldrh     sb, [r4, #8]             @ 0225CB10 b890d4e1
    ldrh     r3, [r4, #0xa]           @ 0225CB14 ba30d4e1
    ldrh     r2, [r0, #8]             @ 0225CB18 b820d0e1
    add      sb, sb, r3               @ 0225CB1C 039089e0
    add      r3, sb, r6               @ 0225CB20 063089e0
    cmp      r3, r2                   @ 0225CB24 020053e1
    bgt      loc_0225CB3C             @ 0225CB28 030000ca
    mov      r1, r5                   @ 0225CB2C 0510a0e1
    strh     sb, [r5, #8]             @ 0225CB30 b890c5e1
    bl       sub_0225C7F8             @ 0225CB34 2fffffeb
    b        loc_0225CB48             @ 0225CB38 020000ea
loc_0225CB3C:
    mov      r4, r0                   @ 0225CB3C 0040a0e1
    cmp      r0, r1                   @ 0225CB40 010050e1
    bne      loc_0225CB0C             @ 0225CB44 f0ffff1a
loc_0225CB48:
    ldr      r0, [pc, #0xa0]          @ 0225CB48 a0009fe5
    ldr      r0, [r0]                 @ 0225CB4C 000090e5
    add      r0, r0, r7               @ 0225CB50 070080e0
    add      r0, r0, #0x18c           @ 0225CB54 630f80e2
    cmp      r4, r0                   @ 0225CB58 000054e1
    bne      loc_0225CBD8             @ 0225CB5C 1d00001a
    b        loc_0225CBD4             @ 0225CB60 1b0000ea
loc_0225CB64:
    add      r4, r0, #0x18c           @ 0225CB64 634f80e2
    add      r0, r0, #0x180           @ 0225CB68 060d80e2
    cmp      r4, r0                   @ 0225CB6C 000054e1
    beq      loc_0225CBBC             @ 0225CB70 1100000a
    add      r0, r1, r7               @ 0225CB74 070081e0
    add      r0, r0, #0x180           @ 0225CB78 060d80e2
loc_0225CB7C:
    ldr      sb, [r4]                 @ 0225CB7C 009094e5
    ldrh     r3, [r4, #8]             @ 0225CB80 b830d4e1
    ldrh     r2, [sb, #8]             @ 0225CB84 b820d9e1
    ldrh     r1, [sb, #0xa]           @ 0225CB88 ba10d9e1
    sub      r3, r3, r6               @ 0225CB8C 063043e0
    add      r1, r2, r1               @ 0225CB90 011082e0
    cmp      r3, r1                   @ 0225CB94 010053e1
    blt      sub_0225CBB0             @ 0225CB98 040000ba
    mov      r0, r4                   @ 0225CB9C 0400a0e1
    mov      r1, r5                   @ 0225CBA0 0510a0e1
    strh     r3, [r5, #8]             @ 0225CBA4 b830c5e1
    bl       sub_0225C7F8             @ 0225CBA8 12ffffeb
    b        loc_0225CBBC             @ 0225CBAC 020000ea

@ ======================================================================
@ sub_0225CBB0  [arm]  addr=0x0225CBB0 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CBB0:
    .arm
    mov      r4, sb                   @ 0225CBB0 0940a0e1
    cmp      sb, r0                   @ 0225CBB4 000059e1
    bne      loc_0225CB7C             @ 0225CBB8 efffff1a
loc_0225CBBC:
    ldr      r0, [pc, #0x2c]          @ 0225CBBC 2c009fe5
    ldr      r0, [r0]                 @ 0225CBC0 000090e5
    add      r0, r0, r7               @ 0225CBC4 070080e0
    add      r0, r0, #0x180           @ 0225CBC8 060d80e2
    cmp      r4, r0                   @ 0225CBCC 000054e1
    bne      loc_0225CBD8             @ 0225CBD0 0000001a
loc_0225CBD4:
    bl       cache_mpu_020076A4       @ 0225CBD4 b2aaf6eb
loc_0225CBD8:
    ldrh     r1, [r5, #8]             @ 0225CBD8 b810d5e1
    mov      r0, fp                   @ 0225CBDC 0b00a0e1
    str      r1, [r8]                 @ 0225CBE0 001088e5
    bl       irq_02004A80             @ 0225CBE4 a59ff6eb
    mov      r0, r5                   @ 0225CBE8 0500a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225CBEC f88fbde8
    .word    0x022640AC          @ 0225CBF0

@ ======================================================================
@ sub_0225CBF4  [arm]  addr=0x0225CBF4 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225C7C0, sub_0225AEA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CBF4:
    .arm
    push     {r3, r4, r5, lr}         @ 0225CBF4 38402de9
    mov      r5, r0                   @ 0225CBF8 0050a0e1
    mov      r4, #0                   @ 0225CBFC 0040a0e3
    bl       sub_0225C7C0             @ 0225CC00 eefeffeb
    ldr      r0, [pc, #0x24]          @ 0225CC04 24009fe5
    ldr      r1, [r0]                 @ 0225CC08 001090e5
    add      r0, r1, #0x1a0           @ 0225CC0C 1a0e81e2
    cmp      r5, r0                   @ 0225CC10 000055e1
    movhs    r4, #1                   @ 0225CC14 0140a023
    mov      r0, #0x1a0               @ 0225CC18 1a0ea0e3
    mla      r0, r4, r0, r1           @ 0225CC1C 941020e0
    ldr      r0, [r0, #0x19c]         @ 0225CC20 9c0190e5
    mov      r1, r5                   @ 0225CC24 0510a0e1
    bl       sub_0225AEA0             @ 0225CC28 9cf8ffeb
    pop      {r3, r4, r5, pc}         @ 0225CC2C 3880bde8
    .word    0x022640AC          @ 0225CC30

@ ======================================================================
@ sub_0225CC34  [arm]  addr=0x0225CC34 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225CC58
@   - Called from 4 known site(s)
@ ======================================================================
sub_0225CC34:
    .arm
    cmp      r1, #0                   @ 0225CC34 000051e3
    mov      r3, #0                   @ 0225CC38 0030a0e3
    ble      thunk_0225CC58           @ 0225CC3C 050000da

@ ======================================================================
@ sub_0225CC40  [arm]  addr=0x0225CC40 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225CC40
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CC40:
    .arm
    ldrb     r2, [r0, r3]             @ 0225CC40 0320d0e7
    cmp      r2, #0                   @ 0225CC44 000052e3
    beq      thunk_0225CC58           @ 0225CC48 0200000a
    add      r3, r3, #1               @ 0225CC4C 013083e2
    cmp      r3, r1                   @ 0225CC50 010053e1
    blt      sub_0225CC40             @ 0225CC54 f9ffffba

@ ======================================================================
@ thunk_0225CC58  [arm]  addr=0x0225CC58 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0225CC58:
    .arm
    mov      r0, r3                   @ 0225CC58 0300a0e1
    bx       lr                       @ 0225CC5C 1eff2fe1

@ ======================================================================
@ sub_0225CC60  [arm]  addr=0x0225CC60 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225CC94
@   - Called from 4 known site(s)
@ ======================================================================
sub_0225CC60:
    .arm
    push     {r3, lr}                 @ 0225CC60 08402de9
    sub      ip, r2, #1               @ 0225CC64 01c042e2
    cmp      ip, #0                   @ 0225CC68 00005ce3
    mov      lr, #0                   @ 0225CC6C 00e0a0e3
    ble      sub_0225CC94             @ 0225CC70 070000da

@ ======================================================================
@ sub_0225CC74  [arm]  addr=0x0225CC74 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225CC74
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CC74:
    .arm
    ldrb     r3, [r1, lr]             @ 0225CC74 0e30d1e7
    cmp      r3, #0                   @ 0225CC78 000053e3
    beq      sub_0225CC94             @ 0225CC7C 0400000a
    lsl      r2, lr, #1               @ 0225CC80 8e20a0e1
    add      lr, lr, #1               @ 0225CC84 01e08ee2
    strh     r3, [r0, r2]             @ 0225CC88 b23080e1
    cmp      lr, ip                   @ 0225CC8C 0c005ee1
    blt      sub_0225CC74             @ 0225CC90 f7ffffba

@ ======================================================================
@ sub_0225CC94  [arm]  addr=0x0225CC94 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CC94:
    .arm
    lsl      r1, lr, #1               @ 0225CC94 8e10a0e1
    mov      r2, #0                   @ 0225CC98 0020a0e3
    strh     r2, [r0, r1]             @ 0225CC9C b12080e1
    mov      r0, lr                   @ 0225CCA0 0e00a0e1
    pop      {r3, pc}                 @ 0225CCA4 0880bde8

@ ======================================================================
@ gfx_mem_0225CCA8  [arm]  addr=0x0225CCA8 size=0x84  category=gfx_mem (inferred)
@   - General logic (not yet identified)
@   - Calls: gfx_mem_0225CDF0
@   - Called from 1 known site(s)
@ ======================================================================
gfx_mem_0225CCA8:
    .arm
    push     {r4, lr}                 @ 0225CCA8 10402de9
    bl       #0x20043fc               @ 0225CCAC d29df6eb
    ldr      r4, [pc, #0x70]          @ 0225CCB0 70409fe5
    str      r0, [r4]                 @ 0225CCB4 000084e5
    bl       #0x2004410               @ 0225CCB8 d49df6eb
    str      r0, [r4, #4]             @ 0225CCBC 040084e5
    bl       #0x2004424               @ 0225CCC0 d79df6eb
    str      r0, [r4, #8]             @ 0225CCC4 080084e5
    bl       #0x2004448               @ 0225CCC8 de9df6eb
    str      r0, [r4, #0xc]           @ 0225CCCC 0c0084e5
    bl       #0x200446c               @ 0225CCD0 e59df6eb
    str      r0, [r4, #0x10]          @ 0225CCD4 100084e5
    bl       #0x2004480               @ 0225CCD8 e89df6eb
    str      r0, [r4, #0x14]          @ 0225CCDC 140084e5
    bl       #0x2004494               @ 0225CCE0 eb9df6eb
    str      r0, [r4, #0x18]          @ 0225CCE4 180084e5
    bl       #0x20044d0               @ 0225CCE8 f89df6eb
    str      r0, [r4, #0x1c]          @ 0225CCEC 1c0084e5
    bl       #0x20044e4               @ 0225CCF0 fb9df6eb
    str      r0, [r4, #0x20]          @ 0225CCF4 200084e5
    bl       #0x20044f8               @ 0225CCF8 fe9df6eb
    str      r0, [r4, #0x24]          @ 0225CCFC 240084e5
    bl       #0x2004520               @ 0225CD00 069ef6eb
    str      r0, [r4, #0x28]          @ 0225CD04 280084e5
    bl       #0x20044a8               @ 0225CD08 e69df6eb
    str      r0, [r4, #0x2c]          @ 0225CD0C 2c0084e5
    bl       thunk_020044BC           @ 0225CD10 e99df6eb
    str      r0, [r4, #0x30]          @ 0225CD14 300084e5
    ldr      r0, [r4, #0x2c]          @ 0225CD18 2c0094e5
    bl       vram_02003F0C            @ 0225CD1C 7a9cf6eb
    bl       gfx_mem_0225CDF0         @ 0225CD20 320000eb
    pop      {r4, pc}                 @ 0225CD24 1080bde8
    .word    0x022640B0          @ 0225CD28

@ ======================================================================
@ display_0225CD2C  [arm]  addr=0x0225CD2C size=0xC4  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Calls: gfx_mem_0225CDF0
@   - Called from 1 known site(s)
@ ======================================================================
display_0225CD2C:
    .arm
    push     {r4, lr}                 @ 0225CD2C 10402de9
    bl       #0x20043fc               @ 0225CD30 b19df6eb
    bl       #0x2004410               @ 0225CD34 b59df6eb
    bl       #0x20044d0               @ 0225CD38 e49df6eb
    bl       #0x20044e4               @ 0225CD3C e89df6eb
    bl       gfx_mem_0225CDF0         @ 0225CD40 2a0000eb
    ldr      r4, [pc, #0x98]          @ 0225CD44 98409fe5
    ldr      r0, [r4]                 @ 0225CD48 000094e5
    bl       vram_020036F0            @ 0225CD4C 679af6eb
    ldr      r0, [r4, #4]             @ 0225CD50 040094e5
    bl       vram_020038F4            @ 0225CD54 e69af6eb
    ldr      r0, [r4, #8]             @ 0225CD58 080094e5
    bl       display_02003A24         @ 0225CD5C 309bf6eb
    ldr      r0, [r4, #0xc]           @ 0225CD60 0c0094e5
    bl       display_02003B1C         @ 0225CD64 6c9bf6eb
    ldr      r0, [r4, #0x10]          @ 0225CD68 100094e5
    bl       gx3d_02003BB8            @ 0225CD6C 919bf6eb
    ldr      r0, [r4, #0x14]          @ 0225CD70 140094e5
    bl       vram_02003D30            @ 0225CD74 ed9bf6eb
    ldr      r0, [r4, #0x18]          @ 0225CD78 180094e5
    bl       vram_02003E0C            @ 0225CD7C 229cf6eb
    ldr      r0, [r4, #0x1c]          @ 0225CD80 1c0094e5
    bl       vram_02003FD4            @ 0225CD84 929cf6eb
    ldr      r0, [r4, #0x20]          @ 0225CD88 200094e5
    bl       vram_02004070            @ 0225CD8C b79cf6eb
    ldr      r0, [r4, #0x24]          @ 0225CD90 240094e5
    bl       display_020040E0         @ 0225CD94 d19cf6eb
    ldr      r0, [r4, #0x28]          @ 0225CD98 280094e5
    bl       display_02004160         @ 0225CD9C ef9cf6eb
    ldr      r0, [r4, #0x30]          @ 0225CDA0 300094e5
    bl       vram_02003FB0            @ 0225CDA4 819cf6eb
    mov      r3, #0                   @ 0225CDA8 0030a0e3
    ldr      r2, [pc, #0x34]          @ 0225CDAC 34209fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x34]          @ 0225CDB0 34009fe5 | HW: Engine B display regs
    strh     r3, [r2]                 @ 0225CDB4 b030c2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, r2, #0x1000          @ 0225CDB8 011a82e2 | HW: Engine B display regs
    strh     r3, [r1]                 @ 0225CDBC b030c1e1 | HW: Engine B display regs
    str      r3, [r2, #-0x40]         @ 0225CDC0 403002e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      r3, [r2, #-0x3c]         @ 0225CDC4 3c3002e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      r3, [r2, #-0x38]         @ 0225CDC8 383002e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      r3, [r2, #-0x34]         @ 0225CDCC 343002e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      r3, [r2, #0xfc0]         @ 0225CDD0 c03f82e5 | HW: Engine B display regs
    str      r3, [r0]                 @ 0225CDD4 003080e5 | HW: Engine B display regs
    str      r3, [r0, #4]             @ 0225CDD8 043080e5 | HW: Engine B display regs
    str      r3, [r0, #8]             @ 0225CDDC 083080e5 | HW: Engine B display regs
    pop      {r4, pc}                 @ 0225CDE0 1080bde8
    .word    0x022640B0          @ 0225CDE4
    .word    0x04000050          @ 0225CDE8 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x04001014          @ 0225CDEC | HW: Engine B display regs

