# x86 Bootloader

A minimal bootloader implementation demonstrating the x86 boot process from BIOS initialization to executing a C kernel in 32-bit protected mode. The project consists of a 512-byte Master Boot Record written in x86 assembly that uses BIOS interrupt 0x13 to load additional sectors from disk, configures a Global Descriptor Table for memory segmentation, and performs the transition from 16-bit real mode to 32-bit protected mode before transferring control to a freestanding C kernel. All source code is written from scratch without relying on existing bootloader frameworks, providing a clear view of low-level x86 architecture, memory management, and the boot sequence that occurs before operating system initialization.



## Prerequisites

- NASM assembler
- GCC with 32-bit support
- GNU linker (ld)
- QEMU (for testing)

## References

For a comprehensive explanation of the boot process, GDT structure, protected mode switching, and implementation details, see [blog.md](blog.md).
