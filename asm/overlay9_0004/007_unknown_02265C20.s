@ FILE 007_unknown_02265C20.s  addr=0x02265C20-0x02265EA0  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ thunk_02265C20  [thumb]  addr=0x02265C20 size=0xF4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_02265C20:
    .thumb
    push     {r0, r1, r3, r7, lr}     @ 02265C20 8bb5
    b        loc_02265696             @ 02265C22 38e5
    .word    0xE7686B14          @ 02265C24
    .word    0xE584D62A          @ 02265C28
    .word    0xE59EAC51          @ 02265C2C
    .word    0xE5A258A4          @ 02265C30
    .word    0xE217F155          @ 02265C34
    .word    0xE1FFA2A1          @ 02265C38
    .word    0x3B54BA86          @ 02265C3C
    .word    0xE3F68A7B          @ 02265C40
    .word    0xE2C0C8F7          @ 02265C44
    .word    0xE8958A15          @ 02265C48
    .word    0x197829AD          @ 02265C4C
    .word    0xE295C0A3          @ 02265C50
    .word    0xE15E9546          @ 02265C54
    .word    0xE384AA8E          @ 02265C58
    .word    0xE1F1F51D          @ 02265C5C
    .word    0xE1E3FA3B          @ 02265C60
    .word    0xE187D477          @ 02265C64
    .word    0x1262C4ED          @ 02265C68
    .word    0x138C0DD9          @ 02265C6C
    .word    0x1805944A          @ 02265C70
    .word    0xE2A0C75C          @ 02265C74
    .word    0xEA0004E9          @ 02265C78
    .word    0xE3B08EB8          @ 02265C7C
    .word    0xE3895D70          @ 02265C80
    .word    0x9BF27ACB          @ 02265C84
    .word    0xE77FA5EF          @ 02265C88
    .word    0xE0EE4BDE          @ 02265C8C
    .word    0xE1F5E7BD          @ 02265C90
    .word    0xEA0001C5          @ 02265C94
    .word    0xE31BCF74          @ 02265C98
    .word    0x0BE79EE8          @ 02265C9C
    .word    0xE39F3DDB          @ 02265CA0
    .word    0x0BEE7BBE          @ 02265CA4
    .word    0xE38CF771          @ 02265CA8
    .word    0x1B09EEEC          @ 02265CAC
    .word    0xE58CDD55          @ 02265CB0
    .word    0xE303A8C1          @ 02265CB4
    .word    0xE0D38D7B          @ 02265CB8
    .word    0xE2233E09          @ 02265CBC
    .word    0xE2734EEA          @ 02265CC0
    .word    0xE304CD28          @ 02265CC4
    .word    0xE1C898AD          @ 02265CC8
    .word    0xE79D315E          @ 02265CCC
    .word    0xEBB162AD          @ 02265CD0
    .word    0xE5F5C585          @ 02265CD4
    .word    0xE27C8F0B          @ 02265CD8
    .word    0xE55E1A15          @ 02265CDC
    .word    0xE5EE642A          @ 02265CE0
    .word    0xE1E9B85E          @ 02265CE4
    .word    0xEA0004B7          @ 02265CE8
    .word    0xE01670B2          @ 02265CEC
    .word    0xE501B164          @ 02265CF0
    .word    0xE76B12CC          @ 02265CF4
    .word    0xE5DA7595          @ 02265CF8
    .word    0xE1519B23          @ 02265CFC
    .word    0xE00A5658          @ 02265D00
    .word    0xEA0004B0          @ 02265D04
    .word    0xE5059CBC          @ 02265D08
    .word    0xE08CE978          @ 02265D0C
    .word    0xE5BED2F1          @ 02265D10

@ ======================================================================
@ thunk_02265D14  [thumb]  addr=0x02265D14 size=0xF4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_02265D14:
    .thumb
    push     {r0, r1, r5, r6, r7, lr} @ 02265D14 e3b5
    b        loc_022657DA             @ 02265D16 60e5
    .word    0xE2CB5BC4          @ 02265D18
    .word    0xE7C9B789          @ 02265D1C
    .word    0xE5C56F13          @ 02265D20
    .word    0xE51BDE27          @ 02265D24
    .word    0xE5B6BC48          @ 02265D28
    .word    0xE223389D          @ 02265D2C
    .word    0xE187313E          @ 02265D30
    .word    0x3B059DA7          @ 02265D34
    .word    0xE354C4BB          @ 02265D38
    .word    0xE2045577          @ 02265D3C
    .word    0xE81D6115          @ 02265D40
    .word    0xFFFFFABE          @ 02265D44
    .word    0x197827AD          @ 02265D48
    .word    0xE295D1E1          @ 02265D4C
    .word    0xE270AC87          @ 02265D50
    .word    0xE129890E          @ 02265D54
    .word    0xE113D21D          @ 02265D58
    .word    0xE3A76429          @ 02265D5C
    .word    0xE10EF880          @ 02265D60
    .word    0xE15DE105          @ 02265D64
    .word    0xE13B620A          @ 02265D68
    .word    0xE176D42F          @ 02265D6C
    .word    0xE1EDB856          @ 02265D70
    .word    0xEA000471          @ 02265D74
    .word    0xE19B50AD          @ 02265D78
    .word    0xE1B6B15D          @ 02265D7C
    .word    0xE16D72B5          @ 02265D80
    .word    0xE19AF56D          @ 02265D84
    .word    0xEA0004B4          @ 02265D88
    .word    0xE251AACD          @ 02265D8C
    .word    0xE13F85C8          @ 02265D90
    .word    0x038F0B92          @ 02265D94
    .word    0x135E1727          @ 02265D98
    .word    0xE2FC2E4E          @ 02265D9C
    .word    0xE21583DF          @ 02265DA0
    .word    0xE8031983          @ 02265DA4
    .word    0x197827AD          @ 02265DA8
    .word    0xE295D1E1          @ 02265DAC
    .word    0xE270AC87          @ 02265DB0
    .word    0xE129890E          @ 02265DB4
    .word    0xE113D21D          @ 02265DB8
    .word    0xE3A76429          @ 02265DBC
    .word    0xE10EF880          @ 02265DC0
    .word    0xE15DE105          @ 02265DC4
    .word    0xE13B620A          @ 02265DC8
    .word    0xE176D42F          @ 02265DCC
    .word    0xE1EDB856          @ 02265DD0
    .word    0xEA000459          @ 02265DD4
    .word    0xE19B50AD          @ 02265DD8
    .word    0xE1B6B15D          @ 02265DDC
    .word    0xE16D72B5          @ 02265DE0
    .word    0xE19AF56D          @ 02265DE4
    .word    0xEA0004D9          @ 02265DE8
    .word    0xE251AACD          @ 02265DEC
    .word    0xE13F85C8          @ 02265DF0
    .word    0x038F0B92          @ 02265DF4
    .word    0x135E1727          @ 02265DF8
    .word    0xE2FC2E4E          @ 02265DFC
    .word    0xE21583DF          @ 02265E00
    .word    0xE8031983          @ 02265E04

@ ======================================================================
@ sub_02265E08  [arm]  addr=0x02265E08 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: ov4_decrypt_code_blocks
@   - Called from 0 known site(s)
@ ======================================================================
sub_02265E08:
    .arm
    stmdb    sp!, {lr}                @ 02265E08 00402de9
    add      r0, pc, #4               @ 02265E0C 04008fe2
    bl       ov4_decrypt_code_blocks  @ 02265E10 33fcffeb
    ldm      sp!, {pc}                @ 02265E14 0080bde8
    .word    0x02266F38          @ 02265E18
    .word    0x02267424          @ 02265E1C
    .word    0x0226701C          @ 02265E20
    .word    0x022673D0          @ 02265E24
    .word    0x02267058          @ 02265E28
    .word    0x02267494          @ 02265E2C
    .word    0x0226714C          @ 02265E30
    .word    0x02267498          @ 02265E34
    .word    0x02267248          @ 02265E38
    .word    0x02267400          @ 02265E3C
    .word    0x022672A8          @ 02265E40
    .word    0x02267400          @ 02265E44
    .word    0x02266FC4          @ 02265E48
    .word    0x022673F8          @ 02265E4C
    .word    0x00000000          @ 02265E50
    .word    0x00000000          @ 02265E54
    .word    0xEBB6DF66          @ 02265E58
    .word    0xE42F6211          @ 02265E5C

@ ======================================================================
@ sub_02265E60  [thumb]  addr=0x02265E60 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02265E60:
    .thumb
    push     {r1, r3, r5, r7, lr}     @ 02265E60 aab5
    .hword   0xEF56              @ 02265E62
    .word    0xE5B903FD          @ 02265E64
    .word    0xE7D29154          @ 02265E68
    .word    0xE859697C          @ 02265E6C
    .word    0xFF40F6FF          @ 02265E70
    .word    0x0000CEFF          @ 02265E74
    .word    0x022647AC          @ 02265E78 | func pointer -> sub_022647AC
    .word    0x02264E48          @ 02265E7C | func pointer -> sub_02264E48
    .word    0x022650E0          @ 02265E80 | func pointer -> sub_022650E0
    .word    0x022659E0          @ 02265E84 | func pointer -> sub_022659E0
    .word    0x02265E08          @ 02265E88 | func pointer -> sub_02265E08
    .word    0x00000000          @ 02265E8C
    .word    0x00000000          @ 02265E90
    .word    0x00000000          @ 02265E94
    .word    0x00000000          @ 02265E98
    .word    0x00000000          @ 02265E9C

