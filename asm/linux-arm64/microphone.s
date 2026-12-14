	.text

	.globl	microphone_rms

	.p2align	2
	.type	microphone_rms,@function
// Convert x1 signed 16-bit samples at x0 to normalized RMS in d0.
microphone_rms:
	.cfi_startproc
	movi	d0, #0000000000000000
	cbz	x1, .LBB0_15
	cmp	x1, #4
	b.hs	.LBB0_3
	mov	x8, xzr
	b	.LBB0_12
.LBB0_3:
	cmp	x1, #16
	b.hs	.LBB0_5
	mov	x8, xzr
	b	.LBB0_9
.LBB0_5:
	mov	x8, #4539628424389459968
	and	x9, x1, #0xc
	add	x10, x0, #16
	dup	v1.2d, x8
	and	x8, x1, #0xfffffffffffffff0
	and	x11, x1, #0xfffffffffffffff0
.LBB0_6:
	ldp	q3, q2, [x10, #-16]
	subs	x11, x11, #16
	add	x10, x10, #32
	sshll	v4.4s, v3.4h, #0
	sshll2	v3.4s, v3.8h, #0
	sshll	v5.2d, v4.2s, #0
	sshll2	v4.2d, v4.4s, #0
	scvtf	v5.2d, v5.2d
	scvtf	v4.2d, v4.2d
	fmul	v5.2d, v5.2d, v1.2d
	fmul	v4.2d, v4.2d, v1.2d
	fmul	v5.2d, v5.2d, v5.2d
	fmul	v4.2d, v4.2d, v4.2d
	mov	d6, v5.d[1]
	fadd	d0, d0, d5
	sshll	v5.2d, v3.2s, #0
	sshll2	v3.2d, v3.4s, #0
	scvtf	v5.2d, v5.2d
	fadd	d0, d0, d6
	mov	d6, v4.d[1]
	scvtf	v3.2d, v3.2d
	fmul	v5.2d, v5.2d, v1.2d
	fadd	d0, d0, d4
	fmul	v3.2d, v3.2d, v1.2d
	fmul	v4.2d, v5.2d, v5.2d
	sshll	v5.4s, v2.4h, #0
	sshll2	v2.4s, v2.8h, #0
	fadd	d0, d0, d6
	fmul	v3.2d, v3.2d, v3.2d
	mov	d6, v4.d[1]
	fadd	d0, d0, d4
	sshll	v4.2d, v5.2s, #0
	scvtf	v4.2d, v4.2d
	fadd	d0, d0, d6
	mov	d6, v3.d[1]
	fmul	v4.2d, v4.2d, v1.2d
	fadd	d0, d0, d3
	sshll2	v3.2d, v5.4s, #0
	scvtf	v3.2d, v3.2d
	fmul	v4.2d, v4.2d, v4.2d
	fadd	d0, d0, d6
	fmul	v3.2d, v3.2d, v1.2d
	mov	d5, v4.d[1]
	fadd	d0, d0, d4
	sshll	v4.2d, v2.2s, #0
	sshll2	v2.2d, v2.4s, #0
	scvtf	v4.2d, v4.2d
	fmul	v3.2d, v3.2d, v3.2d
	scvtf	v2.2d, v2.2d
	fadd	d0, d0, d5
	fmul	v4.2d, v4.2d, v1.2d
	mov	d5, v3.d[1]
	fmul	v2.2d, v2.2d, v1.2d
	fadd	d0, d0, d3
	fmul	v3.2d, v4.2d, v4.2d
	fmul	v2.2d, v2.2d, v2.2d
	fadd	d0, d0, d5
	mov	d4, v3.d[1]
	fadd	d0, d0, d3
	mov	d3, v2.d[1]
	fadd	d0, d0, d4
	fadd	d0, d0, d2
	fadd	d0, d0, d3
	b.ne	.LBB0_6
	cmp	x1, x8
	b.eq	.LBB0_14
	cbz	x9, .LBB0_12
.LBB0_9:
	mov	x9, #4539628424389459968
	mov	x10, x8
	and	x8, x1, #0xfffffffffffffffc
	dup	v1.2d, x9
	add	x9, x0, x10, lsl #1
	sub	x10, x10, x8
.LBB0_10:
	ldr	d2, [x9], #8
	adds	x10, x10, #4
	sshll	v2.4s, v2.4h, #0
	sshll	v3.2d, v2.2s, #0
	sshll2	v2.2d, v2.4s, #0
	scvtf	v3.2d, v3.2d
	scvtf	v2.2d, v2.2d
	fmul	v3.2d, v3.2d, v1.2d
	fmul	v2.2d, v2.2d, v1.2d
	fmul	v3.2d, v3.2d, v3.2d
	fmul	v2.2d, v2.2d, v2.2d
	mov	d4, v3.d[1]
	fadd	d0, d0, d3
	mov	d3, v2.d[1]
	fadd	d0, d0, d4
	fadd	d0, d0, d2
	fadd	d0, d0, d3
	b.ne	.LBB0_10
	cmp	x1, x8
	b.eq	.LBB0_14
.LBB0_12:
	add	x9, x0, x8, lsl #1
	sub	x8, x1, x8
.LBB0_13:
	ldrsh	w10, [x9], #2
	subs	x8, x8, #1
	scvtf	d1, w10, #15
	fmadd	d0, d1, d1, d0
	b.ne	.LBB0_13
.LBB0_14:
	ucvtf	d1, x1
	fdiv	d1, d0, d1
	fsqrt	d0, d1
	fcmp	d0, d0
	b.vs	.LBB0_16
.LBB0_15:
	ret
.LBB0_16:
	fmov	d0, d1
	b	sqrt
.Lfunc_end0:
	.size	microphone_rms, .Lfunc_end0-microphone_rms
	.cfi_endproc

	.globl	emit_microphone_level

	.p2align	2
	.type	emit_microphone_level,@function
// Write one little-endian brightness sample after calibration.
emit_microphone_level:
	.cfi_startproc
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	.cfi_def_cfa 29, 16
	.cfi_offset 30, -8
	.cfi_offset 29, -16
	.cfi_remember_state
	adrp	x0, emit_microphone_level.env
	add	x0, x0, :lo12:emit_microphone_level.env
	bl	update
	tbnz	w0, #31, .LBB1_2
	sturh	w0, [x29, #-4]
	sub	x1, x29, #4
	mov	w0, #1
	mov	w2, #2
	bl	write
	cmp	x0, #2
	cset	w0, eq
	b	.LBB1_4
.LBB1_2:
	adrp	x8, emit_microphone_level.env+176
	ldr	w8, [x8, :lo12:emit_microphone_level.env+176]
	cmp	w8, #20
	b.eq	.LBB1_5
.LBB1_3:
	mov	w0, #1
.LBB1_4:
	.cfi_def_cfa 31, 32
	ldp	x29, x30, [sp, #16]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore 30
	.cfi_restore 29
	ret
.LBB1_5:
	.cfi_restore_state
	adrp	x8, :got:stderr
	adrp	x9, emit_microphone_level.env+160
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	ldr	x8, [x8, :got_lo12:stderr]
	ldr	d0, [x9, :lo12:emit_microphone_level.env+160]
	ldr	x0, [x8]
	bl	fprintf
	b	.LBB1_3
.Lfunc_end1:
	.size	emit_microphone_level, .Lfunc_end1-emit_microphone_level
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8

	.p2align	3, 0x0
.LCPI2_0:
	.xword	0x3eb0c6f7a0b5ed8d
.LCPI2_1:
	.xword	0x3fd999999999999a
.LCPI2_2:
	.xword	0xbfa47ae147ae147b
.LCPI2_3:
	.xword	0x3faeb851eb851eb8
.LCPI2_4:
	.xword	0x3f747ae147ae147b
.LCPI2_5:
	.xword	0x3f947ae147ae147b
.LCPI2_6:
	.xword	0x3fef5c28f5c28f5c
	.text

	.p2align	2
	.type	update,@function
// Calibrate over 20 windows, then apply the gate and smooth the brightness.
// Return -1 during calibration, otherwise a level from 0 to 65535.
update:
	.cfi_startproc
	stp	x29, x30, [sp, #-32]!
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]
	mov	x29, sp
	.cfi_def_cfa 29, 32
	.cfi_offset 19, -16
	.cfi_offset 30, -24
	.cfi_offset 29, -32
	adrp	x8, .LCPI2_0
	mov	x19, x0
	ldr	d1, [x8, :lo12:.LCPI2_0]
	fmaxnm	d0, d0, d1
	bl	log10
	fmov	d1, #20.00000000
	ldrsw	x8, [x19, #176]
	cmp	w8, #19
	fmul	d0, d0, d1
	b.gt	.LBB2_3
	add	w9, w8, #1
	str	d0, [x19, x8, lsl #3]
	cmp	w9, #20
	str	w9, [x19, #176]
	b.ne	.LBB2_7
	adrp	x3, compare_db
	add	x3, x3, :lo12:compare_db
	mov	x0, x19
	mov	w1, #20
	mov	w2, #8
	bl	qsort
	fmov	d0, #18.00000000
	ldr	d1, [x19, #120]
	mov	x8, #-4592264245034352640
	mov	w0, #-1
	fadd	d0, d1, d0
	fmov	d1, x8
	fmaxnm	d0, d0, d1
	str	d0, [x19, #160]
	b	.LBB2_16
.LBB2_3:
	ldrb	w8, [x19, #188]
	ldr	d1, [x19, #160]
	tbz	w8, #0, .LBB2_8
	fmov	d2, #-4.00000000
	fadd	d2, d1, d2
	fcmp	d0, d2
	b.pl	.LBB2_11
	ldr	w8, [x19, #184]
	add	w9, w8, #1
	cmp	w8, #2
	str	w9, [x19, #184]
	b.lt	.LBB2_12
	mov	w8, wzr
	movi	d0, #0000000000000000
	strb	wzr, [x19, #188]
	str	wzr, [x19, #180]
	b	.LBB2_15
.LBB2_7:
	mov	w0, #-1
	b	.LBB2_16
.LBB2_8:
	fcmp	d0, d1
	b.le	.LBB2_13
	ldr	w8, [x19, #180]
	add	w9, w8, #1
	cmp	w8, #3
	str	w9, [x19, #180]
	b.lt	.LBB2_14
	mov	w8, #1
	strb	w8, [x19, #188]
.LBB2_11:
	str	wzr, [x19, #184]
.LBB2_12:
	fmov	d2, #-4.00000000
	mov	w8, #1
	fadd	d1, d1, d2
	fsub	d0, d0, d1
	fmov	d1, #20.00000000
	fdiv	d0, d0, d1
	movi	d1, #0000000000000000
	fmaxnm	d0, d0, d1
	fmov	d1, #1.00000000
	fminnm	d0, d0, d1
	fmul	d0, d0, d0
	b	.LBB2_15
.LBB2_13:
	mov	w8, wzr
	movi	d0, #0000000000000000
	str	wzr, [x19, #180]
	b	.LBB2_15
.LBB2_14:
	movi	d0, #0000000000000000
	mov	w8, wzr
.LBB2_15:
	ldr	d1, [x19, #168]
	adrp	x9, .LCPI2_1
	fmov	d2, #0.25000000
	ldr	d3, [x9, :lo12:.LCPI2_1]
	adrp	x9, .LCPI2_2
	fcmp	d0, d1
	fsub	d0, d0, d1
	fcsel	d2, d3, d2, gt
	fmul	d0, d0, d2
	ldr	d2, [x9, :lo12:.LCPI2_2]
	adrp	x9, .LCPI2_3
	fmaxnm	d0, d0, d2
	ldr	d2, [x9, :lo12:.LCPI2_3]
	adrp	x9, .LCPI2_4
	fminnm	d0, d0, d2
	fadd	d0, d1, d0
	ldr	d1, [x9, :lo12:.LCPI2_4]
	adrp	x9, .LCPI2_6
	ldr	d2, [x9, :lo12:.LCPI2_6]
	fcmp	d0, d1
	movi	d1, #0000000000000000
	csinc	w8, w8, wzr, mi
	cmp	w8, #0
	adrp	x8, .LCPI2_5
	fcsel	d1, d0, d1, ne
	ldr	d0, [x8, :lo12:.LCPI2_5]
	mov	x8, #281337537757184
	movk	x8, #16623, lsl #48
	fmadd	d0, d1, d2, d0
	fmov	d2, x8
	str	d1, [x19, #168]
	fmul	d0, d0, d2
	bl	lround
.LBB2_16:
	.cfi_def_cfa 31, 32
	ldr	x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 30
	.cfi_restore 29
	ret
.Lfunc_end2:
	.size	update, .Lfunc_end2-update
	.cfi_endproc

	.globl	main

	.p2align	2
	.type	main,@function
main:
	.cfi_startproc
	stp	x29, x30, [sp, #-48]!
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	mov	x29, sp
	.cfi_def_cfa 29, 48
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -32
	.cfi_offset 30, -40
	.cfi_offset 29, -48
	.cfi_remember_state
	cmp	w0, #2
	b.lt	.LBB3_4
	mov	w8, w0
	add	x20, x1, #8
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	sub	x21, x8, #1
.LBB3_2:
	ldr	x0, [x20], #8
	mov	x1, x19
	bl	strcmp
	cbz	w0, .LBB3_5
	subs	x21, x21, #1
	b.ne	.LBB3_2
.LBB3_4:
	adrp	x8, :got:stderr
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	ldr	x8, [x8, :got_lo12:stderr]
	mov	w1, #71
	mov	w2, #1
	ldr	x3, [x8]
	bl	fwrite
	.cfi_def_cfa 31, 48
	ldp	x20, x19, [sp, #32]
	ldr	x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 30
	.cfi_restore 29
	b	capture_microphone
.LBB3_5:
	.cfi_restore_state
	.cfi_remember_state
	bl	self_test
	tbz	w0, #0, .LBB3_8
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	puts
	mov	w0, wzr
.LBB3_7:
	.cfi_def_cfa 31, 48
	ldp	x20, x19, [sp, #32]
	ldr	x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 30
	.cfi_restore 29
	ret
.LBB3_8:
	.cfi_restore_state
	adrp	x8, :got:stderr
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	ldr	x8, [x8, :got_lo12:stderr]
	mov	w1, #24
	mov	w2, #1
	ldr	x3, [x8]
	bl	fwrite
	mov	w0, #1
	b	.LBB3_7
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8

	.p2align	3, 0x0
.LCPI4_0:
	.xword	0x40947acccccccccd
.LCPI4_1:
	.xword	0x3feccccccccccccd
	.text

	.p2align	2
	.type	self_test,@function
self_test:
	.cfi_startproc
	sub	sp, sp, #464
	.cfi_def_cfa_offset 464
	stp	d9, d8, [sp, #384]
	stp	x29, x30, [sp, #400]
	stp	x28, x23, [sp, #416]
	stp	x22, x21, [sp, #432]
	stp	x20, x19, [sp, #448]
	add	x29, sp, #400
	.cfi_def_cfa 29, 64
	.cfi_offset 19, -8
	.cfi_offset 20, -16
	.cfi_offset 21, -24
	.cfi_offset 22, -32
	.cfi_offset 23, -40
	.cfi_offset 28, -48
	.cfi_offset 30, -56
	.cfi_offset 29, -64
	.cfi_offset 72, -72
	.cfi_offset 73, -80
	movi	v0.2d, #0000000000000000
	adrp	x8, .LCPI4_0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	ldr	d0, [x8, :lo12:.LCPI4_0]
	bl	lround
	mov	x8, #140737488355328
	mov	x9, #-4592827194987773952
	mov	x19, x0
	movk	x8, #49227, lsl #48
	fmov	d9, x9
	mov	w20, #20
	fmov	d8, x8
.LBB4_1:
	fmov	d0, d8
	add	x0, sp, #192
	bl	at_db
	cmn	w0, #1
	b.ne	.LBB4_33
	fmov	d0, d9
	mov	x0, sp
	bl	at_db
	cmn	w0, #1
	b.ne	.LBB4_33
	subs	w20, w20, #1
	b.ne	.LBB4_1
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49228, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49226, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49225, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49224, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #-4590575395174088704
	add	x0, sp, #192
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #-4590856870150799360
	add	x0, sp, #192
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49222, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #-4592545720011063296
	add	x0, sp, #192
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49219, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	fmov	d0, #-20.00000000
	add	x0, sp, #192
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49227, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	adrp	x8, .LCPI4_1
	mov	w20, wzr
	mov	w21, #-55
	ldr	d8, [x8, :lo12:.LCPI4_1]
	mov	w22, #-20
	mov	w23, w19
	b	.LBB4_17
.LBB4_16:
	add	w20, w20, #1
	mov	w23, w8
	cmp	w20, #160
	b.eq	.LBB4_21
.LBB4_17:
	cmp	w20, #60
	add	x0, sp, #192
	csel	w8, w22, w21, lo
	scvtf	d0, w8
	bl	at_db
	subs	w9, w0, w23
	cneg	w9, w9, mi
	cmp	w9, #3854
	b.hi	.LBB4_33
	mov	w8, w0
	cmp	w20, #59
	b.ne	.LBB4_16
	ldrb	w9, [sp, #380]
	mov	w0, wzr
	cmp	w9, #1
	b.ne	.LBB4_34
	ldr	d0, [sp, #360]
	fcmp	d0, d8
	b.hi	.LBB4_16
	b	.LBB4_34
.LBB4_21:
	ldrb	w8, [sp, #380]
	tbnz	w8, #0, .LBB4_33
	mov	x8, #140737488355328
	add	x0, sp, #192
	movk	x8, #49227, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #-4593390144941195264
	mov	w20, #60
	fmov	d8, x8
.LBB4_24:
	fmov	d0, d8
	add	x0, sp, #192
	bl	at_db
	subs	w20, w20, #1
	b.ne	.LBB4_24
	mov	x8, #-4593390144941195264
	add	x0, sp, #192
	fmov	d0, x8
	bl	at_db
	mov	w8, #13106
	cmp	w0, w8
	b.gt	.LBB4_33
	mov	w20, #60
.LBB4_27:
	fmov	d0, #-20.00000000
	add	x0, sp, #192
	bl	at_db
	subs	w20, w20, #1
	b.ne	.LBB4_27
	mov	x8, #140737488355328
	mov	x0, sp
	movk	x8, #49219, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	mov	x0, sp
	movk	x8, #49217, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	mov	x0, sp
	movk	x8, #49216, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	mov	x8, #140737488355328
	mov	x0, sp
	movk	x8, #49218, lsl #48
	fmov	d0, x8
	bl	at_db
	cmp	w0, w19
	b.ne	.LBB4_33
	fmov	d0, #-20.00000000
	add	x0, sp, #192
	bl	at_db
	mov	w8, #58981
	cmp	w0, w8
	cset	w0, gt
	b	.LBB4_34
.LBB4_33:
	mov	w0, wzr
.LBB4_34:
	.cfi_def_cfa 31, 464
	ldp	x20, x19, [sp, #448]
	ldp	x22, x21, [sp, #432]
	ldp	x28, x23, [sp, #416]
	ldp	x29, x30, [sp, #400]
	ldp	d9, d8, [sp, #384]
	add	sp, sp, #464
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 28
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 72
	.cfi_restore 73
	ret
.Lfunc_end4:
	.size	self_test, .Lfunc_end4-self_test
	.cfi_endproc

	.p2align	2
	.type	compare_db,@function
compare_db:
	.cfi_startproc
	ldr	d0, [x0]
	ldr	d1, [x1]
	fcmp	d0, d1
	cset	w8, gt
	cset	w9, mi
	sub	w0, w8, w9
	ret
.Lfunc_end5:
	.size	compare_db, .Lfunc_end5-compare_db
	.cfi_endproc

	.p2align	2
	.type	at_db,@function
at_db:
	.cfi_startproc
	stp	x29, x30, [sp, #-32]!
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]
	mov	x29, sp
	.cfi_def_cfa 29, 32
	.cfi_offset 19, -16
	.cfi_offset 30, -24
	.cfi_offset 29, -32
	fmov	d1, #20.00000000
	mov	x19, x0
	fdiv	d1, d0, d1
	fmov	d0, #10.00000000
	bl	pow
	mov	x0, x19
	.cfi_def_cfa 31, 32
	ldr	x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 30
	.cfi_restore 29
	b	update
.Lfunc_end6:
	.size	at_db, .Lfunc_end6-at_db
	.cfi_endproc
	.type	emit_microphone_level.env,@object
	.local	emit_microphone_level.env
	.comm	emit_microphone_level.env,192,8
	.type	.L.str,@object

	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"Ready. Play music now (noise gate: %.1f dBFS).\n"
	.size	.L.str, 48
	.type	.L.str.1,@object
.L.str.1:
	.asciz	"--self-test"
	.size	.L.str.1, 12
	.type	.L.str.2,@object
.L.str.2:
	.asciz	"Noise gate tests failed\n"
	.size	.L.str.2, 25
	.type	.L.str.3,@object
.L.str.3:
	.asciz	"Noise gate tests passed"
	.size	.L.str.3, 24
	.type	.L.str.4,@object
.L.str.4:
	.asciz	"Calibrating room noise for two seconds. Keep music paused until ready.\n"
	.size	.L.str.4, 72

	.section	".note.GNU-stack","",@progbits
