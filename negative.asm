.model small
.data
num db -05h
msg db 'NEGATIVE$'

.code
mov ax, @data
mov ds, ax

mov al, num
test al, 80h
jz end

lea dx, msg
mov ah, 09h
int 21h

end:
mov ah, 4ch
int 21h
end