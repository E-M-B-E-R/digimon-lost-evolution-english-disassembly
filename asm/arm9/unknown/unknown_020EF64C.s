; unknown/unknown_020EF64C.s  0x020EF64C-0x020EF890  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_020EF64C::
; General logic (not yet identified)
; arm at 0x020EF64C, 0x20 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EF64C 08402de9
	ldr      r0, [pc, #0x14]          ; 020EF650 14009fe5
	ldr      r0, [r0]                 ; 020EF654 000090e5
	cmp      r0, #0                   ; 020EF658 000050e3
	moveq    r0, #0                   ; 020EF65C 0000a003
	popeq    {r3, pc}                 ; 020EF660 0880bd08
	bl       TaskFindById             ; 020EF664 bc26feeb
	pop      {r3, pc}                 ; 020EF668 0880bde8


Sub_020EF66C::
; General logic (not yet identified)
; thumb at 0x020EF66C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r3, r4, r6, lr}         ; 020EF66C 58b5
	lsls     r3, r4, #8               ; 020EF66E 2302


Sub_020EF670::
; Leaf function (calls nothing)
; thumb at 0x020EF670, 0x9C bytes
; called from 1 known site(s)
	.thumb
	lsrs     r0, r7                   ; 020EF670 f840
	push.w   {r4, r7, ip, lr}         ; 020EF672 2de99050
	b        .loc_020EF1B8            ; 020EF676 9fe5
	.word    0xE5950000          ; 020EF678
	.word    0xE3500000          ; 020EF67C
	.word    0x13A00000          ; 020EF680
	.word    0x18BD80F8          ; 020EF684
	.word    0xE3A0000A          ; 020EF688
	.word    0xEBFE511E          ; 020EF68C
	.word    0xE59F0078          ; 020EF690
	.word    0xE59F1078          ; 020EF694
	.word    0xE3A02C02          ; 020EF698
	.word    0xEBFE2667          ; 020EF69C
	.word    0xE1A04000          ; 020EF6A0
	.word    0xE5940014          ; 020EF6A4
	.word    0xE3A07001          ; 020EF6A8
	.word    0xE3A06008          ; 020EF6AC
	.word    0xE5850000          ; 020EF6B0
	.word    0xE3A05000          ; 020EF6B4
	.word    0xE5845020          ; 020EF6B8
	.word    0xE5845024          ; 020EF6BC
	.word    0xE1A00007          ; 020EF6C0
	.word    0xE1A01006          ; 020EF6C4
	.word    0xE5845028          ; 020EF6C8
	.word    0xEBFED89F          ; 020EF6CC
	.word    0xE2461009          ; 020EF6D0
	.word    0xE584001C          ; 020EF6D4
	.word    0xE1500001          ; 020EF6D8
	.word    0x1A000008          ; 020EF6DC
	.word    0xEBFED8B8          ; 020EF6E0
	.word    0xE1A01007          ; 020EF6E4
	.word    0xE1A02006          ; 020EF6E8
	.word    0xE1A03005          ; 020EF6EC
	.word    0xE584001C          ; 020EF6F0
	.word    0xEBFED7D7          ; 020EF6F4
	.word    0xE5940020          ; 020EF6F8
.loc_020EF6FC:
	movs     r4, r0                   ; 020EF6FC 0400
	b        .loc_020EFE02            ; 020EF6FE 80e3
	.word    0xE5840020          ; 020EF700
	.word    0xE3A00001          ; 020EF704
	.word    0xE8BD80F8          ; 020EF708


Sub_020EF70C::
; General logic (not yet identified)
; thumb at 0x020EF70C, 0xC bytes
; called from 0 known site(s)
	.thumb
	push     {r3, r4, r6, lr}         ; 020EF70C 58b5
	lsls     r3, r4, #8               ; 020EF70E 2302
	; func pointer -> Thunk_020EF770
	.word    0x020EF770          ; 020EF710
	.hword   0xFB80              ; 020EF714
.loc_020EF716:
	lsls     r6, r1, #8               ; 020EF716 0e02


Thunk_020EF718::
; Thunk/veneer: forwards control to another routine
; thumb at 0x020EF718, 0x18 bytes
; called from 1 known site(s)
	.thumb
	ands     r0, r1                   ; 020EF718 0840
	.hword   0xE92D              ; 020EF71A
	.word    0xEBFFFFCA          ; 020EF71C
.loc_020EF720:
	movs     r0, r0                   ; 020EF720 0000
	b        .loc_020EFDC6            ; 020EF722 50e3
	.word    0x15900024          ; 020EF724
	.word    0x03E00000          ; 020EF728
	.word    0xE8BD8008          ; 020EF72C


Sub_020EF730::
; General logic (not yet identified)
; arm at 0x020EF730, 0x24 bytes
; calls: Sub_020EF64C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EF730 08402de9
	bl       Sub_020EF64C             ; 020EF734 c4ffffeb
	cmp      r0, #0                   ; 020EF738 000050e3
	moveq    r0, #0                   ; 020EF73C 0000a003
	ldrne    r1, [r0, #0x20]          ; 020EF740 20109015
	orrne    r1, r1, #1               ; 020EF744 01108113
	strne    r1, [r0, #0x20]          ; 020EF748 20108015
	movne    r0, #1                   ; 020EF74C 0100a013
	pop      {r3, pc}                 ; 020EF750 0880bde8


Sub_020EF754::
; Leaf function (calls nothing)
; arm at 0x020EF754, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EF754 10009fe5
	ldr      r0, [r0]                 ; 020EF758 000090e5
	cmp      r0, #0                   ; 020EF75C 000050e3
	moveq    r0, #1                   ; 020EF760 0100a003
	movne    r0, #0                   ; 020EF764 0000a013
	bx       lr                       ; 020EF768 1eff2fe1


Sub_020EF76C::
; General logic (not yet identified)
; thumb at 0x020EF76C, 0x4 bytes
; called from 0 known site(s)
	.thumb
	push     {r3, r4, r6, lr}         ; 020EF76C 58b5
	lsls     r3, r4, #8               ; 020EF76E 2302


Thunk_020EF770::
; Thunk/veneer: forwards control to another routine
; thumb at 0x020EF770, 0x120 bytes
; called from 0 known site(s)
	.thumb
	lsrs     r0, r6                   ; 020EF770 f040
	.hword   0xE92D              ; 020EF772
	.word    0xE24DD00C          ; 020EF774
	.word    0xE3A04000          ; 020EF778
	.word    0xEBFE266F          ; 020EF77C
	.word    0xE59F13EC          ; 020EF780
	.word    0xE1A07000          ; 020EF784
	.word    0xE5912004          ; 020EF788
	.word    0xE5911000          ; 020EF78C
	.word    0xE58D2008          ; 020EF790
	.word    0xE58D1004          ; 020EF794
	.word    0xE5971028          ; 020EF798
	.word    0xE59F53D4          ; 020EF79C
	.word    0xE28D6004          ; 020EF7A0
	.word    0xE1510005          ; 020EF7A4
	.word    0xCA000019          ; 020EF7A8
	.word    0xAA00008C          ; 020EF7AC
	.word    0xE2450FFA          ; 020EF7B0
	.word    0xE1510000          ; 020EF7B4
	.word    0xCA000009          ; 020EF7B8
	.word    0xAA00004E          ; 020EF7BC
	.word    0xE3510000          ; 020EF7C0
	.word    0xCA000002          ; 020EF7C4
	.word    0x0A000034          ; 020EF7C8
	.word    0xE28DD00C          ; 020EF7CC
	.word    0xE8BD80F0          ; 020EF7D0
	.word    0xE3510FFA          ; 020EF7D4
	.word    0x0A000038          ; 020EF7D8
	.word    0xE28DD00C          ; 020EF7DC
	.word    0xE8BD80F0          ; 020EF7E0
	.word    0xE2450E32          ; 020EF7E4
	.word    0xE1510000          ; 020EF7E8
	.word    0xCA000004          ; 020EF7EC
	.word    0xAA00005A          ; 020EF7F0
	.word    0xE3510E4B          ; 020EF7F4
	.word    0x0A00004D          ; 020EF7F8
	.word    0xE28DD00C          ; 020EF7FC
	.word    0xE8BD80F0          ; 020EF800
	.word    0xE3510E7D          ; 020EF804
	.word    0x0A000065          ; 020EF808
	.word    0xE28DD00C          ; 020EF80C
	.word    0xE8BD80F0          ; 020EF810
	.word    0xE2852FFA          ; 020EF814
	.word    0xE1510002          ; 020EF818
	.word    0xCA000010          ; 020EF81C
	.word    0xE1A00002          ; 020EF820
	.word    0xE1510000          ; 020EF824
	.word    0xAA0000AA          ; 020EF828
	.word    0xE28500C8          ; 020EF82C
	.word    0xE1510000          ; 020EF830
	.word    0xCA000005          ; 020EF834
	.word    0xAA000082          ; 020EF838
	.word    0xE2850064          ; 020EF83C
	.word    0xE1510000          ; 020EF840
	.word    0x0A000074          ; 020EF844
	.word    0xE28DD00C          ; 020EF848
	.word    0xE8BD80F0          ; 020EF84C
	.word    0xE2850FE1          ; 020EF850
	.word    0xE1510000          ; 020EF854
	.word    0x0A00008B          ; 020EF858
	.word    0xE28DD00C          ; 020EF85C
	.word    0xE8BD80F0          ; 020EF860
	.word    0xE2852E4B          ; 020EF864
	.word    0xE1510002          ; 020EF868
	.word    0xCA000006          ; 020EF86C
	.word    0xE1A00002          ; 020EF870
	.word    0xE1510000          ; 020EF874
	.word    0xAA0000AF          ; 020EF878
	.word    0xE3510D32          ; 020EF87C
	.word    0x0A0000A2          ; 020EF880
	.word    0xE28DD00C          ; 020EF884
	.word    0xE8BD80F0          ; 020EF888
.loc_020EF88C:
	movs     r2, #0xe8                ; 020EF88C e822
	b        .loc_020EF3D0            ; 020EF88E 9fe5

