.equ Mode_USR,        0x10
.equ Mode_FIQ,        0x11
.equ Mode_IRQ,        0x12
.equ Mode_SVC,        0x13
.equ Mode_ABT,        0x17
.equ Mode_UND,        0x1B
.equ Mode_SYS,        0x1F

.equ I_Bit,           0x80            @ when I bit is set, IRQ is disabled
.equ F_Bit,           0x40            @ when F bit is set, FIQ is disabled

.equ UND_Stack_Size,  0x00000200
.equ SVC_Stack_Size,  0x00000100
.equ ABT_Stack_Size,  0x00000100
.equ FIQ_Stack_Size,  0x00000100
.equ IRQ_Stack_Size,  0x00000100
.equ USR_Stack_Size,  0x00000100

.equ ISR_Stack_Size, (UND_Stack_Size + SVC_Stack_Size + ABT_Stack_Size + FIQ_Stack_Size + IRQ_Stack_Size)

.global start

start:
    /* set the cpu to SVC32 mode */
    mrs     r0, cpsr
    bic     r0, r0, #0x1f                  @ clear mode bits
    orr     r0, r0, #Mode_SVC|I_Bit|F_Bit  @ set SVC and mask IRQ/FIQ also forcing the T bit to be set to 0(ARM)
    msr     cpsr_c, r0
