@module arm9
@replace DropRowRoll 0x020B3864 0x50 arm ; unedited AF44E387
	push {r3, r4, r5, lr}
	mvn r5, #0
	bl DropRowGet
	movs r4, r0
	beq .loc_020B38AC
	mov r0, #0x3e8
	bl RandRange
	mov r3, #0
	mov r2, r3
	ldr r1, [r4, r2, lsl #3]
	add r3, r3, r1
	cmp r0, r3
	addlt r0, r4, r2, lsl #3
	ldrlt r5, [r0, #4]
	.hword 0x0002
	.hword 0xBA00
	.hword 0x2001
	.hword 0xE282
	.word 0xE3520006
	.word 0xBAFFFFF6
.loc_020B38AC:
	mov r0, r5
	pop {r3, r4, r5, pc}
