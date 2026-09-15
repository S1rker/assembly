.global _start, _main
.align 4

_start:
        sub     sp, sp, #32
        str     xzr, [sp, #24]
        mov     x8, #1
        str     x8, [sp, #16]
        str     wzr, [sp, #12]
        b       _loop
_loop:
        ldr     w8, [sp, #12]
        subs    w8, w8, #92
        b.lt    _count
        b       _end
_count:
        ldr     x8, [sp, #24]
        ldr     x9, [sp, #16]
        add     x8, x8, x9
        str     x8, [sp]
        ldr     x8, [sp, #16]
        str     x8, [sp, #24]
        ldr     x8, [sp]
        str     x8, [sp, #16]
        b       _conitune
_conitune:
        ldr     w8, [sp, #12]
        add     w8, w8, #1
        str     w8, [sp, #12]
        b       _loop
_end:
        ldr     x0, [sp, #24]
        add     sp, sp, #32
        ret

_main:
        bl      _start
        mov     w0, wzr
        mov     x16, #1
        svc     #0x80