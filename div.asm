.model small
.data
num1 db 08h
num2 db 02h
quot db ?
rem db ?

.code
mov ax, @data
mov ds, ax

mov al, num1
mov bl, num2
div bl

mov quot, al
mov rem, ah

mov ah, 4ch
int 21h
end