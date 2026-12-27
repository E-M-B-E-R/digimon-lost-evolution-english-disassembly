@module arm9
@replace StageEncounterGet 0x020B36B8 0x2C arm ; unedited AEBB2D44
	cmp r1, #0
	blt Thunk_020B36CC
	ldr r2, [r0, #8]
	cmp r1, r2
	blt Sub_020B36D4
Thunk_020B36CC:
	mov r0, #0
	bx lr
Sub_020B36D4:
	ldr r2, [r0, #0xc]
	mov r0, #0x1c
	mla r0, r1, r0, r2
	bx lr
