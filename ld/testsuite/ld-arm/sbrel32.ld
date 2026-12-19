PHDRS
{
  ro PT_LOAD FLAGS (5);
  rw PT_LOAD FLAGS (6);
}
SECTIONS
{
  .text 0x8000 : { *(.text) } :ro
  .data 0x20000000 : { *(.data) } :rw
  .bss 0x20000100 : { *(.bss) } :rw
  .debug_test 0 : { *(.debug_test) } :NONE
}
