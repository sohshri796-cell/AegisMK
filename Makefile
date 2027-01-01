include toolchain.mk

BOARD ?= bbb
TARGET ?= app/main.c

ifeq ($(BOARD),bbb)
	LINKER = linker/beaglebone.ld
	BOARD_FLAGS = -DPLATFORM_BBB
else ifeq ($(BOARD),qemu)
	LINKER = linker/realview.ld
	BOARD_FLAGS = -DPLATFORM_QEMU
else
	$(error Unsupported BOARD '$(BOARD)'. Use 'bbb' or 'qemu')
endif

BUILD_DIR = build/$(BOARD)/

AS_SOURCES = arch/arm/boot/startup.S
C_SOURCES = $(wildcard kernel/src/*.c drivers/src/*.c)
INCLUDES = -Ikernel/include -Idrivers/include

CC_FLAGS += $(BOARD_FLAGS)

OBJ_AS = $(BUILD_DIR)arch/arm/boot/startup.o
OBJ_C = $(patsubst %.c,$(BUILD_DIR)%.o,$(C_SOURCES))
OBJ_TARGET = $(patsubst %.c,$(BUILD_DIR)%.o,$(TARGET))
ALL_OBJS = $(OBJ_AS) $(OBJ_C) $(OBJ_TARGET)
DEPS = $(OBJ_C:.o=.d) $(OBJ_TARGET:.o=.d)

ELF = $(BUILD_DIR)Aegis_$(BOARD).elf
MAP = $(BUILD_DIR)Aegis_$(BOARD).map
BIN = $(BUILD_DIR)Aegis_$(BOARD).bin
QEMU_ELF = build/qemu/Aegis_qemu.elf

build: $(BIN)

elf: $(ELF)

qemu:
	$(MAKE) BOARD=qemu TARGET="$(TARGET)" elf
	$(QEMU) $(QEMUFLAGS) -device loader,file=$(QEMU_ELF),cpu-num=0

clean-board:
	rm -rf $(BUILD_DIR)

clean:
	rm -rf build

$(BIN): $(ELF)
	@mkdir -p $(dir $@)
	$(OBJCOPY) $(OBJCOPY_FLAGS) $< $@

$(OBJ_AS): $(AS_SOURCES)
	@mkdir -p $(dir $@)
	$(AS) $(AS_FLAGS) -c $< -o $@

$(BUILD_DIR)%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CC_FLAGS) $(INCLUDES) -c $< -o $@

$(ELF): $(ALL_OBJS) $(LINKER)
	@mkdir -p $(dir $@)
	$(LD) $(LD_FLAGS) -T $(LINKER) -Wl,-Map=$(MAP) $(ALL_OBJS) -lgcc -o $@

-include $(DEPS)

.PHONY: build elf qemu clean clean-board
