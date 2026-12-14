	.section	__TEXT,__text,regular,pure_instructions

	.globl	_microphone_rms

	.p2align	2
// Convert x1 signed 16-bit samples at x0 to normalized RMS in d0.
_microphone_rms:
	.cfi_startproc
	cbz	x1, LBB0_3
	cmp	x1, #8
	b.hs	LBB0_4
	mov	x8, #0
	movi	d0, #0000000000000000
	b	LBB0_13
LBB0_3:
	movi	d0, #0000000000000000
	ret
LBB0_4:
	cmp	x1, #32
	b.hs	LBB0_6
	mov	x8, #0
	movi	d0, #0000000000000000
	b	LBB0_10
LBB0_6:
	and	x8, x1, #0xffffffffffffffe0
	add	x9, x0, #32
	movi	d0, #0000000000000000
	mov	x10, #4539628424389459968
	dup.2d	v1, x10
	mov	x10, x8
LBB0_7:
	ldp	q4, q2, [x9, #-32]
	sshll2.4s	v3, v4, #0
	sshll.4s	v4, v4, #0
	sshll.2d	v5, v4, #0
	scvtf.2d	v5, v5
	fmul.2d	v5, v5, v1
	fmul.2d	v5, v5, v5
	fadd	d0, d0, d5
	mov	d5, v5[1]
	fadd	d0, d0, d5
	sshll2.2d	v5, v3, #0
	scvtf.2d	v5, v5
	sshll.2d	v3, v3, #0
	scvtf.2d	v3, v3
	sshll2.2d	v4, v4, #0
	scvtf.2d	v4, v4
	fmul.2d	v4, v4, v1
	fmul.2d	v4, v4, v4
	fadd	d0, d0, d4
	mov	d4, v4[1]
	fadd	d0, d0, d4
	sshll.4s	v4, v2, #0
	fmul.2d	v3, v3, v1
	fmul.2d	v3, v3, v3
	fadd	d0, d0, d3
	mov	d3, v3[1]
	fadd	d0, d0, d3
	sshll.2d	v3, v4, #0
	scvtf.2d	v3, v3
	fmul.2d	v5, v5, v1
	fmul.2d	v3, v3, v1
	fmul.2d	v5, v5, v5
	fadd	d0, d0, d5
	mov	d5, v5[1]
	fmul.2d	v3, v3, v3
	fadd	d0, d0, d5
	mov	d5, v3[1]
	fadd	d0, d0, d3
	fadd	d0, d0, d5
	ldp	q3, q5, [x9], #64
	sshll2.4s	v2, v2, #0
	sshll2.2d	v4, v4, #0
	scvtf.2d	v4, v4
	fmul.2d	v4, v4, v1
	fmul.2d	v4, v4, v4
	fadd	d0, d0, d4
	mov	d4, v4[1]
	fadd	d0, d0, d4
	sshll2.2d	v4, v2, #0
	scvtf.2d	v4, v4
	sshll.2d	v2, v2, #0
	scvtf.2d	v2, v2
	fmul.2d	v2, v2, v1
	fmul.2d	v2, v2, v2
	fadd	d0, d0, d2
	mov	d2, v2[1]
	fadd	d0, d0, d2
	sshll.4s	v2, v3, #0
	fmul.2d	v4, v4, v1
	fmul.2d	v4, v4, v4
	fadd	d0, d0, d4
	mov	d4, v4[1]
	fadd	d0, d0, d4
	sshll.2d	v4, v2, #0
	scvtf.2d	v4, v4
	fmul.2d	v4, v4, v1
	fmul.2d	v4, v4, v4
	fadd	d0, d0, d4
	mov	d4, v4[1]
	fadd	d0, d0, d4
	sshll2.4s	v3, v3, #0
	sshll2.2d	v2, v2, #0
	scvtf.2d	v2, v2
	fmul.2d	v2, v2, v1
	fmul.2d	v2, v2, v2
	fadd	d0, d0, d2
	mov	d2, v2[1]
	fadd	d0, d0, d2
	sshll2.2d	v2, v3, #0
	scvtf.2d	v2, v2
	sshll.2d	v3, v3, #0
	scvtf.2d	v3, v3
	fmul.2d	v3, v3, v1
	fmul.2d	v3, v3, v3
	fadd	d0, d0, d3
	mov	d3, v3[1]
	fadd	d0, d0, d3
	sshll.4s	v3, v5, #0
	fmul.2d	v2, v2, v1
	fmul.2d	v2, v2, v2
	fadd	d0, d0, d2
	mov	d2, v2[1]
	fadd	d0, d0, d2
	sshll.2d	v2, v3, #0
	scvtf.2d	v2, v2
	fmul.2d	v2, v2, v1
	fmul.2d	v2, v2, v2
	fadd	d0, d0, d2
	mov	d2, v2[1]
	fadd	d0, d0, d2
	sshll2.4s	v2, v5, #0
	sshll2.2d	v3, v3, #0
	scvtf.2d	v3, v3
	fmul.2d	v3, v3, v1
	fmul.2d	v3, v3, v3
	fadd	d0, d0, d3
	mov	d3, v3[1]
	fadd	d0, d0, d3
	sshll.2d	v3, v2, #0
	scvtf.2d	v3, v3
	fmul.2d	v3, v3, v1
	fmul.2d	v3, v3, v3
	fadd	d0, d0, d3
	mov	d3, v3[1]
	fadd	d0, d0, d3
	sshll2.2d	v2, v2, #0
	scvtf.2d	v2, v2
	fmul.2d	v2, v2, v1
	fmul.2d	v2, v2, v2
	fadd	d0, d0, d2
	mov	d2, v2[1]
	fadd	d0, d0, d2
	subs	x10, x10, #32
	b.ne	LBB0_7
	cmp	x8, x1
	b.eq	LBB0_15
	tst	x1, #0x18
	b.eq	LBB0_13
LBB0_10:
	mov	x10, x8
	and	x8, x1, #0xfffffffffffffff8
	add	x9, x0, x10, lsl #1
	sub	x10, x10, x8
	mov	x11, #4539628424389459968
	dup.2d	v1, x11
LBB0_11:
	ldr	q2, [x9], #16
	sshll2.4s	v3, v2, #0
	sshll2.2d	v4, v3, #0
	scvtf.2d	v4, v4
	sshll.2d	v3, v3, #0
	scvtf.2d	v3, v3
	sshll.4s	v2, v2, #0
	sshll2.2d	v5, v2, #0
	scvtf.2d	v5, v5
	sshll.2d	v2, v2, #0
	scvtf.2d	v2, v2
	fmul.2d	v2, v2, v1
	fmul.2d	v5, v5, v1
	fmul.2d	v3, v3, v1
	fmul.2d	v4, v4, v1
	fmul.2d	v4, v4, v4
	mov	d6, v4[1]
	fmul.2d	v3, v3, v3
	mov	d7, v3[1]
	fmul.2d	v5, v5, v5
	mov	d16, v5[1]
	fmul.2d	v2, v2, v2
	mov	d17, v2[1]
	fadd	d0, d0, d2
	fadd	d0, d0, d17
	fadd	d0, d0, d5
	fadd	d0, d0, d16
	fadd	d0, d0, d3
	fadd	d0, d0, d7
	fadd	d0, d0, d4
	fadd	d0, d0, d6
	adds	x10, x10, #8
	b.ne	LBB0_11
	cmp	x8, x1
	b.eq	LBB0_15
LBB0_13:
	sub	x9, x1, x8
	add	x8, x0, x8, lsl #1
LBB0_14:
	ldrsh	w10, [x8], #2
	scvtf	d1, w10, #15
	fmadd	d0, d1, d1, d0
	subs	x9, x9, #1
	b.ne	LBB0_14
LBB0_15:
	ucvtf	d1, x1
	fdiv	d0, d0, d1
	fsqrt	d0, d0
	ret
	.cfi_endproc

	.globl	_emit_microphone_level

	.p2align	2
// Write one little-endian brightness sample after calibration.
_emit_microphone_level:
	.cfi_startproc
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, _emit_microphone_level.env@PAGE
	add	x0, x0, _emit_microphone_level.env@PAGEOFF
	bl	_update
	tbnz	w0, #31, LBB1_2
	sturh	w0, [x29, #-2]
	sub	x1, x29, #2
	mov	w0, #1
	mov	w2, #2
	bl	_write
	cmp	x0, #2
	cset	w0, eq
	b	LBB1_5
LBB1_2:
	adrp	x8, _emit_microphone_level.env@PAGE+176
	ldr	w8, [x8, _emit_microphone_level.env@PAGEOFF+176]
	cmp	w8, #20
	b.ne	LBB1_4
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x0, [x8]
	adrp	x8, _emit_microphone_level.env@PAGE+160
	ldr	d0, [x8, _emit_microphone_level.env@PAGEOFF+160]
	str	d0, [sp]
	adrp	x1, l_.str@PAGE
	add	x1, x1, l_.str@PAGEOFF
	bl	_fprintf
LBB1_4:
	mov	w0, #1
LBB1_5:
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	ret
	.cfi_endproc

	.p2align	2
// Calibrate over 20 windows, then apply the gate and smooth the brightness.
// Return -1 during calibration, otherwise a level from 0 to 65535.
_update:
	.cfi_startproc
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	mov	x8, #60813
	movk	x8, #41141, lsl #16
	movk	x8, #50935, lsl #32
	movk	x8, #16048, lsl #48
	fmov	d1, x8
	fmaxnm	d0, d0, d1
	bl	_log10
	fmov	d1, #20.00000000
	fmul	d0, d0, d1
	ldrsw	x8, [x19, #176]
	cmp	w8, #19
	b.gt	LBB2_3
	add	w9, w8, #1
	str	w9, [x19, #176]
	str	d0, [x19, x8, lsl #3]
	cmp	w9, #20
	b.ne	LBB2_7
	adrp	x3, _compare_db@PAGE
	add	x3, x3, _compare_db@PAGEOFF
	mov	x0, x19
	mov	w1, #20
	mov	w2, #8
	bl	_qsort
	ldr	d0, [x19, #120]
	fmov	d1, #18.00000000
	fadd	d0, d0, d1
	mov	x8, #-4592264245034352640
	fmov	d1, x8
	fmaxnm	d0, d0, d1
	str	d0, [x19, #160]
	mov	w0, #-1
	b	LBB2_18
LBB2_3:
	ldrb	w8, [x19, #188]
	ldr	d1, [x19, #160]
	tbz	w8, #0, LBB2_8
	fmov	d2, #-4.00000000
	fadd	d2, d1, d2
	add	x9, x19, #184
	fcmp	d0, d2
	b.pl	LBB2_11
	ldr	w10, [x9]
	add	w11, w10, #1
	str	w11, [x9]
	cmp	w10, #2
	b.lt	LBB2_13
	mov	w8, #0
	strb	wzr, [x19, #188]
	str	wzr, [x19, #180]
	b	LBB2_16
LBB2_7:
	mov	w0, #-1
	b	LBB2_18
LBB2_8:
	fcmp	d0, d1
	b.le	LBB2_12
	ldr	w9, [x19, #180]
	add	w10, w9, #1
	str	w10, [x19, #180]
	cmp	w9, #3
	b.lt	LBB2_13
	mov	w8, #1
	strb	w8, [x19, #188]
	add	x9, x19, #184
LBB2_11:
	str	wzr, [x9]
	b	LBB2_14
LBB2_12:
	mov	w8, #0
	str	wzr, [x19, #180]
	b	LBB2_16
LBB2_13:
	tbz	w8, #0, LBB2_15
LBB2_14:
	fmov	d2, #-4.00000000
	fadd	d1, d1, d2
	fsub	d0, d0, d1
	fmov	d1, #20.00000000
	fdiv	d0, d0, d1
	movi	d1, #0000000000000000
	fmaxnm	d0, d0, d1
	fmov	d1, #1.00000000
	fminnm	d0, d0, d1
	mov	w8, #1
	b	LBB2_17
LBB2_15:
	mov	w8, #0
LBB2_16:
	movi	d0, #0000000000000000
LBB2_17:
	fmul	d0, d0, d0
	ldr	d1, [x19, #168]
	fcmp	d0, d1
	mov	x9, #-7378697629483820647
	movk	x9, #39322
	movk	x9, #16345, lsl #48
	fmov	d2, x9
	fmov	d3, #0.25000000
	fcsel	d2, d2, d3, gt
	fsub	d0, d0, d1
	fmul	d0, d0, d2
	mov	x9, #5243
	movk	x9, #18350, lsl #16
	movk	x9, #31457, lsl #32
	movk	x9, #49060, lsl #48
	fmov	d2, x9
	fmaxnm	d0, d0, d2
	mov	x9, #7864
	movk	x9, #60293, lsl #16
	movk	x9, #47185, lsl #32
	movk	x9, #16302, lsl #48
	fmov	d2, x9
	fminnm	d0, d0, d2
	fadd	d0, d1, d0
	mov	x9, #5243
	movk	x9, #18350, lsl #16
	movk	x9, #31457, lsl #32
	movk	x9, #16244, lsl #48
	fmov	d1, x9
	fcmp	d0, d1
	csinc	w8, w8, wzr, mi
	cmp	w8, #0
	movi	d1, #0000000000000000
	fcsel	d0, d0, d1, ne
	str	d0, [x19, #168]
	mov	x8, #5243
	movk	x8, #18350, lsl #16
	movk	x8, #31457, lsl #32
	movk	x8, #16276, lsl #48
	fmov	d1, x8
	mov	x8, #36700
	movk	x8, #62914, lsl #16
	movk	x8, #23592, lsl #32
	movk	x8, #16367, lsl #48
	fmov	d2, x8
	fmadd	d0, d0, d2, d1
	mov	x8, #281337537757184
	movk	x8, #16623, lsl #48
	fmov	d1, x8
	fmul	d0, d0, d1
	fcvtas	x0, d0
LBB2_18:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	.cfi_endproc

	.globl	_main

	.p2align	2
_main:
	.cfi_startproc
	stp	x22, x21, [sp, #-48]!
	stp	x20, x19, [sp, #16]
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	cmp	w0, #2
	b.lt	LBB3_4
	mov	w8, w0
	add	x20, x1, #8
	sub	x21, x8, #1
	adrp	x19, l_.str.1@PAGE
	add	x19, x19, l_.str.1@PAGEOFF
LBB3_2:
	ldr	x0, [x20]
	mov	x1, x19
	bl	_strcmp
	cbz	w0, LBB3_5
	add	x20, x20, #8
	subs	x21, x21, #1
	b.ne	LBB3_2
LBB3_4:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, l_.str.4@PAGE
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_fputs
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	_capture_microphone
LBB3_5:
	bl	_self_test
	tbz	w0, #0, LBB3_7
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_puts
	mov	w0, #0
	b	LBB3_8
LBB3_7:
	adrp	x8, ___stderrp@GOTPAGE
	ldr	x8, [x8, ___stderrp@GOTPAGEOFF]
	ldr	x1, [x8]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_fputs
	mov	w0, #1
LBB3_8:
	ldp	x29, x30, [sp, #32]
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
	.cfi_endproc

	.p2align	2
_self_test:
	.cfi_startproc
	sub	sp, sp, #480
	stp	d9, d8, [sp, #384]
	stp	x28, x27, [sp, #400]
	stp	x24, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	stp	x29, x30, [sp, #464]
	add	x29, sp, #464
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	mov	x8, #52429
	movk	x8, #52428, lsl #16
	movk	x8, #31436, lsl #32
	movk	x8, #16532, lsl #48
	stp	q0, q0, [sp]
	fmov	d0, x8
	mov	w20, #20
	mov	x8, #140737488355328
	movk	x8, #49227, lsl #48
	fcvtas	x19, d0
	fmov	d8, x8
	mov	x21, #-4592827194987773952
LBB4_1:
	add	x0, sp, #192
	fmov	d0, d8
	bl	_at_db
	cmn	w0, #1
	b.ne	LBB4_33
	fmov	d0, x21
	mov	x0, sp
	bl	_at_db
	cmn	w0, #1
	b.ne	LBB4_33
	subs	w20, w20, #1
	b.ne	LBB4_1
	mov	x8, #140737488355328
	movk	x8, #49228, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49226, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49225, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49224, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #-4590575395174088704
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #-4590856870150799360
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49222, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #-4592545720011063296
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49219, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	add	x0, sp, #192
	fmov	d0, #-20.00000000
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49227, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	w20, #0
	mov	w21, #-55
	mov	w22, #-20
	mov	x23, #-3689348814741910324
	movk	x23, #52429
	movk	x23, #16364, lsl #48
	mov	x24, x19
	b	LBB4_17
LBB4_16:
	add	w20, w20, #1
	mov	x24, x8
	cmp	w20, #160
	b.eq	LBB4_21
LBB4_17:
	cmp	w20, #60
	csel	w8, w22, w21, lo
	scvtf	d0, w8
	add	x0, sp, #192
	bl	_at_db
	subs	w9, w0, w24
	cneg	w9, w9, mi
	cmp	w9, #3854
	b.hi	LBB4_33
	mov	x8, x0
	cmp	w20, #59
	b.ne	LBB4_16
	mov	w0, #0
	ldrb	w9, [sp, #380]
	cmp	w9, #1
	b.ne	LBB4_34
	ldr	d0, [sp, #360]
	fmov	d1, x23
	fcmp	d0, d1
	b.hi	LBB4_16
	b	LBB4_34
LBB4_21:
	ldrb	w8, [sp, #380]
	tbnz	w8, #0, LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49227, lsl #48
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	w20, #60
	mov	x8, #-4593390144941195264
	fmov	d8, x8
LBB4_24:
	add	x0, sp, #192
	fmov	d0, d8
	bl	_at_db
	subs	w20, w20, #1
	b.ne	LBB4_24
	mov	x8, #-4593390144941195264
	fmov	d0, x8
	add	x0, sp, #192
	bl	_at_db
	mov	w8, #13106
	cmp	w0, w8
	b.gt	LBB4_33
	mov	w20, #60
LBB4_27:
	add	x0, sp, #192
	fmov	d0, #-20.00000000
	bl	_at_db
	subs	w20, w20, #1
	b.ne	LBB4_27
	mov	x8, #140737488355328
	movk	x8, #49219, lsl #48
	fmov	d0, x8
	mov	x0, sp
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49217, lsl #48
	fmov	d0, x8
	mov	x0, sp
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49216, lsl #48
	fmov	d0, x8
	mov	x0, sp
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	mov	x8, #140737488355328
	movk	x8, #49218, lsl #48
	fmov	d0, x8
	mov	x0, sp
	bl	_at_db
	cmp	w0, w19
	b.ne	LBB4_33
	add	x0, sp, #192
	fmov	d0, #-20.00000000
	bl	_at_db
	mov	w8, #58981
	cmp	w0, w8
	cset	w0, gt
	b	LBB4_34
LBB4_33:
	mov	w0, #0
LBB4_34:
	ldp	x29, x30, [sp, #464]
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x24, x23, [sp, #416]
	ldp	x28, x27, [sp, #400]
	ldp	d9, d8, [sp, #384]
	add	sp, sp, #480
	ret
	.cfi_endproc

	.p2align	2
_compare_db:
	.cfi_startproc
	ldr	d0, [x0]
	ldr	d1, [x1]
	fcmp	d0, d1
	cset	w8, gt
	cset	w9, mi
	sub	w0, w8, w9
	ret
	.cfi_endproc

	.p2align	2
_at_db:
	.cfi_startproc
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	fmov	d1, #20.00000000
	fdiv	d0, d0, d1
	bl	___exp10
	mov	x0, x19
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	b	_update
	.cfi_endproc
.zerofill __DATA,__bss,_emit_microphone_level.env,192,3

	.section	__TEXT,__cstring,cstring_literals
l_.str:
	.asciz	"Ready. Play music now (noise gate: %.1f dBFS).\n"
l_.str.1:
	.asciz	"--self-test"
l_.str.2:
	.asciz	"Noise gate tests failed\n"
l_.str.3:
	.asciz	"Noise gate tests passed"
l_.str.4:
	.asciz	"Calibrating room noise for two seconds. Keep music paused until ready.\n"
.subsections_via_symbols
