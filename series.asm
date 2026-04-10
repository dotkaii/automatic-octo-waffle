.model small
.data
arr db 01h,02h,03h,04h,05h
sum db ?

.code
mov ax, @data
mov ds, ax

lea si, arr
mov cx, 05h
mov al, 00h

loop1:
add al, [si]
inc si
loop loop1

mov sum, al

mov ah, 4ch
int 21h
end