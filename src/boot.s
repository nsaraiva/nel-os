.set MULTIBOOT2_MAGIC, 0xe85250d6
.set MULTIBOOT2_ARCH, 0
.set MULTIBOOT2_HEADER_LEN, (multiboot2_end - multiboot2_start)
.set MULTIBOOT2_CHECKSUM, -(MULTIBOOT2_MAGIC + MULTIBOOT2_ARCH + MULTIBOOT2_HEADER_LEN)

.section .multiboot2
.align 8
multiboot2_start:
    .long MULTIBOOT2_MAGIC
    .long MULTIBOOT2_ARCH
    .long MULTIBOOT2_HEADER_LEN
    .long MULTIBOOT2_CHECKSUM

    .short 0
    .short 0
    .long 8
multiboot2_end:

.section .rodata
gdt_start:
    # null desccriptor
    .quad 0x0000000000000000

    # code segment: base 0, limit 4GB, executable, ring 0
    .quad 0x00CF9A000000FFFF

    # data segment: base 0, limit 4GB, read/write, ring 0
    .quad 0x00CF92000000FFFF
gdt_end:

gdt_descriptor:
    .word gdt_end - gdt_start - 1   # limit
    .long gdt_start                 # base

.section .text
.global _start
.extern kernel_main

_start:
    cli
    mov $stack_top, %esp
    xor %ebp, %ebp

    lgdt gdt_descriptor             # 1) load the GDT

    mov $0x10, %ax                  # 2) data selector (index 2)
    mov %ax, %ds
    mov %ax, %es

    mov %ax, %ss
    ljmp $0x08, $kernel_main        # 3) reload CS and jump to C

.hang:
    hlt
    jmp .hang

.section .bss
.align 16
stack_bottom:
    .skip 16384
stack_top:

