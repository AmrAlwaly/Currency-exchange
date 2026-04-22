include emu8086.inc
.model small
.stack 100h

.data
input_msg db 0ah, "Enter the amount in US dollars: $"
output_msg db 0ah, "The amount in yemni riyal is: R$"
conversion_rate dw 0a0h ; Conversion rate from dollars to euros 

var dw 50h

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov cx,2
    loop_start:
    
    ; Display input message
    lea dx, input_msg
    mov ah, 09h
    int 21h

    ; Accept user input
    mov ah, 01h
    sub al,30h
    int 21h
    mov bl,al
    sub bl,30h
   

    
       
    printn
      
      
    ; Display output message
    lea dx, output_msg
    mov ah, 09h
    int 21h

    ; Display the result
    add bx,var
    mov dl,bl
    add dl, 30h ; Convert to ASCII 
    mov ah,2h
    int 21h

    dec cx
    cmp cx,0
    jne loop_start
   

    mov ah, 4ch ; Exit program
    int 21h
main endp

end main
    