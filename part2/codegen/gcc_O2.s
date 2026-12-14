	.file	"reference.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	solve_c
	.type	solve_c, @function
solve_c:
.LFB7:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	mov	QWORD PTR 32[rsp], rdi
	test	rsi, rsi
	je	.L22
	cmp	DWORD PTR [rsi], 11
	mov	r14, rsi
	je	.L45
.L22:
	mov	QWORD PTR 16[rsp], 0
	mov	eax, 3
	mov	QWORD PTR 24[rsp], 0
.L2:
	mov	rcx, QWORD PTR 32[rsp]
	mov	DWORD PTR [rcx], eax
	mov	rax, rcx
	mov	rcx, QWORD PTR 16[rsp]
	mov	QWORD PTR 8[rax], rcx
	mov	rcx, QWORD PTR 24[rsp]
	mov	QWORD PTR 16[rax], rcx
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L45:
	.cfi_restore_state
	mov	rsi, QWORD PTR 24[rsi]
	mov	rdi, QWORD PTR 8[r14]
	cmp	rsi, rdi
	jnb	.L22
	mov	r13, QWORD PTR 16[r14]
	cmp	QWORD PTR 32[r14], r13
	jnb	.L22
	movabs	rax, 4611686018427387903
	xor	edx, edx
	div	r13
	cmp	rax, rdi
	jb	.L20
	lea	rax, -1[r13]
	lea	rdx, -1[rdi]
	mov	QWORD PTR 24[rsp], rax
	mov	QWORD PTR 16[rsp], rdx
	cmp	rdi, 1
	je	.L23
	test	rax, rax
	je	.L23
	cmp	QWORD PTR 40[r14], 0
	je	.L22
	cmp	QWORD PTR 48[r14], 0
	je	.L22
	mov	QWORD PTR 8[rsp], 0
	xor	r13d, r13d
	xor	r15d, r15d
	.p2align 4,,10
	.p2align 3
.L14:
	mov	rax, QWORD PTR 8[rsp]
	cmp	rsi, rax
	je	.L7
	mov	r12, QWORD PTR 32[r14]
	mov	rax, r12
	test	r12, r12
	je	.L8
	mov	QWORD PTR 40[rsp], 0
	xor	ebp, ebp
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L9:
	test	r12, r12
	je	.L46
.L11:
	mov	ebx, 4096
	mov	rax, QWORD PTR 8[rsp]
	mov	rsi, QWORD PTR 40[r14]
	sub	rbx, r13
	cmp	rbx, r12
	cmova	rbx, r12
	imul	rax, QWORD PTR 16[r14]
	lea	rdx, 0[0+rbx*4]
	add	r13, rbx
	sub	r12, rbx
	add	rax, rbp
	add	rbp, rbx
	lea	rsi, [rsi+rax*4]
	mov	rax, QWORD PTR 48[r14]
	lea	rdi, [rax+r15*4]
	add	r15, rbx
	call	memmove@PLT
	cmp	r13, 4096
	jne	.L9
	mov	rax, QWORD PTR 56[r14]
	test	rax, rax
	je	.L10
	mov	rsi, QWORD PTR 64[r14]
	mov	rdi, r15
	call	rax
.L10:
	xor	r13d, r13d
	test	r12, r12
	jne	.L11
.L46:
	cmp	QWORD PTR 40[rsp], 1
	je	.L7
	mov	rax, QWORD PTR 32[r14]
.L8:
	mov	QWORD PTR 40[rsp], 1
	lea	rbp, 1[rax]
	not	rax
	add	rax, QWORD PTR 16[r14]
	mov	r12, rax
	jne	.L11
	.p2align 4,,10
	.p2align 3
.L7:
	add	QWORD PTR 8[rsp], 1
	mov	rax, QWORD PTR 8[rsp]
	cmp	rax, QWORD PTR 8[r14]
	jnb	.L13
	mov	rsi, QWORD PTR 24[r14]
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L23:
	mov	rax, QWORD PTR 56[r14]
	test	rax, rax
	je	.L6
	mov	rsi, QWORD PTR 64[r14]
	xor	edi, edi
	call	rax
.L6:
	xor	eax, eax
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L20:
	mov	QWORD PTR 16[rsp], 0
	mov	eax, 2
	mov	QWORD PTR 24[rsp], 0
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L13:
	test	r13, r13
	je	.L6
	mov	rax, QWORD PTR 56[r14]
	test	rax, rax
	je	.L6
	mov	rsi, QWORD PTR 64[r14]
	mov	rdi, r15
	call	rax
	xor	eax, eax
	jmp	.L2
	.cfi_endproc
.LFE7:
	.size	solve_c, .-solve_c
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
