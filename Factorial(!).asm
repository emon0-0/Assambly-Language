;7!
;output Factorial:5040
.model small
.stack 100h
.data

str db "Output Factorial :$"
n dw 7
buffer db 6 dup(?)
; dw = define word = 2 bytes =16 bits
.code
main proc
    mov ax, @data
    mov ds, ax  
    
    ;fact msg print
    lea dx, str
    mov ah, 9h
    int 21h  
           
    ;7 * (7-1)!       
    mov ax, n
    mov cx, n
    dec cx  ;n * (n-1)!
    
    fact_loop:  ;factorial count
   
    mul cx
    dec cx
    cmp cx, 1
    jne fact_loop;jump if not equal to 
    
    
    mov cx ,0 ; digit counter
    lea si, buffer+5  ; multi digit
    ;si, di , bx
    
    store_fact_digit:
    xor dx, dx  ;reminder , dx = 0 , memory reset
    mov bx, 10
    div bx ; divisor
    ;ascii
    add dl, 30h  ; reminder = store digit
    dec si ;memory size dec
    mov [si], dl  ;momory stack/address digit push 
    inc cx  ; digit counter inc
    cmp ax, 0   ; ax == 0, loop break
    jne store_fact_digit ; jump if not equal to 
                                                  
    
    print_fact_digit: 
    mov dl, [si] ; digit pop
    mov ah, 2h
    int 21h
    inc si  ; memory size inc
    loop print_fact_digit  ; cx ==0 loop break
    
                                                  
                                                  
    exit:
    mov ah,4ch
    int 21h
    main endp
end main