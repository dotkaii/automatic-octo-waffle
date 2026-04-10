.model small
.data
src db 11h, 22h, 33h, 44h, 55h
dst db 5 dup(?)

.code
mov ax, @data
mov ds, ax

lea si, src
lea di, dst
mov cx, 05h

loop1:
mov al, [si]
mov [di], al
inc si
inc di
loop loop1

mov ah, 4ch
int 21h
end
