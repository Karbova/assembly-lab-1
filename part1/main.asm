
bits 64

section .data
    global input:data (2)
    global res_base:data (1)
    global res_mod:data (1)
    global ok:data (1)
    global mismatches:data (8)
    global seed:data (4)

    input       dw 0xAAAA
    res_base    db 0
    res_mod     db 0
    ok          db 0
    mismatches  dq 0
    seed        dd 12345

section .text
    global _start
    global done
    global solve_base:function (solve_base_end - solve_base)
    global solve_mod:function (solve_mod_end - solve_mod)

_start:

%ifdef SELFTEST

    xor r12d, r12d
    mov qword [rel mismatches], 0

.test_loop:
    mov edi, r12d
    call solve_base
    mov [rel res_base], al

    mov edi, r12d
    call solve_mod
    mov [rel res_mod], al

    cmp al, [rel res_base]
    je .next_input

    inc qword [rel mismatches]

.next_input:
    inc r12d
    cmp r12d, 65536
    jb .test_loop

    cmp qword [rel mismatches], 0
    sete byte [rel ok]

%else

    movzx edi, word [rel input]
    call solve_base
    mov [rel res_base], al

    movzx edi, word [rel input]
    call solve_mod
    mov [rel res_mod], al

    cmp al, [rel res_base]
    sete byte [rel ok]

%endif

    movzx edi, byte [rel ok]
    xor edi, 1
    mov eax, 60

done:
    syscall

; Базовая реализация
solve_base:
    xor eax, eax
    mov ecx, 16

.base_loop:
    mov edx, edi
    and edx, 1
    add eax, edx
    shr edi, 1
    dec ecx
    jnz .base_loop

    cmp eax, 8
    sete al
    ret
solve_base_end:

; Модификатор G
solve_mod:
    xor eax, eax
    mov ecx, 16

.mod_loop:
    shr di, 1
    adc al, 0
    loop .mod_loop

    cmp al, 8
    sete al
    ret
solve_mod_end:

section .note.GNU-stack noalloc noexec nowrite progbits
