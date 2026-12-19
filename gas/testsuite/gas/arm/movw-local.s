.arch armv7-a
.text
.syntax unified
foo:
movw r0, #:lower16: bar
movt r0, #:upper16: bar
.thumb
movw r0, #:lower16: bar
movt r0, #:upper16: bar

.arm
movw r0, #:lower16:external(sbrel)
movt r0, #:upper16:external(sbrel)
.thumb
movw r0, :lower16:bar(SBREL)+4
movt r0, :upper16:bar(sbrel)-4

.space 0x10000

bar:
