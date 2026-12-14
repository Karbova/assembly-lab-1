
bits 64
default rel

%include "offsets.inc"

global solve_asm:function
extern memmove

section .text

solve_asm:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40

    mov r12, rdi
    mov r13, rsi

    mov dword [r12 + OUT_STATUS], STATUS_BADARG
    mov qword [r12 + OUT_ROWS], 0
    mov qword [r12 + OUT_COLS], 0

    test r13, r13
    jz .finish

    cmp dword [r13 + IN_TAG], TAG_VALUE
    jne .finish

    mov rax, [r13 + IN_DEL_ROW]
    cmp rax, [r13 + IN_ROWS]
    jae .finish

    mov rax, [r13 + IN_DEL_COL]
    cmp rax, [r13 + IN_COLS]
    jae .finish

    ; Check size overflow
    mov rax, [r13 + IN_ROWS]
    mul qword [r13 + IN_COLS]

    test rdx, rdx
    jnz .overflow

    mov rdx, rax
    shr rdx, 62
    jnz .overflow

    ; Calculate output dimensions
    mov rax, [r13 + IN_ROWS]
    dec rax
    mov [r12 + OUT_ROWS], rax

    mov rcx, [r13 + IN_COLS]
    dec rcx
    mov [r12 + OUT_COLS], rcx

    test rax, rax
    jz .empty

    test rcx, rcx
    jz .empty

    cmp qword [r13 + IN_SRC], 0
    je .badarg

    cmp qword [r13 + IN_DST], 0
    je .badarg

    xor r14d, r14d
    xor r15d, r15d
    xor ebx, ebx

.row_loop:
    cmp r14, [r13 + IN_ROWS]
    jae .complete

    cmp r14, [r13 + IN_DEL_ROW]
    je .next_row

    ; Left segment
    mov qword [rbp - 48], 0

    mov rax, [r13 + IN_DEL_COL]
    mov [rbp - 56], rax

    call .copy_segment

    ; Right segment
    mov rax, [r13 + IN_DEL_COL]
    inc rax
    mov [rbp - 48], rax

    mov rcx, [r13 + IN_COLS]
    sub rcx, rax
    mov [rbp - 56], rcx

    call .copy_segment

.next_row:
    inc r14
    jmp .row_loop

.complete:
    test rbx, rbx
    jz .success

    mov rax, [r13 + IN_PROGRESS]
    test rax, rax
    jz .success

    mov rdi, r15
    mov rsi, [r13 + IN_CTX]
    call rax

.success:
    mov dword [r12 + OUT_STATUS], STATUS_OK
    jmp .finish

.empty:
    mov rax, [r13 + IN_PROGRESS]
    test rax, rax
    jz .success

    xor edi, edi
    mov rsi, [r13 + IN_CTX]
    call rax
    jmp .success

.overflow:
    mov dword [r12 + OUT_STATUS], STATUS_OVERFLOW
    jmp .finish

.badarg:
    mov qword [r12 + OUT_ROWS], 0
    mov qword [r12 + OUT_COLS], 0
    jmp .finish

.finish:
    mov rax, r12

    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

.copy_segment:
    sub rsp, 8

.copy_loop:
    cmp qword [rbp - 56], 0
    je .segment_done

    mov rax, BLOCK_SIZE
    sub rax, rbx

    cmp rax, [rbp - 56]
    cmova rax, [rbp - 56]

    mov [rbp - 64], rax

    ; Destination address
    mov rdi, [r13 + IN_DST]
    lea rdi, [rdi + r15 * 4]

    ; Source address
    mov rax, r14
    imul rax, [r13 + IN_COLS]
    add rax, [rbp - 48]

    mov rsi, [r13 + IN_SRC]
    lea rsi, [rsi + rax * 4]

    ; Number of bytes
    mov rdx, [rbp - 64]
    shl rdx, 2

    call memmove wrt ..plt

    mov rax, [rbp - 64]

    add r15, rax
    add rbx, rax
    add [rbp - 48], rax
    sub [rbp - 56], rax

    cmp rbx, BLOCK_SIZE
    jne .copy_loop

    mov rax, [r13 + IN_PROGRESS]
    test rax, rax
    jz .reset_pending

    mov rdi, r15
    mov rsi, [r13 + IN_CTX]
    call rax

.reset_pending:
    xor ebx, ebx
    jmp .copy_loop

.segment_done:
    add rsp, 8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
