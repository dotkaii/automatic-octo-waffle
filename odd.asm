.model small
.data
num db 05h
msg db 'ODD$'

.code
mov ax, @data
mov ds, ax

mov al, num
and al, 01h
jz end

lea dx, msg
mov ah, 09h
int 21h


end:
mov ah, 4ch
int 21h
end