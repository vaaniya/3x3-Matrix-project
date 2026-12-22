INCLUDE Irvine32.inc

.data

matrix DWORD 9 DUP(?)
cof DWORD 9 DUP(?)
adj DWORD 9 DUP(?)

det DWORD ?
choice DWORD ?

msg1 BYTE "3x3 MATRIX CALCULATOooR",0
msg2 BYTE "Enter 9 numbers:",0
msg3 BYTE "Determinant = ",0
msg4 BYTE "Inverse Matrix:",0
msg5 BYTE "Inverse does not exist!",0
open1  BYTE "[",0
mid1   BYTE "][",0
close1 BYTE "]: ",0

menu1 BYTE "1. Calculate Determinant",0
menu2 BYTE "2. Calculate Inverse",0
menu3 BYTE "3. Re-enter Matrix",0
menu4 BYTE "4. Exit",0
menu5 BYTE "Enter choice: ",0
msg6 BYTE "Invalid choice!",0

.code

main PROC

; TITLE

mov edx, OFFSET msg1
call WriteString
call Crlf


; INPUT MATRIX

INPUT_MATRIX:

mov edx, OFFSET msg2
call WriteString
call Crlf

mov esi, OFFSET matrix
mov ecx, 9
mov ebx, 1              ; row number
mov edi, 1              ; column number

INPUT:

mov edx, OFFSET open1
call WriteString
mov eax, ebx
call WriteDec

mov edx, OFFSET mid1
call WriteString
mov eax, edi
call WriteDec

mov edx, OFFSET close1
call WriteString

call ReadInt
mov [esi], eax

add esi, 4

inc edi                 ; next column
cmp edi, 3
jle SAME_ROW
mov edi, 1              ; back to column 1
inc ebx                 ; next row

SAME_ROW:
loop INPUT


; DISPLAY MATRIX

call Crlf

mov esi, OFFSET matrix
mov ecx, 9
mov ebx, 3

DISPLAY:

mov eax, [esi]
call WriteInt

mov al, ' '
call WriteChar

add esi, 4

dec ebx
jnz NEXT

call Crlf
mov ebx, 3

NEXT:
loop DISPLAY


; MENU

MENU:

call Crlf

mov edx, OFFSET menu1
call WriteString
call Crlf

mov edx, OFFSET menu2
call WriteString
call Crlf

mov edx, OFFSET menu3
call WriteString
call Crlf

mov edx, OFFSET menu4
call WriteString
call Crlf

mov edx, OFFSET menu5
call WriteString

call ReadInt
mov choice, eax

cmp choice, 1
je COFACTOR_CALC

cmp choice, 2
je COFACTOR_CALC

cmp choice, 3
je INPUT_MATRIX

cmp choice, 4
je FINISH

mov edx, OFFSET msg6
call WriteString
call Crlf
jmp MENU


; COFACTOR 1

COFACTOR_CALC:

mov eax, matrix[16]
imul eax, matrix[32]
mov ebx, matrix[20]
imul ebx, matrix[28]
sub eax, ebx
mov cof[0], eax

; COFACTOR 2

mov eax, matrix[20]
imul eax, matrix[24]
mov ebx, matrix[12]
imul ebx, matrix[32]
sub eax, ebx
mov cof[4], eax

; COFACTOR 3

mov eax, matrix[12]
imul eax, matrix[28]
mov ebx, matrix[16]
imul ebx, matrix[24]
sub eax, ebx
mov cof[8], eax

; COFACTOR 4

mov eax, matrix[8]
imul eax, matrix[28]
mov ebx, matrix[4]
imul ebx, matrix[32]
sub eax, ebx
mov cof[12], eax

; COFACTOR 5

mov eax, matrix[0]
imul eax, matrix[32]
mov ebx, matrix[8]
imul ebx, matrix[24]
sub eax, ebx
mov cof[16], eax

; COFACTOR 6

mov eax, matrix[4]
imul eax, matrix[24]
mov ebx, matrix[0]
imul ebx, matrix[28]
sub eax, ebx
mov cof[20], eax

; COFACTOR 7

mov eax, matrix[4]
imul eax, matrix[20]
mov ebx, matrix[8]
imul ebx, matrix[16]
sub eax, ebx
mov cof[24], eax

; COFACTOR 8

mov eax, matrix[8]
imul eax, matrix[12]
mov ebx, matrix[0]
imul ebx, matrix[20]
sub eax, ebx
mov cof[28], eax

; COFACTOR 9

mov eax, matrix[0]
imul eax, matrix[16]
mov ebx, matrix[4]
imul ebx, matrix[12]
sub eax, ebx
mov cof[32], eax


; DETERMINANT

mov eax, matrix[0]
imul eax, cof[0]

mov ebx, matrix[4]
imul ebx, cof[4]
add eax, ebx

mov ebx, matrix[8]
imul ebx, cof[8]
add eax, ebx

mov det, eax


; CHECK MENU CHOICE

cmp choice, 1
je SHOW_DET

jmp CHECK_INVERSE


; DISPLAY DETERMINANT

SHOW_DET:

call Crlf

mov edx, OFFSET msg3
call WriteString

mov eax, det
call WriteInt
call Crlf

jmp MENU


; CHECK ZERO

CHECK_INVERSE:

cmp det, 0
je NO_INVERSE


; TRANSPOSE COFACTORS

mov eax, cof[0]
mov adj[0], eax

mov eax, cof[12]
mov adj[4], eax

mov eax, cof[24]
mov adj[8], eax

mov eax, cof[4]
mov adj[12], eax

mov eax, cof[16]
mov adj[16], eax

mov eax, cof[28]
mov adj[20], eax

mov eax, cof[8]
mov adj[24], eax

mov eax, cof[20]
mov adj[28], eax

mov eax, cof[32]
mov adj[32], eax


; DISPLAY INVERSE

call Crlf

mov edx, OFFSET msg4
call WriteString
call Crlf

mov esi, OFFSET adj
mov ecx, 9
mov ebx, 3

INVERSE:

mov eax, [esi]
call WriteInt

mov al, '/'
call WriteChar

mov eax, det
call WriteInt

mov al, ' '
call WriteChar

add esi, 4

dec ebx
jnz NEXT2

call Crlf
mov ebx, 3

NEXT2:
loop INVERSE

jmp MENU


; NO INVERSE

NO_INVERSE:

mov edx, OFFSET msg5
call WriteString
call Crlf

jmp MENU


FINISH:

exit

main ENDP
END main