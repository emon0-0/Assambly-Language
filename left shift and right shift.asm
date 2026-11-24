;shift : shl,shr
;right shift : 2
.model small
.stack 100h
.data           
left db " Right shift : $"
.code


main proc
    mov ax, @data
    mov ds, ax 
    
    lea dx ,left  ;str load
    mov ah , 9h    ;str print
    int 21h   
    ;ax
    mov al, 4
    shl al, 1 ; opcode + shifted reg +shifted bit, al = 8
    mov dl, al ; dl = 2
    add dl, 48 ; ascii convert
    mov ah, 2h ; ascii print
    int 21h    ;interupt
    
    exit:
    mov ah, 4ch
    int 21h
    
    main endp
end main