.model small
.data
str1 db 'HELLO',00h
str2 db 'WORLD',00h
res db 20 dup(?)

.code
mov ax, @data
mov ds, ax

lea si, str1
lea di, res

;copy first string
L1:
mov al, [si]
mov [di], al
inc si
inc di
cmp al, 00h
jne L1

dec di ; remove NULL
lea si, str2

; copy string 2
L2:
mov al, [si]
mov [di], al
inc si
inc di
cmp al, 00h
jne L2

mov ah, 4ch
int 21h
end