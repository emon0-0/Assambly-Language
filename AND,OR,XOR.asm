; AND , OR, XOR
;1st operand : 101
;2nd operand : 111
;AND result : 101 = 5 ='5'
 ;OR
 ;XOR

.model small
.stack 100h
.data 

andmsg db "AND Result: $"
ormsg db 13,10, "OR Result: $"
xormsg db 13,10, "XOR Result: $"

.code


main proc
    mov ax, @data 
    mov ds, ax
    
    AND_Result:
    ;and msg print
    lea  dx,andmsg ;load effictive address,  str load
    mov ah, 9h ; str print
    int 21h ; intrupt
    
    
    ;and result, bl
    mov bl, 101b  ; bl  = 101b
    and bl, 111b  ;bl = 101b
    mov dl, bl    ;dl = 101b
    add dl, 48    ;dl  = '5' ,ascii convert
    mov ah, 2h  ;ascii char print
    int 21h 
     
     
    OR_Result:
    ;or msg print
    
    lea  dx,ormsg ;load effictive address,  str load
    mov ah, 9h ; str print
    int 21h ; intrupt
    
    
    ;or result, bl
    mov bl, 101b  ; bl  = 101b
    or bl, 111b  ;bl = 111b
    mov dl, bl    ;dl = 101b
    add dl, '0'    ;dl  = '7' ,ascii convert
    mov ah, 2h  ;ascii char print
    int 21h  
    
    
    
    XOR_Result:
    ;xor msg print
    
    lea  dx,xormsg ;load effictive address,  str load
    mov ah, 9h ; str print
    int 21h ; intrupt
    
    
    ;xor result, bl
    mov bl, 101b  ; bl  = 101b
    xor bl, 111b  ;bl = 010b
    mov dl, bl    ;dl = 010b
    add dl, 30h    ;dl  = '2' ,ascii convert
    mov ah, 2h  ;ascii char print
    int 21h 
    
    exit:
    mov ah, 4ch
    int 21h
    
    
    main endp
end main