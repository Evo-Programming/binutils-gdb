	.syntax unified
	.thumb
	.text
	.global _start
	.thumb_func
_start:
	.word first(sbrel)
	.word second(sbrel)+4
	.word buffer(sbrel)-4
	.word _start(sbrel)

	.data
first:	.word 0
second:	.word 0
	.bss
	.global buffer
buffer:	.space 4

	.section .debug_test,"",%progbits
	.word second(sbrel)
	.word buffer(sbrel)-4
