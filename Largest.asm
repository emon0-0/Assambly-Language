;Number Comparison
;Enter three numbers: 909
;Largest number:9

.model small
.stack 100h
.data 

number db 13,10, " Enter three number: $" 
print db 13,10, " Largest Number: $"
.code

main proc
    mov ax, @data
    mov ds, ax  
    
    ;input msg print
    lea dx, number
    mov ah, 9h
    int 21h
    
    
    ;user input
    mov ah,1h
    int 21h
     ;al
     mov bl,al; bl= 1st number
     int 21h
     ;al
     mov bh, al; bh = 2nd number
     int 21h
     ;al
     mov cl, al; cl = 3rd number
      
      ;cmp between 1st num and 2nd num
      cmp bl, bh
      jge large1;jump if grater or equal  
      
      ;else, cmp 2nd num with 3rd num
      large2:
      cmp bh, cl
      jge large3
      
      ;else  , cl is the largest    
    lea dx, number
    mov ah, 9h
    int 21h 
    
    ;number print 
    mov dl, cl
    mov ah, 2h
    int 21h 
     jmp exit
     
     
    ;lifo
    large3:  
     lea dx, print
    mov ah, 9h
    int 21h
    
     ;number print
      mov dl, bh
    mov ah, 2h
    int 21h 
      jmp exit
      
      
    large1: ;cmp between 1st and 3rd num
    cmp bl,cl
     jge large4 ;jump if greater or equal  
     
     ;else  ,3rd is the largest
     
    lea dx, print
    mov ah, 9h
    int 21h
     
    ;number print
    mov dl, cl
    mov ah, 2h
    int 21h 
     jmp exit
     
     
    large4:  
    lea dx, print
    mov ah, 9h
    int 21h
     
     ;number print
    mov dl, bl
    mov ah, 2h
    int 21h      
    jmp exit
              
    exit :
    mov ah, 4ch
    
    int 21h
     main endp
end main