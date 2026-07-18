/*** Memory areas ***/
MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   (xrw) : ORIGIN = 0x20000000, LENGTH = 96K
}

/*** Output Sections ***/
SECTIONS
{
  _estack = ORIGIN(RAM) + LENGTH(RAM);

  /* vector table */
  .isr_vector :
  {
    KEEP(*(.isr_vector))
  } >FLASH

  /* code */
  .text :
  {
    *(.text)
    *(.text*)
    . = ALIGN(4);
  } >FLASH

  /* constant data */
  .rodata :
  {
    *(.rodata)
    *(.rodata*)
    . = ALIGN(4);
  } >FLASH

  /* data section (copy to RAM) */
  _sidata = LOADADDR(.data);
  .data :
  {
    _sdata = .;
    *(.data)
    *(.data*)
    . = ALIGN(4);
    _edata = .;
  } >RAM AT> FLASH

  /* uninitialized data section */
  . = ALIGN(4);
  .bss :
  {
    _sbss = .;
    *(.bss)
    *(.bss*)
    *(COMMON)
    . = ALIGN(4);
    _ebss = .;
  } >RAM
}
