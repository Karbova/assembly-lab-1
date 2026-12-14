	.file	"reference.c"
	.intel_syntax noprefix
	.text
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
	je	.L15
	mov	rbp, rsi
	cmp	DWORD PTR [rsi], 11
	jne	.L16
	mov	rcx, QWORD PTR 8[rsi]
	cmp	QWORD PTR 24[rsi], rcx
	jnb	.L17
	mov	rsi, QWORD PTR 16[rsi]
	cmp	QWORD PTR 32[rbp], rsi
	jnb	.L18
	movabs	rax, 4611686018427387903
	mov	edx, 0
	div	rsi
	cmp	rax, rcx
	jb	.L19
	lea	rax, -1[rsi]
	mov	QWORD PTR 24[rsp], rax
	lea	rdi, -1[rcx]
	mov	QWORD PTR 16[rsp], rdi
	cmp	rcx, 1
	je	.L23
	test	rax, rax
	je	.L23
	cmp	QWORD PTR 40[rbp], 0
	je	.L20
	cmp	QWORD PTR 48[rbp], 0
	je	.L21
	mov	QWORD PTR 8[rsp], 0
	mov	r13d, 0
	mov	r14d, 0
	jmp	.L13
.L23:
	mov	rax, QWORD PTR 56[rbp]
	test	rax, rax
	je	.L5
	mov	rsi, QWORD PTR 64[rbp]
	mov	edi, 0
	call	rax
.L5:
	mov	eax, 0
	jmp	.L2
.L7:
	mov	r12, QWORD PTR 32[rbp]
	mov	r15, QWORD PTR 40[rsp]
	jmp	.L10
.L11:
	test	r12, r12
	je	.L9
.L8:
	mov	ebx, 4096
	sub	rbx, r13
	cmp	rbx, r12
	cmova	rbx, r12
	lea	rdx, 0[0+rbx*4]
	mov	rax, QWORD PTR 8[rsp]
	imul	rax, QWORD PTR 16[rbp]
	add	rax, r15
	mov	rcx, QWORD PTR 40[rbp]
	lea	rsi, [rcx+rax*4]
	mov	rax, QWORD PTR 48[rbp]
	lea	rdi, [rax+r14*4]
	call	memmove@PLT
	add	r14, rbx
	add	r15, rbx
	sub	r12, rbx
	add	r13, rbx
	cmp	r13, 4096
	jne	.L11
	mov	rax, QWORD PTR 56[rbp]
	mov	r13d, 0
	test	rax, rax
	je	.L11
	mov	rsi, QWORD PTR 64[rbp]
	mov	rdi, r14
	call	rax
	jmp	.L11
.L9:
	add	QWORD PTR 40[rsp], 1
	mov	rax, QWORD PTR 40[rsp]
	cmp	rax, 2
	je	.L6
.L12:
	cmp	QWORD PTR 40[rsp], 0
	je	.L7
	mov	r12, QWORD PTR 32[rbp]
	lea	r15, 1[r12]
	not	r12
	add	r12, QWORD PTR 16[rbp]
.L10:
	test	r12, r12
	jne	.L8
	jmp	.L9
.L6:
	add	QWORD PTR 8[rsp], 1
	mov	rax, QWORD PTR 8[rsp]
	cmp	rax, QWORD PTR 8[rbp]
	jnb	.L29
.L13:
	mov	rax, QWORD PTR 8[rsp]
	cmp	QWORD PTR 24[rbp], rax
	je	.L6
	mov	QWORD PTR 40[rsp], 0
	jmp	.L12
.L29:
	test	r13, r13
	je	.L14
	mov	rax, QWORD PTR 56[rbp]
	test	rax, rax
	je	.L14
	mov	rsi, QWORD PTR 64[rbp]
	mov	rdi, r14
	call	rax
.L14:
	mov	eax, 0
	jmp	.L2
.L15:
	mov	eax, 3
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR 24[rsp], 0
	jmp	.L2
.L16:
	mov	eax, 3
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR 24[rsp], 0
.L2:
	mov	rcx, QWORD PTR 32[rsp]
	mov	DWORD PTR [rcx], eax
	mov	rax, rcx
	mov	rdx, QWORD PTR 16[rsp]
	mov	QWORD PTR 8[rcx], rdx
	mov	rdx, QWORD PTR 24[rsp]
	mov	QWORD PTR 16[rcx], rdx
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
.L17:
	.cfi_restore_state
	mov	eax, 3
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR 24[rsp], 0
	jmp	.L2
.L18:
	mov	eax, 3
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR 24[rsp], 0
	jmp	.L2
.L19:
	mov	eax, 2
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR 24[rsp], 0
	jmp	.L2
.L20:
	mov	eax, 3
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR 24[rsp], 0
	jmp	.L2
.L21:
	mov	eax, 3
	mov	QWORD PTR 16[rsp], 0
	mov	QWORD PTR 24[rsp], 0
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
