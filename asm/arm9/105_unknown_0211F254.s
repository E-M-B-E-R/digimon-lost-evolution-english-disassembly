@ FILE 105_unknown_0211F254.s  addr=0x0211F254-0x02121A34  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0211F254  [thumb]  addr=0x0211F254 size=0x150  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211F254:
    .thumb
    push     {r1, r2, r6, lr}         @ 0211F254 46b5
    add      r1, sp, #0x1bc           @ 0211F256 6fa9
    bne.w    #0x21ff1aa               @ 0211F258 5ff0a7af
    lsrs     r6, r4, #0x1b            @ 0211F25C e60e
    adr      r3, #0x2ac               @ 0211F25E aba3
    cmp      r1, #0x39                @ 0211F260 3929
    add      r5, sp, #0x3a0           @ 0211F262 e8ad
    b        loc_0211F00E             @ 0211F264 d3e6
    .hword   0xADFB              @ 0211F266
    .word    0xA9DDD00D          @ 0211F268
    .word    0xA1DB5ACE          @ 0211F26C
    .word    0xAF0FD85E          @ 0211F270
    .word    0xA0CFC1DD          @ 0211F274
    .word    0xA09AD676          @ 0211F278
    .word    0xA43BD8B0          @ 0211F27C
    .word    0xA5924DBD          @ 0211F280
    .word    0xA5D971A5          @ 0211F284
    .word    0xA6E037C9          @ 0211F288
    .word    0xA7EC345A          @ 0211F28C
    .word    0xABB89CDA          @ 0211F290
    .word    0xAE9ACDBD          @ 0211F294
    .word    0xA6431CC1          @ 0211F298
    .word    0xA2DA762C          @ 0211F29C
    .word    0xAEA4CDA4          @ 0211F2A0
    .word    0xAAE2A475          @ 0211F2A4
    .word    0xA7FCFDB0          @ 0211F2A8
    .word    0xABAEB700          @ 0211F2AC
    .word    0xA3F42D7A          @ 0211F2B0
    .word    0xAC8D38CF          @ 0211F2B4
    .word    0xAF157CBA          @ 0211F2B8
    .word    0xA6CF2310          @ 0211F2BC
    .word    0xA28866E5          @ 0211F2C0
    .word    0xA2FC288E          @ 0211F2C4
    .word    0xACA6B81D          @ 0211F2C8
    .word    0xA5A68907          @ 0211F2CC
    .word    0xAB067E2D          @ 0211F2D0
    .word    0xA06CBC56          @ 0211F2D4
    .word    0xA060EF8C          @ 0211F2D8
    .word    0xA584467B          @ 0211F2DC
    .word    0xAB66E78A          @ 0211F2E0
    .word    0xAAE31A24          @ 0211F2E4
    .word    0xA274C527          @ 0211F2E8
    .word    0xA1AFB3A1          @ 0211F2EC
    .word    0xA9B5EB6D          @ 0211F2F0
    .word    0xAEDEDBE6          @ 0211F2F4
    .word    0xA18A5844          @ 0211F2F8
    .word    0xA5B6CB64          @ 0211F2FC
    .word    0xA59E9E74          @ 0211F300
    .word    0xA7542128          @ 0211F304
    .word    0xA027E21B          @ 0211F308
    .word    0xAA70F4BC          @ 0211F30C
    .word    0xA0A2B15B          @ 0211F310
    .word    0xA60A6FB8          @ 0211F314
    .word    0xA02FF30E          @ 0211F318
    .word    0xAFE4D445          @ 0211F31C
    .word    0xA1EB617D          @ 0211F320
    .word    0xA9344BDA          @ 0211F324
    .word    0xA06E7969          @ 0211F328
    .word    0xAEE77A56          @ 0211F32C
    .word    0xAECA15FF          @ 0211F330
    .word    0xAE4EAC56          @ 0211F334
    .word    0xA3F2636F          @ 0211F338
    .word    0xA62973AA          @ 0211F33C
    .word    0xA1804C14          @ 0211F340
    .word    0xA227CD77          @ 0211F344
    .word    0xA7C9ADA9          @ 0211F348
    .word    0xA0753A4E          @ 0211F34C
    .word    0xAADBD921          @ 0211F350
    .word    0xAABD50FF          @ 0211F354
    .word    0xA555ADE2          @ 0211F358
    .word    0xA6826050          @ 0211F35C
    .word    0xAF13D966          @ 0211F360
    .word    0xA9DF9940          @ 0211F364
    .word    0xA4A6A241          @ 0211F368
    .word    0xABBD7CA3          @ 0211F36C
    .word    0xABCC53EA          @ 0211F370
    .word    0xA02329EA          @ 0211F374
    .word    0xA13E82ED          @ 0211F378
    .word    0xA4EB96FD          @ 0211F37C
    .word    0xA5F6A316          @ 0211F380
    .word    0xAA63661E          @ 0211F384
    .word    0xA47A1CB7          @ 0211F388
    .word    0xAFC94E75          @ 0211F38C
    .word    0xA9126D30          @ 0211F390
    .word    0xA1116A31          @ 0211F394
    .word    0xADD2B486          @ 0211F398
    .word    0xAEAF43F8          @ 0211F39C
    .word    0xA9DD9763          @ 0211F3A0

@ ======================================================================
@ sub_0211F3A4  [thumb]  addr=0x0211F3A4 size=0x36C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211F3A4:
    .thumb
    push     {r3, r6, lr}             @ 0211F3A4 48b5
    adr      r4, #0x104               @ 0211F3A6 41a4
    subs     r6, #0x9c                @ 0211F3A8 9c3e
    add      r3, sp, #0x14c           @ 0211F3AA 53ab
    .word    0xAEA9FB35          @ 0211F3AC
    .word    0xA8B3F8C2          @ 0211F3B0
    .word    0xAB20F48F          @ 0211F3B4
    .word    0xAC13C101          @ 0211F3B8
    .word    0xA76E54A0          @ 0211F3BC
    .word    0xAFA76C0A          @ 0211F3C0
    .word    0xADB503A0          @ 0211F3C4
    .word    0xA334AFAA          @ 0211F3C8
    .word    0xA1F6EFB9          @ 0211F3CC
    .word    0xA0725E63          @ 0211F3D0
    .word    0xA514F0BB          @ 0211F3D4
    .word    0xA1C29A15          @ 0211F3D8
    .word    0xAB3F7887          @ 0211F3DC
    .word    0xAEE7A952          @ 0211F3E0
    .word    0xAC3CE75B          @ 0211F3E4
    .word    0xA75DB8DF          @ 0211F3E8
    .word    0xA8CA9E96          @ 0211F3EC
    .word    0xACC367BB          @ 0211F3F0
    .word    0xA388DE79          @ 0211F3F4
    .word    0xAAECD0AB          @ 0211F3F8
    .word    0xA9EDC2AF          @ 0211F3FC
    .word    0xAF6E0199          @ 0211F400
    .word    0xA67213DE          @ 0211F404
    .word    0xA9EB17D0          @ 0211F408
    .word    0xA313DA4A          @ 0211F40C
    .word    0xAED8DAF3          @ 0211F410
    .word    0xA7ABCA85          @ 0211F414
    .word    0xA69B4F78          @ 0211F418
    .word    0xA22D3B91          @ 0211F41C
    .word    0xAA39BAA4          @ 0211F420
    .word    0xABBC5274          @ 0211F424
    .word    0xABE2E737          @ 0211F428
    .word    0xAD9D910C          @ 0211F42C
    .word    0xA575135A          @ 0211F430
    .word    0xA3261FDC          @ 0211F434
    .word    0xA517CC10          @ 0211F438
    .word    0xAECED6D6          @ 0211F43C
    .word    0xA6DD757E          @ 0211F440
    .word    0xA350311F          @ 0211F444
    .word    0xA8A1034B          @ 0211F448
    .word    0xA6A8236A          @ 0211F44C
    .word    0xAA3FAB3A          @ 0211F450
    .word    0xA0F49FA7          @ 0211F454
    .word    0xA1310C91          @ 0211F458
    .word    0xABA2DCFE          @ 0211F45C
    .word    0xA8977739          @ 0211F460
    .word    0xA04AAB70          @ 0211F464
    .word    0xAEB451CA          @ 0211F468
    .word    0xAE561CD7          @ 0211F46C
    .word    0xA4A05CDE          @ 0211F470
    .word    0xA9B621D9          @ 0211F474
    .word    0xAE7A36B1          @ 0211F478
    .word    0xA27BB872          @ 0211F47C
    .word    0xAAB79A11          @ 0211F480
    .word    0xA8461C0B          @ 0211F484
    .word    0xA87080DB          @ 0211F488
    .word    0xA8060532          @ 0211F48C
    .word    0xA17BE626          @ 0211F490
    .word    0xA347A611          @ 0211F494
    .word    0xA793EF8D          @ 0211F498
    .word    0xA02BA3BD          @ 0211F49C
    .word    0xA443FBB0          @ 0211F4A0
    .word    0xA32CC091          @ 0211F4A4
    .word    0xAA8619B5          @ 0211F4A8
    .word    0xA8DD3DB1          @ 0211F4AC
    .word    0xA24DC9A7          @ 0211F4B0
    .word    0xA181A6B4          @ 0211F4B4
    .word    0xA138E90A          @ 0211F4B8
    .word    0xA68ADF10          @ 0211F4BC
    .word    0xAF509592          @ 0211F4C0
    .word    0xA37EB2C8          @ 0211F4C4
    .word    0xA7315FE9          @ 0211F4C8
    .word    0xA48280CA          @ 0211F4CC
    .word    0xA67E55F5          @ 0211F4D0
    .word    0xA4932E7D          @ 0211F4D4
    .word    0xA80B0DC2          @ 0211F4D8
    .word    0xA8133717          @ 0211F4DC
    .word    0xA2DF2C6E          @ 0211F4E0
    .word    0xABC12607          @ 0211F4E4
    .word    0xABF0B822          @ 0211F4E8
    .word    0xA98132CE          @ 0211F4EC
    .hword   0xFE59              @ 0211F4F0
loc_0211F4F2:
    adr      r3, #8                   @ 0211F4F2 02a3
    asrs     r5, r0, #0x13            @ 0211F4F4 c514
    adr      r5, #0x3cc               @ 0211F4F6 f3a5
    adds     r5, #0x4d                @ 0211F4F8 4d35
    add      r6, sp, #0x1ac           @ 0211F4FA 6bae
    ldm      r1, {r1, r2, r3, r4, r5, r7} @ 0211F4FC bec9
    add      r5, sp, #0x2d8           @ 0211F4FE b6ad
    ldr      r6, [sp, #0x180]         @ 0211F500 609e
    adr      r6, #0x30c               @ 0211F502 c3a6
    lsls     r4, r2, #0x1b            @ 0211F504 d406
    add      r4, sp, #0x1ac           @ 0211F506 6bac
    push     {r0, r1, r2, r7}         @ 0211F508 87b4
    adr      r5, #0x37c               @ 0211F50A dfa5
    ldr      r0, [pc, #0x108]         @ 0211F50C 4248
    adr      r5, #0x368               @ 0211F50E daa5
    lsrs     r0, r4, #5               @ 0211F510 6009
    adr      r0, #0xc4                @ 0211F512 31a0
    ldc      p1, c10, [pc, #0xcc]!    @ 0211F514 bfed33a1
    vand     d10, d6, d5              @ 0211F518 06ef15a1
    eors     r6, r5                   @ 0211F51C 6e40
    adr      r7, #0xe0                @ 0211F51E 38a7
    sub      sp, #0x70                @ 0211F520 9cb0
    add      r6, sp, #0x2d4           @ 0211F522 b5ae
    b        loc_0211EFBA             @ 0211F524 49e5
    .hword   0xACB6              @ 0211F526
    .word    0xA71F734F          @ 0211F528
    .word    0xA5C9D4DD          @ 0211F52C
    .word    0xA4EE7166          @ 0211F530
    .word    0xAF2818C6          @ 0211F534
    .word    0xAF164B0D          @ 0211F538
    .word    0xA3A93257          @ 0211F53C
    .word    0xA4E7321B          @ 0211F540
    .word    0xA61139A1          @ 0211F544
    .word    0xABAF9539          @ 0211F548
    .word    0xAD6FA039          @ 0211F54C
    .word    0xAB81F9DF          @ 0211F550
    .word    0xA57AFA97          @ 0211F554
    .word    0xAEEB5366          @ 0211F558
    .word    0xA09D7A48          @ 0211F55C
    .word    0xA5564345          @ 0211F560
    .word    0xAFC83122          @ 0211F564
    .word    0xA5B4AEB0          @ 0211F568
    .word    0xAD811DEA          @ 0211F56C
    .word    0xA264DD35          @ 0211F570
    .word    0xA16EABCA          @ 0211F574
    .word    0xA302F808          @ 0211F578
    .word    0xADEB18AF          @ 0211F57C
    .word    0xA1EA6876          @ 0211F580
    .word    0xAD391112          @ 0211F584
    .word    0xA9447423          @ 0211F588
    .word    0xA7C0B3FC          @ 0211F58C
    .word    0xAD760D4B          @ 0211F590
    .word    0xAB592134          @ 0211F594
    .word    0xAE122B08          @ 0211F598
    .word    0xAF827AF6          @ 0211F59C
    .word    0xA3EE5EEF          @ 0211F5A0
    .word    0xAF211FD6          @ 0211F5A4
    .word    0xA8AF7130          @ 0211F5A8
    .word    0xA161A118          @ 0211F5AC
    .word    0xA97DF7D4          @ 0211F5B0
    .word    0xA5B2AFBA          @ 0211F5B4
    .word    0xA8D6075A          @ 0211F5B8
    .word    0xAC08D21D          @ 0211F5BC
    .word    0xA8B3A1AE          @ 0211F5C0
    .word    0xAA8E3B51          @ 0211F5C4
    .word    0xA1153A72          @ 0211F5C8
    .word    0xACE4A5E6          @ 0211F5CC
    .word    0xAAF25F4D          @ 0211F5D0
    .word    0xA5E87C9D          @ 0211F5D4
    .word    0xAC2824FF          @ 0211F5D8
    .word    0xA6B7A0AC          @ 0211F5DC
    .word    0xA884B6FF          @ 0211F5E0
    .word    0xA6DFB0F7          @ 0211F5E4
    .word    0xA0E365FE          @ 0211F5E8
    .word    0xA6DE1755          @ 0211F5EC
    .word    0xACE289FE          @ 0211F5F0
    .word    0xA651355E          @ 0211F5F4
    .word    0xA17836AB          @ 0211F5F8
    .word    0xA7E9670F          @ 0211F5FC
    .word    0xA3063B3A          @ 0211F600
    .word    0xA1A73A68          @ 0211F604
    .word    0xA5A7A1FB          @ 0211F608
    .word    0xA5517E93          @ 0211F60C
    .word    0xA531D22B          @ 0211F610
    .word    0xAFB5F72E          @ 0211F614
    .word    0xA865FFD1          @ 0211F618
    .word    0xAB1D35EC          @ 0211F61C
    .word    0xA79136AE          @ 0211F620
    .word    0xA36417B6          @ 0211F624
    .word    0xA451D421          @ 0211F628
    .word    0xA68D5E38          @ 0211F62C
    .word    0xA754AF8A          @ 0211F630
    .word    0xA7740962          @ 0211F634
    .word    0xAAAE7B2C          @ 0211F638
    .word    0xAE6745A4          @ 0211F63C
    .word    0xA28171B6          @ 0211F640
    .word    0xA246CE5E          @ 0211F644
    .word    0xADC3B750          @ 0211F648
    .word    0xA1A88A3B          @ 0211F64C
    .word    0xA063A6AD          @ 0211F650
    .word    0xAA4500DB          @ 0211F654
    .word    0xAC29AD18          @ 0211F658
    .word    0xA2BD00B8          @ 0211F65C
    .word    0xAF4F15DB          @ 0211F660
    .word    0xA7181DD6          @ 0211F664
    .word    0xA752BB62          @ 0211F668
    .word    0xA641B601          @ 0211F66C
    .word    0xA325BAC7          @ 0211F670
    .word    0xAC0069EB          @ 0211F674
    .word    0xAA916190          @ 0211F678
    .word    0xAD4846B2          @ 0211F67C
    .word    0xA75D8F44          @ 0211F680
    .word    0xA6B439C9          @ 0211F684
    .word    0xA0C170BF          @ 0211F688
    .word    0xA829FA32          @ 0211F68C
    .word    0xAA61FCE3          @ 0211F690
    .word    0xA6E40E73          @ 0211F694
    .word    0xAB944CB3          @ 0211F698
    .word    0xA7C3865F          @ 0211F69C
    .word    0xA9A8DDCB          @ 0211F6A0
    .word    0xA4C8C84D          @ 0211F6A4
    .word    0xA4F80053          @ 0211F6A8
    .word    0xA3848CF5          @ 0211F6AC
    .word    0xA6D1966C          @ 0211F6B0
    .word    0xAE90F9CC          @ 0211F6B4
    .word    0xA67C6AC8          @ 0211F6B8
    .word    0xAF8F0B0D          @ 0211F6BC
    .word    0xAA5A714B          @ 0211F6C0
    .word    0xA55C5C81          @ 0211F6C4
    .word    0xA5525622          @ 0211F6C8
    .word    0xA3A07175          @ 0211F6CC
    .word    0xA557AECB          @ 0211F6D0
    .word    0xA1E97E2D          @ 0211F6D4
    .word    0xAA7FB68D          @ 0211F6D8
    .word    0xA52564F0          @ 0211F6DC
    .word    0xAAD0F0F9          @ 0211F6E0
    .hword   0xA48F              @ 0211F6E4
loc_0211F6E6:
    add      r4, sp, #0xf0            @ 0211F6E6 3cac
    adds     r5, r5, r3               @ 0211F6E8 ed18
    adr      r3, #0x3dc               @ 0211F6EA f7a3
    ldrh     r4, [r4, #0x38]          @ 0211F6EC 248f
    adr      r4, #0x3a8               @ 0211F6EE eaa4
    ldrh     r0, [r2, #2]             @ 0211F6F0 5088
    add      r6, sp, #0x2c8           @ 0211F6F2 b2ae
    strb     r6, [r7, #7]             @ 0211F6F4 fe71
    add      r6, sp, #0x2fc           @ 0211F6F6 bfae
    ldr      r5, [r5, #0x5c]          @ 0211F6F8 ed6d
    adr      r1, #0x2c0               @ 0211F6FA b0a1
    movs     r5, #0x52                @ 0211F6FC 5225
    add      r6, sp, #0x3ec           @ 0211F6FE fbae
    ldm      r4, {r0, r3, r4, r5, r7} @ 0211F700 b9cc
    adr      r3, #0x3d8               @ 0211F702 f6a3
    add      r7, sp, #0x1e8           @ 0211F704 7aaf
    add      r5, sp, #0x298           @ 0211F706 a6ad
    add      r3, sp, #0x130           @ 0211F708 4cab
    add      r3, sp, #0x1f8           @ 0211F70A 7eab
    ldrh     r2, [r6, #0xa]           @ 0211F70C 7289
    add      r1, sp, #0x4c            @ 0211F70E 13a9

@ ======================================================================
@ sub_0211F710  [thumb]  addr=0x0211F710 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211F710:
    .thumb
    push     {r2, r4, r5, lr}         @ 0211F710 34b5
    add      r2, sp, #0x98            @ 0211F712 26aa
    vpmin.u8 d10, d29, d17            @ 0211F714 0dffb1aa
    adr      r2, #0x3c4               @ 0211F718 f1a2
    add      r7, sp, #0x39c           @ 0211F71A e7af
    .word    0xA627FA1C          @ 0211F71C
    .word    0xAF560C20          @ 0211F720
    .word    0xA67F3E01          @ 0211F724
    .word    0xAEB659CB          @ 0211F728
    .word    0xA3D25F42          @ 0211F72C
    .word    0xADE88363          @ 0211F730
    .word    0xA45CB1DA          @ 0211F734
    .word    0xADB21486          @ 0211F738
    .word    0xA16C9A76          @ 0211F73C
    .word    0xA2B85963          @ 0211F740
    .word    0xA70D38DF          @ 0211F744
    .word    0xA8A01391          @ 0211F748
    .word    0xA0B291B8          @ 0211F74C
    .word    0xA362368F          @ 0211F750
    .word    0xAC372CB8          @ 0211F754

@ ======================================================================
@ sub_0211F758  [thumb]  addr=0x0211F758 size=0x1C6  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211F758:
    .thumb
    push     {r0, r3, r4, r5, r7, lr} @ 0211F758 b9b5
    add      r6, sp, #0x30            @ 0211F75A 0cae
    lsls     r2, r5, #0x1c            @ 0211F75C 2a07
    adr      r3, #0x268               @ 0211F75E 9aa3
    stm      r3!, {r0, r1, r2, r5, r7} @ 0211F760 a7c3
    stm      r7!, {r2, r3, r6}        @ 0211F762 4cc7
    bge.w    loc_02098164             @ 0211F764 b8f6fea4
    strh     r2, [r0, r5]             @ 0211F768 4253
    stm      r0!, {r2, r3, r5}        @ 0211F76A 2cc0
    add      r4, sp, #0x3d0           @ 0211F76C f4ac
    add      r7, sp, #0x1b0           @ 0211F76E 6caf
    lsrs     r5, r0, #0x16            @ 0211F770 850d
    ldm      r7, {r1, r2, r4, r5, r7} @ 0211F772 b6cf
    ldrb     r4, [r4, #0x11]          @ 0211F774 647c
    adr      r0, #0x378               @ 0211F776 dea0
    cbz      r3, #0x211f7de           @ 0211F778 8bb3
    adr      r1, #0xb8                @ 0211F77A 2ea1
    str      r3, [r0, #4]             @ 0211F77C 4360
    adr      r4, #0x38c               @ 0211F77E e3a4
    ldrh     r1, [r2, #4]             @ 0211F780 9188
    adr      r4, #0x2d8               @ 0211F782 b6a4
    ldr      r0, [pc, #0x16c]         @ 0211F784 5b48
    ldm      r5!, {r0, r2, r3}        @ 0211F786 0dcd
    udf      #0x9d                    @ 0211F788 9dde
    adr      r3, #0x23c               @ 0211F78A 8fa3
    add      r5, sp, #0x8c            @ 0211F78C 23ad
    add      r7, sp, #0xcc            @ 0211F78E 33af
    strh     r0, [r3, #2]             @ 0211F790 5880
    stm      r3!, {r2, r3, r6}        @ 0211F792 4cc3
    lsrs     r6, r7, #7               @ 0211F794 fe09
    adr      r1, #0x260               @ 0211F796 98a1
    strb     r6, [r0, #0x10]          @ 0211F798 0674
    stm      r5!, {r0, r4, r6}        @ 0211F79A 51c5
loc_0211F79C:
    stm      r4!, {r4, r6, r7}        @ 0211F79C d0c4
    add      r2, sp, #4               @ 0211F79E 01aa
    lsrs     r2, r6, #8               @ 0211F7A0 320a
    ldm      r6!, {r1, r3, r4, r7}    @ 0211F7A2 9ace
    bmi      loc_0211F6E6             @ 0211F7A4 9fd4
    add      r0, sp, #0x34c           @ 0211F7A6 d3a8
    ldr      r3, [sp, #0x5c]          @ 0211F7A8 179b
    stm      r5!, {r1, r2, r4, r5}    @ 0211F7AA 36c5
    movs     r7, #0x85                @ 0211F7AC 8527
    add      r3, sp, #0xc4            @ 0211F7AE 31ab
    .word    0xAD26F7B5          @ 0211F7B0
    .word    0xCB707812          @ 0211F7B4
    .word    0xA1C168D4          @ 0211F7B8
    .word    0xC3325BB1          @ 0211F7BC
    .word    0xA81CAAEE          @ 0211F7C0
    .word    0xC7E87797          @ 0211F7C4
loc_0211F7C8:
    cmp      r6, #0xf9                @ 0211F7C8 f92e
    adr      r4, #0x10                @ 0211F7CA 04a4
    sub      sp, #0x1bc               @ 0211F7CC efb0
    ldm      r2, {r0, r2, r5, r6, r7} @ 0211F7CE e5ca
    ldrh     r5, [r7, #0x30]          @ 0211F7D0 3d8e
    adr      r3, #0x10c               @ 0211F7D2 43a3
    adds     r1, #0x5b                @ 0211F7D4 5b31
    ldm      r4!, {r0, r1, r3, r6, r7} @ 0211F7D6 cbcc
    cbz      r6, #0x211f834           @ 0211F7D8 66b3
    add      r2, sp, #0x2ac           @ 0211F7DA abaa
    strb     r3, [r1, r0]             @ 0211F7DC 0b54
    stm      r7!, {r1, r3, r5}        @ 0211F7DE 2ac7
    strb     r4, [r7, #4]             @ 0211F7E0 3c71
    adr      r2, #0x24                @ 0211F7E2 09a2
    str      r3, [sp, #0x2b8]         @ 0211F7E4 ae93
    stm      r4!, {r1, r2, r3, r4, r5, r7} @ 0211F7E6 bec4
    adds     r3, #0xd8                @ 0211F7E8 d833
    adr      r4, #0x2a8               @ 0211F7EA aaa4
    str      r7, [sp, #0xb0]          @ 0211F7EC 2c97
    stm      r1!, {r1, r4, r7}        @ 0211F7EE 92c1
    ldr      r6, [sp, #0x344]         @ 0211F7F0 d19e
    adr      r7, #0x1e4               @ 0211F7F2 79a7
    ldm      r0, {r0, r1, r2, r3, r4, r7} @ 0211F7F4 9fc8
    stm      r7!, {r0, r1, r2, r7}    @ 0211F7F6 87c7
    ldrh     r1, [r3, r6]             @ 0211F7F8 995b
    add      r7, sp, #0x29c           @ 0211F7FA a7af
    lsls     r5, r3, #0xe             @ 0211F7FC 9d03
    add      r7, sp, #0x128           @ 0211F7FE 4aaf
    lsls     r2, r0, #0x19            @ 0211F800 4206
    add      r5, sp, #0x3f8           @ 0211F802 fead
    add      r6, sp, #0x36c           @ 0211F804 dbae
    stm      r5!, {r1, r2, r3, r4, r5, r7} @ 0211F806 bec5
    ldr      r1, [pc, #0x3e4]         @ 0211F808 f949
loc_0211F80A:
    add      r3, sp, #0x164           @ 0211F80A 59ab
    fldmiax  sb, {d12, d13, d14, d15, d16} @ 0211F80C 99ec0bcb
    bgt.w    loc_02066CA4             @ 0211F810 07f748a2
    bge      loc_0211F7C8             @ 0211F814 d8da
    ldm      r1!, {r0, r2, r3, r4, r5, r6} @ 0211F816 7dc9
    str      r3, [r2, #8]             @ 0211F818 9360
loc_0211F81A:
    add      r2, sp, #0x27c           @ 0211F81A 9faa
    adds     r0, r0, #3               @ 0211F81C c01c
    adr      r6, #0x40                @ 0211F81E 10a6
    stc      p6, c12, [sl], {0x58}    @ 0211F820 8aec58c6
    bhi      loc_0211F79C             @ 0211F824 bad8
    add      r6, sp, #0x330           @ 0211F826 ccae
    strb     r4, [r6, #8]             @ 0211F828 3472
    add      r6, sp, #0x280           @ 0211F82A a0ae
    add      r7, sp, #0x1f8           @ 0211F82C 7eaf
    ldm      r1, {r1, r4, r7}         @ 0211F82E 92c9
    b        loc_0211F80A             @ 0211F830 ebe7
    .hword   0xA3B3              @ 0211F832
    .word    0xA7C29754          @ 0211F834
    .word    0xC4E04FF4          @ 0211F838
    .word    0xAEFAAD1C          @ 0211F83C
    .word    0xC87F299F          @ 0211F840
    .word    0xAF375C5C          @ 0211F844
    .word    0xC7139313          @ 0211F848
    .word    0xA06F4C3C          @ 0211F84C
    .word    0xACAD9AC1          @ 0211F850
    .word    0xC9E37750          @ 0211F854
    .word    0xA49008CC          @ 0211F858
    .word    0xC520666A          @ 0211F85C
    .word    0xA2D5D3D4          @ 0211F860
    .word    0xC1AC18A5          @ 0211F864
    .word    0xA71BA226          @ 0211F868
    .word    0xAC5A878C          @ 0211F86C
    .word    0xAE4A87C0          @ 0211F870
    .word    0xA1835186          @ 0211F874
    .word    0xA5701537          @ 0211F878
    .word    0xA4721345          @ 0211F87C
    .word    0xCAD76722          @ 0211F880
    .word    0xA0AE8DB0          @ 0211F884
    .word    0xCFBA36FB          @ 0211F888
    .word    0xA0B6951E          @ 0211F88C
    .word    0xC713B721          @ 0211F890
    .word    0xA856A0B8          @ 0211F894
    .word    0xCF4DFFC1          @ 0211F898
    .word    0xA3C22173          @ 0211F89C
    .word    0xCC792C40          @ 0211F8A0
    .word    0xABA139F2          @ 0211F8A4
    .word    0xC1FAB66D          @ 0211F8A8
    .word    0xA06A9D12          @ 0211F8AC
    .word    0xCF90A9D7          @ 0211F8B0
    .word    0xABE5A155          @ 0211F8B4
    .word    0xC398A15C          @ 0211F8B8
    .word    0xA4E15400          @ 0211F8BC
    .word    0xC54D1129          @ 0211F8C0
    .word    0xAEEC1BBB          @ 0211F8C4
    .word    0xC1BC7D78          @ 0211F8C8
    .word    0xAECA5D95          @ 0211F8CC
    .word    0xCA169EE9          @ 0211F8D0
    .word    0xACD2F216          @ 0211F8D4
    .hword   0xADD2              @ 0211F8D8
loc_0211F8DA:
    add      r5, sp, #0x3dc           @ 0211F8DA f7ad
    ldrb     r1, [r4, #5]             @ 0211F8DC 6179
    adr      r5, #0x178               @ 0211F8DE 5ea5
    ldrb     r1, [r2, #0x16]          @ 0211F8E0 917d
    adr      r1, #0x130               @ 0211F8E2 4ca1
    bvs      loc_0211F932             @ 0211F8E4 25d6
    add      r7, sp, #0x250           @ 0211F8E6 94af
    cbnz     r2, #0x211f92a           @ 0211F8E8 fab9
    ldm      r5, {r1, r3, r5, r6, r7} @ 0211F8EA eacd
    b        loc_0211FF7E             @ 0211F8EC 47e3
    .hword   0x0C7D              @ 0211F8EE
    .word    0xB0B69EF7          @ 0211F8F0
    .word    0xAE7E32E0          @ 0211F8F4
    .word    0x188A7C7B          @ 0211F8F8
    .word    0x3B5CFB50          @ 0211F8FC
    .word    0xA05C3B96          @ 0211F900
    .word    0xBCFF49DC          @ 0211F904
    .word    0xB0A0F16B          @ 0211F908
    .word    0xBD04B774          @ 0211F90C
    .word    0xB49E7B8C          @ 0211F910
    .word    0xB9C98584          @ 0211F914
    .word    0xB2BC1E3C          @ 0211F918
    .hword   0xB468              @ 0211F91C

@ ======================================================================
@ sub_0211F91E  [thumb]  addr=0x0211F91E size=0xEC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211F91E:
    .thumb
    push     {r1, r4, r6, r7, lr}     @ 0211F91E d2b5
    .word    0xBDEAFAEA          @ 0211F920
    .word    0xBCFD9FAF          @ 0211F924
    .word    0xBB0CDFD6          @ 0211F928
    .word    0xB2EBBD14          @ 0211F92C
    .hword   0xBEF8              @ 0211F930
loc_0211F932:
    uxth     r7, r4                   @ 0211F932 a7b2
    lsls     r2, r7, #1               @ 0211F934 7a00
    .hword   0xB800              @ 0211F936
    .word    0xB3145D38          @ 0211F938
    .word    0xBD8F86C7          @ 0211F93C
    .word    0xB6DC2072          @ 0211F940
    .word    0xBDFAED39          @ 0211F944
    .word    0xBE0F7DAF          @ 0211F948
    .word    0xB3101EE4          @ 0211F94C
    .word    0xB1EFD537          @ 0211F950
    .word    0xB770DCCC          @ 0211F954
    .word    0xB7491D92          @ 0211F958
    .word    0xBB10DA89          @ 0211F95C
    .word    0xBC156B14          @ 0211F960
    .word    0xBA3EFE38          @ 0211F964
    .word    0xBAF77978          @ 0211F968
    .word    0xB10822C5          @ 0211F96C
    .word    0xB46FC506          @ 0211F970
    .word    0xB613ACA1          @ 0211F974
    .word    0xBFB60BE3          @ 0211F978
    .word    0xB61ECC62          @ 0211F97C
    .word    0xB47171A5          @ 0211F980
    .word    0xB32DE001          @ 0211F984
    .word    0xBF31FE42          @ 0211F988
    .word    0xBBA1DF20          @ 0211F98C
    .word    0xB85F9043          @ 0211F990
    .word    0xB3CF5C22          @ 0211F994
    .word    0xB2A61A8E          @ 0211F998
    .word    0xBB26A5A2          @ 0211F99C
    .word    0xB22AB956          @ 0211F9A0
    .word    0xBECB957C          @ 0211F9A4
    .word    0xBB672F39          @ 0211F9A8
    .word    0xB0BC0514          @ 0211F9AC
    .word    0xBE2D74DF          @ 0211F9B0
    .word    0xB4E9701E          @ 0211F9B4
    .word    0xB85415FA          @ 0211F9B8
    .word    0xBBE23C16          @ 0211F9BC
    .word    0xB094E7AA          @ 0211F9C0
    .word    0xBCD388B0          @ 0211F9C4
    .word    0xBA273E68          @ 0211F9C8
    .word    0xB4EF1DC2          @ 0211F9CC
    .word    0xB152B44F          @ 0211F9D0
    .word    0xBA125BAD          @ 0211F9D4
    .word    0xB4644D29          @ 0211F9D8
    .word    0xBFD05757          @ 0211F9DC
    .word    0xB2F947E6          @ 0211F9E0
    .word    0xBCC0072D          @ 0211F9E4
    .word    0xB2B48647          @ 0211F9E8
loc_0211F9EC:
    strh     r1, [r5, r1]             @ 0211F9EC 6952
    cbnz     r6, #0x211fa12           @ 0211F9EE 86b9
    ldr      r0, [pc, #0x204]         @ 0211F9F0 8148
    pop      {r0, r1, r3, r4, r6, r7} @ 0211F9F2 dbbc
    adr      r5, #0x114               @ 0211F9F4 45a5
    pop      {r4, r5, r7}             @ 0211F9F6 b0bc
    b        loc_0211FCAC             @ 0211F9F8 58e1
    .hword   0xB977              @ 0211F9FA
    .word    0xBFF7E20F          @ 0211F9FC
    .word    0xB483EB97          @ 0211FA00
    .word    0xB1A11088          @ 0211FA04
    .hword   0x91E0              @ 0211FA08

@ ======================================================================
@ bios_0211FA0A  [thumb]  addr=0x0211FA0A size=0x20  category=bios
@   - BIOS calls: swi_1C, swi_8F
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
bios_0211FA0A:
    .thumb
    push     {r1, r3, r4, r7, lr}     @ 0211FA0A 9ab5
    stm      r6!, {r2, r3, r5, r6, r7} @ 0211FA0C ecc6
    pop      {r0, r2, r3, r5, r6}     @ 0211FA0E 6dbc
    svc      #0x8f                    @ 0211FA10 8fdf | BIOS swi_8F
    rev16    r2, r1                   @ 0211FA12 4aba
    svc      #0x1c                    @ 0211FA14 1cdf | BIOS swi_1C
    cbz      r0, #0x211fa96           @ 0211FA16 f0b3
    ldr      r5, [r5, #0x28]          @ 0211FA18 ad6a
    itett    ge                       @ 0211FA1A a9bf
    b.w      #0x2388348               @ 0211FA1C 68f294bc
    .word    0xBD1D4909          @ 0211FA20
    .word    0xBA9B6B33          @ 0211FA24
    .hword   0x9190              @ 0211FA28

@ ======================================================================
@ sub_0211FA2A  [thumb]  addr=0x0211FA2A size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FA2A:
    .thumb
    push     {r0, r1, r2, r3, r7, lr} @ 0211FA2A 8fb5
    .word    0xB34EB77D          @ 0211FA2C
    .word    0xBA11F734          @ 0211FA30
    .hword   0x302F              @ 0211FA34

@ ======================================================================
@ sub_0211FA36  [thumb]  addr=0x0211FA36 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FA36:
    .thumb
    push     {r6, r7, lr}             @ 0211FA36 c0b5
    ldr      r5, [r7, #0x58]          @ 0211FA38 bd6d
    bkpt     #0xec                    @ 0211FA3A ecbe
    .word    0xBBA11C17          @ 0211FA3C
    .word    0xBAF3AD60          @ 0211FA40
    .word    0xB337B35E          @ 0211FA44
    .word    0xB2D84681          @ 0211FA48
    .word    0xBCA3EE55          @ 0211FA4C
    .hword   0x03BD              @ 0211FA50

@ ======================================================================
@ sub_0211FA52  [thumb]  addr=0x0211FA52 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FA52:
    .thumb
    push     {r0, r1, r3, r4, r7, lr} @ 0211FA52 9bb5
    ldr      r5, [sp, #0x1a8]         @ 0211FA54 6a9d
    itt      al                       @ 0211FA56 e4bf
    ldr      r7, [r1, #0x54]          @ 0211FA58 4f6d
    pop      {r0, r2, r3, r4, r6, r7} @ 0211FA5A ddbc
    add      r4, sp, #0x33c           @ 0211FA5C cfac
    cbz      r0, #0x211fab2           @ 0211FA5E 40b3
    asrs     r0, r2, #0x1c            @ 0211FA60 1017
    cbz      r4, #0x211fa70           @ 0211FA62 2cb1
    strh     r1, [r4, #0x16]          @ 0211FA64 e182
    .hword   0xB67D              @ 0211FA66
    .word    0xB3C4172D          @ 0211FA68
    .word    0xBEE6C1E4          @ 0211FA6C
    .hword   0xB14A              @ 0211FA70

@ ======================================================================
@ sub_0211FA72  [thumb]  addr=0x0211FA72 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FA72:
    .thumb
    push     {r0, r1, r3, r4, lr}     @ 0211FA72 1bb5
    str      r0, [sp, #0x224]         @ 0211FA74 8990
    bkpt     #0xe0                    @ 0211FA76 e0be
    .word    0xB62B7E90          @ 0211FA78
    .word    0xB87F0930          @ 0211FA7C
    .word    0xBDD84651          @ 0211FA80
    .word    0xB44EBF36          @ 0211FA84
    .word    0xBC6A7CB9          @ 0211FA88
    .word    0xB4DA6675          @ 0211FA8C
    .word    0xBED06269          @ 0211FA90
    .word    0xBA146F61          @ 0211FA94
    .word    0xB038F13B          @ 0211FA98
    .hword   0x5339              @ 0211FA9C

@ ======================================================================
@ sub_0211FA9E  [thumb]  addr=0x0211FA9E size=0x32  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FA9E:
    .thumb
    push     {r0, r1, r3, r4, r5, r7, lr} @ 0211FA9E bbb5
    bhi      loc_0211F9EC             @ 0211FAA0 a4d8
    cbz      r6, #0x211fb24           @ 0211FAA2 feb3
    ldm      r5!, {r4, r6}            @ 0211FAA4 50cd
    rev      r0, r7                   @ 0211FAA6 38ba
    b        loc_0211F4F2             @ 0211FAA8 23e5
    .hword   0xB84F              @ 0211FAAA
    .word    0xBE311301          @ 0211FAAC
    .word    0xBFE182CB          @ 0211FAB0
    .word    0xBF4357FC          @ 0211FAB4
    .word    0xB8E5D970          @ 0211FAB8
    .word    0xB0532755          @ 0211FABC
    .word    0xB9D3B339          @ 0211FAC0
    .word    0xBB162C7F          @ 0211FAC4
    .word    0xBBCF09DB          @ 0211FAC8
    .word    0xB29CE7B5          @ 0211FACC

@ ======================================================================
@ sub_0211FAD0  [thumb]  addr=0x0211FAD0 size=0x2A  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FAD0:
    .thumb
    push     {r0, r4, r5, lr}         @ 0211FAD0 31b5
    pop      {r0, r1, r4, r6, r7, pc} @ 0211FAD2 d3bd
    .word    0xB813B21C          @ 0211FAD4
    .word    0xBA2E7DA2          @ 0211FAD8
    .word    0xB3CDE794          @ 0211FADC
    .word    0xB82D6A8E          @ 0211FAE0
    .word    0xB97FAE59          @ 0211FAE4
    .word    0xB22D690F          @ 0211FAE8
    .word    0xB3750C12          @ 0211FAEC
    .word    0xBCF8D858          @ 0211FAF0
    .word    0xB248E338          @ 0211FAF4
    .hword   0x9D12              @ 0211FAF8

@ ======================================================================
@ sub_0211FAFA  [thumb]  addr=0x0211FAFA size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FAFA:
    .thumb
    push     {r0, r1, r3, r4, r5, r6, r7, lr} @ 0211FAFA fbb5
    str      r4, [r3, #0x2c]          @ 0211FAFC dc62
    sub      sp, #0x94                @ 0211FAFE a5b0
    adds     r0, #0x7a                @ 0211FB00 7a30
    pop      {r1, r2, r3, r5, pc}     @ 0211FB02 2ebd
    .word    0xB4C470DF          @ 0211FB04
    .word    0xBA3D5BE5          @ 0211FB08
    .word    0xB162AC6B          @ 0211FB0C
    .word    0xB06EFDB9          @ 0211FB10
    .word    0xB0C74197          @ 0211FB14
    .word    0xB7F2E640          @ 0211FB18
    .word    0xB1F0F5B5          @ 0211FB1C
    .word    0xB87A8EEE          @ 0211FB20
    .word    0xB06167AA          @ 0211FB24
    .hword   0xD3D2              @ 0211FB28

@ ======================================================================
@ sub_0211FB2A  [thumb]  addr=0x0211FB2A size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FB2A:
    .thumb
    push     {r1, r6, r7, lr}         @ 0211FB2A c2b5
    pop      {r0, r2, r3, r4, r6}     @ 0211FB2C 5dbc
    cbz      r5, #0x211fbb0           @ 0211FB2E fdb3
    str      r5, [r4, #0x2c]          @ 0211FB30 e562
    sub      sp, #0x28                @ 0211FB32 8ab0
    adds     r0, #0xce                @ 0211FB34 ce30
    cbz      r1, #0x211fba6           @ 0211FB36 b1b3
    adds     r7, r1, #7               @ 0211FB38 cf1d
    .hword   0xB730              @ 0211FB3A
    .word    0xB2528D23          @ 0211FB3C
    .word    0xBF0BECDF          @ 0211FB40
    .word    0xBE3A248C          @ 0211FB44
    .word    0xBFF34E2D          @ 0211FB48
    .word    0xBB24F6B7          @ 0211FB4C
    .word    0xB6347FB5          @ 0211FB50
    .word    0xBB2A5888          @ 0211FB54
    .word    0xBAF5A879          @ 0211FB58
    .word    0xBBCDE624          @ 0211FB5C
    .word    0xB00E5DD5          @ 0211FB60
    .word    0xB1D2865A          @ 0211FB64
    .word    0xB962604D          @ 0211FB68
    .word    0xBC8C18F8          @ 0211FB6C
    .word    0xBFFE73BF          @ 0211FB70
    .word    0xB3E9240B          @ 0211FB74
    .word    0xBBD0D4EF          @ 0211FB78
    .word    0xB153AF03          @ 0211FB7C
    .word    0xB679E732          @ 0211FB80
    .word    0xB282B9CE          @ 0211FB84
    .word    0xB71BDB8D          @ 0211FB88
    .word    0xB6C3B9B0          @ 0211FB8C
    .word    0xBEEB9009          @ 0211FB90
    .word    0xB11483CD          @ 0211FB94
    .word    0xB1D2BD69          @ 0211FB98
    .word    0xB2FE778E          @ 0211FB9C
    .word    0xB7FDA1CD          @ 0211FBA0
    .hword   0xD9DE              @ 0211FBA4

@ ======================================================================
@ sub_0211FBA6  [thumb]  addr=0x0211FBA6 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FBA6:
    .thumb
    push     {r0, r2, r4, r6, lr}     @ 0211FBA6 55b5
    str      r7, [sp, #0x20]          @ 0211FBA8 0897
    bkpt     #0x16                    @ 0211FBAA 16be
    .word    0xBD92A7EF          @ 0211FBAC
    .word    0xB00CAD72          @ 0211FBB0
    .hword   0x9383              @ 0211FBB4

@ ======================================================================
@ sub_0211FBB6  [thumb]  addr=0x0211FBB6 size=0x22  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FBB6:
    .thumb
    push     {r0, r1, r2, r4, r5, r6, r7, lr} @ 0211FBB6 f7b5
    ldrh     r6, [r7, r3]             @ 0211FBB8 fe5a
    pop      {r0, r1, r2, r3, r4, r5, pc} @ 0211FBBA 3fbd
    .word    0xB9DF2FB0          @ 0211FBBC
    .word    0xBF7EB190          @ 0211FBC0
    .word    0xBCEE98F3          @ 0211FBC4
    .word    0xBA156034          @ 0211FBC8
    .word    0xB2EFB656          @ 0211FBCC
    .word    0xB3EA5DA5          @ 0211FBD0
    .word    0xBAB17196          @ 0211FBD4

@ ======================================================================
@ sub_0211FBD8  [thumb]  addr=0x0211FBD8 size=0x12  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FBD8:
    .thumb
    push     {r3, r4, r5, r6, lr}     @ 0211FBD8 78b5
    push     {r0, r4}                 @ 0211FBDA 11b4
    tst      r6, r1                   @ 0211FBDC 0e42
    cbz      r3, #0x211fc00           @ 0211FBDE 7bb1
    strb     r1, [r7, #2]             @ 0211FBE0 b970
    iteee    al                       @ 0211FBE2 efbf
    str      r0, [sp, #0x2d0]         @ 0211FBE4 b490
    .hword   0xB81D              @ 0211FBE6
    .hword   0x9C4D              @ 0211FBE8

@ ======================================================================
@ sub_0211FBEA  [thumb]  addr=0x0211FBEA size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FBEA:
    .thumb
    push     {r0, r1, lr}             @ 0211FBEA 03b5
    lsrs     r5, r0, #5               @ 0211FBEC 4509
    .hword   0xB70B              @ 0211FBEE
    .word    0xBB28A391          @ 0211FBF0
    .word    0xB16DA88C          @ 0211FBF4
    .word    0xB2966111          @ 0211FBF8
    .word    0xBDEC8957          @ 0211FBFC
    .word    0xB2763E9B          @ 0211FC00
    .word    0xB366AADD          @ 0211FC04
    .word    0xB2602921          @ 0211FC08
    .word    0xB9FA4E7F          @ 0211FC0C
    .word    0xB227C9AF          @ 0211FC10
    .word    0xB4744023          @ 0211FC14
    .word    0xB4A2CB78          @ 0211FC18
    .word    0xB4C2BF01          @ 0211FC1C
    .word    0xB409306D          @ 0211FC20
    .word    0xBC813517          @ 0211FC24
    .word    0xB160582F          @ 0211FC28
    .word    0xBD6D3FD3          @ 0211FC2C
    .word    0xB07288C8          @ 0211FC30
    .word    0xBF285096          @ 0211FC34
    .word    0xB19E9170          @ 0211FC38
    .hword   0x1967              @ 0211FC3C

@ ======================================================================
@ thunk_0211FC3E  [thumb]  addr=0x0211FC3E size=0x28  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0211FC3E:
    .thumb
    push     {r1, r3, r7, lr}         @ 0211FC3E 8ab5
    b        loc_0211F81A             @ 0211FC40 ebe5
    .hword   0xB9A6              @ 0211FC42
    .word    0xB6686429          @ 0211FC44
    .word    0xB6BFB9D4          @ 0211FC48
    .word    0xB4F4DA81          @ 0211FC4C
    .word    0xB8210912          @ 0211FC50
    .word    0xB3A7E455          @ 0211FC54
    .word    0xB18554F5          @ 0211FC58
    .word    0xB860E3D8          @ 0211FC5C
    .word    0xB33D1883          @ 0211FC60
    .hword   0x0551              @ 0211FC64

@ ======================================================================
@ sub_0211FC66  [thumb]  addr=0x0211FC66 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FC66:
    .thumb
    push     {r0, r1, r5, r6, lr}     @ 0211FC66 63b5
    lsls     r3, r3, #0x14            @ 0211FC68 1b05
    .hword   0xB67C              @ 0211FC6A
    .word    0xB3ACA36D          @ 0211FC6C
    .word    0xB9D7556D          @ 0211FC70
    .word    0xB3327725          @ 0211FC74
    .word    0xB11B5408          @ 0211FC78
    .word    0xB19AD573          @ 0211FC7C
    .word    0xB2EDB2B8          @ 0211FC80
    .word    0xB327D2C1          @ 0211FC84
    .word    0xB70F2434          @ 0211FC88
    .word    0xB68307B6          @ 0211FC8C
    .word    0xB1F81973          @ 0211FC90
    .word    0xB066178C          @ 0211FC94
    .word    0xB90F8929          @ 0211FC98
    .word    0xBA7C23D1          @ 0211FC9C
    .word    0xB35EC5F5          @ 0211FCA0
    .word    0xB9CE1A9A          @ 0211FCA4
    .word    0xBBEFF0E1          @ 0211FCA8
loc_0211FCAC:
    cmp      r6, r0                   @ 0211FCAC 8642

@ ======================================================================
@ thunk_0211FCAE  [thumb]  addr=0x0211FCAE size=0x38  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0211FCAE:
    .thumb
    push     {r0, r1, r2, r7, lr}     @ 0211FCAE 87b5
    b        loc_0211F8DA             @ 0211FCB0 13e6
    .hword   0xB11F              @ 0211FCB2
    .word    0xB9AE7F1D          @ 0211FCB4
    .word    0xB6196014          @ 0211FCB8
    .word    0xBA0CA948          @ 0211FCBC
    .word    0xB1DEEDA1          @ 0211FCC0
    .word    0xB3360E39          @ 0211FCC4
    .word    0xBC7B5354          @ 0211FCC8
    .word    0xB702F7CA          @ 0211FCCC
    .word    0xB0A3713D          @ 0211FCD0
    .word    0xBB8F7F43          @ 0211FCD4
    .word    0xB6D8AD57          @ 0211FCD8
    .word    0xBA97F836          @ 0211FCDC
    .word    0xBED8259F          @ 0211FCE0
    .hword   0x1A4C              @ 0211FCE4

@ ======================================================================
@ sub_0211FCE6  [thumb]  addr=0x0211FCE6 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FCE6:
    .thumb
    push     {r0, r1, r2, r4, r5, lr} @ 0211FCE6 37b5
    adr      r0, #0x16c               @ 0211FCE8 5ba0
    .hword   0xB6C0              @ 0211FCEA
    .word    0xB0E8B88F          @ 0211FCEC
    .word    0xB19C8964          @ 0211FCF0
    .word    0xB6A51D7D          @ 0211FCF4
    .word    0xBF401574          @ 0211FCF8
    .word    0xBA31C44B          @ 0211FCFC
    .word    0xBEAAE310          @ 0211FD00
    .word    0xBD3A2D1E          @ 0211FD04
    .word    0xBE935603          @ 0211FD08
    .word    0xB22ACF99          @ 0211FD0C
    .word    0xBE9B6AB6          @ 0211FD10
    .hword   0xE8AE              @ 0211FD14

@ ======================================================================
@ sub_0211FD16  [thumb]  addr=0x0211FD16 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FD16:
    .thumb
    push     {r1, r3, r4, r6, r7, lr} @ 0211FD16 dab5
    subs     r1, #0xa4                @ 0211FD18 a439
    push     {r0, r1, r2, r3, r5, r6, r7} @ 0211FD1A efb4
    .word    0xBA11B73D          @ 0211FD1C
    .word    0xB1891976          @ 0211FD20
    .word    0xB698BA65          @ 0211FD24
    .word    0xB792817E          @ 0211FD28
    .word    0xB271E4A7          @ 0211FD2C
    .hword   0x516C              @ 0211FD30

@ ======================================================================
@ sub_0211FD32  [thumb]  addr=0x0211FD32 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FD32:
    .thumb
    push     {r2, r4, r5, r6, lr}     @ 0211FD32 74b5
    bvs      loc_0211FDF6             @ 0211FD34 5fd6
    .hword   0xB84E              @ 0211FD36
    .word    0xBEF93746          @ 0211FD38
    .word    0xB44E926F          @ 0211FD3C
    .word    0xB0BC9E2A          @ 0211FD40
    .word    0xB80113BF          @ 0211FD44
    .word    0xBE11369F          @ 0211FD48
    .word    0xBE0E7E0E          @ 0211FD4C
    .word    0xB1DDD8F4          @ 0211FD50
    .hword   0x6611              @ 0211FD54

@ ======================================================================
@ sub_0211FD56  [thumb]  addr=0x0211FD56 size=0x1A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FD56:
    .thumb
    push     {r1, r3, r4, lr}         @ 0211FD56 1ab5
    ldr      r4, [pc, #0xd4]          @ 0211FD58 354c
    cbz      r2, #0x211fdb6           @ 0211FD5A 62b3
    strh     r0, [r7, #0x1e]          @ 0211FD5C f883
    cbnz     r1, #0x211fdba           @ 0211FD5E 61bb
    ldr      r3, [sp, #0x340]         @ 0211FD60 d09b
    add      sp, #0x78                @ 0211FD62 1eb0
    add      r1, sp, #0x20            @ 0211FD64 08a9
    cbz      r2, #0x211fd6a           @ 0211FD66 02b1
    ldrh     r6, [r5, r6]             @ 0211FD68 ae5b
    cbnz     r7, #0x211fda8           @ 0211FD6A efb9
    lsrs     r6, r2, #0x11            @ 0211FD6C 560c
    push     {r0, r1, r2, r3, r5}     @ 0211FD6E 2fb4

@ ======================================================================
@ sub_0211FD70  [thumb]  addr=0x0211FD70 size=0x22  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FD70:
    .thumb
    push     {r1, r2, r6, r7, lr}     @ 0211FD70 c6b5
    uxtb     r4, r3                   @ 0211FD72 dcb2
    ldr      r7, [sp, #0x148]         @ 0211FD74 529f
    itt      mi                       @ 0211FD76 44bf
    movs     r1, #0xab                @ 0211FD78 ab21
    cbnz     r7, #0x211fda2           @ 0211FD7A 97b9
    ldr      r7, [r4, #0x48]          @ 0211FD7C a76c
    .hword   0xB6D8              @ 0211FD7E
    .word    0xBBF53763          @ 0211FD80
    .word    0xBAD3EB86          @ 0211FD84
    .word    0xB936B109          @ 0211FD88
    .word    0xBF1C63AA          @ 0211FD8C
    .hword   0x4238              @ 0211FD90

@ ======================================================================
@ sub_0211FD92  [thumb]  addr=0x0211FD92 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FD92:
    .thumb
    push     {r0, r1, r3, r4, lr}     @ 0211FD92 1bb5
    subs     r2, #0x25                @ 0211FD94 253a

@ ======================================================================
@ sub_0211FD96  [thumb]  addr=0x0211FD96 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0211FE88
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FD96:
    .thumb
    push     {lr}                     @ 0211FD96 00b5
    adds     r3, #0xf                 @ 0211FD98 0f33
    sxtb     r0, r4                   @ 0211FD9A 60b2
    movs     r7, #0x19                @ 0211FD9C 1927
    .hword   0xB8B4              @ 0211FD9E
    .word    0xB689E79C          @ 0211FDA0
    .word    0xB2E72583          @ 0211FDA4
loc_0211FDA8:
    lsls     r5, r3, #2               @ 0211FDA8 9d00
    push     {r0, r2, r5}             @ 0211FDAA 25b4
    subs     r5, #0x25                @ 0211FDAC 253d
    ittee    ge                       @ 0211FDAE a7bf
    ble      sub_0211FE88             @ 0211FDB0 6add
    push     {r0, r6}                 @ 0211FDB2 41b4
    cmp      r0, #0x60                @ 0211FDB4 6028
    cbnz     r3, #0x211fe12           @ 0211FDB6 63bb
    lsrs     r6, r2, #0x1f            @ 0211FDB8 d60f
    .hword   0xB78B              @ 0211FDBA
    .word    0xB0EAC62D          @ 0211FDBC
    .word    0xBB86BA1A          @ 0211FDC0
    .word    0xBBCB4A65          @ 0211FDC4
    .word    0xB8F32468          @ 0211FDC8
    .word    0xB42B7D24          @ 0211FDCC
    .word    0xBB2B9F17          @ 0211FDD0
    .word    0xB2BE3126          @ 0211FDD4
    .hword   0x78F8              @ 0211FDD8

@ ======================================================================
@ sub_0211FDDA  [thumb]  addr=0x0211FDDA size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FDDA:
    .thumb
    push     {r2, r3, r5, r7, lr}     @ 0211FDDA acb5
    ldrb     r1, [r1, #7]             @ 0211FDDC c979
    push     {r2, r3, r4, r5}         @ 0211FDDE 3cb4
    ldr      r4, [sp, #0xac]          @ 0211FDE0 2b9c
    pop      {r0, r1, r2}             @ 0211FDE2 07bc
    b.w      #0x21d1796               @ 0211FDE4 b1f0d7bc
    .word    0xB045E99C          @ 0211FDE8
    .word    0xB148ED9D          @ 0211FDEC
    .word    0xBDAFAE96          @ 0211FDF0
    .word    0xB86FD06B          @ 0211FDF4
    .word    0xB6721268          @ 0211FDF8
    .word    0xB48E1322          @ 0211FDFC
    .word    0xB75F919B          @ 0211FE00
    .word    0xBD60371D          @ 0211FE04
    .word    0xBCD2E92E          @ 0211FE08
    .word    0xB4A7709F          @ 0211FE0C
    .word    0xB3D0F4BC          @ 0211FE10
    .word    0xBD729855          @ 0211FE14
    .word    0xBF45E7A4          @ 0211FE18
    .word    0xBA2DB8FF          @ 0211FE1C
    .word    0xB0470BF5          @ 0211FE20
    .word    0xB2B1D965          @ 0211FE24
    .word    0xB92A9D69          @ 0211FE28
    .hword   0x0952              @ 0211FE2C

@ ======================================================================
@ sub_0211FE2E  [thumb]  addr=0x0211FE2E size=0x1E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FE2E:
    .thumb
    push     {r1, r3, r4, r5, r7, lr} @ 0211FE2E bab5
    str      r3, [r7, #0x64]          @ 0211FE30 7b66
    uxtb     r4, r3                   @ 0211FE32 dcb2
    lsls     r6, r3, #0x1d            @ 0211FE34 5e07
    .hword   0xB69A              @ 0211FE36
    .word    0xB37A42D5          @ 0211FE38
    .word    0xBE28AE40          @ 0211FE3C
    .word    0xB9BE3A00          @ 0211FE40
    .word    0xBD53C298          @ 0211FE44
    .word    0x9DCACDFD          @ 0211FE48

@ ======================================================================
@ sub_0211FE4C  [thumb]  addr=0x0211FE4C size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FE4C:
    .thumb
    push     {r0, r4, lr}             @ 0211FE4C 11b5
    str      r7, [sp, #0x258]         @ 0211FE4E 9697
    bgt      loc_0211FF1A             @ 0211FE50 63dc
    ldr      r4, [sp, #0x128]         @ 0211FE52 4a9c
    ldrb     r3, [r1, #2]             @ 0211FE54 8b78
    str      r2, [sp, #0x158]         @ 0211FE56 5692
    bmi      loc_0211FDA8             @ 0211FE58 a6d4
    ldr      r3, [sp, #0x388]         @ 0211FE5A e29b
    str      r6, [sp, #0x214]         @ 0211FE5C 8596
    str      r3, [sp, #0xfc]          @ 0211FE5E 3f93
    lsls     r4, r1, #0xf             @ 0211FE60 cc03
    ldr      r6, [sp, #0x288]         @ 0211FE62 a29e
    lsls     r4, r1, #2               @ 0211FE64 8c00
    str      r4, [sp, #0x18c]         @ 0211FE66 6394
    b.w      #0x2c32c0e               @ 0211FE68 12f3d19e
    .word    0x92A84811          @ 0211FE6C
    .word    0x9FF58D79          @ 0211FE70
    .word    0x9141DCB8          @ 0211FE74
    .word    0x9818FBA5          @ 0211FE78
    .word    0x95AC4889          @ 0211FE7C
    .word    0x93ADFD97          @ 0211FE80
    .word    0x9A7CB7AC          @ 0211FE84

@ ======================================================================
@ sub_0211FE88  [thumb]  addr=0x0211FE88 size=0x66  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211FE88:
    .thumb
    lsls     r3, r0, #0x14            @ 0211FE88 0305
    str      r2, [sp, #0x270]         @ 0211FE8A 9c92
    str      r1, [r4, #0x64]          @ 0211FE8C 6166
    str      r5, [sp, #0x2a4]         @ 0211FE8E a995
    asrs     r1, r4, #0x10            @ 0211FE90 2114
    ldr      r4, [sp, #0xdc]          @ 0211FE92 379c
    lsls     r3, r5, #0xc             @ 0211FE94 2b03
    str      r5, [sp, #0x5c]          @ 0211FE96 1795
    strb     r7, [r6, #0x15]          @ 0211FE98 7775
    ldr      r3, [sp, #0x264]         @ 0211FE9A 999b
    asrs     r0, r3, #0x1b            @ 0211FE9C d816
    ldr      r6, [sp, #0x31c]         @ 0211FE9E c79e
    b        loc_0211FF12             @ 0211FEA0 37e0
    .hword   0x9317              @ 0211FEA2
    .word    0x972F9CD9          @ 0211FEA4
    .word    0x99E146EC          @ 0211FEA8
    .word    0x92B30111          @ 0211FEAC
    .word    0x917D4FE6          @ 0211FEB0
    .word    0x939D5116          @ 0211FEB4
    .word    0x951C41F6          @ 0211FEB8
    .word    0x90DF14A4          @ 0211FEBC
    .word    0x95E7E2D6          @ 0211FEC0
    .word    0x9254F98C          @ 0211FEC4
    .word    0x9C526EF6          @ 0211FEC8
    .word    0x9DA60A19          @ 0211FECC
    .word    0x9866715A          @ 0211FED0
    .word    0x9B397C1E          @ 0211FED4
    .word    0x9906643F          @ 0211FED8
    .word    0x95BC3BAA          @ 0211FEDC
    .word    0x9AB6BBAA          @ 0211FEE0
    .word    0x913DA15A          @ 0211FEE4
    .word    0x91561D81          @ 0211FEE8
    .hword   0x7747              @ 0211FEEC

@ ======================================================================
@ sub_0211FEEE  [thumb]  addr=0x0211FEEE size=0x66  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211FEEE:
    .thumb
    ldr      r0, [sp, #0x154]         @ 0211FEEE 5598
    bkpt     #0xaf                    @ 0211FEF0 afbe
    .hword   0x9F23              @ 0211FEF2
    .word    0x934730A5          @ 0211FEF4
    .word    0x9C3322C3          @ 0211FEF8
    .word    0x91216B35          @ 0211FEFC
    .word    0x9CDE733D          @ 0211FF00
    .word    0x9C94E166          @ 0211FF04
    .word    0x9A9F5665          @ 0211FF08
    .word    0x95471E26          @ 0211FF0C
    .hword   0x9FF1              @ 0211FF10
loc_0211FF12:
    str      r2, [sp, #0x29c]         @ 0211FF12 a792
    add      r0, sp, #0x2dc           @ 0211FF14 b7a8
    str      r3, [sp, #0x1cc]         @ 0211FF16 7393
    ldr      r4, [pc, #0x300]         @ 0211FF18 c04c
loc_0211FF1A:
    ldr      r4, [sp, #0xbc]          @ 0211FF1A 2f9c
    ldrh     r6, [r0, r3]             @ 0211FF1C c65a
    ldr      r0, [sp, #0x3f0]         @ 0211FF1E fc98
    adr      r3, #0x1cc               @ 0211FF20 73a3
    str      r4, [sp, #0x74]          @ 0211FF22 1d94
    bmi      loc_0211FF76             @ 0211FF24 27d4
    ldr      r0, [sp, #0x1f4]         @ 0211FF26 7d98
    push     {r0, r1, r2, r3, r4}     @ 0211FF28 1fb4
    str      r3, [sp, #0x388]         @ 0211FF2A e293
    ldc2l    p15, c9, [r5, #-0x130]   @ 0211FF2C 55fd4c9f
    ldrh     r2, [r1, #6]             @ 0211FF30 ca88
    str      r1, [sp, #0xa8]          @ 0211FF32 2a91
    ldr      r5, [r3, r2]             @ 0211FF34 9d58
    str      r6, [sp, #0xc8]          @ 0211FF36 3296
    lsrs     r3, r0, #9               @ 0211FF38 430a
    str      r4, [sp, #0x20]          @ 0211FF3A 0894
    adr      r3, #0x14                @ 0211FF3C 05a3
    str      r4, [sp, #0x16c]         @ 0211FF3E 5b94
    udf      #0x7c                    @ 0211FF40 7cde
    str      r0, [sp, #0x114]         @ 0211FF42 4590
    strb     r6, [r7, #6]             @ 0211FF44 be71
    str      r4, [sp, #0x398]         @ 0211FF46 e694
    adds     r1, #0xee                @ 0211FF48 ee31
    ldr      r0, [sp, #0x334]         @ 0211FF4A cd98
    adds     r5, #0x4d                @ 0211FF4C 4d35
    ldr      r0, [sp, #0x78]          @ 0211FF4E 1e98
    asrs     r1, r7, #0x19            @ 0211FF50 7916
    ldr      r4, [sp, #0x1f4]         @ 0211FF52 7d9c

@ ======================================================================
@ sub_0211FF54  [thumb]  addr=0x0211FF54 size=0x184  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0211FEEE
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211FF54:
    .thumb
    push     {r0, r1, r3, r5, r6, r7, lr} @ 0211FF54 ebb5
    str      r2, [sp, #0x318]         @ 0211FF56 c692
    ldr      r4, [r0, #4]             @ 0211FF58 4468
    str      r5, [sp, #0x1c8]         @ 0211FF5A 7295
    str      r0, [r2, #4]             @ 0211FF5C 5060
    ldr      r0, [sp, #0x308]         @ 0211FF5E c298
    ldc      p12, c9, [sl, #0x1f4]!   @ 0211FF60 baed7d9c
    orns     r6, sp, r6, ror #6       @ 0211FF64 7deab696
    strb     r1, [r7, r1]             @ 0211FF68 7954
    str      r7, [sp, #0x220]         @ 0211FF6A 8897
    ldc2     p10, c9, [r7, #0x1dc]!   @ 0211FF6C b7fd779a
    ldr      r0, [sp, #0x100]         @ 0211FF70 4098
    str      r1, [sp, #0x380]         @ 0211FF72 e091
    add      r5, sp, #0x374           @ 0211FF74 ddad
loc_0211FF76:
    ldr      r4, [sp, #0x364]         @ 0211FF76 d99c
    lsls     r5, r2, #4               @ 0211FF78 1501
    ldr      r5, [sp, #0x88]          @ 0211FF7A 229d
    cmp      r5, #0xec                @ 0211FF7C ec2d
loc_0211FF7E:
    ldr      r0, [sp, #0x38c]         @ 0211FF7E e398
    blxns    pc                       @ 0211FF80 fe47
    str      r0, [sp, #0x88]          @ 0211FF82 2290
    strh     r2, [r6, #0x38]          @ 0211FF84 3287
    str      r4, [sp, #0xb4]          @ 0211FF86 2d94
    blt      sub_0211FEEE             @ 0211FF88 b1db
    str      r6, [sp, #0x29c]         @ 0211FF8A a796
    add      r0, sp, #0x398           @ 0211FF8C e6a8
    str      r4, [sp, #0x98]          @ 0211FF8E 2694
    stm      r0!, {r1, r3, r5, r7}    @ 0211FF90 aac0
    str      r2, [sp, #0x17c]         @ 0211FF92 5f92
    strh     r5, [r5, #0x2c]          @ 0211FF94 ad85
    ldr      r3, [sp, #0x3c]          @ 0211FF96 0f9b
    .word    0x92EAB7D9          @ 0211FF98
    .word    0x90B90C6C          @ 0211FF9C
    .word    0x9CCE039C          @ 0211FFA0
    .word    0x9B4B6C3C          @ 0211FFA4
    .word    0x970B1638          @ 0211FFA8
    .word    0x9C310970          @ 0211FFAC
    .word    0x9445673F          @ 0211FFB0
    .word    0x9FCEBF86          @ 0211FFB4
    .word    0x99CD10EF          @ 0211FFB8
    .word    0x932CF57C          @ 0211FFBC
    .word    0x900B84E9          @ 0211FFC0
    .word    0x96065B8B          @ 0211FFC4
    .word    0x9EB9DCD6          @ 0211FFC8
    .word    0x99096FC1          @ 0211FFCC
    .word    0x92901CF2          @ 0211FFD0
    .word    0x90E03A0A          @ 0211FFD4
    .word    0x98256F57          @ 0211FFD8
    .word    0x93CDE67D          @ 0211FFDC
    .word    0x980DE05A          @ 0211FFE0
    .word    0x9EF857B5          @ 0211FFE4
    .word    0x9835C0E0          @ 0211FFE8
    .word    0x9FC06F40          @ 0211FFEC
    .word    0x9A9A1A1D          @ 0211FFF0
    .word    0x98E28F37          @ 0211FFF4
    .word    0x9B1A35C2          @ 0211FFF8
    .word    0x93C06951          @ 0211FFFC
    .word    0x9BF3C810          @ 02120000
    .word    0x9DC9F0C7          @ 02120004
    .word    0x99DBA99E          @ 02120008
    .word    0x9EB7CE0A          @ 0212000C
    .word    0x9D15C51A          @ 02120010
    .word    0x9EAA56FF          @ 02120014
    .word    0x95752B0A          @ 02120018
    .word    0x9BC65C77          @ 0212001C
    .word    0x9EB1E286          @ 02120020
    .word    0x9BDBC1CA          @ 02120024
    .word    0x94EC07D7          @ 02120028
    .word    0x9543FF79          @ 0212002C
    .word    0x953D2362          @ 02120030
    .word    0x949F6A1E          @ 02120034
    .word    0x91A9FA86          @ 02120038
    .word    0x97FCA130          @ 0212003C
    .word    0x9609BEF8          @ 02120040
    .word    0x9E22EF12          @ 02120044
    .word    0x9DBE08A4          @ 02120048
    .word    0x92709795          @ 0212004C
    .word    0x9A76EF89          @ 02120050
    .word    0x91B8992D          @ 02120054
    .word    0x9C639D11          @ 02120058
    .word    0x9DEC37FA          @ 0212005C
    .word    0x90AC96D0          @ 02120060
    .word    0x9EB3FB31          @ 02120064
    .word    0x982B0A1A          @ 02120068
    .word    0x9DACEAE8          @ 0212006C
    .word    0x9D04C5C8          @ 02120070
    .word    0x9FC67775          @ 02120074
    .word    0x9874560F          @ 02120078
    .word    0x93B4DACB          @ 0212007C
    .word    0x91C93FE4          @ 02120080
    .word    0x9C1708B3          @ 02120084
    .word    0x9B0FC70B          @ 02120088
    .word    0x9BD38424          @ 0212008C
    .word    0x934164A7          @ 02120090
    .word    0x988A3510          @ 02120094
    .word    0x94BE5DE5          @ 02120098
    .word    0x9ED7F6E5          @ 0212009C
    .word    0x9E135211          @ 021200A0
    .word    0x94043B3F          @ 021200A4
    .word    0x9FCF2ECB          @ 021200A8
    .word    0x968CD7E8          @ 021200AC
    .word    0x95188494          @ 021200B0
    .word    0x9D5D6C00          @ 021200B4
    .word    0x9FAF73A0          @ 021200B8
    .word    0x9973F94C          @ 021200BC
    .word    0x9E03B4B6          @ 021200C0
    .word    0x9DE16422          @ 021200C4
    .word    0x9B50D5BE          @ 021200C8
    .word    0x94AFAFCC          @ 021200CC
    .word    0x91CF1624          @ 021200D0
    .word    0x92CA7648          @ 021200D4

@ ======================================================================
@ sub_021200D8  [thumb]  addr=0x021200D8 size=0x388  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_021200D8:
    .thumb
    push     {r1, r2, lr}             @ 021200D8 06b5
    ldr      r3, [sp, #0x254]         @ 021200DA 959b
    adds     r4, r7, r5               @ 021200DC 7c19
    ldr      r6, [sp, #0x4c]          @ 021200DE 139e
    str      r4, [r7, #0x70]          @ 021200E0 3c67
    str      r2, [sp, #0x160]         @ 021200E2 5892
    adr      r0, #0x1c8               @ 021200E4 72a0
    ldr      r0, [sp, #0xb4]          @ 021200E6 2d98
    movs     r3, #0x5f                @ 021200E8 5f23
    str      r3, [sp, #0x200]         @ 021200EA 8093
    ldrb     r5, [r0, r3]             @ 021200EC c55c
    str      r7, [sp, #0x37c]         @ 021200EE df97
    adds     r0, #0xb0                @ 021200F0 b030
    ldr      r3, [sp, #0x354]         @ 021200F2 d59b
    ldrh     r6, [r6, #6]             @ 021200F4 f688
    ldr      r5, [sp, #0x3b0]         @ 021200F6 ec9d
    ldm      r5!, {r0, r1, r4, r6}    @ 021200F8 53cd
    str      r3, [sp, #0x54]          @ 021200FA 1593
    adds     r5, #0x33                @ 021200FC 3335
    str      r6, [sp, #0x40]          @ 021200FE 1096
    bvc      loc_021201C2             @ 02120100 5fd7
    str      r0, [sp, #0x184]         @ 02120102 6190
    ldr      r5, [r5, #0x78]          @ 02120104 ad6f
    str      r3, [sp, #0x124]         @ 02120106 4993
    add      r6, sp, #8               @ 02120108 02ae
    str      r6, [sp, #0xfc]          @ 0212010A 3f96
    ldr      r5, [sp, #0x2f0]         @ 0212010C bc9d
    ldr      r3, [sp, #0x288]         @ 0212010E a29b
    strh     r4, [r3, #0x26]          @ 02120110 dc84
    str      r3, [sp, #0x2a8]         @ 02120112 aa93
    ldr      r5, [sp, #0x200]         @ 02120114 809d
    ldr      r2, [sp, #0x1a0]         @ 02120116 689a
    b        loc_0212083A             @ 02120118 8fe3
    .hword   0x98B2              @ 0212011A
    .word    0x9CE61ECA          @ 0212011C
    .word    0x9EE7B691          @ 02120120
    .word    0x9A9717EB          @ 02120124
    .word    0x9DFAC0B7          @ 02120128
    .word    0x988ADD5D          @ 0212012C
    .word    0x9B5ED3A3          @ 02120130
    .word    0x95FFF71E          @ 02120134
    .word    0x927A0B84          @ 02120138
    .word    0x9C31AD36          @ 0212013C
    .word    0x9FE79466          @ 02120140
    .word    0x9019BD53          @ 02120144
    .word    0x9C726FC2          @ 02120148
    .word    0x9CAF70E4          @ 0212014C
    .word    0x9AA9D5B9          @ 02120150
    .word    0x96965F91          @ 02120154
    .word    0x9A15F80F          @ 02120158
    .word    0x9B3C4F27          @ 0212015C
    .word    0x97B6BBF3          @ 02120160
    .word    0x911D8107          @ 02120164
    .word    0x97DBD845          @ 02120168
    .word    0x9E49DD4C          @ 0212016C
    .word    0x992E44F9          @ 02120170
    .word    0x91383922          @ 02120174
    .word    0x94CD35A6          @ 02120178
    .word    0x97636614          @ 0212017C
    .word    0x9C47C1C8          @ 02120180
    .word    0x9E3F91A2          @ 02120184
    .word    0x98B66EDC          @ 02120188
    .word    0x94041784          @ 0212018C
    .word    0x9A500AF1          @ 02120190
    .word    0x9019E881          @ 02120194
    .word    0x991C2A93          @ 02120198
    .word    0x9F594616          @ 0212019C
    .word    0x94CEAB08          @ 021201A0
    .word    0x9DF74364          @ 021201A4
    .word    0x952E0A86          @ 021201A8
    .word    0x9707490D          @ 021201AC
    .word    0x9C1F9497          @ 021201B0
    .word    0x9B9C3143          @ 021201B4
    .word    0x9DFD907E          @ 021201B8
    .word    0x94882D50          @ 021201BC
    .hword   0xC545              @ 021201C0
loc_021201C2:
    ldr      r5, [sp, #0x154]         @ 021201C2 559d
    bvc      loc_021201E6             @ 021201C4 0fd7
    str      r2, [sp, #0x284]         @ 021201C6 a192
    ldr      r3, [r2, #0x28]          @ 021201C8 936a
    str      r2, [sp, #0x274]         @ 021201CA 9d92
    str      r2, [r5, #0x78]          @ 021201CC aa67
    str      r2, [sp, #0x330]         @ 021201CE cc92
    mcr      p12, #6, sb, c4, c14, #6 @ 021201D0 c4eede9c
    b        sub_0211FA2A             @ 021201D4 29e4
    .hword   0x9C59              @ 021201D6
    .word    0x98093460          @ 021201D8
    .word    0x99B4A729          @ 021201DC
    .word    0x9154D73B          @ 021201E0
    .hword   0x2DA1              @ 021201E4
loc_021201E6:
    ldr      r4, [sp, #0x1ac]         @ 021201E6 6b9c
    lsrs     r7, r4, #0x16            @ 021201E8 a70d
    str      r5, [sp, #0x224]         @ 021201EA 8995
    movs     r2, #0xb6                @ 021201EC b622
    ldr      r1, [sp, #0x94]          @ 021201EE 2599
    b.w      #0x311f88a               @ 021201F0 fff34b93
    .word    0x9C517EAD          @ 021201F4
    .word    0x95A53BF4          @ 021201F8
    .word    0x9056D4CE          @ 021201FC
    .word    0x911452BB          @ 02120200
    .word    0x91401B6B          @ 02120204
    .word    0x9B422DD2          @ 02120208
    .word    0x93C3937B          @ 0212020C
    .word    0x909A3A16          @ 02120210
    .word    0x956A3B08          @ 02120214
    .word    0x949C1FEF          @ 02120218
    .word    0x9BC01431          @ 0212021C
    .word    0x91C1E654          @ 02120220
    .word    0x9A9E45D8          @ 02120224
    .word    0x98D13C3F          @ 02120228
    .word    0x9AB1F281          @ 0212022C
    .word    0x95543518          @ 02120230
    .word    0x91C57934          @ 02120234
    .word    0x944FB2E6          @ 02120238
    .word    0x99AB9658          @ 0212023C
    .word    0x9250EB9B          @ 02120240
    .word    0x9C41BA8A          @ 02120244
    .word    0x936D896E          @ 02120248
    .word    0x9F8EAB40          @ 0212024C
    .word    0x920C30A4          @ 02120250
    .word    0x94C49DA4          @ 02120254
    .word    0x976B5F8A          @ 02120258
    .word    0x949C99A3          @ 0212025C
    .word    0x9C72F506          @ 02120260
    .word    0x9F6BCB0B          @ 02120264
    .word    0x9D40BD12          @ 02120268
    .word    0x9852F8B8          @ 0212026C
    .word    0x9EAFFFED          @ 02120270
    .word    0x9650349F          @ 02120274
    .word    0x9E9B4DE8          @ 02120278
    .word    0x986C14F3          @ 0212027C
    .word    0x92CBAAA8          @ 02120280
    .word    0x92689EB5          @ 02120284
    .word    0x97FE47D4          @ 02120288
    .word    0x9194BD1B          @ 0212028C
    .word    0x97DC461D          @ 02120290
    .word    0x9877BBB1          @ 02120294
    .word    0x96925187          @ 02120298
    .word    0x9D9B0CAE          @ 0212029C
    .word    0x91816773          @ 021202A0
    .word    0x9D7C2C12          @ 021202A4
    .word    0x9764206C          @ 021202A8
    .word    0x94F47954          @ 021202AC
    .word    0x985D801D          @ 021202B0
    .word    0x95452173          @ 021202B4
    .word    0x9C13C524          @ 021202B8
    .word    0x92564304          @ 021202BC
    .word    0x93BC55AB          @ 021202C0
    .word    0x9C4240E6          @ 021202C4
    .word    0x9D496EDB          @ 021202C8
    .word    0x92AF83F1          @ 021202CC
    .word    0x982EB086          @ 021202D0
    .word    0x9A5BF665          @ 021202D4
    .word    0x9AE5B27F          @ 021202D8
    .word    0x9AA4D31C          @ 021202DC
    .word    0x92FF642F          @ 021202E0
    .word    0x9E55E405          @ 021202E4
    .word    0x93383EC2          @ 021202E8
    .word    0x96BE563B          @ 021202EC
    .word    0x9D68C34A          @ 021202F0
    .word    0x9A5764B8          @ 021202F4
    .word    0x9867316D          @ 021202F8
    .word    0x91CF0970          @ 021202FC
    .word    0x9E60A0F8          @ 02120300
    .word    0x9C9BB0CD          @ 02120304
    .word    0x9A86A385          @ 02120308
    .word    0x9D0D280D          @ 0212030C
    .word    0x99144D6C          @ 02120310
    .word    0x9CBE5FD0          @ 02120314
    .word    0x911AF5A0          @ 02120318
    .word    0x9F59D87D          @ 0212031C
    .word    0x904932F2          @ 02120320
    .word    0x94D78FD7          @ 02120324
    .word    0x90DCCCA4          @ 02120328
    .word    0x9383859E          @ 0212032C
    .word    0x9CA33F76          @ 02120330
    .word    0x91A160F7          @ 02120334
    .word    0x906D3DB0          @ 02120338
    .word    0x986C912B          @ 0212033C
    .word    0x91F209B2          @ 02120340
    .word    0x96C87FE7          @ 02120344
    .word    0x9EADF52E          @ 02120348
    .word    0x93AC8846          @ 0212034C
    .word    0x924E8453          @ 02120350
    .word    0x550D32A3          @ 02120354
    .word    0x7107ECB1          @ 02120358
    .word    0x9577C9F8          @ 0212035C
    .word    0x77344E85          @ 02120360
    .word    0x7DFB8CF3          @ 02120364
    .word    0x728B6D79          @ 02120368
    .word    0x793ED950          @ 0212036C
    .word    0x7AF7380D          @ 02120370
    .word    0x7B397E5C          @ 02120374
    .word    0x7D4F72F0          @ 02120378
    .word    0x7B6309C4          @ 0212037C
    .word    0x735A703F          @ 02120380
    .word    0x72B4F45D          @ 02120384
    .word    0x72F5E15C          @ 02120388
    .word    0x799C8144          @ 0212038C
    .word    0x74244DEB          @ 02120390
    .word    0x70AD24B2          @ 02120394
    .word    0x79D24F85          @ 02120398
    .word    0x79A5E23D          @ 0212039C
    .word    0x741355DD          @ 021203A0
    .word    0x742EB711          @ 021203A4
    .word    0x75BAAFB8          @ 021203A8
    .word    0x7DC9FD14          @ 021203AC
    .word    0x7A7320C7          @ 021203B0
    .word    0x7B135567          @ 021203B4
    .word    0x74928C81          @ 021203B8
    .word    0x728F0DD6          @ 021203BC
    .word    0x736BA23D          @ 021203C0
    .hword   0xECCA              @ 021203C4
loc_021203C6:
    strb     r3, [r6, #0xc]           @ 021203C6 3373
    strh     r6, [r0, r5]             @ 021203C8 4653
    strb     r4, [r2, #0x19]          @ 021203CA 5476
    ldr      r7, [r2, #0x2c]          @ 021203CC d76a
    ldrb     r6, [r6, #0x13]          @ 021203CE f67c
    stcl     p4, c7, [r7, #0x88]      @ 021203D0 c7ed2274
    .word    0x7639F651          @ 021203D4
    .word    0x7D53D0B3          @ 021203D8
    .word    0x7DF8B95A          @ 021203DC
    .word    0x7627230F          @ 021203E0
    .word    0x7A69C854          @ 021203E4
    .word    0x717164E9          @ 021203E8
    .word    0x7BDBB947          @ 021203EC
    .word    0x785C9F20          @ 021203F0
    .word    0x79D8BD26          @ 021203F4
    .word    0x71A6A84C          @ 021203F8
    .word    0x702470EB          @ 021203FC
    .word    0x70F7E12E          @ 02120400
    .word    0x780417A9          @ 02120404
    .word    0x78BCCB87          @ 02120408
    .word    0x7757E623          @ 0212040C
    .word    0x8B0DE13B          @ 02120410
    .word    0x89B18ECB          @ 02120414
    .word    0x834E0BE7          @ 02120418
    .word    0x8C55373E          @ 0212041C
    .word    0x97DB9439          @ 02120420
    .word    0x9950FD47          @ 02120424
    .word    0x9C4325D1          @ 02120428
    .word    0xABACA858          @ 0212042C
    .word    0xA7D14614          @ 02120430
    .word    0xAD78E792          @ 02120434
    .word    0xA5C0B046          @ 02120438
    .word    0x676C276E          @ 0212043C
    .word    0x9D5EB2EB          @ 02120440
    .word    0x99B9B013          @ 02120444
    .word    0x94D37044          @ 02120448
    .word    0x5BB8CECF          @ 0212044C
    .word    0x6A4BCD9E          @ 02120450
    .word    0xA96072EF          @ 02120454
    .word    0xA02495E9          @ 02120458
    .word    0x92ECAB90          @ 0212045C

@ ======================================================================
@ sub_02120460  [thumb]  addr=0x02120460 size=0x550  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_02120460:
    .thumb
    push     {r1, r2, r3, r7, lr}     @ 02120460 8eb5
    ldr      r7, [sp, #0x124]         @ 02120462 499f
    str      r6, [r7, #8]             @ 02120464 be60
    ldrh     r5, [r5, #0x26]          @ 02120466 ed8c
    subs     r3, #0x28                @ 02120468 283b
    ldrh     r3, [r5, #0x20]          @ 0212046A 2b8c
    ldr      r3, [sp, #0x274]         @ 0212046C 9d9b
    strh     r7, [r6, #0xa]           @ 0212046E 7781
    strb     r5, [r3, #0x18]          @ 02120470 1d76
    strh     r3, [r0, #0x2e]          @ 02120472 c385
    bvc      loc_021203C6             @ 02120474 a7d7
    strh     r4, [r3, #0x30]          @ 02120476 1c86
    adr      r5, #0x9c                @ 02120478 27a5
    ldrh     r3, [r5, #0x2e]          @ 0212047A eb8d
    subs     r0, #0x34                @ 0212047C 3438
    ldrh     r1, [r1, #0x34]          @ 0212047E 898e
    ldr      r6, [pc, #0x190]         @ 02120480 644e
    strh     r0, [r5, #0x16]          @ 02120482 e882
    ldm      r1, {r1, r2, r3, r5, r6} @ 02120484 6ec9
    strh     r6, [r5, #6]             @ 02120486 ee80
    ldrsh    r4, [r3, r6]             @ 02120488 9c5f
    ldrh     r5, [r6, #0x2e]          @ 0212048A f58d
    ldr      r0, [r4, #8]             @ 0212048C a068
    strh     r2, [r0, #0x3e]          @ 0212048E c287
    b.w      #0x2ca016e               @ 02120490 7ff36d9e
    .word    0x97141622          @ 02120494
    .word    0xAE11F711          @ 02120498
    .word    0xADE1B099          @ 0212049C
    .word    0xAC9AD639          @ 021204A0
    .word    0x9CFE65E4          @ 021204A4
    .word    0x9B8892D4          @ 021204A8
    .word    0xE5AE48EC          @ 021204AC
    .word    0xF1BE40FE          @ 021204B0
    .word    0xCB6BCB72          @ 021204B4
    .word    0xCD8A9DD8          @ 021204B8
    .word    0x0E04C7D5          @ 021204BC
    .word    0xC0BCEECC          @ 021204C0
    .word    0xE2BB4FD8          @ 021204C4
    .word    0xA9E4327C          @ 021204C8
    .word    0xAE5D78BE          @ 021204CC
    .word    0x2DA84BCF          @ 021204D0
    .word    0x4240FD86          @ 021204D4
    .word    0x0E8CC1C9          @ 021204D8
    .word    0x0E11116E          @ 021204DC
    .word    0xEE002A6F          @ 021204E0
    .word    0xD9CF5F42          @ 021204E4
    .word    0xD30106F6          @ 021204E8
    .word    0xDCE773FA          @ 021204EC
    .word    0xE579D5BC          @ 021204F0
    .word    0x48686A3F          @ 021204F4
    .word    0xFC11412A          @ 021204F8
    .word    0xE986F0FD          @ 021204FC
    .word    0xE8129555          @ 02120500
    .word    0xEC553B23          @ 02120504
    .word    0xFAEBE0CE          @ 02120508
loc_0212050C:
    ldc2     p15, c5, [ip], #0xb0     @ 0212050C bcfc2c5f
    adr      r5, #0x120               @ 02120510 48a5
    udf      #0x25                    @ 02120512 25de
    stm      r7!, {r1, r3, r4, r5, r6} @ 02120514 7ac7
    cbz      r2, #0x2120524           @ 02120516 2ab1
    add      r0, sp, #0x3dc           @ 02120518 f7a8
    strh     r7, [r7, #8]             @ 0212051A 3f81
    subs     r6, r1, #2               @ 0212051C 8e1e
    str      r2, [sp, #0x384]         @ 0212051E e192
    str      r4, [r7, r6]             @ 02120520 bc51
    strb     r1, [r5, #0x1c]          @ 02120522 2977
    add      r6, sp, #0x328           @ 02120524 caae
    strh     r4, [r2, #0x36]          @ 02120526 d486
    strb     r1, [r3, r2]             @ 02120528 9954
    .hword   0xEF07              @ 0212052A
    .word    0xDBC21C8D          @ 0212052C
    .word    0xD81C7247          @ 02120530
    .word    0xDDDB92A3          @ 02120534
    .word    0xF5A254BB          @ 02120538
    .word    0xE0F97BE0          @ 0212053C
    .word    0xB7779AB1          @ 02120540
    .word    0xAF24F9DE          @ 02120544
    .word    0x848CA86F          @ 02120548
    .word    0x8204FF66          @ 0212054C
    .word    0x85CA65E8          @ 02120550
    .word    0x80DEB3DD          @ 02120554
    .word    0xB6E2D5EB          @ 02120558
    .word    0xAE803620          @ 0212055C
    .word    0xC3BC61BA          @ 02120560
    .word    0x9ED34F79          @ 02120564
    .word    0x90A15F0B          @ 02120568
    .word    0xB7678CDB          @ 0212056C
    .word    0x9A262FF4          @ 02120570
    .word    0x9C71AAE9          @ 02120574
    .word    0x9C6DC898          @ 02120578
    .word    0x9A282D98          @ 0212057C
    .word    0x9A80E708          @ 02120580
    .word    0x981317BC          @ 02120584
    .word    0x90D98148          @ 02120588
    .word    0x98416B84          @ 0212058C
    .word    0x94F7FF4F          @ 02120590
    .word    0x9D2CD5D2          @ 02120594
    .word    0x970F1E92          @ 02120598
    .word    0x961CD46D          @ 0212059C
    .word    0x93504BD1          @ 021205A0
    .word    0x96F506A2          @ 021205A4
    .word    0x9291A6C3          @ 021205A8
    .word    0x9A35F018          @ 021205AC
    .word    0x91A4E14C          @ 021205B0
    .word    0x958683B7          @ 021205B4
    .word    0x934110B4          @ 021205B8
    .word    0x9DAA8D78          @ 021205BC
    .word    0x97F8DA67          @ 021205C0
    .word    0x9E64D32F          @ 021205C4
    .word    0x98D4190B          @ 021205C8
    .word    0x94ACD4AB          @ 021205CC
    .word    0x940EBC00          @ 021205D0
    .word    0x9CED03EB          @ 021205D4
    .word    0x9D34248B          @ 021205D8
    .word    0x99140E08          @ 021205DC
    .word    0x9ABE4623          @ 021205E0
    .word    0x98386373          @ 021205E4
    .word    0x960287CA          @ 021205E8
    .word    0x9DA580A1          @ 021205EC
    .word    0x99B7CF65          @ 021205F0
    .word    0x977E2F61          @ 021205F4
    .word    0x9F1F6F16          @ 021205F8
    .word    0x9F598E89          @ 021205FC
    .word    0x94B75046          @ 02120600
    .word    0x98407285          @ 02120604
    .word    0x9056F1ED          @ 02120608
    .word    0x97975A0E          @ 0212060C
    .word    0x91ADA298          @ 02120610
    .word    0x9854B399          @ 02120614
    .word    0x93F0D87A          @ 02120618
    .word    0x9A117104          @ 0212061C
    .word    0x9803889E          @ 02120620
    .word    0x989BFBEC          @ 02120624
    .word    0x9E794C9E          @ 02120628
    .word    0x9C9B6FDC          @ 0212062C
    .word    0x9CB7C73F          @ 02120630
    .word    0x9F7C2AF1          @ 02120634
    .word    0x9B4B3918          @ 02120638
    .word    0x9102D5AC          @ 0212063C
    .word    0x9BDDAFB3          @ 02120640
    .word    0x93E1A60B          @ 02120644
    .word    0x97A837BB          @ 02120648
    .hword   0x5DEF              @ 0212064C
loc_0212064E:
    ldr      r0, [sp, #0x344]         @ 0212064E d198
    ldrb     r2, [r1, r2]             @ 02120650 8a5c
    str      r4, [sp, #0x2c]          @ 02120652 0b94
    str      r0, [r2, r4]             @ 02120654 1051
    str      r6, [sp, #0x15c]         @ 02120656 5796
    subs     r7, r3, #0               @ 02120658 1f1e
    str      r2, [sp, #0x14c]         @ 0212065A 5392
    ldr      r0, [pc, #0x1b8]         @ 0212065C 6e48
    str      r7, [sp, #0x274]         @ 0212065E 9d97
    adr      r5, #0x3c                @ 02120660 0fa5
    ldr      r0, [sp, #0x20]          @ 02120662 0898
    .word    0x9F7BB7AA          @ 02120664
    .word    0x93D4DC42          @ 02120668
    .word    0x9FE2E74B          @ 0212066C
    .word    0x9C455749          @ 02120670
    .word    0x9C849C98          @ 02120674
    .word    0x91614C1A          @ 02120678
    .word    0x9428A319          @ 0212067C
    .word    0x9F313D3C          @ 02120680
    .word    0x943DA1E9          @ 02120684
    .word    0x98007C14          @ 02120688
    .word    0x9FE59BBC          @ 0212068C
    .word    0x9B3640BB          @ 02120690
    .word    0x983E6559          @ 02120694
    .word    0x95AB9073          @ 02120698
    .word    0x97E7D903          @ 0212069C
    .word    0x9C6941D3          @ 021206A0
    .word    0x9508D39F          @ 021206A4
    .word    0x94BD8F71          @ 021206A8
    .word    0x9569200A          @ 021206AC
    .word    0x99AB421C          @ 021206B0
    .word    0x9748EBEA          @ 021206B4
    .word    0x9E717CD0          @ 021206B8
    .word    0x9CF07314          @ 021206BC
    .word    0x9235DFCC          @ 021206C0
    .word    0x93811AC0          @ 021206C4
    .word    0x97082457          @ 021206C8
    .word    0x90314D4F          @ 021206CC
    .word    0x95C86F97          @ 021206D0
    .word    0x9E810B5C          @ 021206D4
    .word    0x92E838AE          @ 021206D8
    .word    0x974D2A4D          @ 021206DC
    .word    0x99E1D45C          @ 021206E0
    .word    0x97A86823          @ 021206E4
    .word    0x9E74464D          @ 021206E8
    .word    0x9B9F36DF          @ 021206EC
    .word    0x9E7FC0F5          @ 021206F0
    .word    0x9C663984          @ 021206F4
    .word    0x9A1B6A25          @ 021206F8
    .word    0x9162EACD          @ 021206FC
    .word    0x92BE3008          @ 02120700
    .word    0x9ECB5CD9          @ 02120704
    .word    0x9164EC5F          @ 02120708
    .word    0x9448AF1F          @ 0212070C
    .word    0x91D3F90A          @ 02120710
    .word    0x9AE508DC          @ 02120714
    .word    0x95561E46          @ 02120718
    .word    0x97F0CC63          @ 0212071C
    .word    0x9F733A1C          @ 02120720
    .word    0x9BC78E24          @ 02120724
    .word    0x9EF353EC          @ 02120728
    .word    0x9F31648B          @ 0212072C
    .word    0x989EE4D0          @ 02120730
    .word    0x9CA261CC          @ 02120734
    .word    0x9D0892D6          @ 02120738
    .word    0x99A8D0F5          @ 0212073C
    .word    0x96F82BF3          @ 02120740
    .word    0x9AC5AA4C          @ 02120744
    .word    0x97F7EA4D          @ 02120748
    .word    0x9E5D17F3          @ 0212074C
    .word    0x9D9454C9          @ 02120750
    .word    0x9D3E6FF9          @ 02120754
    .word    0x9FE638C2          @ 02120758
    .word    0x92584D20          @ 0212075C
    .word    0x9EC7DCF0          @ 02120760
    .word    0x96D75A18          @ 02120764
    .word    0x99D08FA7          @ 02120768
    .word    0x947F8995          @ 0212076C
    .word    0x9B8C706E          @ 02120770
    .word    0x9CED072E          @ 02120774
    .word    0x974244F7          @ 02120778
    .word    0x9DE6F7BA          @ 0212077C
    .word    0x960B7668          @ 02120780
    .word    0x9FFE56B0          @ 02120784
    .word    0x92EE71A4          @ 02120788
    .word    0x9C334803          @ 0212078C
    .word    0x98C690DD          @ 02120790
    .word    0x94032860          @ 02120794
    .word    0x94B723FC          @ 02120798
    .word    0x93DC9480          @ 0212079C
    .word    0x97A55139          @ 021207A0
    .word    0x9DE846B8          @ 021207A4
    .word    0x922D6359          @ 021207A8
    .word    0x9C5BB1A5          @ 021207AC
    .word    0x999F66B8          @ 021207B0
    .word    0x97948208          @ 021207B4
    .word    0x9D05F508          @ 021207B8
    .word    0x9DA938D9          @ 021207BC
    .word    0x9277388F          @ 021207C0
    .word    0x98DCE4EA          @ 021207C4
    .word    0x91240B25          @ 021207C8
    .word    0x9FCE59CE          @ 021207CC
    .word    0x9D32A5B1          @ 021207D0
    .word    0x9B49EE89          @ 021207D4
    .word    0x9C00C65A          @ 021207D8
    .word    0x95A89098          @ 021207DC
    .word    0x9F46FF8B          @ 021207E0
    .word    0x94DEA4CA          @ 021207E4
    .word    0x90096319          @ 021207E8
    .word    0x98BEAB66          @ 021207EC
    .word    0x94C9441E          @ 021207F0
    .word    0x9C3ED5B3          @ 021207F4
    .word    0x9B04A5FC          @ 021207F8
    .word    0x9CA351C5          @ 021207FC
    .word    0x98240B77          @ 02120800
    .word    0x9221CA67          @ 02120804
    .word    0x916C0447          @ 02120808
    .word    0x9363F428          @ 0212080C
    .word    0x928BE7D3          @ 02120810
    .word    0x9FA46623          @ 02120814
    .word    0x9A64BB71          @ 02120818
    .word    0x9F7C47C2          @ 0212081C
    .word    0x96ACAAF3          @ 02120820
    .word    0x91C038F9          @ 02120824
    .word    0x9357C6E7          @ 02120828
    .word    0x98B6448A          @ 0212082C
    .word    0x9CAA4DDD          @ 02120830
    .word    0x92F3BC8E          @ 02120834
    .hword   0x00DD              @ 02120838
loc_0212083A:
    ldr      r4, [sp, #0x330]         @ 0212083A cc9c
    strb     r4, [r6, #0xd]           @ 0212083C 7473
    ldr      r4, [sp, #0x2a8]         @ 0212083E aa9c
    b        loc_0212064E             @ 02120840 05e7
    .hword   0x9858              @ 02120842
    .word    0x9F79ED81          @ 02120844
    .word    0x9A35C620          @ 02120848
    .word    0x9F09B6DF          @ 0212084C
    .word    0x9C831B9D          @ 02120850
    .word    0x9ED26174          @ 02120854
    .word    0x9358EC71          @ 02120858
    .word    0x9031587D          @ 0212085C
    .word    0x9F71EFA9          @ 02120860
    .word    0x99DD8D50          @ 02120864
    .word    0x948064AA          @ 02120868
    .word    0x9C0BE788          @ 0212086C
    .word    0x91A39A3E          @ 02120870
    .word    0x9E3156D4          @ 02120874
    .word    0x936931DC          @ 02120878
    .word    0xACB1CBE0          @ 0212087C
    .word    0xA53FBF8D          @ 02120880
    .word    0xA9C910B9          @ 02120884
    .word    0xA5408629          @ 02120888
    .word    0xA91C5A6E          @ 0212088C
    .word    0xA5AC9D00          @ 02120890
    .word    0xA9D1A292          @ 02120894
    .word    0xA07505EF          @ 02120898
    .word    0xA03F03C7          @ 0212089C
    .word    0xA4400522          @ 021208A0
    .word    0xA9CE99A0          @ 021208A4
    .word    0xAE0A84E6          @ 021208A8
    .word    0xABCDDE6A          @ 021208AC
    .word    0xA79AB93F          @ 021208B0
    .word    0xADE81BEC          @ 021208B4
    .word    0xAEF05C23          @ 021208B8
    .word    0xAA661435          @ 021208BC
    .word    0xA9C49304          @ 021208C0
    .word    0xAC5EA5B1          @ 021208C4
    .word    0xADF32002          @ 021208C8
    .word    0xA438BB56          @ 021208CC
    .word    0xA4062122          @ 021208D0
    .word    0xAB6FDB63          @ 021208D4
    .hword   0x1C96              @ 021208D8
loc_021208DA:
    adr      r3, #0x1e0               @ 021208DA 78a3
    subs     r2, #0x72                @ 021208DC 723a
    add      r2, sp, #0x2f4           @ 021208DE bdaa
    cpsid    i                        @ 021208E0 72b6
    adr      r5, #0x1ec               @ 021208E2 7ba5
    adr      r3, #0x1e4               @ 021208E4 79a3
    adr      r6, #0x2c4               @ 021208E6 b1a6
    stm      r6!, {r2, r4, r7}        @ 021208E8 94c6
    add      r0, sp, #0x27c           @ 021208EA 9fa8
    adds     r1, #0xbc                @ 021208EC bc31
    adr      r3, #0xfc                @ 021208EE 3fa3
    movs     r3, #0xc5                @ 021208F0 c523
    adr      r2, #0x2cc               @ 021208F2 b3a2
    strb     r2, [r0, r6]             @ 021208F4 8255
    adr      r5, #0x374               @ 021208F6 dda5
    ldrh     r3, [r4, #0x26]          @ 021208F8 e38c
    adr      r2, #0x33c               @ 021208FA cfa2
    ldc      p3, c10, [r7, #-0x290]!  @ 021208FC 37eda4a3
    mcr      p14, #2, sl, c11, c9, #6 @ 02120900 4beed9ae
    ldrb     r1, [r2, #0x10]          @ 02120904 117c
    add      r4, sp, #0x2fc           @ 02120906 bfac
    add      r7, sp, #4               @ 02120908 01af
    adr      r7, #0xf4                @ 0212090A 3da7
    ldr      r3, [r3, #0x18]          @ 0212090C 9b69
    add      r4, sp, #0x3e0           @ 0212090E f8ac
    ldrb     r7, [r3, #0x10]          @ 02120910 1f7c
    adr      r1, #0xc0                @ 02120912 30a1
    lsls     r2, r7, #0x10            @ 02120914 3a04
    adr      r7, #0x358               @ 02120916 d6a7
    str      r2, [r1, #0x24]          @ 02120918 4a62
    add      r7, sp, #0x1d4           @ 0212091A 75af
    bls.w    #0x217dade               @ 0212091C 5df2dfa0
    strh     r7, [r2, r1]             @ 02120920 5752
    add      r4, sp, #0x25c           @ 02120922 97ac
    adds     r0, #0x6e                @ 02120924 6e30
    add      r2, sp, #0x1a4           @ 02120926 69aa
    add      r2, sp, #0x10c           @ 02120928 43aa
    adr      r0, #0x2bc               @ 0212092A afa0
    ldrb     r5, [r2, #7]             @ 0212092C d579
    add      r5, sp, #0xe0            @ 0212092E 38ad
    ldr      r5, [pc, #0x58]          @ 02120930 164d
    add      r1, sp, #0x19c           @ 02120932 67a9
    strh     r6, [r3, #0x28]          @ 02120934 1e85
    add      r5, sp, #0x98            @ 02120936 26ad
    subs     r5, #0xc2                @ 02120938 c23d
    add      r4, sp, #8               @ 0212093A 02ac
    ldrb     r3, [r0, #1]             @ 0212093C 4378
    adr      r3, #0x2a8               @ 0212093E aaa3
    .word    0xABB1B7B5          @ 02120940
    .word    0xAD28D032          @ 02120944
    .word    0xA874F834          @ 02120948
    .word    0xA104057D          @ 0212094C
    .word    0xAD8388A5          @ 02120950
    .word    0xA3244A3A          @ 02120954
    .word    0xA4997796          @ 02120958
    .word    0xA03647EA          @ 0212095C
    .word    0xA486CBFE          @ 02120960
    .word    0xA99D433F          @ 02120964
    .word    0xA5DB7DE5          @ 02120968
    .word    0xAB0251AF          @ 0212096C
    .word    0xA7AB8426          @ 02120970
    .word    0xAD73BD7E          @ 02120974
    .word    0xAC591627          @ 02120978
    .word    0xA5941818          @ 0212097C
    .word    0xA48D4D4E          @ 02120980
    .word    0xA9D34A59          @ 02120984
    .word    0xA4E4F674          @ 02120988
    .word    0xA611334E          @ 0212098C
    .word    0xA2E676BF          @ 02120990
    .word    0xA70D5463          @ 02120994
    .word    0xA2C1BE61          @ 02120998
    .word    0xAE5C829A          @ 0212099C
    .word    0xA5D3F18C          @ 021209A0
    .word    0xAE8CBF05          @ 021209A4
    .word    0xAFB95949          @ 021209A8
    .word    0xAFEB9AFE          @ 021209AC

@ ======================================================================
@ sub_021209B0  [thumb]  addr=0x021209B0 size=0xEC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_021209B0:
    .thumb
    push     {r0, r1, r2, r4, lr}     @ 021209B0 17b5
    adr      r2, #0x354               @ 021209B2 d5a2
    cmp      r4, #0x88                @ 021209B4 882c
    adr      r5, #0x34c               @ 021209B6 d3a5
    strb     r6, [r7, #0xd]           @ 021209B8 7e73
    adr      r6, #0x3e0               @ 021209BA f8a6
    str      r6, [sp, #0x3b0]         @ 021209BC ec96
    add      r6, sp, #0x314           @ 021209BE c5ae
    subs     r3, #3                   @ 021209C0 033b
    add      r4, sp, #0xe8            @ 021209C2 3aac
    str      r4, [sp, #0x2a4]         @ 021209C4 a994
    adr      r3, #0x17c               @ 021209C6 5fa3
    adr      r0, #0x2f0               @ 021209C8 bca0
    adr      r1, #0x1c                @ 021209CA 07a1
    cmp      r1, #0x4d                @ 021209CC 4d29
    add      r1, sp, #0x28            @ 021209CE 0aa9
    adr      r5, #0x24                @ 021209D0 09a5
    adr      r0, #0x3a8               @ 021209D2 eaa0
    cdp2     p0, #9, c10, c4, c15, #5 @ 021209D4 94feafa0
    stm      r3!, {r1, r3, r4, r5, r6} @ 021209D8 7ac3
    adr      r7, #0x1f0               @ 021209DA 7ca7
    adds     r4, #0xe2                @ 021209DC e234
    add      r6, sp, #0x26c           @ 021209DE 9bae
    ble.w    #0x2167cf8               @ 021209E0 47f38aa1
    lsls     r7, r2, #0x14            @ 021209E4 1705
    adr      r6, #0xc4                @ 021209E6 31a6
    vldmia   pc!, {d26, d27, d28, d29, d30, d31} @ 021209E8 ffecdeab
    ldm      r7!, {r0, r2, r3, r5, r6} @ 021209EC 6dcf
    add      r5, sp, #0x114           @ 021209EE 45ad
    ldrh     r0, [r5, #0xe]           @ 021209F0 e889
    add      r7, sp, #0x1a8           @ 021209F2 6aaf
    b        loc_0212050C             @ 021209F4 8ae5
    .hword   0xA88E              @ 021209F6
    .word    0xAB54FFE4          @ 021209F8
    .word    0xA998F0DB          @ 021209FC
    .word    0xA62DA05D          @ 02120A00
    .word    0xAB9B8994          @ 02120A04
    .word    0xA3BBAFB3          @ 02120A08
    .word    0xA0918EFA          @ 02120A0C
    .word    0xA5B54A78          @ 02120A10
    .word    0xAC364D84          @ 02120A14
    .word    0xA1E4A337          @ 02120A18
    .word    0xA98522E5          @ 02120A1C
    .word    0xA5321F63          @ 02120A20
    .word    0xAB4A5AB1          @ 02120A24
    .word    0xAF46D095          @ 02120A28
    .word    0xAC976591          @ 02120A2C
    .word    0xADE2AE3A          @ 02120A30
    .word    0xA08E3568          @ 02120A34
    .word    0xA32A9A09          @ 02120A38
    .word    0xA5584AEC          @ 02120A3C
    .word    0xAE0D8417          @ 02120A40
    .word    0xAF0D0CBA          @ 02120A44
    .word    0xA39F5C08          @ 02120A48
    .word    0xAA5FACD2          @ 02120A4C
    .word    0xA8BA0D19          @ 02120A50
    .word    0xA6D17AE2          @ 02120A54
    .word    0xAC731D4A          @ 02120A58
    .word    0xA0292DE0          @ 02120A5C
    .word    0xAA13A16A          @ 02120A60
    .word    0xA540DB57          @ 02120A64
    .word    0xAF2DBCD9          @ 02120A68
    .word    0xAAEE4AC8          @ 02120A6C
    .word    0xA6E942EF          @ 02120A70
    .word    0xA03CE844          @ 02120A74
    .word    0xA491AE6A          @ 02120A78
    .word    0xAA14807D          @ 02120A7C
    .word    0xA2002633          @ 02120A80
    .word    0xA643217D          @ 02120A84
    .word    0xACD08435          @ 02120A88
    .word    0xA3726F72          @ 02120A8C
    .word    0xA79D6852          @ 02120A90
    .word    0xAEE8AAE0          @ 02120A94
    .word    0xA3B043E2          @ 02120A98

@ ======================================================================
@ sub_02120A9C  [thumb]  addr=0x02120A9C size=0x18C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02120A9C:
    .thumb
    push     {r2, r3, r6, r7, lr}     @ 02120A9C ccb5
    add      r4, sp, #0x388           @ 02120A9E e2ac
    str      r0, [r3, #0x70]          @ 02120AA0 1867
    add      r4, sp, #0x310           @ 02120AA2 c4ac
    adds     r2, #0xda                @ 02120AA4 da32
    add      r2, sp, #0x204           @ 02120AA6 81aa
    cdp      p9, #8, c10, c3, c13, #2 @ 02120AA8 83ee4da9
    bkpt     #0x80                    @ 02120AAC 80be
    .hword   0xAA08              @ 02120AAE
    .word    0xAD894344          @ 02120AB0
    .word    0xA26D2B22          @ 02120AB4
    .word    0xAB8B60FB          @ 02120AB8
    .word    0xA1D756B4          @ 02120ABC
    .word    0xAEEA728F          @ 02120AC0
    .word    0xA4A6AEF4          @ 02120AC4
    .hword   0x3723              @ 02120AC8
loc_02120ACA:
    adr      r5, #0x3d0               @ 02120ACA f4a5
    ldr      r3, [pc, #0x204]         @ 02120ACC 814b
    add      r5, sp, #0x214           @ 02120ACE 85ad
    ldr      r4, [r2, #0x38]          @ 02120AD0 946b
    adr      r1, #0x29c               @ 02120AD2 a7a1
    lsls     r0, r7, #0xf             @ 02120AD4 f803
    adr      r7, #0x1ac               @ 02120AD6 6ba7
    bkpt     #0x14                    @ 02120AD8 14be
    .hword   0xA9B9              @ 02120ADA
    .word    0xADBEC235          @ 02120ADC
    .word    0xA8350653          @ 02120AE0
    .word    0xA9026506          @ 02120AE4
    .word    0xA309BE81          @ 02120AE8
    .word    0xA6C15D5F          @ 02120AEC
    .word    0xAE151B76          @ 02120AF0
    .word    0xAD52BBBC          @ 02120AF4
    .word    0xA93DC0F6          @ 02120AF8
    .word    0xA0B2E21D          @ 02120AFC
    .word    0xA32E8D04          @ 02120B00
    .word    0xAE708E71          @ 02120B04
    .word    0xAA2938D2          @ 02120B08
    .word    0xA00A8DDC          @ 02120B0C
    .word    0xAC914430          @ 02120B10
    .word    0xA755AE9F          @ 02120B14
    .word    0xA55B9B4C          @ 02120B18
    .word    0xAA16429D          @ 02120B1C
    .word    0xAAF91A2C          @ 02120B20
    .word    0xAB8EA0A6          @ 02120B24
    .word    0xA0E7E8E0          @ 02120B28
    .word    0xAAA599BC          @ 02120B2C
    .word    0xAEFC50B0          @ 02120B30
    .word    0xAA2DE2FB          @ 02120B34
    .word    0xACAFCA8B          @ 02120B38
    .word    0xA936DFC0          @ 02120B3C
    .word    0xA0954C0C          @ 02120B40
    .word    0xA2859F9F          @ 02120B44
    .word    0xA8A671F5          @ 02120B48
    .word    0xA140A234          @ 02120B4C
    .word    0xA890BC0A          @ 02120B50
    .word    0xA7E2AF93          @ 02120B54
    .word    0xA0DE9599          @ 02120B58
    .word    0xA489AE58          @ 02120B5C
    .word    0xAFE58DA5          @ 02120B60
    .word    0xA5F02158          @ 02120B64
    .word    0xA9B2C6CC          @ 02120B68
    .word    0xA095E66E          @ 02120B6C
    .word    0xAE50425D          @ 02120B70
    .word    0xA9D1B6E2          @ 02120B74
    .word    0xA6E95BCB          @ 02120B78
    .word    0xA2E32667          @ 02120B7C
    .word    0xA4FE96FC          @ 02120B80
    .word    0xAAFF4E73          @ 02120B84
    .word    0xA16EE33E          @ 02120B88
    .word    0xA1E8AD6B          @ 02120B8C
    .word    0xA88BD47A          @ 02120B90
    .word    0xAB762267          @ 02120B94
    .word    0xAA9873B1          @ 02120B98
    .word    0xAA4B799A          @ 02120B9C
    .word    0xA978D211          @ 02120BA0
    .word    0xA5D3F024          @ 02120BA4
    .word    0xA46F4854          @ 02120BA8
    .word    0xAD11C4CA          @ 02120BAC
    .word    0xA64E3706          @ 02120BB0
    .word    0xA8200DF4          @ 02120BB4
    .word    0xAD055F3F          @ 02120BB8
    .word    0xA1F90E6B          @ 02120BBC
    .word    0xA86A051C          @ 02120BC0
    .word    0xA654DB99          @ 02120BC4
    .word    0xA7BB5659          @ 02120BC8
    .word    0xAD2F2AD2          @ 02120BCC
    .word    0xA9034442          @ 02120BD0
    .word    0xAC66FFF0          @ 02120BD4
    .word    0xA5D792D9          @ 02120BD8
    .word    0xAD384918          @ 02120BDC
    .word    0xA3027297          @ 02120BE0
    .word    0xAB948C70          @ 02120BE4
    .word    0xAE5947DA          @ 02120BE8
    .word    0xAD4226EC          @ 02120BEC
    .word    0xA5A6138C          @ 02120BF0
    .word    0xAA1CAA7E          @ 02120BF4
    .word    0xA74FEFDC          @ 02120BF8
    .word    0xA35C7E49          @ 02120BFC
    .word    0xA6E0A3BF          @ 02120C00
    .word    0xA4C2104B          @ 02120C04
    .word    0xA5A0D7CF          @ 02120C08
    .word    0xA8A0BAA7          @ 02120C0C
    .word    0xA5D46CF6          @ 02120C10
    .word    0xAC290506          @ 02120C14
    .word    0xACF68DEC          @ 02120C18
    .word    0xA99041EA          @ 02120C1C
    .word    0xA134D7A9          @ 02120C20
    .word    0xA55E85B1          @ 02120C24

@ ======================================================================
@ sub_02120C28  [thumb]  addr=0x02120C28 size=0xAC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02120C28:
    .thumb
    push     {r1, r3, r4, r5, r6, r7, lr} @ 02120C28 fab5
    add      r0, sp, #0x1f8           @ 02120C2A 7ea8
    cbnz     r3, #0x2120c70           @ 02120C2C 03bb
    add      r7, sp, #0x128           @ 02120C2E 4aaf
    orn      r2, r1, r0, lsl #11      @ 02120C30 61eac0a2
    asrs     r0, r4, #0xe             @ 02120C34 a013
    adr      r2, #0x170               @ 02120C36 5ca2
    ldrsh    r6, [r6, r3]             @ 02120C38 f65e
    adr      r0, #0x1ac               @ 02120C3A 6ba0
    setend   le                       @ 02120C3C 50b6
    add      r1, sp, #0x74            @ 02120C3E 1da9
    strb     r5, [r7, #0x1a]          @ 02120C40 bd76
    adr      r5, #0x2f8               @ 02120C42 bea5
    .word    0xA97CFC14          @ 02120C44
    .word    0xA364064E          @ 02120C48
    .word    0xA1919B8F          @ 02120C4C
    .word    0xAB44DB6C          @ 02120C50
    .word    0xA065F97B          @ 02120C54
    .word    0xA44B3D49          @ 02120C58
    .word    0xAE0DBF8B          @ 02120C5C
    .word    0xAF2A478E          @ 02120C60
    .word    0xAA29D5B7          @ 02120C64
    .word    0xA48ADEBC          @ 02120C68
    .word    0xAEE61722          @ 02120C6C
    .word    0xA5CF5C54          @ 02120C70
    .word    0xA779DAEE          @ 02120C74
    .word    0xA466DB6E          @ 02120C78
    .word    0xAEC8F9C8          @ 02120C7C
    .word    0xA850BCB1          @ 02120C80
    .word    0xAC5A73E7          @ 02120C84
    .word    0xAB47243D          @ 02120C88
    .word    0xA66D477F          @ 02120C8C
    .word    0xA5DAC7D6          @ 02120C90
    .word    0xA8B9D266          @ 02120C94
    .word    0xA566C39F          @ 02120C98
    .word    0xA91A9F4A          @ 02120C9C
    .word    0xA87429CB          @ 02120CA0
    .word    0xAF417023          @ 02120CA4
    .word    0xAB25F165          @ 02120CA8
    .word    0xA5618B90          @ 02120CAC
    .word    0xA5BD0074          @ 02120CB0
    .word    0xAF9B8C40          @ 02120CB4
    .word    0xA7ECB9CA          @ 02120CB8
    .word    0xA03A36DD          @ 02120CBC
    .word    0xA4CE9CE0          @ 02120CC0
    .word    0xA2B988B9          @ 02120CC4
    .word    0xA950CC6C          @ 02120CC8
    .word    0xA742785B          @ 02120CCC
    .word    0xA63BAB7E          @ 02120CD0

@ ======================================================================
@ sub_02120CD4  [thumb]  addr=0x02120CD4 size=0xFC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02120CD4:
    .thumb
    push     {r0, r1, r3, r4, r7, lr} @ 02120CD4 9bb5
    add      r3, sp, #0x218           @ 02120CD6 86ab
    str      r2, [r0, #0x10]          @ 02120CD8 0261
    adr      r4, #0x140               @ 02120CDA 50a4
    ldr      r5, [r7, #0xc]           @ 02120CDC fd68
    adr      r4, #0x174               @ 02120CDE 5da4
    lsls     r3, r7, #0x15            @ 02120CE0 7b05
    add      r4, sp, #0xcc            @ 02120CE2 33ac
    movs     r1, #0x1c                @ 02120CE4 1c21
    adr      r3, #0xa8                @ 02120CE6 2aa3
    ldrb     r3, [r6, #6]             @ 02120CE8 b379
    add      r7, sp, #0x18            @ 02120CEA 06af
    mcr      p0, #7, sl, c2, c6, #1   @ 02120CEC e2ee36a0
    strh     r4, [r1, r6]             @ 02120CF0 8c53
    add      r2, sp, #0x3f0           @ 02120CF2 fcaa
    adr      r7, #0x2cc               @ 02120CF4 b3a7
    add      r3, sp, #0x40            @ 02120CF6 10ab
    .word    0xA83AFA3F          @ 02120CF8
    .word    0xAE4224B5          @ 02120CFC
    .word    0xAE099E4B          @ 02120D00
    .word    0xAF4F6E9E          @ 02120D04
    .word    0xAF5626FF          @ 02120D08
    .word    0xA1BAF555          @ 02120D0C
    .word    0xACA424F7          @ 02120D10
    .word    0xA49DBFD3          @ 02120D14
    .word    0xA4A22D60          @ 02120D18
    .word    0xA6910174          @ 02120D1C
    .word    0xA5A60363          @ 02120D20
    .word    0xAB1B2868          @ 02120D24
    .word    0xA6D467CB          @ 02120D28
    .word    0xAD50874C          @ 02120D2C
    .word    0xAAB82CCB          @ 02120D30
    .word    0xA450CEFC          @ 02120D34
    .word    0xA01C767C          @ 02120D38
    .word    0xAEF543F0          @ 02120D3C
    .word    0xACC44EAC          @ 02120D40
    .word    0xADDCD029          @ 02120D44
    .word    0xABE3D09C          @ 02120D48
    .word    0xA107D039          @ 02120D4C
    .word    0xA1677CB1          @ 02120D50
    .word    0xAD791BD0          @ 02120D54
    .word    0xA3A21A35          @ 02120D58
    .word    0xAF56BDC2          @ 02120D5C
    .word    0xA50C6216          @ 02120D60
    .word    0xA1F2A80E          @ 02120D64
    .word    0xA86979DB          @ 02120D68
    .word    0xA773781E          @ 02120D6C
    .word    0xA733ED89          @ 02120D70
    .word    0xAADF2E00          @ 02120D74
    .word    0xA51D215E          @ 02120D78
    .word    0xA35A15A7          @ 02120D7C
    .word    0xA3CE90B6          @ 02120D80
    .word    0xA8C7DBC5          @ 02120D84
    .word    0xBBB934F2          @ 02120D88
    .word    0xC9BFC8E9          @ 02120D8C
    .word    0x5C47D535          @ 02120D90
    .word    0x68F03820          @ 02120D94
    .word    0x607912DC          @ 02120D98
    .word    0x644DD3DF          @ 02120D9C
    .word    0x604590E8          @ 02120DA0
    .word    0x6FAB1DEB          @ 02120DA4
    .word    0x6DEF4A09          @ 02120DA8
    .word    0x67E69A10          @ 02120DAC
    .word    0x68CB893F          @ 02120DB0
    .word    0x6AFAAEFA          @ 02120DB4
    .word    0x691F0B7E          @ 02120DB8
    .word    0x6796FCBA          @ 02120DBC
    .word    0x6EEEBD39          @ 02120DC0
    .word    0x6CEB5E30          @ 02120DC4
    .word    0x6FED558E          @ 02120DC8
    .word    0x5AF79E28          @ 02120DCC

@ ======================================================================
@ thunk_02120DD0  [thumb]  addr=0x02120DD0 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_02120DD0:
    .thumb
    push     {r3, r4, r5, r7, lr}     @ 02120DD0 b8b5
    str      r4, [r4, #0x54]          @ 02120DD2 6465
    b        loc_0212142E             @ 02120DD4 2be3
    .hword   0x6C4B              @ 02120DD6
    .word    0x6C112489          @ 02120DD8
    .word    0x60DA1BE2          @ 02120DDC
    .word    0x65530BD0          @ 02120DE0

@ ======================================================================
@ sub_02120DE4  [thumb]  addr=0x02120DE4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02120DE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02120DE4:
    .thumb
    subs     r3, #0x83                @ 02120DE4 833b
    str      r3, [r6, #0x24]          @ 02120DE6 7362
    subs     r7, r7, #4               @ 02120DE8 3f1f
    ldr      r2, [r7, #0x40]          @ 02120DEA 3a6c
    movs     r3, #0xe9                @ 02120DEC e923
    str      r1, [r6, #0x54]          @ 02120DEE 7165
    add      fp, sp, fp               @ 02120DF0 eb44
    str      r4, [r2]                 @ 02120DF2 1460
    b        loc_021208DA             @ 02120DF4 71e5
    .hword   0x6586              @ 02120DF6
    .word    0x653387DE          @ 02120DF8
    .word    0x6CEEA490          @ 02120DFC
    .word    0x6F7A3385          @ 02120E00
    .word    0x61F44552          @ 02120E04
    .word    0x61EF5DC5          @ 02120E08
loc_02120E0C:
    lsrs     r0, r1, #0x1b            @ 02120E0C c80e
    ldr      r7, [r5, #0x48]          @ 02120E0E af6c
    adr      r0, #0x34c               @ 02120E10 d3a0
    str      r1, [r0, #0x18]          @ 02120E12 8161
    str      r5, [r1, #0x30]          @ 02120E14 0d63
    str      r5, [r5, #0x1c]          @ 02120E16 ed61
    ble      sub_02120DE4             @ 02120E18 e4dd
    str      r6, [r2, #0x64]          @ 02120E1A 5666
    bne      loc_02120EBE             @ 02120E1C 4fd1
loc_02120E1E:
    str      r7, [r3, #0x40]          @ 02120E1E 1f64
    vselvs.f32 s13, s14, s11            @ 02120E20 57fe256a
    .word    0x5F27F2D5          @ 02120E24
    .word    0x6C22A6B7          @ 02120E28

@ ======================================================================
@ sub_02120E2C  [thumb]  addr=0x02120E2C size=0x200  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_02120E2C:
    .thumb
    push     {r1, r2, r4, r6, lr}     @ 02120E2C 56b5
    ldr      r6, [r0, #8]             @ 02120E2E 8668
    bge      loc_02120E1E             @ 02120E30 f5da
    str      r2, [r1, #0x34]          @ 02120E32 4a63
    lsrs     r0, r2, #0x1b            @ 02120E34 d00e
    str      r2, [r1, #0xc]           @ 02120E36 ca60
    ldr      r3, [sp, #0x12c]         @ 02120E38 4b9b
    str      r6, [r0, #0x1c]          @ 02120E3A c661
    ldrh     r2, [r0, r6]             @ 02120E3C 825b
    ldr      r6, [r1, #0x70]          @ 02120E3E 0e6f
    add      r2, sp, #0xfc            @ 02120E40 3faa
    str      r6, [r7, #0x48]          @ 02120E42 be64
    ittet    gt                       @ 02120E44 c5bf
    str      r2, [r4, #0x48]          @ 02120E46 a264
    ldr      r1, [r2, #0x4c]          @ 02120E48 d16c
    str      r2, [r7, #0x18]          @ 02120E4A ba61
    stm      r5!, {r2, r5, r6, r7}    @ 02120E4C e4c5
    str      r6, [r1, #0x38]          @ 02120E4E 8e63
    adds     r5, #0x26                @ 02120E50 2635
    ldrsh    r4, [r4, r4]             @ 02120E52 245f
    bpl      loc_02120EB2             @ 02120E54 2dd5
    ldr      r7, [r7, #0x6c]          @ 02120E56 ff6e
    asrs     r6, r7, #0x12            @ 02120E58 be14
    str      r6, [r3, #0x1c]          @ 02120E5A de61
    subs     r5, #0x55                @ 02120E5C 553d
    str      r7, [r5, #0x68]          @ 02120E5E af66
    b        loc_02120ACA             @ 02120E60 33e6
    .hword   0x6262              @ 02120E62
    .word    0x69599464          @ 02120E64
    .word    0x6D4435C3          @ 02120E68
    .word    0x6102BCE7          @ 02120E6C
    .word    0x6DB2C057          @ 02120E70
    .word    0x6FBE3547          @ 02120E74
loc_02120E78:
    mrc      p14, #0, r6, c12, c8, #5 @ 02120E78 1ceeb86e
    str      r1, [sp, #0x380]         @ 02120E7C e091
    ldr      r1, [r4, #0x1c]          @ 02120E7E e169
    lsls     r1, r5, #0xa             @ 02120E80 a902
    str      r2, [r6, #0x74]          @ 02120E82 7267
    subs     r6, r5, #7               @ 02120E84 ee1f
    ldr      r0, [r2, #0x5c]          @ 02120E86 d06d
    bmi      loc_02120F02             @ 02120E88 3bd4
    str      r7, [r6, #0x74]          @ 02120E8A 7767
    cmp      r1, #0x97                @ 02120E8C 9729
    str      r5, [r3, #0x50]          @ 02120E8E 1d65
    cmp      r0, #0x9b                @ 02120E90 9b28
    ldr      r2, [r3, #0x6c]          @ 02120E92 da6e
    subs     r5, r3, r0               @ 02120E94 1d1a
    str      r0, [r2, #0x1c]          @ 02120E96 d061
    .word    0x6CA8FAAC          @ 02120E98
    .word    0x68950051          @ 02120E9C
    .word    0x60FA4DDE          @ 02120EA0
    .word    0x6835210D          @ 02120EA4
    .word    0x65B8E394          @ 02120EA8
    .word    0x626524AA          @ 02120EAC
    .hword   0xE18A              @ 02120EB0
loc_02120EB2:
    ldr      r7, [r2, #0x1c]          @ 02120EB2 d769
    mcr2     p0, #6, r5, c5, c4, #0   @ 02120EB4 c5fe1450
    ldrb     r0, [r1, #9]             @ 02120EB8 487a
    ldrb     r0, [r7, r0]             @ 02120EBA 385c
    sxth     r0, r2                   @ 02120EBC 10b2
loc_02120EBE:
    strb     r3, [r2, r3]             @ 02120EBE d354
    vst4.32  {d21, d22, d23, d24}, [r7:0x100], lr @ 02120EC0 47f9be50
    ldrb     r1, [r6, #0xc]           @ 02120EC4 317b
    strb     r7, [r0, r5]             @ 02120EC6 4755
    lsrs     r3, r6, #0x19            @ 02120EC8 730e
    ldrsb    r6, [r4, r6]             @ 02120ECA a657
    lsrs     r3, r3, #2               @ 02120ECC 9b08
    strh     r5, [r5, r6]             @ 02120ECE ad53
    add      r4, sp, #0x270           @ 02120ED0 9cac
    strb     r5, [r4, r3]             @ 02120ED2 e554
    strb     r3, [r2, #4]             @ 02120ED4 1371
    ldrsh    r4, [r2, r7]             @ 02120ED6 d45f
    ldr      r7, [pc, #0x168]         @ 02120ED8 5a4f
    ldr      r4, [r3, r5]             @ 02120EDA 5c59
    subs     r2, #0xe4                @ 02120EDC e43a
    strb     r0, [r7, r6]             @ 02120EDE b855
    rsbs     r4, r2, #0               @ 02120EE0 5442
    ldrsb    r0, [r1, r0]             @ 02120EE2 0856
    bvs      loc_02120E78             @ 02120EE4 c8d6
    ldrsh    r4, [r4, r3]             @ 02120EE6 e45e
    str      r6, [sp, #0x1ac]         @ 02120EE8 6b96
    strh     r3, [r4, r1]             @ 02120EEA 6352
    adds     r5, #0xd2                @ 02120EEC d235
    ldrsb    r3, [r5, r7]             @ 02120EEE eb57
    asrs     r2, r0, #7               @ 02120EF0 c211
    ldrsb    r4, [r7, r5]             @ 02120EF2 7c57
    bne      loc_02120E0C             @ 02120EF4 8ad1
    ldrh     r6, [r1, r1]             @ 02120EF6 4e5a
    ldc      p12, c5, [r5], #0x2a8    @ 02120EF8 b5ecaa5c
    push     {r1, r6, r7}             @ 02120EFC c2b4
    strh     r3, [r2, r2]             @ 02120EFE 9352
    adc      r4, lr, #0x1aa00000      @ 02120F00 4ef1d554
    stm      r7!, {r0, r2, r6}        @ 02120F04 45c7
    str      r7, [r1, r2]             @ 02120F06 8f50
    stc      p15, c5, [fp, #-0x74]!   @ 02120F08 2bed1d5f
    ldr      r0, [r4, #0x10]          @ 02120F0C 2069
    strh     r3, [r7, r0]             @ 02120F0E 3b52
    stm      r0!, {r7}                @ 02120F10 80c0
    ldrb     r3, [r7, r0]             @ 02120F12 3b5c
    ldrb     r0, [r1, #2]             @ 02120F14 8878
    ldr      r6, [r3, r6]             @ 02120F16 9e59
    .word    0x5F92F6BA          @ 02120F18
    .word    0x5CD60FB9          @ 02120F1C
    .word    0x54840E0F          @ 02120F20
    .word    0x5FEBF0D0          @ 02120F24
    .word    0x4D8D733A          @ 02120F28
    .word    0x51CC9B96          @ 02120F2C
    .word    0x572CCA1C          @ 02120F30
    .word    0x4967B101          @ 02120F34
    .word    0x637AC6B4          @ 02120F38
    .word    0x6F089CB2          @ 02120F3C
    .word    0x6DD03B8A          @ 02120F40
    .word    0x6D72CD00          @ 02120F44
    .word    0x6B51E1A4          @ 02120F48
    .word    0x60CA8BCD          @ 02120F4C
    .word    0x66097354          @ 02120F50
    .word    0x65509822          @ 02120F54
    .word    0x687349EA          @ 02120F58
    .word    0x6CA43A2A          @ 02120F5C
    .word    0x6AFDBBA4          @ 02120F60
    .word    0x6E804902          @ 02120F64
    .word    0x627DDF53          @ 02120F68
    .word    0x6F741009          @ 02120F6C
    .word    0x607903F5          @ 02120F70
    .word    0x63ADCF2B          @ 02120F74
    .word    0x660F8285          @ 02120F78
    .word    0x6D7CB845          @ 02120F7C
    .word    0x67B609D5          @ 02120F80
    .word    0x686247B0          @ 02120F84
    .word    0x5CDAB20D          @ 02120F88
    .word    0x55509327          @ 02120F8C
    .word    0x435EE19E          @ 02120F90
    .word    0x72A86FF4          @ 02120F94
    .word    0xC3EA09EF          @ 02120F98
    .word    0x3EED1CA6          @ 02120F9C
    .word    0x3C6368FE          @ 02120FA0
    .word    0x5026DDD9          @ 02120FA4
    .word    0x542696CD          @ 02120FA8
    .word    0x807D2D9F          @ 02120FAC
    .word    0x431BE412          @ 02120FB0
    .word    0x24FF2485          @ 02120FB4
    .word    0x6C936671          @ 02120FB8
    .word    0x924241B1          @ 02120FBC
    .word    0x2E52692A          @ 02120FC0
    .word    0x751EB33B          @ 02120FC4
    .word    0x640F8DD8          @ 02120FC8
    .word    0x576730C3          @ 02120FCC
    .word    0xEB17EBB4          @ 02120FD0
    .word    0xF1F86F3D          @ 02120FD4
    .word    0xD69D1029          @ 02120FD8
    .word    0x060B4B36          @ 02120FDC | HW: VRAM
    .word    0xC5BD862D          @ 02120FE0
    .word    0xFC39CCFC          @ 02120FE4
    .word    0x10776D94          @ 02120FE8
    .word    0xC35EBDCD          @ 02120FEC
    .word    0x14C337D2          @ 02120FF0
    .word    0xF8DEF17B          @ 02120FF4
    .word    0xFC0C2D3A          @ 02120FF8
    .word    0x22BFE694          @ 02120FFC
    .word    0x7D10C44C          @ 02121000
    .word    0xE817162A          @ 02121004
    .word    0x052F1958          @ 02121008
    .word    0xDB13E7FD          @ 0212100C
    .word    0x9D54332F          @ 02121010
    .word    0x440660CF          @ 02121014
    .word    0x5FA3037B          @ 02121018
    .word    0x50477299          @ 0212101C
    .word    0x7E22A07B          @ 02121020
    .word    0x65FF59B1          @ 02121024
    .word    0xA4C9A67F          @ 02121028

@ ======================================================================
@ sub_0212102C  [thumb]  addr=0x0212102C size=0x52  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0212102C:
    .thumb
    push     {r1, r3, r7, lr}         @ 0212102C 8ab5
    add      r4, sp, #0xfc            @ 0212102E 3fac
    movs     r7, #0x49                @ 02121030 4927
    .hword   0xF414              @ 02121032
    .word    0xFFD0C8ED          @ 02121034
    .word    0xF8651646          @ 02121038
    .word    0xFA77D35C          @ 0212103C
    .word    0xFCC1B087          @ 02121040
    .word    0xF719DE98          @ 02121044
    .word    0xFFA81A44          @ 02121048
    .word    0x81F38F45          @ 0212104C
    .word    0xD0BE1206          @ 02121050
    .word    0x71951B45          @ 02121054
    .word    0xFDEB7BC8          @ 02121058
    .word    0xD921C4E0          @ 0212105C
    .word    0xFB87F902          @ 02121060
    .word    0xFFA13756          @ 02121064
    .word    0xF440E6BD          @ 02121068
    .word    0xEB7F9D5A          @ 0212106C
    .word    0xA3F31EEA          @ 02121070
    .word    0xB17866AC          @ 02121074
    .word    0xB79B090B          @ 02121078
    .hword   0x7783              @ 0212107C

@ ======================================================================
@ sub_0212107E  [thumb]  addr=0x0212107E size=0x92  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02121110
@   - Called from 0 known site(s)
@ ======================================================================
sub_0212107E:
    .thumb
    push     {r0, r4, r5, lr}         @ 0212107E 31b5
    str      r7, [r3, #0x10]          @ 02121080 1f61
    cbnz     r2, #0x2121094           @ 02121082 3ab9
    blt      sub_02121110             @ 02121084 44db
    cbnz     r4, #0x21210b8           @ 02121086 bcb9
    cmp      r4, #0xa1                @ 02121088 a12c
    ittet    al                       @ 0212108A e5bf
    strh     r1, [r6, #0x14]          @ 0212108C b182
    str      r0, [sp, #0xb4]          @ 0212108E 2d90
    b.w      #0x2c06eb2               @ 02121090 e5f20f9f
    .word    0x0F8ED76D          @ 02121094
    .word    0xC72693FF          @ 02121098
    .word    0xD92DCDA5          @ 0212109C
    .word    0xBEC0C7CC          @ 021210A0
    .word    0x9D246BC5          @ 021210A4
    .word    0x99A3904A          @ 021210A8
    .word    0xA4E68730          @ 021210AC
    .word    0x03B189B2          @ 021210B0
    .word    0xD82214DD          @ 021210B4
    .word    0xD09687A7          @ 021210B8
    .word    0xD424341E          @ 021210BC
    .word    0xA8E5023B          @ 021210C0
    .word    0x934F0288          @ 021210C4
    .word    0x91EE6006          @ 021210C8
    .word    0x9F107ACB          @ 021210CC
    .word    0x9396074A          @ 021210D0
    .word    0x9E4E9508          @ 021210D4
    .word    0x9D89E596          @ 021210D8
    .word    0x968C0880          @ 021210DC
    .word    0x93489188          @ 021210E0
    .word    0x95D0FE3F          @ 021210E4
    .word    0x90701115          @ 021210E8
    .word    0x9890E2A4          @ 021210EC
    .word    0x98BEB675          @ 021210F0
    .word    0x9951F893          @ 021210F4
    .word    0x9E4ACA9B          @ 021210F8
    .word    0x9DB9578C          @ 021210FC
    .word    0x9CE54BEC          @ 02121100
    .word    0x90037317          @ 02121104
    .word    0x95A1BCA0          @ 02121108
    .word    0x9F8DAD78          @ 0212110C

@ ======================================================================
@ sub_02121110  [thumb]  addr=0x02121110 size=0x5A2  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_02121110:
    .thumb
    movs     r0, #0x36                @ 02121110 3620
    ldr      r5, [sp, #0x180]         @ 02121112 609d
    adds     r1, #0x53                @ 02121114 5331
    str      r0, [sp, #0x28]          @ 02121116 0a90
    str      r2, [r5, r4]             @ 02121118 2a51
    str      r0, [sp, #0x10]          @ 0212111A 0490
    subs     r2, #0xcd                @ 0212111C cd3a
    ldr      r0, [sp, #0x3b8]         @ 0212111E ee98
    strh     r0, [r4, #0x36]          @ 02121120 e086
    ldr      r1, [sp, #0x1fc]         @ 02121122 7f99
    movs     r0, #0xc2                @ 02121124 c220
    str      r5, [sp, #0x390]         @ 02121126 e495
    stm      r6!, {r1, r3, r4, r6, r7} @ 02121128 dac6
    str      r2, [sp, #0x354]         @ 0212112A d592
    bic.w    r6, r1, r1, lsr #6       @ 0212112C 21ea9196
    b.w      #0x2ab16ac               @ 02121130 90f1bc9a
    .word    0x94226B1A          @ 02121134
    .word    0x9490821B          @ 02121138
    .word    0x9A1A9B28          @ 0212113C
    .word    0x941CA2BA          @ 02121140
    .word    0x9C2DDF5D          @ 02121144
    .word    0x93B4F92F          @ 02121148
    .word    0x9D4AA673          @ 0212114C
    .word    0x903EF0CC          @ 02121150
    .word    0x9DA41887          @ 02121154
    .word    0x91FD9295          @ 02121158
    .word    0x9C348BAD          @ 0212115C
    .word    0x9132CA8F          @ 02121160
    .word    0x96DCDC32          @ 02121164
    .word    0x9FD9A224          @ 02121168
    .word    0x96994F5F          @ 0212116C
    .word    0x9A286CEC          @ 02121170
    .word    0x975A0535          @ 02121174
    .word    0x9F058496          @ 02121178
    .word    0x9FAD67C9          @ 0212117C
    .word    0x9C529347          @ 02121180
    .word    0x9CE8F3FA          @ 02121184
    .word    0x95A70796          @ 02121188
    .word    0x95764A19          @ 0212118C
    .word    0x9D18FCE5          @ 02121190
    .word    0x94B79E06          @ 02121194
    .word    0x92BE4034          @ 02121198
    .word    0x900FFC00          @ 0212119C
    .word    0x91A7049D          @ 021211A0
    .word    0x9D65A398          @ 021211A4
    .word    0x997A6861          @ 021211A8
    .word    0x9C3A6059          @ 021211AC
    .word    0x9A828F51          @ 021211B0
    .word    0x917571C5          @ 021211B4
    .word    0x91DA05CA          @ 021211B8
    .word    0x95C8F81A          @ 021211BC
    .word    0x929E752A          @ 021211C0
    .word    0x9346BE19          @ 021211C4
    .word    0x98468ED3          @ 021211C8
    .word    0x9D3A3A04          @ 021211CC
    .word    0x91AEC2EF          @ 021211D0
    .word    0x9833949B          @ 021211D4
    .word    0x90A26FBF          @ 021211D8
    .word    0x9B467DC5          @ 021211DC
    .word    0x94839B02          @ 021211E0
    .word    0x965587AE          @ 021211E4
    .word    0x9D093EDD          @ 021211E8
    .word    0x94CFCFCD          @ 021211EC
    .word    0x977BD933          @ 021211F0
    .word    0x9C3AB6D4          @ 021211F4
    .word    0x974BA107          @ 021211F8
    .word    0x90FCEE09          @ 021211FC
    .word    0x9D431FA3          @ 02121200
    .word    0x976C221B          @ 02121204
    .word    0x9ABDE873          @ 02121208
    .word    0x9D862F8F          @ 0212120C
    .word    0x9BABB457          @ 02121210
    .word    0x93D66108          @ 02121214
    .word    0x93A176B5          @ 02121218
    .word    0x902EAE7C          @ 0212121C
    .word    0x94E5C835          @ 02121220
    .word    0x9D16EE10          @ 02121224
    .word    0x9EAA9961          @ 02121228
    .word    0x931AE44A          @ 0212122C
    .word    0x96FA6C2F          @ 02121230
    .word    0x9DB2DB42          @ 02121234
    .word    0x97392267          @ 02121238
    .word    0x9C107FC7          @ 0212123C
    .word    0x90EDF7F4          @ 02121240
    .word    0x9516B833          @ 02121244
    .word    0x9C130490          @ 02121248
    .word    0x9C11DAC0          @ 0212124C
    .word    0x9D149F43          @ 02121250
    .word    0x9025C1FA          @ 02121254
    .word    0x92C40DF0          @ 02121258
    .word    0x9E1B67B9          @ 0212125C
    .word    0x96C67270          @ 02121260
    .word    0x9EF49353          @ 02121264
    .word    0x99572206          @ 02121268
    .word    0x9FB59539          @ 0212126C
    .word    0x97E78621          @ 02121270
    .word    0x9E7BDFB6          @ 02121274
    .word    0x91687A8F          @ 02121278
    .word    0x92A00C16          @ 0212127C
    .word    0x910CB1AB          @ 02121280
    .word    0x9C05C5EA          @ 02121284
    .word    0x9E137D43          @ 02121288
    .word    0x95E23301          @ 0212128C
    .word    0x95EC39DB          @ 02121290
    .word    0x97EAE5AA          @ 02121294
    .word    0x9A3C6FAD          @ 02121298
    .word    0x9E4C78A3          @ 0212129C
    .word    0x9D492DC1          @ 021212A0
    .word    0x9CF5AFEA          @ 021212A4
    .word    0x9614DB30          @ 021212A8
    .word    0x969E23BE          @ 021212AC
    .word    0x959FD8DF          @ 021212B0
    .word    0x9680DE0E          @ 021212B4
    .word    0x9307BD40          @ 021212B8
    .word    0x97684587          @ 021212BC
    .word    0x989CD5DD          @ 021212C0
    .word    0x957656B6          @ 021212C4
    .word    0x9240DF79          @ 021212C8
    .word    0x97165BA4          @ 021212CC
    .word    0x9AB6E5CE          @ 021212D0
    .word    0x911D35DE          @ 021212D4
    .word    0x9C157E31          @ 021212D8
    .word    0x9C3CF68F          @ 021212DC
    .word    0x9F9C712A          @ 021212E0
    .word    0x92A7E64E          @ 021212E4
    .word    0x975EDC8C          @ 021212E8
    .word    0x9FF59C5C          @ 021212EC
    .word    0x9DFF101C          @ 021212F0
    .word    0x9C73E44F          @ 021212F4
    .word    0x9A77C7DB          @ 021212F8
    .word    0x938B64D2          @ 021212FC
    .word    0x94977243          @ 02121300
    .word    0x97B91F16          @ 02121304
    .word    0x96A3399B          @ 02121308
    .word    0x926E4C9D          @ 0212130C
    .hword   0x591F              @ 02121310
loc_02121312:
    ldr      r2, [sp, #0x204]         @ 02121312 819a
    adds     r1, r1, #4               @ 02121314 091d
    ldr      r3, [sp, #0xac]          @ 02121316 2b9b
    ldrb     r0, [r1, #0x17]          @ 02121318 c87d
    str      r2, [sp, #0x184]         @ 0212131A 6192
    ldrh     r4, [r2, #0x26]          @ 0212131C d48c
    str      r0, [sp, #0x1a0]         @ 0212131E 6890
    vst2.16  {d9, d10}, [sb], r2      @ 02121320 09f94298
    str      r0, [r4, #0x7c]          @ 02121324 e067
    ldr      r6, [sp, #0x1fc]         @ 02121326 7f9e
    .word    0x9250E80F          @ 02121328
    .word    0x9EC89B6F          @ 0212132C
    .word    0x9AD05FC8          @ 02121330
    .word    0x97D68F2D          @ 02121334
    .word    0x9E118577          @ 02121338
    .word    0x985C5425          @ 0212133C
    .word    0x9B9D8F67          @ 02121340
    .word    0x98ACCB4F          @ 02121344
    .word    0x9E6924D5          @ 02121348
    .word    0x9467A0B2          @ 0212134C
    .word    0x94870C08          @ 02121350
    .word    0x92A6E079          @ 02121354
    .word    0x954B4C4A          @ 02121358
    .word    0x9E30A51B          @ 0212135C
    .word    0x92609A44          @ 02121360
    .word    0x93265802          @ 02121364
    .word    0x93629B8B          @ 02121368
    .word    0x9F4C9539          @ 0212136C
    .word    0x95326517          @ 02121370
    .word    0x95545080          @ 02121374
    .word    0x9DC1B90B          @ 02121378
    .word    0x907C7DAA          @ 0212137C
    .word    0x9F599C62          @ 02121380
    .word    0x9B015112          @ 02121384
    .word    0x9E54F8B2          @ 02121388
    .word    0x93D469A6          @ 0212138C
    .word    0x90DAEB02          @ 02121390
    .word    0x968E086A          @ 02121394
    .word    0x98D2F6E0          @ 02121398
    .word    0x920D706A          @ 0212139C
    .word    0x933FD8A6          @ 021213A0
    .word    0x9B47B3C9          @ 021213A4
    .word    0x9726D44E          @ 021213A8
    .word    0x9CBB911A          @ 021213AC
    .word    0x9FAC4ACC          @ 021213B0
    .word    0x92C2E6EE          @ 021213B4
    .word    0x95D9C0D5          @ 021213B8
    .word    0x95C9CACF          @ 021213BC
    .word    0x92E124BF          @ 021213C0
    .word    0x927BAA92          @ 021213C4
    .word    0x906274B8          @ 021213C8
    .word    0x9D199A49          @ 021213CC
    .word    0x98F1034D          @ 021213D0
    .word    0x991111EA          @ 021213D4
    .word    0x9DB78C34          @ 021213D8
    .word    0x93317FF8          @ 021213DC
    .word    0x95EC39B4          @ 021213E0
    .word    0x946F70E5          @ 021213E4
    .word    0x992A47BE          @ 021213E8
    .word    0x9BD4F77E          @ 021213EC
    .word    0x9739FA6A          @ 021213F0
    .word    0x94419E6D          @ 021213F4
    .word    0x975FEC6F          @ 021213F8
    .word    0x9AAAFB84          @ 021213FC
    .word    0x91745245          @ 02121400
    .word    0x9238CACE          @ 02121404
    .word    0x9CA5BDD8          @ 02121408
    .word    0x97A0ECFC          @ 0212140C
    .word    0x9031BE08          @ 02121410
    .word    0x9E22714C          @ 02121414
    .word    0x92283141          @ 02121418
    .word    0x95DF7085          @ 0212141C
    .word    0x92212CF9          @ 02121420
    .word    0x9AA9238B          @ 02121424
    .word    0x91E7D482          @ 02121428
    .hword   0xEE5B              @ 0212142C
loc_0212142E:
    str      r3, [sp, #0x20c]         @ 0212142E 8393
    push     {r0, r2, r3, r5}         @ 02121430 2db4
    ldr      r4, [sp, #0x64]          @ 02121432 199c
    bpl      loc_02121512             @ 02121434 6dd5
    ldr      r7, [sp, #0xe4]          @ 02121436 399f
    cbnz     r4, #0x2121452           @ 02121438 5cb9
    str      r6, [sp, #0x1ec]         @ 0212143A 7b96
    adds     r2, #0x6e                @ 0212143C 6e32
    ldr      r4, [sp, #0x388]         @ 0212143E e29c
    stm      r1!, {r2, r7}            @ 02121440 84c1
    ldr      r3, [sp, #0xec]          @ 02121442 3b9b
    b        loc_02121312             @ 02121444 65e7
    .hword   0x9E45              @ 02121446
    .word    0x95D7939E          @ 02121448
    .word    0x92866A9E          @ 0212144C
    .word    0x90F69C2A          @ 02121450
    .word    0x91FF0D3E          @ 02121454
    .word    0x98D99368          @ 02121458
    .word    0x9A23AC14          @ 0212145C
    .word    0x95C23F0C          @ 02121460
    .word    0x9EACED25          @ 02121464
    .word    0x9D4CA9DA          @ 02121468
    .word    0x9D609915          @ 0212146C
    .word    0x931D3F46          @ 02121470
    .word    0x94BA7558          @ 02121474
    .word    0x905C35E4          @ 02121478
    .word    0x9987A6CA          @ 0212147C
    .word    0x9DE16D07          @ 02121480
    .word    0x9CF6390B          @ 02121484
    .word    0x972564C3          @ 02121488
    .word    0x92CFEB56          @ 0212148C
    .word    0x94386E6C          @ 02121490
    .word    0x9B381BBF          @ 02121494
    .word    0x9B8CA66F          @ 02121498
    .word    0x9B1F59AE          @ 0212149C
    .word    0x96AEAE99          @ 021214A0
    .word    0x92D24482          @ 021214A4
    .word    0x99215515          @ 021214A8
    .word    0x9D38887B          @ 021214AC
    .word    0x98248FDB          @ 021214B0
    .word    0x958FC22C          @ 021214B4
    .word    0x91A00FD3          @ 021214B8
    .word    0x9908E076          @ 021214BC
    .word    0x99FCDD2C          @ 021214C0
    .word    0x96B70226          @ 021214C4
    .word    0x93E111F4          @ 021214C8
    .word    0x982C989C          @ 021214CC
    .word    0x9C7AF43E          @ 021214D0
    .word    0x900622B6          @ 021214D4
    .word    0x93C4DB89          @ 021214D8
    .word    0x9D2D6E63          @ 021214DC
    .word    0x96368AF9          @ 021214E0
    .word    0x9AE1D944          @ 021214E4
    .word    0x9DE0B7D6          @ 021214E8
    .word    0x9AB13381          @ 021214EC
    .word    0x9B1C6680          @ 021214F0
    .word    0x998BE3BD          @ 021214F4
    .word    0x922D88CF          @ 021214F8
    .word    0x9EC535E0          @ 021214FC
    .word    0x917AF836          @ 02121500
    .word    0x941EC910          @ 02121504
    .word    0x931C6C43          @ 02121508
    .word    0x9B896BFF          @ 0212150C
    .hword   0xE140              @ 02121510
loc_02121512:
    ldr      r4, [sp, #0x1ec]         @ 02121512 7b9c
    stm      r2!, {r0, r1, r4}        @ 02121514 13c2
    ldr      r5, [sp, #0x2d0]         @ 02121516 b49d
    lsls     r2, r6, #2               @ 02121518 b200
    ldr      r0, [sp, #0x298]         @ 0212151A a698
    subs     r4, r5, r7               @ 0212151C ec1b
    str      r0, [sp, #0x98]          @ 0212151E 2690
    ldrsb    r5, [r7, r6]             @ 02121520 bd57
    ldr      r7, [sp, #0x188]         @ 02121522 629f
    strh     r6, [r6, #8]             @ 02121524 3681
    str      r7, [sp, #0x234]         @ 02121526 8d97
    str      r7, [r2, #0x78]          @ 02121528 9767
    str      r2, [sp, #0x1e0]         @ 0212152A 7892
    stm      r3!, {r0, r1, r5, r6}    @ 0212152C 63c3
    ldr      r1, [sp, #0x38c]         @ 0212152E e399
    strb     r4, [r6, #1]             @ 02121530 7470
    ldr      r2, [sp, #0xb4]          @ 02121532 2d9a
    strb     r6, [r1, r0]             @ 02121534 0e54
    ldr      r7, [sp, #0x130]         @ 02121536 4c9f
    ldrh     r0, [r1, #4]             @ 02121538 8888
    str      r6, [sp, #0x28c]         @ 0212153A a396
    subs     r6, r4, #3               @ 0212153C e61e
    ldr      r7, [sp, #0x35c]         @ 0212153E d79f
    cmn      r6, r3                   @ 02121540 de42
    ldr      r5, [sp, #0x2dc]         @ 02121542 b79d
    str      r6, [sp, #0x31c]         @ 02121544 c796
    str      r2, [sp, #0x174]         @ 02121546 5d92
    adds     r4, #0x25                @ 02121548 2534
    ldr      r0, [sp, #0x36c]         @ 0212154A db98
    str      r3, [r4, r3]             @ 0212154C e350
    str      r1, [sp, #0x3ec]         @ 0212154E fb91
    strh     r0, [r7, r2]             @ 02121550 b852
    ldr      r7, [sp, #0x3b0]         @ 02121552 ec9f
    ldr      r6, [pc, #0x2f8]         @ 02121554 be4e
    str      r6, [sp, #0x2a0]         @ 02121556 a896
    asrs     r7, r7, #0x1f            @ 02121558 ff17
    ldr      r1, [sp, #0x6c]          @ 0212155A 1b99
    add      r5, sp, #0x124           @ 0212155C 49ad
    ldr      r2, [sp, #0x3d4]         @ 0212155E f59a
    movs     r0, #0xb5                @ 02121560 b520
    ldr      r6, [sp, #0x27c]         @ 02121562 9f9e
    adr      r0, #0x1d8               @ 02121564 76a0
    str      r0, [sp, #0x2e8]         @ 02121566 ba90
    subs     r7, #0xff                @ 02121568 ff3f
    ldr      r3, [sp, #0x16c]         @ 0212156A 5b9b
    lsrs     r2, r4, #0x1d            @ 0212156C 620f
    ldr      r5, [sp, #0x1b4]         @ 0212156E 6d9d
    ldm      r7!, {r0, r3, r4, r6}    @ 02121570 59cf
    ldr      r6, [sp, #0x234]         @ 02121572 8d9e
    ldrb     r1, [r3, #1]             @ 02121574 5978
    ldr      r0, [sp, #0x238]         @ 02121576 8e98
    subs     r7, #0xb6                @ 02121578 b63f
    ldr      r3, [sp, #0x188]         @ 0212157A 629b
    ldm      r1, {r1, r3, r4}         @ 0212157C 1ac9
    ldr      r6, [sp, #0x26c]         @ 0212157E 9b9e
    strb     r1, [r6, r7]             @ 02121580 f155
    str      r1, [sp, #0x38c]         @ 02121582 e391
    ldrb     r4, [r7, r0]             @ 02121584 3c5c
    ldr      r3, [sp, #0x44]          @ 02121586 119b
    ldr      r6, [pc, #0x208]         @ 02121588 824e
    str      r1, [sp, #0x64]          @ 0212158A 1991
    ldrh     r7, [r6, #0x14]          @ 0212158C b78a
    str      r3, [sp, #0x350]         @ 0212158E d493
    pop      {r1, r2, r4, r5, pc}     @ 02121590 36bd
    .hword   0x9096              @ 02121592
    .word    0x9C207E2C          @ 02121594
    .word    0x95C62177          @ 02121598
    .word    0x9770C993          @ 0212159C
    .word    0x901FE4DA          @ 021215A0
    .word    0x94235E81          @ 021215A4
    .word    0x93BD3418          @ 021215A8
    .word    0x989062E4          @ 021215AC
    .word    0xC2EDEDB8          @ 021215B0
    .word    0xCD3C0AAA          @ 021215B4
    .word    0xC9B45638          @ 021215B8
    .word    0xC4C678FA          @ 021215BC
    .word    0xCDFB7BB5          @ 021215C0
    .word    0xC8A38EE4          @ 021215C4
    .word    0xCEB1ED67          @ 021215C8
    .word    0xC43B30B0          @ 021215CC
    .word    0xCA338F97          @ 021215D0
    .word    0xCC86A298          @ 021215D4
    .word    0xCAA4088B          @ 021215D8
    .word    0xC863FCF8          @ 021215DC
    .word    0xCF962F9D          @ 021215E0
    .word    0xC1DF9448          @ 021215E4
    .word    0xC287773C          @ 021215E8
    .word    0xC5971473          @ 021215EC
    .word    0xD8055379          @ 021215F0
    .word    0x0559648D          @ 021215F4
    .word    0xE0DA2A49          @ 021215F8
    .word    0xFC708DEB          @ 021215FC
    .word    0xEBF79A8D          @ 02121600
    .word    0x7D5AF7EF          @ 02121604
    .word    0x85E1C005          @ 02121608
    .word    0xAE7504BE          @ 0212160C
    .word    0xCF0FC0CC          @ 02121610
    .word    0x80BD4DA6          @ 02121614
    .word    0x9CDDC64D          @ 02121618
    .word    0xC408A5C5          @ 0212161C
    .word    0x93A6F9DE          @ 02121620
    .word    0x89C56AA4          @ 02121624
    .word    0x8749448B          @ 02121628
    .word    0xB3B940C7          @ 0212162C
    .word    0xBBB5F28F          @ 02121630
    .word    0xEBA11F92          @ 02121634
    .word    0xECD14159          @ 02121638
    .word    0xE2C41B4E          @ 0212163C
    .word    0xD42280F3          @ 02121640
    .word    0xB10DCA81          @ 02121644
    .word    0xBF89431D          @ 02121648
    .word    0xB763F221          @ 0212164C
    .word    0xB39F0CB3          @ 02121650
    .word    0xBC9EB050          @ 02121654
    .word    0xB4E627B5          @ 02121658
    .word    0xB40B97CB          @ 0212165C
    .word    0xBFABBADA          @ 02121660
    .word    0xB77EE17D          @ 02121664
    .word    0xB2B8148C          @ 02121668
    .word    0xB3ECDD86          @ 0212166C
    .word    0xB087649A          @ 02121670
    .word    0xB1DE03FE          @ 02121674
    .word    0xB95B217F          @ 02121678
    .word    0xB4ABD902          @ 0212167C
    .word    0xB87DE6E5          @ 02121680
    .word    0xB7665EBB          @ 02121684
    .word    0xB28AE7F2          @ 02121688
    .word    0xBFCC9A6C          @ 0212168C
    .word    0xB064CF2E          @ 02121690
    .word    0xB3435BBE          @ 02121694
    .word    0xBC56BB18          @ 02121698
    .word    0xBECC49F8          @ 0212169C
    .word    0xB3621041          @ 021216A0
    .word    0xB0ED1411          @ 021216A4
    .word    0xB2621AEE          @ 021216A8
    .word    0xBA32B7BB          @ 021216AC
    .hword   0x167B              @ 021216B0

@ ======================================================================
@ sub_021216B2  [thumb]  addr=0x021216B2 size=0x7A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_021216B2:
    .thumb
    push     {r0, r1, r6, r7, lr}     @ 021216B2 c3b5
    str      r5, [sp, #0x380]         @ 021216B4 e095
    push     {r0, r2, r3, r5, r6, r7} @ 021216B6 edb4
    str      r3, [sp, #0x26c]         @ 021216B8 9b93
    uxtb     r7, r4                   @ 021216BA e7b2
    strh     r7, [r5, #0x2c]          @ 021216BC af85
    rev16    r3, r0                   @ 021216BE 43ba
    beq      loc_02121758             @ 021216C0 4ad0
    .hword   0xB6E6              @ 021216C2
    .word    0xBAFD36B7          @ 021216C4
    .word    0xB86CCEAE          @ 021216C8
    .word    0xB8ACA40F          @ 021216CC
    .word    0xB1CEE6D7          @ 021216D0
    .word    0xBD302628          @ 021216D4
    .word    0xBAF964E0          @ 021216D8
    .word    0xBA7093ED          @ 021216DC
    .word    0xBF66FB64          @ 021216E0
loc_021216E4:
    ldrb     r0, [r5, #0x12]          @ 021216E4 a87c
    sub      sp, #0x18                @ 021216E6 86b0
    subs     r2, #0xb4                @ 021216E8 b43a
    rev16    r3, r4                   @ 021216EA 63ba
    b.w      #0x1e250de               @ 021216EC 03f5f7bc
    .word    0xB98E19D6          @ 021216F0
    .word    0xB0B276F1          @ 021216F4
    .word    0xBE27219B          @ 021216F8
    .word    0xB75BDAC4          @ 021216FC
    .word    0xB06BFF23          @ 02121700
    .word    0xBC2F727E          @ 02121704
    .word    0xB412564E          @ 02121708
    .word    0xB3F3C147          @ 0212170C
    .word    0xB9EFB81C          @ 02121710
    .word    0xB3704A9D          @ 02121714
    .word    0xBAB4D3D2          @ 02121718
    .word    0xB4312BF2          @ 0212171C
    .word    0xB014ADBF          @ 02121720
    .word    0xB0B167F6          @ 02121724
    .word    0xBB6FA961          @ 02121728

@ ======================================================================
@ sub_0212172C  [thumb]  addr=0x0212172C size=0x2  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0212172C:
    .thumb
    push     {r0, r2, r3, r4, r5, r7, lr} @ 0212172C bdb5

@ ======================================================================
@ sub_0212172E  [thumb]  addr=0x0212172E size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0212172E:
    .thumb
    push     {r0, r3, r5, r7, lr}     @ 0212172E a9b5
    lsrs     r1, r5, #8               @ 02121730 290a
    rev      r1, r6                   @ 02121732 31ba
    b.w      #0x1f267c0               @ 02121734 05f644b8
    .word    0xB40DB871          @ 02121738
    .word    0xBB3F9EF0          @ 0212173C
    .hword   0xE00A              @ 02121740

@ ======================================================================
@ bios_02121742  [thumb]  addr=0x02121742 size=0x2F2  category=bios
@   - BIOS calls: swi_44, swi_56, swi_D7
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
bios_02121742:
    .thumb
    push     {r0, r2, r4, r6, r7, lr} @ 02121742 d5b5
    adr      r6, #0x204               @ 02121744 81a6
    pop      {r4, r5, r7}             @ 02121746 b0bc
    .word    0xA53FB88D          @ 02121748
    .word    0xAAA4729A          @ 0212174C
    .word    0xADB7ABA4          @ 02121750
    .word    0xA8587EDD          @ 02121754
loc_02121758:
    lsrs     r5, r3, #5               @ 02121758 5d09
    add      r5, sp, #0x144           @ 0212175A 51ad
    movs     r7, #0x15                @ 0212175C 1527
    adr      r7, #0x2f0               @ 0212175E bca7
    revsh    r1, r2                   @ 02121760 d1ba
    add      r7, sp, #0xe4            @ 02121762 39af
    bvc      loc_0212179E             @ 02121764 1bd7
    adr      r0, #0x168               @ 02121766 5aa0
    push     {r1, r4, r5}             @ 02121768 32b4
    adr      r5, #0x338               @ 0212176A cea5
    ldm      r3!, {r0, r2, r6, r7}    @ 0212176C c5cb
    add      r7, sp, #0x2a8           @ 0212176E aaaf
    bx       r2                       @ 02121770 1247
    .hword   0xA9EE              @ 02121772
    .hword   0x8E3E              @ 02121774
loc_02121776:
    add      r0, sp, #0x268           @ 02121776 9aa8
    strh     r3, [r4, #0x38]          @ 02121778 2387
    add      r3, sp, #0x198           @ 0212177A 66ab
    ldr      r5, [r5, #0x14]          @ 0212177C 6d69
    adr      r6, #0x24c               @ 0212177E 93a6
    ldr      r7, [pc, #0x2ac]         @ 02121780 ab4f
    add      r0, sp, #0x330           @ 02121782 cca8
    str      r4, [sp, #0x54]          @ 02121784 1594
    adr      r6, #0x118               @ 02121786 46a6
    strh     r0, [r3, #0x16]          @ 02121788 d882
    add      r0, sp, #0x1b0           @ 0212178A 6ca8
    strb     r2, [r0, #8]             @ 0212178C 0272
    adr      r7, #0x228               @ 0212178E 8aa7
    subs     r5, #0x45                @ 02121790 453d
    add      r7, sp, #0x394           @ 02121792 e5af
    cmp      r1, #0x4e                @ 02121794 4e29
    str      r7, [sp, #0x2b4]         @ 02121796 ad97
    ldr      r4, [r5, #0x14]          @ 02121798 6c69
    ldr      r3, [sp, #0x10]          @ 0212179A 049b
    ldc2l    p1, c8, [sl, #-0x150]!   @ 0212179C 7afd5481
    cmp      r1, #0x8c                @ 021217A0 8c29
    adr      r3, #0x60                @ 021217A2 18a3
    lsls     r2, r3, #0x15            @ 021217A4 5a05
    add      r3, sp, #0x2f0           @ 021217A6 bcab
    adds     r3, r2, #5               @ 021217A8 531d
    svc      #0x44                    @ 021217AA 44df | BIOS swi_44
    svc      #0x56                    @ 021217AC 56df | BIOS swi_56
    svc      #0xd7                    @ 021217AE d7df | BIOS swi_D7
    adds     r6, #0x72                @ 021217B0 7236
    bhi      loc_02121776             @ 021217B2 e0d8
    ldrsb    r5, [r7, r5]             @ 021217B4 7d57
    bvs      loc_021216E4             @ 021217B6 95d6
    ldm      r0, {r0, r1, r3, r4, r5, r6} @ 021217B8 7bc8
    bpl      loc_02121814             @ 021217BA 2bd5
    strh     r2, [r6, #0x3e]          @ 021217BC f287
    .hword   0xF3BC              @ 021217BE
    .word    0xFB304F39          @ 021217C0
    .word    0xFCD1E490          @ 021217C4
    .word    0xF421146D          @ 021217C8
    .word    0xFBC8CC59          @ 021217CC
    .word    0xC9EF74C3          @ 021217D0
    .word    0x7182190A          @ 021217D4
    .word    0xF65D2A24          @ 021217D8
    .word    0x9F4C4DAE          @ 021217DC
    .word    0x876AAF95          @ 021217E0
    .word    0x94AEE8EE          @ 021217E4
    .word    0xBE3425AD          @ 021217E8
    .word    0xF6E910B1          @ 021217EC
    .word    0xF9ABFED0          @ 021217F0
    .word    0x7FA468CA          @ 021217F4
    .word    0xCC7304B9          @ 021217F8
    .word    0xC5845F3E          @ 021217FC
    .word    0xBEFC91DF          @ 02121800
    .word    0xA709D5C1          @ 02121804
    .word    0xA1B98708          @ 02121808
    .word    0xAE2A2052          @ 0212180C
    .hword   0xCD30              @ 02121810
loc_02121812:
    add      r3, sp, #0x4c            @ 02121812 13ab
loc_02121814:
    adds     r2, #0x25                @ 02121814 2532
    add      r4, sp, #0x44            @ 02121816 11ac
    bhi      loc_02121812             @ 02121818 fbd8
    add      r0, sp, #0x9c            @ 0212181A 27a8
    strh     r5, [r0, #0x16]          @ 0212181C c582
    adr      r1, #0x2fc               @ 0212181E bfa1
    stm      r0!, {r1, r2, r3, r5, r7} @ 02121820 aec0
    add      r7, sp, #0x18c           @ 02121822 63af
    lsrs     r5, r7, #0xf             @ 02121824 fd0b
    blx      r0                       @ 02121826 8047
    vfma.f32 d26, d13, d28            @ 02121828 4def3cac
    .word    0xA61AF78F          @ 0212182C
    .word    0xA58EF283          @ 02121830
    .word    0xA5C98117          @ 02121834
    .word    0xA6433075          @ 02121838
    .word    0xA1A1954A          @ 0212183C
    .word    0xCBDA5693          @ 02121840
    .word    0x76F88D8F          @ 02121844
    .word    0x40201008          @ 02121848
    .word    0x40202010          @ 0212184C
    .word    0x20100808          @ 02121850
    .word    0xFFFFFFFF          @ 02121854
    .word    0x40201008          @ 02121858
    .word    0x20100808          @ 0212185C
    .word    0x40202010          @ 02121860
    .word    0xFFFFFFFF          @ 02121864
    .word    0x00000000          @ 02121868
    .word    0x00001000          @ 0212186C
    .word    0x00000000          @ 02121870
    .word    0x00000000          @ 02121874
    .word    0x00000000          @ 02121878
    .word    0xFFFFF000          @ 0212187C
    .word    0x75020100          @ 02121880
    .word    0x6665646E          @ 02121884
    .word    0x00000000          @ 02121888
    .word    0x08040508          @ 0212188C
    .word    0x100A0C0C          @ 02121890
    .word    0x7FFF0000          @ 02121894
    .word    0x00000000          @ 02121898
    .word    0x00000000          @ 0212189C
    .word    0x00000000          @ 021218A0
    .word    0x00000000          @ 021218A4
    .word    0x00000000          @ 021218A8
    .word    0x00000000          @ 021218AC
    .word    0x00000000          @ 021218B0
    .word    0x25070000          @ 021218B4
    .word    0x7FFF566F          @ 021218B8
    .word    0x0000566F          @ 021218BC
    .word    0x00000000          @ 021218C0
    .word    0x00000000          @ 021218C4
    .word    0x00000000          @ 021218C8
    .word    0x00000000          @ 021218CC
    .word    0x00000000          @ 021218D0
    .word    0x55E70000          @ 021218D4
    .word    0x55E77FFF          @ 021218D8
    .word    0x7FF37BE6          @ 021218DC
    .word    0x55E77FFF          @ 021218E0
    .word    0x7FF37BA6          @ 021218E4
    .word    0x00007FFE          @ 021218E8
    .word    0x00000000          @ 021218EC
    .word    0x00000000          @ 021218F0
    .word    0x55E70000          @ 021218F4
    .word    0x7FF37BA6          @ 021218F8
    .word    0x2D6B7FFE          @ 021218FC
    .word    0x00006B5A          @ 02121900
    .word    0x6B5F2D7F          @ 02121904
    .word    0x7D6B0000          @ 02121908
    .word    0x00007F5A          @ 0212190C
    .word    0x7FFF4A84          @ 02121910
    .word    0x294A0000          @ 02121914
    .word    0x7FFF56B5          @ 02121918
    .word    0x0015000A          @ 0212191C
    .word    0x0140001F          @ 02121920
    .word    0x03E002A0          @ 02121924
    .word    0x54002800          @ 02121928
    .word    0x00007C00          @ 0212192C
    .word    0x00000000          @ 02121930
    .word    0x00000000          @ 02121934
    .word    0x010D00A9          @ 02121938
    .word    0x01D60150          @ 0212193C
    .word    0x021F0238          @ 02121940
    .word    0x027F027B          @ 02121944
    .word    0x02BF02DC          @ 02121948
    .word    0x037F033F          @ 0212194C
    .word    0x03FF03DF          @ 02121950
    .word    0x21080000          @ 02121954
    .word    0x7FFF5693          @ 02121958
    .word    0x00000000          @ 0212195C
    .word    0x00000000          @ 02121960
    .word    0x00000000          @ 02121964
    .word    0x00000000          @ 02121968
    .word    0x00000000          @ 0212196C
    .word    0x00000000          @ 02121970
    .word    0x7FFF0000          @ 02121974
    .word    0x5294566F          @ 02121978
    .word    0x109F318C          @ 0212197C
    .word    0x7FE30834          @ 02121980
    .word    0x7FD45281          @ 02121984
    .word    0x21087C40          @ 02121988
    .word    0x7FFF5693          @ 0212198C
    .word    0x7C107CB1          @ 02121990
    .word    0x7FFF0000          @ 02121994
    .word    0x5294566F          @ 02121998
    .word    0x109F318C          @ 0212199C
    .word    0x7FE30834          @ 021219A0
    .word    0x7FD45281          @ 021219A4
    .word    0x00007C40          @ 021219A8
    .word    0x2C14180C          @ 021219AC
    .word    0x541E4418          @ 021219B0
    .word    0x55E70000          @ 021219B4
    .word    0x7FF37BA6          @ 021219B8
    .word    0x7FFF7FFE          @ 021219BC
    .word    0x2507566F          @ 021219C0
    .word    0x0000566F          @ 021219C4
    .word    0x69207DC0          @ 021219C8
    .word    0x44187FFF          @ 021219CC
    .word    0x44182C14          @ 021219D0
    .word    0x00000000          @ 021219D4
    .word    0x00000003          @ 021219D8
    .word    0x00000000          @ 021219DC
    .word    0x00000000          @ 021219E0
    .word    0x00000000          @ 021219E4
    .word    0x00000000          @ 021219E8
    .word    0x00000001          @ 021219EC
    .word    0x00000000          @ 021219F0
    .word    0x00000000          @ 021219F4
    .word    0x00000000          @ 021219F8
    .word    0x00000002          @ 021219FC
    .word    0x00000000          @ 02121A00
    .word    0x00000000          @ 02121A04
    .word    0x00000000          @ 02121A08
    .word    0x00000003          @ 02121A0C
    .word    0x00000001          @ 02121A10
    .word    0x00000000          @ 02121A14
    .word    0x00000000          @ 02121A18
    .word    0x00000004          @ 02121A1C
    .word    0x00000001          @ 02121A20
    .word    0x00000000          @ 02121A24
    .word    0x00000000          @ 02121A28
    .word    0x00000005          @ 02121A2C
    .word    0x00000001          @ 02121A30

