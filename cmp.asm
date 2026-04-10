.model small
.data
str1 db 'HELLO',00h
str2 db 'HELLO',00h
msg1 db 'EQUAL$'
msg2 db 'NOT EQUAL$'

.code
mov ax, @data
mov ds, ax

lea si, str1
lea di, str2

L1:
mov al, [si]
mov bl, [di]
cmp al, bl
jne noteq

cmp al, 00h
je equal

inc si
inc di
jmp L1

equal:
lea dx, msg1
jmp display

noteq:
lea dx, msg2

display:
mov ah, 09h
int 21h

mov ah, 4ch
int 21h
end