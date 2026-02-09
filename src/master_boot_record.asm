[bits 16 ]

org 0x7c00


Kernel_offset equ 0x100 

mov [BOOT_DRIVE] ,  dl 

mov bp , 0x900
mov sp , bp 

call load_kernel 
call switch_2_32bit 

jmp $ ; jump to current adress 

%include "disk.asm"
%include "gdt.asm"
%include "switch2_32bit.asm"


[bits 16 ] ;generate 16 bit code 


load_kernel: 
    mov  bx  , Kernel_offset ;
    mov dh , 2  ; 2 num sectors 
    mov dl , [BOOT_DRIVE]
    call disk_load 
    ret 
[bits 32 ]

BEGIN_32BIT:

    call Kernel_offset 
    jmp $ ;give control to kernel 

BOOT_DRIVE db 0 

; padding
times 510 - ($-$$) db 0

; magic number
dw 0xaa55



