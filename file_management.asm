; File Management Lab
; Creates quotes.txt, writes two quotes,
; moves to the end of the file using sys_lseek,
; and appends two additional quotes.
;
; Linux x86 32-bit NASM program

section .data

    filename db "quotes.txt", 0

    first_quotes db "To be, or not to be, that is the question.", 10, 10
                 db "A fool thinks himself to be wise, but a wise man knows himself to be a fool.", 10, 10

    first_quotes_length equ $ - first_quotes

    additional_quotes db "Better three hours too soon than a minute too late.", 10, 10
                      db "No legacy is so rich as honesty.", 10

    additional_quotes_length equ $ - additional_quotes

section .bss

    file_descriptor resd 1

section .text

    global _start

_start:

    ; Create or open quotes.txt
    mov eax, 5                  ; sys_open
    mov ebx, filename           ; File name
    mov ecx, 0102o              ; O_WRONLY | O_CREAT
    mov edx, 0644o              ; File permissions
    int 0x80

    ; Check whether the file opened successfully
    cmp eax, 0
    jl exit_error

    ; Save the file descriptor
    mov [file_descriptor], eax

    ; Write the first two quotes
    mov eax, 4                  ; sys_write
    mov ebx, [file_descriptor]  ; File descriptor
    mov ecx, first_quotes       ; Address of text
    mov edx, first_quotes_length
    int 0x80

    ; Check for a write error
    cmp eax, 0
    jl close_with_error

    ; Move the file position to the end
    mov eax, 19                 ; sys_lseek
    mov ebx, [file_descriptor]  ; File descriptor
    mov ecx, 0                  ; Offset of 0 bytes
    mov edx, 2                  ; SEEK_END
    int 0x80

    ; Check for an lseek error
    cmp eax, 0
    jl close_with_error

    ; Append the additional two quotes
    mov eax, 4                  ; sys_write
    mov ebx, [file_descriptor]  ; File descriptor
    mov ecx, additional_quotes  ; Address of appended text
    mov edx, additional_quotes_length
    int 0x80

    ; Check for a write error
    cmp eax, 0
    jl close_with_error

    ; Close the file
    mov eax, 6                  ; sys_close
    mov ebx, [file_descriptor]
    int 0x80

    ; Exit successfully
    mov eax, 1                  ; sys_exit
    mov ebx, 0                  ; Exit status 0
    int 0x80

close_with_error:

    ; Close the file before exiting with an error
    mov eax, 6                  ; sys_close
    mov ebx, [file_descriptor]
    int 0x80

exit_error:

    mov eax, 1                  ; sys_exit
    mov ebx, 1                  ; Exit status 1
    int 0x80