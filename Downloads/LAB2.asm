ORG 100h

START: 
    MOV SI, [CEIL]
    MOV BX, [FLOOR] ; BX = base (floor) value of X 

COMPARATOR:  
    CMP BX, SI
    JG END_PROGRAM 
    
    ;print "x: "
    MOV DX, offset msg_x
    MOV AH, 09h
    INT 21h
    
    ;print x
    MOV AX, BX
    CALL PRINT_NUMBER
    
    ;print " y: "
    MOV DX, offset msg_y
    MOV AH, 09h
    INT 21h
    
    CMP BX, 0h  
    JS Y1           ; BX < 0 
    JE Y2           ; BX = 0
Y3:
    MOV AX, BX
    IMUL AX         ; X^2
    MOV CX, [A]
    SUB CX, [B]     ; A-B
    CWD             ; AX -> DX:AX
    IDIV CX         ; (X^2)/(A-B) 
    JMP INCREASE       
Y1:
    MOV AX, [D]
    IMUL AX         ; D^2
    ADD AX, BX      ; D^2+X
    MOV CX, [B]     
    IMUL CX         ; (D^2+X)*B 
    JMP INCREASE

Y2:
    MOV AX, [C]      
    ADD AX, [B]     ; C+B
    CWD             ; AX -> DX:AX
    MOV CX, [D]     
    IDIV CX         ; (C+B)/D

INCREASE:
    CALL PRINT_NUMBER
    
    MOV DX, offset newline
    MOV AH, 09h
    INT 21h
    
    INC BX
    JMP COMPARATOR

PRINT_NUMBER PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    TEST AX, AX
    JNS POSITIVE
    NEG AX          
    PUSH AX
    MOV DL, '-'
    MOV AH, 02h
    INT 21h         
    POP AX
    
POSITIVE:
    MOV CX, 0       
    MOV BX, 10      

PUSH_DIGITS:
    XOR DX, DX
    DIV BX          
    PUSH DX         
    INC CX
    TEST AX, AX
    JNZ PUSH_DIGITS 

POP_DIGITS:
    POP DX
    ADD DL, '0'     
    MOV AH, 02h
    INT 21h         
    LOOP POP_DIGITS
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUMBER ENDP

A DW 1
B DW -3
C DW 12
D DW 4 
FLOOR DW -3
CEIL DW 4

msg_x DB 'x: $'
msg_y DB ' y: $'
newline DB 13,10,'$'

END_PROGRAM:
    MOV AH, 4Ch
    INT 21h

END START