global _start

section .data
name db "Abdul", 10          ; Your first name, 10 = newline
name_len equ $ - name

surname db "Nawab", 10       ; Your surname, 10 = newline
surname_len equ $ - surname

section .text
_start:
    ; print name
    mov eax, 4               ; syscall: sys_write
    mov ebx, 1               ; file descriptor 1: stdout
    mov ecx, name            ; pointer to name string
    mov edx, name_len        ; length of name
    int 0x80                 ; call kernel

    ; print surname
    mov eax, 4
    mov ebx, 1
    mov ecx, surname
    mov edx, surname_len
    int 0x80

    ; exit
    mov eax, 1               ; syscall: sys_exit
    xor ebx, ebx             ; exit code 0
    int 0x80
