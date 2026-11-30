;Ascii Pattern Print

.model small
.stack 100h
.data
.code

main proc
    mov ax, @data
    mov ds, ax  
    
    mov cx, 'A'
    mid:        ;Outer_loop, Line counter 
    mov bx, cx
    
    mov cx, 6
    final:      ;inner loop, Char counter  
    
                ;bl = By default ascii taker
    mov dl,bl   ; Ascii Char load
    
    mov ah, 2h  ; Char print
    int 21h 
    
    inc bl      ; ascii Increment
    cmp bl,255
    je left:    ; jump if equal# worked like if
    
    ;else
    
    loop final  ; Worked like else  
    
    mov ah, 2h  ; NewL Print
    mov dl, 13
    int 21h
    mov dl,10
    int 21h
    
    mov cx, bx ; Line Counter
    loop mid  ; cx!=0 Loop Continue
    jmp left
    
     
left:
mov ah, 4ch
int 21h
main endp
end main