; Name: Malak Reda
; Student ID: 2025001676
; Section: S4
; Question: Q2 1's and 2's Complement of an 8-Bit Number

LDA 2500H     ; Load 8-bit input from memory address 2500H into Accumulator (A)
CMA           ; Complement Accumulator (A) to get 1's complement
STA 2502H     ; Store 1's complement result in memory address 2502H
INR A         ; Increment A by 1 to get 2's complement (1's complement + 1)
STA 2503H     ; Store 2's complement result in memory address 2503H
HLT           ; Halt program execution