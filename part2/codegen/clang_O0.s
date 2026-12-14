	.text
	.intel_syntax noprefix
	.file	"reference.c"
	.globl	solve_c                         # -- Begin function solve_c
	.p2align	4, 0x90
	.type	solve_c,@function
solve_c:                                # @solve_c
	.cfi_startproc
# %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
	sub	rsp, 128
	mov	qword ptr [rbp - 104], rdi      # 8-byte Spill
	mov	qword ptr [rbp - 96], rdi       # 8-byte Spill
	mov	qword ptr [rbp - 8], rsi
	mov	rax, qword ptr [rip + .L__const.solve_c.result]
	mov	qword ptr [rbp - 32], rax
	mov	rax, qword ptr [rip + .L__const.solve_c.result+8]
	mov	qword ptr [rbp - 24], rax
	mov	rax, qword ptr [rip + .L__const.solve_c.result+16]
	mov	qword ptr [rbp - 16], rax
	cmp	qword ptr [rbp - 8], 0
	je	.LBB0_2
# %bb.1:
	mov	rax, qword ptr [rbp - 8]
	cmp	dword ptr [rax], 11
	je	.LBB0_3
.LBB0_2:
	mov	rax, qword ptr [rbp - 104]      # 8-byte Reload
	mov	rcx, qword ptr [rbp - 32]
	mov	qword ptr [rax], rcx
	mov	rcx, qword ptr [rbp - 24]
	mov	qword ptr [rax + 8], rcx
	mov	rcx, qword ptr [rbp - 16]
	mov	qword ptr [rax + 16], rcx
	jmp	.LBB0_45
.LBB0_3:
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 24]
	mov	rcx, qword ptr [rbp - 8]
	cmp	rax, qword ptr [rcx + 8]
	jae	.LBB0_5
# %bb.4:
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 32]
	mov	rcx, qword ptr [rbp - 8]
	cmp	rax, qword ptr [rcx + 16]
	jb	.LBB0_6
.LBB0_5:
	mov	rax, qword ptr [rbp - 104]      # 8-byte Reload
	mov	rcx, qword ptr [rbp - 32]
	mov	qword ptr [rax], rcx
	mov	rcx, qword ptr [rbp - 24]
	mov	qword ptr [rax + 8], rcx
	mov	rcx, qword ptr [rbp - 16]
	mov	qword ptr [rax + 16], rcx
	jmp	.LBB0_45
.LBB0_6:
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 8]
	mov	qword ptr [rbp - 112], rax      # 8-byte Spill
	mov	rcx, qword ptr [rbp - 8]
	movabs	rax, 4611686018427387903
	xor	edx, edx
                                        # kill: def $rdx killed $edx
	div	qword ptr [rcx + 16]
	mov	rcx, rax
	mov	rax, qword ptr [rbp - 112]      # 8-byte Reload
	cmp	rax, rcx
	jbe	.LBB0_8
# %bb.7:
	mov	rax, qword ptr [rbp - 104]      # 8-byte Reload
	mov	dword ptr [rbp - 32], 2
	mov	rcx, qword ptr [rbp - 32]
	mov	qword ptr [rax], rcx
	mov	rcx, qword ptr [rbp - 24]
	mov	qword ptr [rax + 8], rcx
	mov	rcx, qword ptr [rbp - 16]
	mov	qword ptr [rax + 16], rcx
	jmp	.LBB0_45
.LBB0_8:
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 8]
	sub	rax, 1
	mov	qword ptr [rbp - 24], rax
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 16]
	sub	rax, 1
	mov	qword ptr [rbp - 16], rax
	cmp	qword ptr [rbp - 24], 0
	je	.LBB0_10
# %bb.9:
	cmp	qword ptr [rbp - 16], 0
	jne	.LBB0_13
.LBB0_10:
	mov	dword ptr [rbp - 32], 0
	mov	rax, qword ptr [rbp - 8]
	cmp	qword ptr [rax + 56], 0
	je	.LBB0_12
# %bb.11:
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 56]
	mov	rcx, qword ptr [rbp - 8]
	mov	rsi, qword ptr [rcx + 64]
	xor	ecx, ecx
	mov	edi, ecx
	call	rax
.LBB0_12:
	mov	rax, qword ptr [rbp - 104]      # 8-byte Reload
	mov	rcx, qword ptr [rbp - 32]
	mov	qword ptr [rax], rcx
	mov	rcx, qword ptr [rbp - 24]
	mov	qword ptr [rax + 8], rcx
	mov	rcx, qword ptr [rbp - 16]
	mov	qword ptr [rax + 16], rcx
	jmp	.LBB0_45
.LBB0_13:
	mov	rax, qword ptr [rbp - 8]
	cmp	qword ptr [rax + 40], 0
	je	.LBB0_15
# %bb.14:
	mov	rax, qword ptr [rbp - 8]
	cmp	qword ptr [rax + 48], 0
	jne	.LBB0_16
.LBB0_15:
	mov	rdi, qword ptr [rbp - 104]      # 8-byte Reload
	xor	esi, esi
	mov	edx, 24
	call	memset@PLT
	mov	rax, qword ptr [rbp - 104]      # 8-byte Reload
	mov	dword ptr [rax], 3
	jmp	.LBB0_45
.LBB0_16:
	mov	qword ptr [rbp - 40], 0
	mov	qword ptr [rbp - 48], 0
	mov	qword ptr [rbp - 56], 0
.LBB0_17:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_21 Depth 2
                                        #       Child Loop BB0_29 Depth 3
	mov	rax, qword ptr [rbp - 56]
	mov	rcx, qword ptr [rbp - 8]
	cmp	rax, qword ptr [rcx + 8]
	jae	.LBB0_41
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	mov	rax, qword ptr [rbp - 56]
	mov	rcx, qword ptr [rbp - 8]
	cmp	rax, qword ptr [rcx + 24]
	jne	.LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_17 Depth=1
	jmp	.LBB0_40
.LBB0_20:                               #   in Loop: Header=BB0_17 Depth=1
	mov	qword ptr [rbp - 64], 0
.LBB0_21:                               #   Parent Loop BB0_17 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_29 Depth 3
	cmp	qword ptr [rbp - 64], 2
	jae	.LBB0_39
# %bb.22:                               #   in Loop: Header=BB0_21 Depth=2
	cmp	qword ptr [rbp - 64], 0
	jne	.LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_21 Depth=2
	xor	eax, eax
                                        # kill: def $rax killed $eax
	mov	qword ptr [rbp - 120], rax      # 8-byte Spill
	jmp	.LBB0_25
.LBB0_24:                               #   in Loop: Header=BB0_21 Depth=2
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 32]
	add	rax, 1
	mov	qword ptr [rbp - 120], rax      # 8-byte Spill
.LBB0_25:                               #   in Loop: Header=BB0_21 Depth=2
	mov	rax, qword ptr [rbp - 120]      # 8-byte Reload
	mov	qword ptr [rbp - 72], rax
	cmp	qword ptr [rbp - 64], 0
	jne	.LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_21 Depth=2
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 32]
	mov	qword ptr [rbp - 128], rax      # 8-byte Spill
	jmp	.LBB0_28
.LBB0_27:                               #   in Loop: Header=BB0_21 Depth=2
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 16]
	mov	rcx, qword ptr [rbp - 8]
	sub	rax, qword ptr [rcx + 32]
	sub	rax, 1
	mov	qword ptr [rbp - 128], rax      # 8-byte Spill
.LBB0_28:                               #   in Loop: Header=BB0_21 Depth=2
	mov	rax, qword ptr [rbp - 128]      # 8-byte Reload
	mov	qword ptr [rbp - 80], rax
.LBB0_29:                               #   Parent Loop BB0_17 Depth=1
                                        #     Parent Loop BB0_21 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	cmp	qword ptr [rbp - 80], 0
	jbe	.LBB0_37
# %bb.30:                               #   in Loop: Header=BB0_29 Depth=3
	mov	eax, 4096
	sub	rax, qword ptr [rbp - 48]
	mov	qword ptr [rbp - 88], rax
	mov	rax, qword ptr [rbp - 88]
	cmp	rax, qword ptr [rbp - 80]
	jbe	.LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_29 Depth=3
	mov	rax, qword ptr [rbp - 80]
	mov	qword ptr [rbp - 88], rax
.LBB0_32:                               #   in Loop: Header=BB0_29 Depth=3
	mov	rax, qword ptr [rbp - 8]
	mov	rdi, qword ptr [rax + 48]
	mov	rax, qword ptr [rbp - 40]
	shl	rax, 2
	add	rdi, rax
	mov	rax, qword ptr [rbp - 8]
	mov	rsi, qword ptr [rax + 40]
	mov	rax, qword ptr [rbp - 56]
	mov	rcx, qword ptr [rbp - 8]
	imul	rax, qword ptr [rcx + 16]
	shl	rax, 2
	add	rsi, rax
	mov	rax, qword ptr [rbp - 72]
	shl	rax, 2
	add	rsi, rax
	mov	rdx, qword ptr [rbp - 88]
	shl	rdx, 2
	call	memmove@PLT
	mov	rax, qword ptr [rbp - 88]
	add	rax, qword ptr [rbp - 40]
	mov	qword ptr [rbp - 40], rax
	mov	rax, qword ptr [rbp - 88]
	add	rax, qword ptr [rbp - 72]
	mov	qword ptr [rbp - 72], rax
	mov	rcx, qword ptr [rbp - 88]
	mov	rax, qword ptr [rbp - 80]
	sub	rax, rcx
	mov	qword ptr [rbp - 80], rax
	mov	rax, qword ptr [rbp - 88]
	add	rax, qword ptr [rbp - 48]
	mov	qword ptr [rbp - 48], rax
	cmp	qword ptr [rbp - 48], 4096
	jne	.LBB0_36
# %bb.33:                               #   in Loop: Header=BB0_29 Depth=3
	mov	rax, qword ptr [rbp - 8]
	cmp	qword ptr [rax + 56], 0
	je	.LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_29 Depth=3
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 56]
	mov	rdi, qword ptr [rbp - 40]
	mov	rcx, qword ptr [rbp - 8]
	mov	rsi, qword ptr [rcx + 64]
	call	rax
.LBB0_35:                               #   in Loop: Header=BB0_29 Depth=3
	mov	qword ptr [rbp - 48], 0
.LBB0_36:                               #   in Loop: Header=BB0_29 Depth=3
	jmp	.LBB0_29
.LBB0_37:                               #   in Loop: Header=BB0_21 Depth=2
	jmp	.LBB0_38
.LBB0_38:                               #   in Loop: Header=BB0_21 Depth=2
	mov	rax, qword ptr [rbp - 64]
	add	rax, 1
	mov	qword ptr [rbp - 64], rax
	jmp	.LBB0_21
.LBB0_39:                               #   in Loop: Header=BB0_17 Depth=1
	jmp	.LBB0_40
.LBB0_40:                               #   in Loop: Header=BB0_17 Depth=1
	mov	rax, qword ptr [rbp - 56]
	add	rax, 1
	mov	qword ptr [rbp - 56], rax
	jmp	.LBB0_17
.LBB0_41:
	cmp	qword ptr [rbp - 48], 0
	je	.LBB0_44
# %bb.42:
	mov	rax, qword ptr [rbp - 8]
	cmp	qword ptr [rax + 56], 0
	je	.LBB0_44
# %bb.43:
	mov	rax, qword ptr [rbp - 8]
	mov	rax, qword ptr [rax + 56]
	mov	rdi, qword ptr [rbp - 40]
	mov	rcx, qword ptr [rbp - 8]
	mov	rsi, qword ptr [rcx + 64]
	call	rax
.LBB0_44:
	mov	rax, qword ptr [rbp - 104]      # 8-byte Reload
	mov	dword ptr [rbp - 32], 0
	mov	rcx, qword ptr [rbp - 32]
	mov	qword ptr [rax], rcx
	mov	rcx, qword ptr [rbp - 24]
	mov	qword ptr [rax + 8], rcx
	mov	rcx, qword ptr [rbp - 16]
	mov	qword ptr [rax + 16], rcx
.LBB0_45:
	mov	rax, qword ptr [rbp - 96]       # 8-byte Reload
	add	rsp, 128
	pop	rbp
	.cfi_def_cfa rsp, 8
	ret
.Lfunc_end0:
	.size	solve_c, .Lfunc_end0-solve_c
	.cfi_endproc
                                        # -- End function
	.type	.L__const.solve_c.result,@object # @__const.solve_c.result
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.solve_c.result:
	.long	3                               # 0x3
	.zero	4
	.quad	0                               # 0x0
	.quad	0                               # 0x0
	.size	.L__const.solve_c.result, 24

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
