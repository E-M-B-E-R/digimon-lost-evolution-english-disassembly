@ FILE 042_wifi_net_0206CFC4.s  addr=0x0206CFC4-0x0206D8BC  category=wifi_net
@ Mostly: Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_net_0206CFC4  [arm]  addr=0x0206CFC4 size=0x50  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206D5CC, thunk_02031208, wifi_net_0206D098
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0206CFC4:
    .arm
    bl       thunk_0206ED94           @ 0206CFC4 720700eb
    ldr      r0, [r0, #0x61c]         @ 0206CFC8 1c0690e5
    cmp      r0, #0xc                 @ 0206CFCC 0c0050e3
    bgt      loc_0206CFF8             @ 0206CFD0 080000ca
    bge      loc_0206D3E0             @ 0206CFD4 010100aa
    cmp      r0, #4                   @ 0206CFD8 040050e3
    bgt      sub_0206D5CC             @ 0206CFDC 7a0100ca
    cmp      r0, #2                   @ 0206CFE0 020050e3
    blt      sub_0206D5CC             @ 0206CFE4 780100ba
    beq      loc_0206D190             @ 0206CFE8 6800000a
    cmp      r0, #4                   @ 0206CFEC 040050e3
    beq      loc_0206D290             @ 0206CFF0 a600000a
    b        sub_0206D5CC             @ 0206CFF4 740100ea
loc_0206CFF8:
    cmp      r0, #0x16                @ 0206CFF8 160050e3
    bne      sub_0206D5CC             @ 0206CFFC 7201001a
    mov      r0, sl                   @ 0206D000 0a00a0e1
    mov      r5, #0                   @ 0206D004 0050a0e3
    bl       thunk_02031208           @ 0206D008 7e10ffeb
    cmp      r0, #0                   @ 0206D00C 000050e3
    ble      wifi_net_0206D098        @ 0206D010 200000da

@ ======================================================================
@ wifi_net_0206D014  [arm]  addr=0x0206D014 size=0x84  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_020311F8, thunk_0206ED94, thunk_020303D8, sub_020303E0, thunk_02031208, wifi_net_0206D014
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0206D014:
    .arm
    mov      r0, sl                   @ 0206D014 0a00a0e1
    mov      r1, r5                   @ 0206D018 0510a0e1
    bl       thunk_020311F8           @ 0206D01C 7510ffeb
    mov      r4, r0                   @ 0206D020 0040a0e1
    bl       thunk_0206ED94           @ 0206D024 5a0700eb
    ldr      r0, [r0, #0x5d8]         @ 0206D028 d80590e5
    cmp      r0, #0                   @ 0206D02C 000050e3
    beq      loc_0206D084             @ 0206D030 1300000a
    bl       thunk_0206ED94           @ 0206D034 560700eb
    mov      r6, r0                   @ 0206D038 0060a0e1
    mov      r0, r4                   @ 0206D03C 0400a0e1
    bl       thunk_020303D8           @ 0206D040 e40cffeb
    ldr      r1, [r6, #0x5d8]         @ 0206D044 d81596e5
    cmp      r1, r0                   @ 0206D048 000051e1
    bne      loc_0206D084             @ 0206D04C 0c00001a
    bl       thunk_0206ED94           @ 0206D050 4f0700eb
    add      r0, r0, #0x500           @ 0206D054 050c80e2
    ldrh     r0, [r0, #0xd4]          @ 0206D058 b40dd0e1
    cmp      r0, #0                   @ 0206D05C 000050e3
    beq      loc_0206D084             @ 0206D060 0700000a
    bl       thunk_0206ED94           @ 0206D064 4a0700eb
    mov      r6, r0                   @ 0206D068 0060a0e1
    mov      r0, r4                   @ 0206D06C 0400a0e1
    bl       sub_020303E0             @ 0206D070 da0cffeb
    add      r1, r6, #0x500           @ 0206D074 051c86e2
    ldrh     r1, [r1, #0xd4]          @ 0206D078 b41dd1e1
    cmp      r1, r0                   @ 0206D07C 000051e1
    beq      wifi_net_0206D098        @ 0206D080 0400000a
loc_0206D084:
    mov      r0, sl                   @ 0206D084 0a00a0e1
    add      r5, r5, #1               @ 0206D088 015085e2
    bl       thunk_02031208           @ 0206D08C 5d10ffeb
    cmp      r5, r0                   @ 0206D090 000055e1
    blt      wifi_net_0206D014        @ 0206D094 deffffba

@ ======================================================================
@ wifi_net_0206D098  [arm]  addr=0x0206D098 size=0x378  category=wifi_net
@   - References strings: "dwc_pid" | "numplayers"
@   - Contains a loop
@   - Calls: thunk_02031208, sub_0206D5FC, wifi_net_0206D79C, thunk_020311F8, sub_0206F394, thunk_0206ED94, sub_0203030C, thunk_020303D8 ...
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0206D098:
    .arm
    mov      r0, sl                   @ 0206D098 0a00a0e1
    bl       thunk_02031208           @ 0206D09C 5910ffeb
    cmp      r5, r0                   @ 0206D0A0 000055e1
    bge      loc_0206D18C             @ 0206D0A4 380000aa
    .thumb
loc_0206D0A8:
    str      r4, [r2, r0]             @ 0206D0A8 1450
    b        loc_0206D5C8             @ 0206D0AA 8de2
    .word    0xE3A01000          @ 0206D0AC
    .word    0xE1A00005          @ 0206D0B0
    .word    0xE3A02028          @ 0206D0B4
    .word    0xEBFE6BB2          @ 0206D0B8
    .word    0xEB000734          @ 0206D0BC
    .word    0xE5901678          @ 0206D0C0
    .word    0xE3A000FF          @ 0206D0C4
    .word    0xE58D1014          @ 0206D0C8
    .hword   0x002A              @ 0206D0CC
loc_0206D0CE:
    b        loc_0206CC6C             @ 0206D0CE cde5
    .word    0xEB00072F          @ 0206D0D0
    .word    0xE59005D8          @ 0206D0D4
    .word    0xE58D0018          @ 0206D0D8
    .word    0xEB00072C          @ 0206D0DC
    .word    0xE2800C05          @ 0206D0E0
    .word    0xE1D01DB4          @ 0206D0E4
    .word    0xE1A00004          @ 0206D0E8
    .word    0xE1CD12B0          @ 0206D0EC
    .word    0xEBFF0CCB          @ 0206D0F0
    .word    0xE58D001C          @ 0206D0F4
    .word    0xE1A00004          @ 0206D0F8
    .word    0xEBFF0CCA          @ 0206D0FC
    .word    0xE1CD02B2          @ 0206D100
    .word    0xE1A00004          @ 0206D104
    .word    0xEBFF0CBF          @ 0206D108
    .word    0xE5CD002B          @ 0206D10C
    .word    0xEB00071F          @ 0206D110
    .word    0xE2800FEF          @ 0206D114
    .word    0xE2800B01          @ 0206D118
    .word    0xE28D1038          @ 0206D11C
    .word    0xE3A02004          @ 0206D120
    .word    0xEBFE6BF5          @ 0206D124
    .word    0xEB000719          @ 0206D128
    .word    0xE5D00015          @ 0206D12C
    .word    0xE3500000          @ 0206D130
    .word    0x1A000003          @ 0206D134
    .word    0xE1A00005          @ 0206D138
    .word    0xEB000758          @ 0206D13C
    .word    0xEB0005ED          @ 0206D140
    .word    0xEA000120          @ 0206D144
    .word    0xEB000711          @ 0206D148
    .word    0xE5D00015          @ 0206D14C
    .word    0xE3500001          @ 0206D150
    .word    0x1A000000          @ 0206D154
    .word    0xEAFFFFF6          @ 0206D158
    .word    0xEB00070C          @ 0206D15C
    .word    0xE5D00015          @ 0206D160
    .word    0xE3500002          @ 0206D164
    .word    0x1A000002          @ 0206D168
    .word    0xEB000856          @ 0206D16C
    .word    0xE5CD002A          @ 0206D170
    .word    0xEAFFFFEF          @ 0206D174
    .word    0xEB000705          @ 0206D178
    .word    0xE5D00015          @ 0206D17C
    .word    0xE3500003          @ 0206D180
    .word    0x1A000110          @ 0206D184
    .word    0xEAFFFFEA          @ 0206D188
    .arm
loc_0206D18C:
    b        loc_0206D5A8             @ 0206D18C 050100ea
loc_0206D190:
    mov      r0, #1                   @ 0206D190 0100a0e3
    bl       sub_0206D5FC             @ 0206D194 180100eb
    bl       wifi_net_0206D79C        @ 0206D198 7f0100eb
    mov      r0, sl                   @ 0206D19C 0a00a0e1
    bl       thunk_02031208           @ 0206D1A0 1810ffeb
    cmp      r0, #0                   @ 0206D1A4 000050e3
    beq      loc_0206D264             @ 0206D1A8 2d00000a
    mov      r0, sl                   @ 0206D1AC 0a00a0e1
    mov      r1, r6                   @ 0206D1B0 0610a0e1
    bl       thunk_020311F8           @ 0206D1B4 0f10ffeb
    mov      r4, r0                   @ 0206D1B8 0040a0e1
    bl       sub_0206F394             @ 0206D1BC 740800eb
    bl       thunk_0206ED94           @ 0206D1C0 f30600eb
    mov      r5, r0                   @ 0206D1C4 0050a0e1
    ldr      r1, [pc, #0x41c]         @ 0206D1C8 1c149fe5 | string "dwc_pid"
    mov      r0, r4                   @ 0206D1CC 0400a0e1
    mov      r2, r6                   @ 0206D1D0 0620a0e1
    bl       sub_0203030C             @ 0206D1D4 4c0cffeb
    str      r0, [r5, #0x554]         @ 0206D1D8 540585e5
    bl       thunk_0206ED94           @ 0206D1DC ec0600eb
    mov      r1, #0xff                @ 0206D1E0 ff10a0e3
    strb     r1, [r0, #0x56a]         @ 0206D1E4 6a15c0e5
    bl       thunk_0206ED94           @ 0206D1E8 e90600eb
    mov      r5, r0                   @ 0206D1EC 0050a0e1
    mov      r0, r4                   @ 0206D1F0 0400a0e1
    bl       thunk_020303D8           @ 0206D1F4 770cffeb
    str      r0, [r5, #0x558]         @ 0206D1F8 580585e5
    bl       thunk_0206ED94           @ 0206D1FC e40600eb
    mov      r5, r0                   @ 0206D200 0050a0e1
    mov      r0, r4                   @ 0206D204 0400a0e1
    bl       sub_020303E0             @ 0206D208 740cffeb
    add      r1, r5, #0x500           @ 0206D20C 051c85e2
    strh     r0, [r1, #0x60]          @ 0206D210 b006c1e1
    bl       thunk_0206ED94           @ 0206D214 de0600eb
    mov      r5, r0                   @ 0206D218 0050a0e1
    mov      r0, r4                   @ 0206D21C 0400a0e1
    bl       thunk_02030424           @ 0206D220 7f0cffeb
    str      r0, [r5, #0x55c]         @ 0206D224 5c0585e5
    bl       thunk_0206ED94           @ 0206D228 d90600eb
    mov      r5, r0                   @ 0206D22C 0050a0e1
    mov      r0, r4                   @ 0206D230 0400a0e1
    bl       sub_0203042C             @ 0206D234 7c0cffeb
    add      r1, r5, #0x500           @ 0206D238 051c85e2
    strh     r0, [r1, #0x62]          @ 0206D23C b206c1e1
    bl       thunk_0206ED94           @ 0206D240 d30600eb
    mov      r5, r0                   @ 0206D244 0050a0e1
    mov      r0, r4                   @ 0206D248 0400a0e1
    bl       sub_0203040C             @ 0206D24C 6e0cffeb
    strb     r0, [r5, #0x56b]         @ 0206D250 6b05c5e5
    bl       thunk_0206ED94           @ 0206D254 ce0600eb
    ldr      r0, [r0, #0x554]         @ 0206D258 540590e5
    bl       sub_0206E4F0             @ 0206D25C a30400eb
    b        sub_0206D5CC             @ 0206D260 d90000ea
loc_0206D264:
    bl       thunk_0206ED94           @ 0206D264 ca0600eb
    mov      r1, #2                   @ 0206D268 0210a0e3
    str      r1, [r0, #0x5e4]         @ 0206D26C e41580e5
    bl       timer_02006A3C           @ 0206D270 f165feeb
    mov      r4, r0                   @ 0206D274 0040a0e1
    mov      r5, r1                   @ 0206D278 0150a0e1
    bl       thunk_0206ED94           @ 0206D27C c40600eb
    str      r4, [r0, #0x5e8]         @ 0206D280 e84580e5
    str      r5, [r0, #0x5ec]         @ 0206D284 ec5580e5
    bl       sub_0206F394             @ 0206D288 410800eb
    b        sub_0206D5CC             @ 0206D28C ce0000ea
loc_0206D290:
    mov      r0, sl                   @ 0206D290 0a00a0e1
    bl       thunk_02031208           @ 0206D294 db0fffeb
    cmp      r0, #0                   @ 0206D298 000050e3
    beq      loc_0206D304             @ 0206D29C 1800000a
loc_0206D2A0:
    mov      r0, sl                   @ 0206D2A0 0a00a0e1
    mov      r1, r6                   @ 0206D2A4 0610a0e1
    bl       thunk_020311F8           @ 0206D2A8 d20fffeb
    mov      r4, r0                   @ 0206D2AC 0040a0e1
    bl       thunk_020303D8           @ 0206D2B0 480cffeb
    mov      r5, r0                   @ 0206D2B4 0050a0e1
    bl       thunk_0206ED94           @ 0206D2B8 b50600eb
    ldr      r0, [r0, #0x558]         @ 0206D2BC 580590e5
    cmp      r5, r0                   @ 0206D2C0 000055e1
    bne      loc_0206D2E8             @ 0206D2C4 0700001a
    mov      r0, r4                   @ 0206D2C8 0400a0e1
    bl       sub_020303E0             @ 0206D2CC 430cffeb
    mov      r5, r0                   @ 0206D2D0 0050a0e1
    bl       thunk_0206ED94           @ 0206D2D4 ae0600eb
    add      r0, r0, #0x500           @ 0206D2D8 050c80e2
    ldrh     r0, [r0, #0x60]          @ 0206D2DC b006d0e1
    cmp      r5, r0                   @ 0206D2E0 000055e1
    beq      loc_0206D304             @ 0206D2E4 0600000a
loc_0206D2E8:
    mov      r0, sl                   @ 0206D2E8 0a00a0e1
    mov      r1, r4                   @ 0206D2EC 0410a0e1
    bl       sub_02031150             @ 0206D2F0 960fffeb
    mov      r0, sl                   @ 0206D2F4 0a00a0e1
    bl       thunk_02031208           @ 0206D2F8 c20fffeb
    cmp      r0, #0                   @ 0206D2FC 000050e3
    bne      loc_0206D2A0             @ 0206D300 e6ffff1a
loc_0206D304:
    mov      r0, sl                   @ 0206D304 0a00a0e1
    bl       thunk_02031208           @ 0206D308 be0fffeb
    cmp      r0, #0                   @ 0206D30C 000050e3
    beq      loc_0206D3DC             @ 0206D310 3100000a
    mov      r0, sl                   @ 0206D314 0a00a0e1
    mov      r1, r6                   @ 0206D318 0610a0e1
    bl       thunk_020311F8           @ 0206D31C b50fffeb
    ldr      r1, [pc, #0x2c4]         @ 0206D320 c4129fe5 | string "dwc_pid"
    mov      r2, r6                   @ 0206D324 0620a0e1
    bl       sub_0203030C             @ 0206D328 f70bffeb
    mov      r4, r0                   @ 0206D32C 0040a0e1
    bl       thunk_0206ED94           @ 0206D330 970600eb
    ldrb     r0, [r0, #0x15]          @ 0206D334 1500d0e5
    cmp      r0, #1                   @ 0206D338 010050e3
    bne      loc_0206D3A8             @ 0206D33C 1900001a
    bl       thunk_0206ED94           @ 0206D340 930600eb
    bl       thunk_0206ED94           @ 0206D344 920600eb
    ldr      r0, [r0, #0x67c]         @ 0206D348 7c0690e5
    cmp      r4, r0                   @ 0206D34C 000054e1
    bne      loc_0206D364             @ 0206D350 0300001a
    mov      r0, r6                   @ 0206D354 0600a0e1
    bl       sub_0206D5FC             @ 0206D358 a70000eb
    cmp      r0, #0                   @ 0206D35C 000050e3
    bne      loc_0206D3A8             @ 0206D360 1000001a
loc_0206D364:
    bl       thunk_0206ED94           @ 0206D364 8a0600eb
    ldr      r0, [r0, #0x67c]         @ 0206D368 7c0690e5
    bl       sub_0206ADD0             @ 0206D36C 97f6ffeb
    bl       sub_0206A80C             @ 0206D370 25f5ffeb
    cmp      r0, #0                   @ 0206D374 000050e3
    bne      sub_0206D5CC             @ 0206D378 9300001a
    mov      r0, #3                   @ 0206D37C 0300a0e3
    bl       timer_0206EDA4           @ 0206D380 870600eb
    bl       sub_0206F394             @ 0206D384 020800eb
    bl       thunk_0206ED94           @ 0206D388 810600eb
    mov      r1, r0                   @ 0206D38C 0010a0e1
    mov      r0, #0                   @ 0206D390 0000a0e3
    ldr      r2, [r1, #0x67c]         @ 0206D394 7c2691e5
    mov      r1, r0                   @ 0206D398 0010a0e1
    bl       timer_0206AA70           @ 0206D39C b3f5ffeb
    bl       sub_0206A80C             @ 0206D3A0 19f5ffeb
    b        sub_0206D5CC             @ 0206D3A4 880000ea
loc_0206D3A8:
    mov      r0, #5                   @ 0206D3A8 0500a0e3
    bl       timer_0206EDA4           @ 0206D3AC 7c0600eb
    mov      r0, sl                   @ 0206D3B0 0a00a0e1
    mov      r1, r6                   @ 0206D3B4 0610a0e1
    bl       thunk_020311F8           @ 0206D3B8 8e0fffeb
    bl       thunk_0206ED94           @ 0206D3BC 740600eb
    add      r2, r0, #0x154           @ 0206D3C0 552f80e2
    mov      r0, r6                   @ 0206D3C4 0600a0e1
    mov      r1, r6                   @ 0206D3C8 0610a0e1
    add      r2, r2, #0x400           @ 0206D3CC 012b82e2
    bl       sub_02068AAC             @ 0206D3D0 b5edffeb
    bl       sub_0206CD64             @ 0206D3D4 62feffeb
    b        sub_0206D5CC             @ 0206D3D8 7b0000ea
loc_0206D3DC:
    b        loc_0206D5A8             @ 0206D3DC 710000ea
loc_0206D3E0:
    mov      r0, sl                   @ 0206D3E0 0a00a0e1
    bl       thunk_02031208           @ 0206D3E4 870fffeb
    movs     r6, r0                   @ 0206D3E8 0060b0e1
    beq      loc_0206D5A8             @ 0206D3EC 6d00000a
    cmp      r6, #1                   @ 0206D3F0 010056e3
    ble      sub_0206D448             @ 0206D3F4 130000da
    cmp      r6, #0                   @ 0206D3F8 000056e3
    mvn      sb, #0                   @ 0206D3FC 0090e0e3
    mov      r8, #0                   @ 0206D400 0080a0e3
    ble      wifi_net_0206D458        @ 0206D404 130000da
    ldr      fp, [pc, #0x1e0]         @ 0206D408 e0b19fe5 | string "numplayers"
    mov      r4, sb                   @ 0206D40C 0940a0e1

@ ======================================================================
@ sub_0206D410  [arm]  addr=0x0206D410 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020311F8, sub_0203030C, sub_0206D410
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D410:
    .arm
    mov      r0, sl                   @ 0206D410 0a00a0e1
    mov      r1, r8                   @ 0206D414 0810a0e1
    bl       thunk_020311F8           @ 0206D418 760fffeb
    mov      r1, fp                   @ 0206D41C 0b10a0e1
    mov      r2, r4                   @ 0206D420 0420a0e1
    mov      r5, r0                   @ 0206D424 0050a0e1
    bl       sub_0203030C             @ 0206D428 b70bffeb
    cmp      sb, r0                   @ 0206D42C 000059e1
    add      r8, r8, #1               @ 0206D430 018088e2
    movlt    r7, r5                   @ 0206D434 0570a0b1
    movlt    sb, r0                   @ 0206D438 0090a0b1
    cmp      r8, r6                   @ 0206D43C 060058e1
    blt      sub_0206D410             @ 0206D440 f2ffffba
    b        wifi_net_0206D458        @ 0206D444 030000ea

@ ======================================================================
@ sub_0206D448  [arm]  addr=0x0206D448 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020311F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D448:
    .arm
    mov      r0, sl                   @ 0206D448 0a00a0e1
    mov      r1, #0                   @ 0206D44C 0010a0e3
    bl       thunk_020311F8           @ 0206D450 680fffeb
    mov      r7, r0                   @ 0206D454 0070a0e1

@ ======================================================================
@ wifi_net_0206D458  [arm]  addr=0x0206D458 size=0x174  category=wifi_net
@   - References strings: "dwc_pid" | "dwc_mtype"
@   - Calls: sub_0206F394, thunk_0206ED94, sub_0203030C, thunk_020303D8, sub_020303E0, thunk_02030424, sub_0203042C, sub_0203040C ...
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0206D458:
    .arm
    bl       sub_0206F394             @ 0206D458 cd0700eb
    bl       thunk_0206ED94           @ 0206D45C 4c0600eb
    ldr      r6, [pc, #0x184]         @ 0206D460 84619fe5 | string "dwc_pid"
    mov      r5, #0                   @ 0206D464 0050a0e3
    mov      r4, r0                   @ 0206D468 0040a0e1
    mov      r0, r7                   @ 0206D46C 0700a0e1
    mov      r1, r6                   @ 0206D470 0610a0e1
    mov      r2, r5                   @ 0206D474 0520a0e1
    bl       sub_0203030C             @ 0206D478 a30bffeb
    str      r0, [r4, #0x554]         @ 0206D47C 540584e5
    bl       thunk_0206ED94           @ 0206D480 430600eb
    mov      r4, #0xff                @ 0206D484 ff40a0e3
    strb     r4, [r0, #0x56a]         @ 0206D488 6a45c0e5
    bl       thunk_0206ED94           @ 0206D48C 400600eb
    mov      r8, r0                   @ 0206D490 0080a0e1
    mov      r0, r7                   @ 0206D494 0700a0e1
    bl       thunk_020303D8           @ 0206D498 ce0bffeb
    str      r0, [r8, #0x558]         @ 0206D49C 580588e5
    bl       thunk_0206ED94           @ 0206D4A0 3b0600eb
    mov      r8, r0                   @ 0206D4A4 0080a0e1
    mov      r0, r7                   @ 0206D4A8 0700a0e1
    bl       sub_020303E0             @ 0206D4AC cb0bffeb
    add      r1, r8, #0x500           @ 0206D4B0 051c88e2
    strh     r0, [r1, #0x60]          @ 0206D4B4 b006c1e1
    bl       thunk_0206ED94           @ 0206D4B8 350600eb
    mov      r8, r0                   @ 0206D4BC 0080a0e1
    mov      r0, r7                   @ 0206D4C0 0700a0e1
    bl       thunk_02030424           @ 0206D4C4 d60bffeb
    str      r0, [r8, #0x55c]         @ 0206D4C8 5c0588e5
    bl       thunk_0206ED94           @ 0206D4CC 300600eb
    mov      r8, r0                   @ 0206D4D0 0080a0e1
    mov      r0, r7                   @ 0206D4D4 0700a0e1
    bl       sub_0203042C             @ 0206D4D8 d30bffeb
    add      r1, r8, #0x500           @ 0206D4DC 051c88e2
    strh     r0, [r1, #0x62]          @ 0206D4E0 b206c1e1
    bl       thunk_0206ED94           @ 0206D4E4 2a0600eb
    mov      r8, r0                   @ 0206D4E8 0080a0e1
    mov      r0, r7                   @ 0206D4EC 0700a0e1
    bl       sub_0203040C             @ 0206D4F0 c50bffeb
    strb     r0, [r8, #0x56b]         @ 0206D4F4 6b05c8e5
    bl       thunk_0206ED94           @ 0206D4F8 250600eb
    sub      r2, r4, #0x100           @ 0206D4FC 012c44e2
    mov      r4, r0                   @ 0206D500 0040a0e1
    mov      r0, r7                   @ 0206D504 0700a0e1
    ldr      r1, [pc, #0xe4]          @ 0206D508 e4109fe5 | string "dwc_mtype"
    bl       sub_0203030C             @ 0206D50C 7e0bffeb
    strb     r0, [r4, #0x15]          @ 0206D510 1500c4e5
    bl       sub_0206F6B8             @ 0206D514 670800eb
    mov      r1, r6                   @ 0206D518 0610a0e1
    mov      r2, r5                   @ 0206D51C 0520a0e1
    mov      fp, r0                   @ 0206D520 00b0a0e1
    mov      r0, r7                   @ 0206D524 0700a0e1
    bl       sub_0203030C             @ 0206D528 770bffeb
    mov      sl, r0                   @ 0206D52C 00a0a0e1
    bl       thunk_0206ED94           @ 0206D530 170600eb
    mov      sb, r0                   @ 0206D534 0090a0e1
    bl       thunk_0206ED94           @ 0206D538 150600eb
    mov      r8, r0                   @ 0206D53C 0080a0e1
    bl       thunk_0206ED94           @ 0206D540 130600eb
    mov      r7, r0                   @ 0206D544 0070a0e1
    bl       thunk_0206ED94           @ 0206D548 110600eb
    mov      r6, r0                   @ 0206D54C 0060a0e1
    bl       thunk_0206ED94           @ 0206D550 0f0600eb
    mov      r5, r0                   @ 0206D554 0050a0e1
    bl       thunk_0206ED94           @ 0206D558 0d0600eb
    mov      r4, r0                   @ 0206D55C 0040a0e1
    bl       thunk_0206ED94           @ 0206D560 0b0600eb
    ldr      r2, [r7, #0x778]         @ 0206D564 782797e5
    add      r1, r4, #0x3bc           @ 0206D568 ef1f84e2
    str      r2, [sp]                 @ 0206D56C 00208de5
    ldr      r3, [r6, #0x77c]         @ 0206D570 7c3796e5
    add      r2, r1, #0x400           @ 0206D574 012b81e2
    str      r3, [sp, #4]             @ 0206D578 04308de5
    ldr      r3, [r5, #0x7b8]         @ 0206D57C b83795e5
    mov      r1, sl                   @ 0206D580 0a10a0e1
    str      r3, [sp, #8]             @ 0206D584 08308de5
    str      r2, [sp, #0xc]           @ 0206D588 0c208de5
    ldr      r2, [r0, #0x7c0]         @ 0206D58C c02790e5
    mov      r0, fp                   @ 0206D590 0b00a0e1
    str      r2, [sp, #0x10]          @ 0206D594 10208de5
    ldr      r2, [sb, #0x770]         @ 0206D598 702799e5
    ldr      r3, [r8, #0x774]         @ 0206D59C 743798e5
    bl       sub_02066114             @ 0206D5A0 dbe2ffeb
    b        sub_0206D5CC             @ 0206D5A4 080000ea
loc_0206D5A8:
    bl       thunk_0206ED94           @ 0206D5A8 f90500eb
    mov      r1, #2                   @ 0206D5AC 0210a0e3
    str      r1, [r0, #0x5e4]         @ 0206D5B0 e41580e5
    bl       timer_02006A3C           @ 0206D5B4 2065feeb
    mov      r4, r0                   @ 0206D5B8 0040a0e1
    mov      r5, r1                   @ 0206D5BC 0150a0e1
    bl       thunk_0206ED94           @ 0206D5C0 f30500eb
    str      r4, [r0, #0x5e8]         @ 0206D5C4 e84580e5
    .thumb
loc_0206D5C8:
    strb     r4, [r5, r7]             @ 0206D5C8 ec55
    b        loc_0206D0CE             @ 0206D5CA 80e5

@ ======================================================================
@ sub_0206D5CC  [arm]  addr=0x0206D5CC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D5CC:
    .arm
    ldr      r0, [pc, #0x10]          @ 0206D5CC 10009fe5
    ldr      r1, [r0, #0x14]          @ 0206D5D0 141090e5
    sub      r1, r1, #1               @ 0206D5D4 011041e2
    str      r1, [r0, #0x14]          @ 0206D5D8 141080e5
    add      sp, sp, #0x3c            @ 0206D5DC 3cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206D5E0 f08fbde8
    .word    0x02169110          @ 0206D5E4

@ ======================================================================
@ sub_0206D5E8  [thumb]  addr=0x0206D5E8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206D5E8:
    .thumb
    push     {r0, r1, r2, r4, r5, r6, r7, lr} @ 0206D5E8 f7b5
    lsls     r7, r5, #3               @ 0206D5EA ef00
    asrs     r0, r1, #0x13            @ 0206D5EC c814
    lsls     r5, r2, #8               @ 0206D5EE 1502
    asrs     r0, r1, #0x17            @ 0206D5F0 c815
    lsls     r5, r2, #8               @ 0206D5F2 1502
    asrs     r4, r2, #0x16            @ 0206D5F4 9415
    lsls     r5, r2, #8               @ 0206D5F6 1502

@ ======================================================================
@ sub_0206D5F8  [thumb]  addr=0x0206D5F8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D5F8:
    .thumb
    vrhadd.u16 d14, d14, d31            @ 0206D5F8 1eff2fe1

@ ======================================================================
@ sub_0206D5FC  [thumb]  addr=0x0206D5FC size=0x1A0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D5FC:
    .thumb
    ldr      r7, [pc, #0x3e0]         @ 0206D5FC f84f
    stmdb    sp!, {lr}                @ 0206D5FE 2de90040
    b        loc_0206DD46             @ 0206D602 a0e3
    .word    0xE58D0000          @ 0206D604
    .word    0xE1A05004          @ 0206D608
    .word    0xEB0005E0          @ 0206D60C
    .word    0xE59005E0          @ 0206D610
    .word    0xEBFF0EFB          @ 0206D614
    .word    0xE3500000          @ 0206D618
    .word    0xDA000043          @ 0206D61C
    .word    0xE59FB168          @ 0206D620
    .word    0xE59F8168          @ 0206D624
    .word    0xE59F7168          @ 0206D628
    .word    0xE1A0A004          @ 0206D62C
    .word    0xEB0005D7          @ 0206D630
    .word    0xE59005E0          @ 0206D634
    .word    0xE1A01005          @ 0206D638
    .word    0xEBFF0EED          @ 0206D63C
    .word    0xE1A06000          @ 0206D640
    .word    0xEB0005D2          @ 0206D644
    .word    0xE5D00015          @ 0206D648
    .word    0xE3500000          @ 0206D64C
    .word    0x1A00000F          @ 0206D650
    .word    0xE1A00006          @ 0206D654
    .word    0xE1A0100B          @ 0206D658
    .word    0xE1A0200A          @ 0206D65C
    .word    0xEBFF0B29          @ 0206D660
    .word    0xE1A0900A          @ 0206D664
    .word    0xEB0006E5          @ 0206D668
    .word    0xE3500000          @ 0206D66C
    .word    0x0A000005          @ 0206D670
    .word    0xEB0005C6          @ 0206D674
    .word    0xE59005E0          @ 0206D678
    .word    0xE1A01006          @ 0206D67C
    .word    0xEBFF0EB2          @ 0206D680
    .word    0xE2455001          @ 0206D684
    .word    0xE3A09001          @ 0206D688
    .word    0xE3590000          @ 0206D68C
    .word    0x1A000020          @ 0206D690
    .word    0xEB0005BE          @ 0206D694
    .word    0xE5900780          @ 0206D698
    .word    0xE3500000          @ 0206D69C
    .word    0x0A000016          @ 0206D6A0
    .word    0xEB0005BA          @ 0206D6A4
    .word    0xE1A09000          @ 0206D6A8
    .word    0xEB0005B8          @ 0206D6AC
    .word    0xE5901784          @ 0206D6B0
    .word    0xE5992780          @ 0206D6B4
    .word    0xE1A00005          @ 0206D6B8
    .word    0xE12FFF32          @ 0206D6BC
    .word    0xE1A09000          @ 0206D6C0
    .word    0xE3590000          @ 0206D6C4
    .word    0xDA000005          @ 0206D6C8
    .word    0xE1590008          @ 0206D6CC
    .word    0xC1A09008          @ 0206D6D0
    .word    0xE3A00C01          @ 0206D6D4
    .word    0xEBFFCFBA          @ 0206D6D8
    .word    0xE1802409          @ 0206D6DC
    .hword   0x0009              @ 0206D6E0
loc_0206D6E2:
    and.w    r5, r0, sl, asr #2       @ 0206D6E2 00eaaa05
    add.w    r5, r0, r0, asr #3       @ 0206D6E6 00ebe005
    b        loc_0206D20E             @ 0206D6EA 90e5
    .word    0xE1A01006          @ 0206D6EC
    .word    0xEBFF0E96          @ 0206D6F0
    .word    0xE3A04001          @ 0206D6F4
    .hword   0x5001              @ 0206D6F8
loc_0206D6FA:
    b        loc_0206DB88             @ 0206D6FA 45e2
    .word    0xEA000005          @ 0206D6FC
    .word    0xE3A00080          @ 0206D700
    .word    0xEBFFCFAF          @ 0206D704
    .word    0xE1A02000          @ 0206D708
    .word    0xE1A00006          @ 0206D70C
    .word    0xE1A01007          @ 0206D710
    .word    0xEBFF0AD5          @ 0206D714
    .word    0xE2855001          @ 0206D718
loc_0206D71C:
    lsls     r4, r3, #0x16            @ 0206D71C 9c05
    add.w    r5, r0, r0, asr #3       @ 0206D71E 00ebe005
    b        loc_0206D246             @ 0206D722 90e5
    .word    0xEBFF0EB7          @ 0206D724
    .word    0xE1550000          @ 0206D728
    .word    0xBAFFFFBF          @ 0206D72C
    .word    0xE59D0000          @ 0206D730
    .word    0xE3500000          @ 0206D734
    .word    0x0A00000A          @ 0206D738
    .word    0xEB000594          @ 0206D73C
    .word    0xE59005E0          @ 0206D740
    .word    0xEBFF0EAF          @ 0206D744
    .word    0xE3500000          @ 0206D748
    .word    0x0A000005          @ 0206D74C
    .word    0xEB00058F          @ 0206D750
    .word    0xE3A01000          @ 0206D754
    .word    0xE59005E0          @ 0206D758
    .word    0xE59F2034          @ 0206D75C
    .word    0xE1A03001          @ 0206D760
    .word    0xEBFF0EAB          @ 0206D764
    .word    0xE3540000          @ 0206D768
    .word    0x0A000005          @ 0206D76C
    .word    0xEB000587          @ 0206D770
    .word    0xE59005E0          @ 0206D774
    .word    0xEBFF0EA2          @ 0206D778
    .word    0xE3500000          @ 0206D77C
    .word    0x03A00000          @ 0206D780
    .word    0x08BD8FF8          @ 0206D784
    .word    0xE3A00001          @ 0206D788
    .word    0xE8BD8FF8          @ 0206D78C
    .word    0x021514C8          @ 0206D790 | ptr to string "dwc_pid"
    .word    0x007FFFFF          @ 0206D794
    .word    0x021515E0          @ 0206D798 | ptr to string "dwc_eval"

@ ======================================================================
@ wifi_net_0206D79C  [arm]  addr=0x0206D79C size=0x4C  category=wifi_net
@   - References strings: "dwc_eval"
@   - Calls: thunk_0206ED94, thunk_02031208, sub_0206D82C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0206D79C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0206D79C f84f2de9
    sub      sp, sp, #0x18            @ 0206D7A0 18d04de2
    mov      r7, #0                   @ 0206D7A4 0070a0e3
    mov      r8, r7                   @ 0206D7A8 0780a0e1
    bl       thunk_0206ED94           @ 0206D7AC 780500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D7B0 e00590e5
    bl       thunk_02031208           @ 0206D7B4 930effeb
    cmp      r0, #1                   @ 0206D7B8 010050e3
    addle    sp, sp, #0x18            @ 0206D7BC 18d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206D7C0 f88fbdd8
    mov      sb, r7                   @ 0206D7C4 0790a0e1
    bl       thunk_0206ED94           @ 0206D7C8 710500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D7CC e00590e5
    bl       thunk_02031208           @ 0206D7D0 8c0effeb
    cmp      r0, #0                   @ 0206D7D4 000050e3
    ble      sub_0206D82C             @ 0206D7D8 130000da
    ldr      r4, [pc, #0x120]         @ 0206D7DC 20419fe5 | ptr 0x0211C3F0
    ldr      r6, [pc, #0x120]         @ 0206D7E0 20619fe5 | string "dwc_eval"
    mvn      r5, #0                   @ 0206D7E4 0050e0e3

@ ======================================================================
@ sub_0206D7E8  [arm]  addr=0x0206D7E8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, thunk_020311F8, sub_0203030C, thunk_02031208, sub_0206D7E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D7E8:
    .arm
    bl       thunk_0206ED94           @ 0206D7E8 690500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D7EC e00590e5
    mov      r1, sb                   @ 0206D7F0 0910a0e1
    bl       thunk_020311F8           @ 0206D7F4 7f0effeb
    mov      r1, r6                   @ 0206D7F8 0610a0e1
    mov      r2, r5                   @ 0206D7FC 0520a0e1
    bl       sub_0203030C             @ 0206D800 c10affeb
    cmp      r0, r7                   @ 0206D804 070050e1
    movgt    r7, r0                   @ 0206D808 0070a0c1
    ldr      r0, [r4, sb, lsl #2]     @ 0206D80C 090194e7
    add      sb, sb, #1               @ 0206D810 019089e2
    add      r8, r8, r0               @ 0206D814 008088e0
    bl       thunk_0206ED94           @ 0206D818 5d0500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D81C e00590e5
    bl       thunk_02031208           @ 0206D820 780effeb
    cmp      sb, r0                   @ 0206D824 000059e1
    blt      sub_0206D7E8             @ 0206D828 eeffffba

@ ======================================================================
@ sub_0206D82C  [arm]  addr=0x0206D82C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: timer_020615C8, thunk_0206ED94, thunk_02031208, wifi_net_0206D8BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D82C:
    .arm
    mov      r0, #0x64                @ 0206D82C 6400a0e3
    bl       timer_020615C8           @ 0206D830 64cfffeb
    mov      r6, r0                   @ 0206D834 0060a0e1
    mov      sb, #0                   @ 0206D838 0090a0e3
    bl       thunk_0206ED94           @ 0206D83C 540500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D840 e00590e5
    bl       thunk_02031208           @ 0206D844 6f0effeb
    cmp      r0, #0                   @ 0206D848 000050e3
    ble      wifi_net_0206D8BC        @ 0206D84C 1a0000da
    ldr      r4, [pc, #0xac]          @ 0206D850 ac409fe5 | ptr 0x0211C3F0
    add      r5, sp, #0               @ 0206D854 00508de2
    mov      fp, #0x64                @ 0206D858 64b0a0e3

@ ======================================================================
@ sub_0206D85C  [arm]  addr=0x0206D85C size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, thunk_02031208, sub_02023F68, wifi_net_0206D8BC, sub_0206D85C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206D85C:
    .arm
    bl       thunk_0206ED94           @ 0206D85C 4c0500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D860 e00590e5
    bl       thunk_02031208           @ 0206D864 670effeb
    sub      r0, r0, #1               @ 0206D868 010040e2
    cmp      sb, r0                   @ 0206D86C 000059e1
    beq      wifi_net_0206D8BC        @ 0206D870 1100000a
    ldr      r2, [r4, sb, lsl #2]     @ 0206D874 092194e7
    cmp      sb, #0                   @ 0206D878 000059e3
    addgt    r0, r5, sb, lsl #2       @ 0206D87C 090185c0
    ldrgt    sl, [r0, #-4]            @ 0206D880 04a010c5
    mul      r0, r2, fp               @ 0206D884 920b00e0
    movle    sl, #0                   @ 0206D888 00a0a0d3
    mov      r1, r8                   @ 0206D88C 0810a0e1
    bl       sub_02023F68             @ 0206D890 b4d9feeb
    add      r0, r0, sl               @ 0206D894 0a0080e0
    str      r0, [r5, sb, lsl #2]     @ 0206D898 090185e7
    cmp      r6, r0                   @ 0206D89C 000056e1
    blo      wifi_net_0206D8BC        @ 0206D8A0 0500003a
    add      sb, sb, #1               @ 0206D8A4 019089e2
    bl       thunk_0206ED94           @ 0206D8A8 390500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D8AC e00590e5
    bl       thunk_02031208           @ 0206D8B0 540effeb
    cmp      sb, r0                   @ 0206D8B4 000059e1
    blt      sub_0206D85C             @ 0206D8B8 e7ffffba

