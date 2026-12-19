ENTRY(Reset_Handler)

MEMORY
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 1024K
    RAM   (xrw) : ORIGIN = 0x20000000, LENGTH = 96K
}

_estack = ORIGIN(RAM) + LENGTH(RAM);
_stack_size = 2048;
_stack_limit = _estack - _stack_size;

SECTIONS
{
    .isr_vector :
    {
        KEEP(*(.isr_vector))
    } > FLASH

    .text :
    {
        *(.text*)
    } > FLASH

    .rodata :
    {
        *(.rodata*)
    } > FLASH

    .init_array :
    {
        . = ALIGN(4);

        __init_array_start = .;

        KEEP(*(SORT_BY_INIT_PRIORITY(.init_array.*)))
        KEEP(*(.init_array))

        __init_array_end = .;
    } > FLASH

    .data : ALIGN(4)
    {
        _sdata = .;

        *(.data*)

        . = ALIGN(4);
        _edata = .;
    } > RAM AT> FLASH

    _sidata = LOADADDR(.data);

    .bss (NOLOAD) : ALIGN(4)
    {
        _sbss = .;

        *(.bss*)

        . = ALIGN(4);
        _ebss = .;
    } > RAM
}

ASSERT(_stack_limit >= _ebss, "Minimum stack size violated.")
ASSERT((_estack % 8) == 0, "Stack must be 8-byte aligned.")
