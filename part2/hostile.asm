
bits 64
default rel

global hostile_callback:function
extern record_progress

section .text

hostile_callback:
    ; Check stack alignment
    mov rax, rsp
    and eax, 15
    cmp eax, 8
    jne .bad_alignment

    ; Check direction flag
    pushfq
    pop rax
    test eax, 0x400
    jnz .bad_df

    sub rsp, 8
    call record_progress wrt ..plt
    add rsp, 8

    ; Destroy caller-saved registers
    mov rax, 0x1111111111111111
    mov rcx, 0x2222222222222222
    mov rdx, 0x3333333333333333
    mov rsi, 0x4444444444444444
    mov rdi, 0x5555555555555555
    mov r8,  0x6666666666666666
    mov r9,  0x7777777777777777
    mov r10, 0x8888888888888888
    mov r11, 0x9999999999999999

    ; Destroy SIMD registers
    %assign i 0
    %rep 16
        pcmpeqd xmm%+i, xmm%+i
        %assign i i+1
    %endrep

    ; Change arithmetic flags
    cmp rax, rcx

    ret

.bad_alignment:
    ud2

.bad_df:
    ud2

section .note.GNU-stack noalloc noexec nowrite progbits
