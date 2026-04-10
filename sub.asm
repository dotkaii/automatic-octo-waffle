.model small
.data
num1 db 09h
num2 db 04h
res db ?

.code
mov ax, @data
mov ds, ax

mov al, num1
sub al, num2
mov res, al

mov ah, 4ch
int 21h
end
