	.section	__TEXT,__text,regular,pure_instructions

	.section	__TEXT,__literal16,16byte_literals

	.p2align	4, 0x0
lCPI0_0:
	.quad	0
	.quad	100000000

	.section	__TEXT,__text,regular,pure_instructions

	.globl	_capture_microphone

	.p2align	2
_capture_microphone:
	.cfi_startproc
	sub	sp, sp, #240
	stp	d9, d8, [sp, #192]
	stp	x20, x19, [sp, #208]
	stp	x29, x30, [sp, #224]
	add	x29, sp, #224
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	bl	_microphone_access
	tbz	w0, #0, LBB0_6
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
	mov	w8, #43943
	movk	w8, #12970, lsl #16
	str	x8, [sp, #104]
	mov	x8, #-4616189618054758400
	stp	x8, xzr, [sp, #168]
	adrp	x8, l___const.capture_microphone.format@PAGE
	add	x8, x8, l___const.capture_microphone.format@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #64]
	mov	w8, #16
	str	x8, [sp, #96]
	str	xzr, [sp, #56]
	adrp	x1, _capture_input@PAGE
	add	x1, x1, _capture_input@PAGEOFF
	add	x0, sp, #64
	add	x2, sp, #104
	add	x6, sp, #56
	mov	x3, #0
	mov	x4, #0
	mov	w5, #0
	bl	_AudioQueueNewInput
	mov	x19, x0
	cbz	w0, LBB0_9
LBB0_2:
	ldr	x0, [sp, #56]
	cbz	x0, LBB0_4
LBB0_3:
	mov	w1, #1
	bl	_AudioQueueDispose
LBB0_4:
	add	x0, sp, #104
	bl	_pthread_mutex_destroy
	cbz	w19, LBB0_7
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x0, [x8]
	str	x19, [sp]
	adrp	x1, l_.str.1@PAGE
	add	x1, x1, l_.str.1@PAGEOFF
	bl	_fprintf
	b	LBB0_7
LBB0_6:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_fputs
LBB0_7:
	ldur	x8, [x29, #-40]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_24
	mov	w0, #1
	ldp	x29, x30, [sp, #224]
	ldp	x20, x19, [sp, #208]
	ldp	d9, d8, [sp, #192]
	add	sp, sp, #240
	ret
LBB0_9:
	ldr	x0, [sp, #56]
	ldr	w8, [sp, #88]
	lsl	w1, w8, #10
	add	x2, sp, #48
	bl	_AudioQueueAllocateBuffer
	cbz	w0, LBB0_11
LBB0_10:
	mov	x19, x0
	ldr	x0, [sp, #56]
	cbnz	x0, LBB0_3
	b	LBB0_4
LBB0_11:
	ldp	x1, x0, [sp, #48]
	mov	w2, #0
	mov	x3, #0
	bl	_AudioQueueEnqueueBuffer
	cmp	w0, #0
	cset	w8, eq
	cbz	w0, LBB0_19
LBB0_12:
	mov	x19, x0
	tbz	w8, #0, LBB0_14
LBB0_13:
	ldr	x0, [sp, #56]
	mov	x1, #0
	bl	_AudioQueueStart
	mov	x19, x0
LBB0_14:
	cbnz	w19, LBB0_2
	adrp	x8, lCPI0_0@PAGE
	ldr	q0, [x8, lCPI0_0@PAGEOFF]
	str	q0, [sp, #16]
	b	LBB0_17
LBB0_16:
	fmov	d0, d8
	bl	_emit_microphone_level
	tbz	w0, #0, LBB0_23
LBB0_17:
	ldr	q0, [sp, #16]
	str	q0, [sp, #32]
	add	x0, sp, #32
	mov	x1, #0
	bl	_nanosleep
	add	x0, sp, #104
	bl	_pthread_mutex_lock
	ldr	d8, [sp, #168]
	ldr	w19, [sp, #176]
	add	x0, sp, #104
	bl	_pthread_mutex_unlock
	fcmp	d8, #0.0
	ccmp	w19, #0, #0, pl
	b.eq	LBB0_16
	cbz	w19, LBB0_17
	b	LBB0_2
LBB0_19:
	ldr	x0, [sp, #56]
	ldr	w8, [sp, #88]
	lsl	w1, w8, #10
	add	x2, sp, #48
	bl	_AudioQueueAllocateBuffer
	cbnz	w0, LBB0_10
	ldp	x1, x0, [sp, #48]
	mov	w2, #0
	mov	x3, #0
	bl	_AudioQueueEnqueueBuffer
	cmp	w0, #0
	cset	w8, eq
	cbnz	w0, LBB0_12
	ldr	x0, [sp, #56]
	ldr	w8, [sp, #88]
	lsl	w1, w8, #10
	add	x2, sp, #48
	bl	_AudioQueueAllocateBuffer
	cbnz	w0, LBB0_10
	ldp	x1, x0, [sp, #48]
	mov	w2, #0
	mov	x3, #0
	bl	_AudioQueueEnqueueBuffer
	mov	x19, x0
	cmp	w0, #0
	cset	w8, eq
	tbz	w8, #0, LBB0_14
	b	LBB0_13
LBB0_23:
	mov	w19, #0
	b	LBB0_2
LBB0_24:
	bl	___stack_chk_fail
	.cfi_endproc

	.section	__TEXT,__literal8,8byte_literals

	.p2align	3, 0x0
lCPI1_0:
	.long	0
	.long	32
lCPI1_1:
	.long	1107296256
	.long	0

	.section	__TEXT,__text,regular,pure_instructions

	.p2align	2
_microphone_access:
	.cfi_startproc
	sub	sp, sp, #128
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	stp	x29, x30, [sp, #112]
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x0, #0
	bl	_dispatch_semaphore_create
	mov	x19, x0
	add	x21, sp, #48
	stp	xzr, x21, [sp, #48]
	adrp	x8, lCPI1_0@PAGE
	ldr	d0, [x8, lCPI1_0@PAGEOFF]
	str	d0, [sp, #64]
	strb	wzr, [sp, #72]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_objc_getClass
	mov	x20, x0
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_sel_registerName
	mov	x1, x0
	adrp	x8, _AVMediaTypeAudio@GOTPAGE
	ldr	x8, [x8, _AVMediaTypeAudio@GOTPAGEOFF]
	ldr	x2, [x8]
	adrp	x8, __NSConcreteStackBlock@GOTPAGE
	ldr	x8, [x8, __NSConcreteStackBlock@GOTPAGEOFF]
	str	x8, [sp]
	adrp	x8, lCPI1_1@PAGE
	ldr	d0, [x8, lCPI1_1@PAGEOFF]
	str	d0, [sp, #8]
	adrp	x8, ___microphone_access_block_invoke@PAGE
	add	x8, x8, ___microphone_access_block_invoke@PAGEOFF
	adrp	x9, ___block_descriptor_tmp@PAGE
	add	x9, x9, ___block_descriptor_tmp@PAGEOFF
	stp	x8, x9, [sp, #16]
	stp	x21, x19, [sp, #32]
	mov	x3, sp
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, #-1
	bl	_dispatch_semaphore_wait
	mov	x0, x19
	bl	_dispatch_release
	ldr	x8, [sp, #56]
	ldrb	w19, [x8, #24]
	add	x0, sp, #48
	mov	w1, #8
	bl	__Block_object_dispose
	mov	x0, x19
	ldp	x29, x30, [sp, #112]
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	add	sp, sp, #128
	ret
	.cfi_endproc

	.p2align	2
_capture_input:
	.cfi_startproc
	stp	d9, d8, [sp, #-64]!
	stp	x22, x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	ldr	x0, [x2, #8]
	ldr	w22, [x2, #16]
	lsr	x1, x22, #1
	bl	_microphone_rms
	fmov	d8, d0
	mov	x0, x21
	mov	x1, x20
	mov	w2, #0
	mov	x3, #0
	bl	_AudioQueueEnqueueBuffer
	mov	x20, x0
	mov	x0, x19
	bl	_pthread_mutex_lock
	cmp	w22, #2
	b.lo	LBB2_2
	str	d8, [x19, #64]
LBB2_2:
	cbz	w20, LBB2_4
	str	w20, [x19, #72]
LBB2_4:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	d9, d8, [sp], #64
	b	_pthread_mutex_unlock
	.cfi_endproc

	.p2align	2
___microphone_access_block_invoke:
	.cfi_startproc
	ldp	x8, x0, [x0, #32]
	ldr	x8, [x8, #8]
	strb	w1, [x8, #24]
	b	_dispatch_semaphore_signal
	.cfi_endproc
	.private_extern	___copy_helper_block_8_32r

	.globl	___copy_helper_block_8_32r
	.weak_def_can_be_hidden	___copy_helper_block_8_32r

	.p2align	2
___copy_helper_block_8_32r:
	.cfi_startproc
	ldr	x1, [x1, #32]
	add	x0, x0, #32
	mov	w2, #8
	b	__Block_object_assign
	.cfi_endproc
	.private_extern	___destroy_helper_block_8_32r

	.globl	___destroy_helper_block_8_32r
	.weak_def_can_be_hidden	___destroy_helper_block_8_32r

	.p2align	2
___destroy_helper_block_8_32r:
	.cfi_startproc
	ldr	x0, [x0, #32]
	mov	w1, #8
	b	__Block_object_dispose
	.cfi_endproc

	.section	__TEXT,__cstring,cstring_literals
l_.str:
	.asciz	"Microphone access denied. Enable it in System Settings > Privacy & Security > Microphone.\n"

	.section	__TEXT,__const

	.p2align	3, 0x0
l___const.capture_microphone.format:
	.quad	0x40e5888000000000
	.long	1819304813
	.long	12
	.long	2
	.long	1
	.long	2
	.long	1
	.long	16
	.long	0

	.section	__TEXT,__cstring,cstring_literals
l_.str.1:
	.asciz	"Microphone capture failed (%d). Check System Settings > Sound > Input.\n"
l_.str.2:
	.asciz	"AVCaptureDevice"
l_.str.3:
	.asciz	"requestAccessForMediaType:completionHandler:"
l_.str.4:
	.asciz	"v12@?0B8"

	.section	__DATA,__const

	.p2align	3, 0x0
___block_descriptor_tmp:
	.quad	0
	.quad	48
	.quad	___copy_helper_block_8_32r
	.quad	___destroy_helper_block_8_32r
	.quad	l_.str.4
	.quad	0
.subsections_via_symbols
