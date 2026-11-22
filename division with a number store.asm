.model small
.stack 100h
.data
.code 
main proc
    mov ax,@data
    mov ds, ax
       
       
       ;ax = 123
       mov ax, 123
       mov cx,0  ; loop counter
       
       division:
       xor dx, dx ;reset, dx =0
       mov bx,10; bx = divisor
       div bx; div = divisor 
       push dx ; reminder push
       inc cx  ;counter increment
       cmp ax, 0 ; loop continue till ax!= 0
       jne division;jump if not equal to 
       
       print :
       pop dx
       add dl, 30h ; ascii convert
       mov ah, 2h
       int 21h
       
       
       
       
     exit:
    mov ah,4ch
    int 21h 
    
    main endp
end main