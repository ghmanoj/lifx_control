	.text
	.globl capture_microphone
	.type capture_microphone, %function
	.equ frames, 4410
	.equ buffer_size, 8832 // 4410 signed 16-bit samples, rounded up for SP alignment
	.equ pcm_capture, 1
	.equ s16_le, 2
	.equ rw_interleaved, 3

// x19 holds the PCM handle and x20 counts frames in the current 100 ms window.
capture_microphone:
	.cfi_startproc
	stp x29, x30, [sp, #-48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov x29, sp
	.cfi_def_cfa_register 29
	stp x19, x20, [sp, #16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	add x0, x29, #32
	adrp x1, .Ldevice
	add x1, x1, :lo12:.Ldevice
	mov w2, #pcm_capture
	mov w3, wzr
	bl snd_pcm_open
	tbnz w0, #31, .Lopen_error

	ldr x19, [x29, #32]
	mov x0, x19
	mov w1, #s16_le
	mov w2, #rw_interleaved
	mov w3, #1
	mov w4, #44100
	mov w5, #1
	mov w6, #0x0d40
	movk w6, #3, lsl #16 // 200000 microseconds
	bl snd_pcm_set_params
	mov x8, #buffer_size
	sub sp, sp, x8
.Lreset:
	tbnz w0, #31, .Lcapture_error
	mov x20, xzr
.Lread:
	mov x0, x19
	add x1, sp, x20, lsl #1
	mov x2, #frames
	sub x2, x2, x20
	bl snd_pcm_readi
	tbnz x0, #63, .Lrecover
	add x20, x20, x0
	mov x8, #frames
	cmp x20, x8
	b.lo .Lread
	mov x0, sp
	mov x1, x20
	bl microphone_rms
	bl emit_microphone_level
	tbnz w0, #0, .Lreset
	b .Lclose

.Lrecover:
	mov w1, w0
	mov x0, x19
	mov w2, #1
	bl snd_pcm_recover
	b .Lreset

.Lopen_error:
	mov x19, xzr
	adrp x20, .Lopen_msg
	add x20, x20, :lo12:.Lopen_msg
	b .Lreport
.Lcapture_error:
	adrp x20, .Lcapture_msg
	add x20, x20, :lo12:.Lcapture_msg
.Lreport:
	bl snd_strerror
	mov x2, x0
	mov x1, x20
	adrp x8, :got:stderr
	ldr x8, [x8, :got_lo12:stderr]
	ldr x0, [x8]
	bl fprintf
	cbz x19, .Ldone
.Lclose:
	mov x0, x19
	bl snd_pcm_close
.Ldone:
	mov w0, #1
	mov sp, x29
	ldp x19, x20, [sp, #16]
	ldp x29, x30, [sp], #48
	.cfi_def_cfa 31, 0
	ret
	.cfi_endproc
	.size capture_microphone, .-capture_microphone

	.section .rodata
.Ldevice:
	.asciz "default"
.Lopen_msg:
	.asciz "Could not open the default ALSA input: %s\n"
.Lcapture_msg:
	.asciz "ALSA microphone capture failed: %s\n"
	.section .note.GNU-stack,"",%progbits
