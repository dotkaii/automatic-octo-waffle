.model small
.data
num db 04h
msg db 'EVEN$'

.code
mov ax, @data
mov ds, ax

mov al, num
and al, 01h
jnz end

lea dx, msg
mov ah, 09h
int 21h

end:
mov ah, 4ch
int 21h
end