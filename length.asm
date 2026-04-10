.model small
.data
str db 'HELLO',00h
len db ?

.code
mov ax, @data
mov ds, ax

lea si, str
mov cl, 00h

loop1:
mov al, [si]
cmp al, 00h
je done

inc cl
inc si
jmp loop1

done:
mov len, cl

mov ah, 4ch
int 21h
end