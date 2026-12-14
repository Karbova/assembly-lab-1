.DEFAULT_GOAL := all

# Build tools
HOST_OS := $(shell uname -s)
HOST_ARCH := $(shell uname -m)

ifeq ($(HOST_OS),Linux)
    PLATFORM := linux
    CC = gcc
else ifeq ($(HOST_OS),Darwin)
    PLATFORM := macos
    CC = clang
else
    $(error Unsupported operating system: $(HOST_OS))
endif

NASM = nasm

ifeq ($(PLATFORM)-$(HOST_ARCH),linux-x86_64)
    DEFAULT_IMPL := asm
else
    DEFAULT_IMPL := c
endif

# Project settings
PROGRAM ?= lab
SRC_DIR ?= src
BIN_DIR ?= bin/$(PLATFORM)-$(HOST_ARCH)/$(MODE)/$(IMPL)/$(INPUT)/log$(LOG)
BUILD_DIR ?= build/$(PLATFORM)-$(HOST_ARCH)/$(MODE)/$(IMPL)/$(INPUT)/log$(LOG)

# Compiler flags
MODE ?= release

ifeq ($(MODE),debug)
    MODE_FLAGS := -O0 -g3 -DDEBUG
else ifeq ($(MODE),release)
    MODE_FLAGS := -O3 -DNDEBUG
else
    $(error Invalid MODE: use debug or release)
endif

CFLAGS ?= -std=c11 -Wall -Wextra $(MODE_FLAGS)
CPPFLAGS += -I$(SRC_DIR)
ASMFLAGS ?= -f elf64 -g -F dwarf
LDFLAGS ?=
LDLIBS ?=

# Automatic source discovery
IMPL ?= $(DEFAULT_IMPL)

ifneq ($(IMPL),c)
    ifneq ($(PLATFORM)-$(HOST_ARCH),linux-x86_64)
        $(error IMPL=$(IMPL) requires Linux x86_64; use IMPL=c)
    endif
endif

ALL_C_SOURCES := $(wildcard $(SRC_DIR)/*.c)
ALL_ASM_SOURCES := $(wildcard $(SRC_DIR)/*.asm)

C_SOURCES := $(filter-out $(SRC_DIR)/gen_offsets.c $(SRC_DIR)/reference.c $(SRC_DIR)/inline.c,$(ALL_C_SOURCES))
ASM_SOURCES :=

ifeq ($(IMPL),c)
    C_SOURCES += $(filter $(SRC_DIR)/reference.c,$(ALL_C_SOURCES))
    IMPL_FLAGS := -DIMPL_C
else ifeq ($(IMPL),asm)
    ASM_SOURCES += $(filter $(SRC_DIR)/solve.asm,$(ALL_ASM_SOURCES))
    IMPL_FLAGS := -DIMPL_ASM
else ifeq ($(IMPL),inline)
    C_SOURCES += $(filter $(SRC_DIR)/inline.c,$(ALL_C_SOURCES))
    IMPL_FLAGS := -DIMPL_INLINE
else
    $(error Invalid IMPL: use c, asm or inline)
endif

CPPFLAGS += $(IMPL_FLAGS)

INPUT ?= random

ifeq ($(INPUT),random)
    INPUT_FLAGS := -DINPUT_RANDOM
else ifeq ($(INPUT),console)
    INPUT_FLAGS := -DINPUT_CONSOLE
else ifeq ($(INPUT),file)
    INPUT_FLAGS := -DINPUT_FILE
else
    $(error Invalid INPUT: use random, console or file)
endif

CPPFLAGS += $(INPUT_FLAGS)

LOG ?= 0

ifeq ($(LOG),1)
    CPPFLAGS += -DENABLE_LOG
else ifneq ($(LOG),0)
    $(error Invalid LOG: use 0 or 1)
endif

# Object files
C_OBJECTS := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(C_SOURCES))
ASM_OBJECTS := $(patsubst $(SRC_DIR)/%.asm,$(BUILD_DIR)/%.o,$(ASM_SOURCES))

OBJECTS := $(C_OBJECTS) $(ASM_OBJECTS)
DEPS := $(C_OBJECTS:.o=.d)

TARGET := $(BIN_DIR)/$(PROGRAM)
GENERATOR := $(BUILD_DIR)/gen_offsets
OFFSETS := $(BUILD_DIR)/offsets.inc

.PHONY: all clean clean-all rebuild run info

all: $(TARGET)

# Linking
$(TARGET): $(OBJECTS) | $(BIN_DIR)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

# C compilation
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) -MMD -MP -c $< -o $@

# NASM compilation
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.asm $(OFFSETS) | $(BUILD_DIR)
	$(NASM) $(ASMFLAGS) -I$(BUILD_DIR)/ $< -o $@

# Structure offset generator
$(GENERATOR): $(SRC_DIR)/gen_offsets.c $(SRC_DIR)/lab.h | $(BUILD_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) $< -o $@

$(OFFSETS): $(GENERATOR)
	$(GENERATOR) > $@.tmp
	mv $@.tmp $@

# Directory creation
$(BIN_DIR) $(BUILD_DIR):
	mkdir -p $@

# Run the program
run: $(TARGET)
	./$(TARGET) 4 4 1 2 --seed 12345

# Build information
info:
	@echo "Program: $(TARGET)"
	@echo "Platform: $(PLATFORM)"
	@echo "Architecture: $(HOST_ARCH)"
	@echo "Build mode: $(MODE)"
	@echo "Implementation: $(IMPL)"
	@echo "Input mode: $(INPUT)"
	@echo "Logging: $(LOG)"
	@echo "Compiler: $(CC)"
	@echo "Assembler: $(NASM)"
	@echo "C flags: $(CFLAGS)"
	@echo "C sources: $(C_SOURCES)"
	@echo "ASM sources: $(ASM_SOURCES)"
	@echo "Objects: $(OBJECTS)"
	@echo "Dependencies: $(DEPS)"

# Remove generated files
clean:
	$(RM) $(TARGET) $(OBJECTS) $(DEPS) $(GENERATOR) $(OFFSETS) $(OFFSETS).tmp

# Automatically generated dependencies
-include $(DEPS)

# Remove all standard build configurations
clean-all:
	$(RM) -r build bin

# Rebuild the selected configuration
rebuild:
	$(MAKE) clean
	$(MAKE) all
