PREFIX = arm-none-eabi
CC = $(PREFIX)-gcc
AS = $(PREFIX)-gcc
LD = $(PREFIX)-gcc
OBJCOPY = $(PREFIX)-objcopy
QEMU = qemu-system-arm

CPU_FLAGS = -mcpu=cortex-a8 -marm -mfloat-abi=soft
AS_FLAGS = $(CPU_FLAGS) -g
CC_FLAGS = $(CPU_FLAGS) -ffreestanding -O2 -g -Wall -Wextra -fno-asynchronous-unwind-tables -MMD -MP
LD_FLAGS = $(CPU_FLAGS) -nostdlib
OBJCOPY_FLAGS = -O binary
QEMUFLAGS = -M realview-pb-a8 -nographic -serial mon:stdio
