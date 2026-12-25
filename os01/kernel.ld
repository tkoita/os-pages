/* カーネルをメモリのどこに置くかの指定 */
ENTRY(boot)

SECTIONS {
    . = 0x80200000;            /* ファームウェアがジャンプしてくる番地 */

    .text : { KEEP(*(.text.boot)) *(.text .text.*) }
    .rodata : ALIGN(4) { *(.rodata .rodata.*) *(.srodata .srodata.*) }
    .data : ALIGN(4) { *(.data .data.*) *(.sdata .sdata.*) }
    .bss : ALIGN(4) {
        __bss = .;
        *(.bss .bss.* .sbss .sbss.* COMMON)
        . = ALIGN(4);
        __bss_end = .;
    }

    . = ALIGN(16);
    . += 128 * 1024;           /* スタック 128KB */
    __stack_top = .;
}
