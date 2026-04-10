.model small
.data
num1 db 25h
num2 db 13h
sum db ?
diff db ?

.code
mov ax, @data
mov ds, ax

; --- Addition ---
mov al, num1
add al, num2
daa
mov sum, al


; --- Substraction ---
mov al, num1
sub al, num2
das
mov diff, al

mov ah, 4ch
int 21h
end