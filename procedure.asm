.model small
.data
num1 db 08h
num2 db 03h
sum db ?
diff db ?

.code
mov ax, @data
mov ds, ax

call calc

mov ah, 4ch
int 21h

; ------ Procedure -------
calc proc
mov al, num1
add al, num2
mov sum, al

mov al, num1
sub al, num2
mov diff, al

ret
calc endp

end