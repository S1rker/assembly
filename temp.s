.global _start
.align 4

_start:
        sub     sp, sp, #64
        stp     x29, x30, [sp, #48]
        add     x29, sp, #48
        add     x0, sp, #12
        mov     x2, #36
        mov     w1, wzr
        str     wzr, [sp, #8]
        b       .LBB0_1
.LBB0_1:
        ldr     w8, [sp, #8]
        subs    w8, w8, #9
        b.ge    .LBB0_4
        b       .LBB0_2
.LBB0_2:
        ldr     w8, [sp, #8]
        subs    w8, w8, #1
        add     x9, sp, #12
        ldr     w8, [x9, w8, sxtw #2]
        ldr     w10, [sp, #8]
        subs    w10, w10, #2
        ldr     w10, [x9, w10, sxtw #2]
        add     w8, w8, w10
        ldrsw   x10, [sp, #8]
        str     w8, [x9, x10, lsl #2]
        b       .LBB0_3
.LBB0_3:
        ldr     w8, [sp, #8]
        add     w8, w8, #1
        str     w8, [sp, #8]
        b       .LBB0_1
.LBB0_4:
        ldr     w0, [sp, #44]
        ldp     x29, x30, [sp, #48]
        add     sp, sp, #64
        ret

main:
        sub     sp, sp, #32
        stp     x29, x30, [sp, #16]
        add     x29, sp, #16
        bl      _start
        stur    w0, [x29, #-4]
        ldur    w1, [x29, #-4]
        adrp    x0, Lstr@PAGE
        add     x0, x0, Lstr@PAGEOFF
        bl      _printf
        mov     w0, wzr
        ldp     x29, x30, [sp, #16]
        add     sp, sp, #32
        ret

.data
	Lstr: .asciz  "things are here %d \n"