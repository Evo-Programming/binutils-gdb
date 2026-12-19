#ld: -T sbrel32.ld
#objdump: -s -j .text -j .debug_test

.*: +file format .*

Contents of section \.text:
 8000 00000000 (08000000 fc000000 01000000|00000008 000000fc 00000001) .*
Contents of section \.debug_test:
 0000 (04000020 fc000020|20000004 200000fc) .*
