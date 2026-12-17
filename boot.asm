[org 0x7C00]

mov sp, 0x7C00
mov ah, 0x0e

mov si, msg
call print

mov si, msg2
call print

loop_keyboard:
mov ah, 0x00
int 0x16
cmp al, 0x0D
je print_newline
cmp al, 0x08
je print_delete
mov ah, 0x0e
int 0x10
jmp loop_keyboard

print_newline:
mov ah, 0x0e
int 0x10
mov al, 0x0A
int 0x10
jmp loop_keyboard

print_delete:
mov ah, 0x0e
int 0x10
mov al, ' '
int 0x10
mov al, 0x08
int 0x10
jmp loop_keyboard

print:
mov al, [si]
inc si
cmp al, 0
je print_end
int 0x10
jmp print


print_end:
ret

msg: db 'u can type: ', 0
msg2: db 'now: ', 0

times 510-($-$$) db 0


dw 0xaa55

