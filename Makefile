# Bootloader build system
#
# Builds a simple bootloader from assembly and C sources:
# - master_boot_record.asm gets loaded by BIOS at 0x7c00
# - kernel.c runs after switching to 32-bit protected mode
# - Final image concatenates MBR (512 bytes) + kernel
#
# The MBR loads the kernel from disk to 0x1000, sets up the GDT,
# switches to protected mode, and jumps to the kernel entry point.

SRC_DIR = src
BUILD_DIR = build

ASM = nasm
CC = gcc
LD = ld

ASM_FLAGS = -f bin
C_FLAGS = -m32 -ffreestanding -fno-pie -c
LD_FLAGS = -m elf_i386 -Ttext 0x1000 --oformat binary

all: $(BUILD_DIR)/os-image.bin
	@echo "Build complete! Use 'make run' to test in QEMU"

$(BUILD_DIR)/os-image.bin: $(BUILD_DIR)/master_boot_record.bin $(BUILD_DIR)/kernel.bin
	@echo "Creating OS image..."
	cat $(BUILD_DIR)/master_boot_record.bin $(BUILD_DIR)/kernel.bin > $(BUILD_DIR)/os-image.bin
	@echo "OS image created: $(BUILD_DIR)/os-image.bin"

$(BUILD_DIR)/master_boot_record.bin: $(SRC_DIR)/master_boot_record.asm $(SRC_DIR)/disk.asm $(SRC_DIR)/gdt.asm $(SRC_DIR)/switch2_32bit.asm | $(BUILD_DIR)
	@echo "Assembling MBR..."
	$(ASM) $(ASM_FLAGS) $(SRC_DIR)/master_boot_record.asm -o $(BUILD_DIR)/master_boot_record.bin

$(BUILD_DIR)/kernel.bin: $(BUILD_DIR)/kernel.o
	@echo "Linking kernel..."
	$(LD) $(LD_FLAGS) $< -o $@

$(BUILD_DIR)/kernel.o: $(SRC_DIR)/kernel.c | $(BUILD_DIR)
	@echo "Compiling kernel..."
	$(CC) $(C_FLAGS) $< -o $@

$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)

run: $(BUILD_DIR)/os-image.bin
	@echo "Starting QEMU..."
	qemu-system-x86_64 $(BUILD_DIR)/os-image.bin

clean:
	@echo "Cleaning build files..."
	rm -rf $(BUILD_DIR)
	@echo "Clean complete!"

.PHONY: all clean run
