# =====================
# CC and flags
# =====================
CC      = arm-none-eabi-gcc
OBJCPY  = arm-none-eabi-objcopy

CFLAGS  = -mcpu=cortex-m4 -mthumb -O0 -ffreestanding -nostdlib
LDFLAGS = -T linker.ld -nostdlib

TARGET  = blink

BUILD_DIR = build


# =====================
# SRCS and OBJS
# =====================
SRCS  = $(wildcard src/*.c src/*.S)
OBJS  = $(SRCS:src/%.c=$(BUILD_DIR)/%.o)
OBJS := $(OBJS:src/%.S=$(BUILD_DIR)/%.o)


# =====================
# All Target
# =====================
all: $(BUILD_DIR)/$(TARGET).bin

$(BUILD_DIR)/%.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/%.o: src/%.S
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/$(TARGET).elf: $(OBJS)
	$(CC) $(CFLAGS) $(LDFLAGS) $^ -o $@

$(BUILD_DIR)/$(TARGET).bin: $(BUILD_DIR)/$(TARGET).elf
	$(OBJCPY) -O binary $< $@


# =====================
# Flash Target
# =====================
flash: $(BUILD_DIR)/$(TARGET).bin
	st-flash write $< 0x08000000


# =====================
# Clean Target
# =====================
clean:
	rm -rf $(BUILD_DIR)

.PHONY: all clean flash
