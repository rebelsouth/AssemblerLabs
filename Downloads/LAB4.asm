org 100h

    mov dl, 'A'
    mov al, 'Z'
    sub al, 'A'          ; AL = 25
    inc al               ; AL = 26
    xor cx, cx           ; CX = 0 
    mov cl, al           ; CX = 26
                             
    mov ah, 02h          

print:
    int 21h              
    inc dl               
    loop print           

    mov ax, 4C00h
    int 21h