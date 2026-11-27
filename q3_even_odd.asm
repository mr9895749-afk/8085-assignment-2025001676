; Name: Malak Reda
; Student ID: 2025001676
; Section: S4
; Question: Q3 Count Even and Odd Numbers

LXI H, 2500H        ; HL points to array length N at 2500H
MOV C, M            ; Load array length N into register C
MVI D, 00H          ; D = Even counter (initialized to 0)
MVI E, 00H          ; E = Odd counter (initialized to 0)
INX H               ; HL points to first array element at 2501H

LOOP: MOV A, M        ; Load current 8-bit element into Accumulator A
ANI 01H             ; Isolate LSB (bit 0): even -> 0, odd -> 1
JZ EVEN_NUM         ; Jump to EVEN_NUM if LSB is 0
INR E               ; Increment Odd counter
JMP NEXT_ELEM       ; Jump to NEXT_ELEM

EVEN_NUM: INR D     ; Increment Even counter

NEXT_ELEM: INX H    ; Point HL to next array element
DCR C               ; Decrement remaining element count
JNZ LOOP            ; Repeat loop if C is not zero

MOV A, D            ; Move Even count to Accumulator
STA 2600H           ; Store Even count at 2600H
MOV A, E            ; Move Odd count to Accumulator
STA 2601H           ; Store Odd count at 2601H
HLT                 ; Halt program execution