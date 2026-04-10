.model small
.data
arr db 25h,10h,30h,05h,18h
small db ?

.code
mov ax, @data
mov ds, ax

lea si, arr
mov cx, 05h

mov al, [si]
inc si
dec cx

loop1:
cmp al, [si]
jbe skip
mov al, [si]

skip:
inc si
loop loop1

mov small, al

mov ah, 4ch
int 21h
end