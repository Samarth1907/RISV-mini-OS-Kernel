OUTPUT_ARCH("riscv")
ENTRY(_start)

SECTIONS
{
    . = 0x80000000;

    .text : ALIGN(4K){
        *(.text.boot)
        *(.text .text.*)
    }

    .rodata : ALIGN(4K){
        *(.rodata .rodata.*)
    }

    .data : ALIGN(4K){
        *(.data .data.*)
    }

    .bss : ALIGN(4K){
        __bss_start = .;
        *(.bss .bss.*)
        __bss_end = .;
    }

    . = ALIGN(4K);
    . += 8142;
    __stack_top = .;
}