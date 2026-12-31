ENTRY(start)

MEMORY {
    INTERNAL_SRAM : ORIGIN = 0x402F0400, LENGTH = 63K
    OCMC_SRAM : ORIGIN = 0x40300000, LENGTH = 64K
    DDR : ORIGIN = 0x80000000, LENGTH = 512M
}

SECTIONS {
    . = 0x82000000;

    . = ALIGN(4096);
    __kernel_start = .;

    .text ALIGN(4096) : {
        __text_start = .;
        KEEP(*(.text.boot))
        *(.text .text.*)
        . = ALIGN(4096);
        __text_end = .;
    } >DDR

    .rodata ALIGN(4096) : {
        __rodata_start = .;
        *(.rodata .rodata.*)
        . = ALIGN(4096);
        __rodata_end = .;
    } >DDR

    .data ALIGN(4096) : {
        __data_start = .;
        *(.data .data.*)
        . = ALIGN(4096);
        __data_end = .;
    } >DDR

    .bss ALIGN(4096) (NOLOAD): {
        __bss_start = .;
        *(COMMON)
        *(.bss .bss.*)
        *(.sbss .sbss.*)
        . = ALIGN(4096);
        __bss_end = .;
    } >DDR
    
    .stack ALIGN(4096) (NOLOAD): {
        __stack_bottom = .;
        . += 64K;       /* 64KB of stack */
        . = ALIGN(8);
        __stack_top = .;
    } >DDR
    
    . = ALIGN(4096);
    __kernel_end = .;
}