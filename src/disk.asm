disk_load : 

    pusha 
    push dx 

    mov ah , 0x02
    mov al , dh 
    mov cl , 0x02 ;start from sector 2 as 1 is the boot sector >U< 
    mov ch,0x00
    mov dh , 0x00

    int 0x13 ; the intrrupt to read from disk 

    jc disk_error 

    pop dx 
    cmp al,dh ;compare the sectors read 

    jne sector_error 
    popa 
    ret 

disk_error : 
    jmp disk_loop

sector_error:
    jmp disk_loop

disk_loop : 
    jmp $

; if anything is wrong , we will run an infinite loop 

