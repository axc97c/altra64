#
# Copyright (c) 2017 The Altra64 project contributors
# See LICENSE file in the project root for full license information.
#

PROG_NAME ?= OS64
N64_ROM_TITLE = "Altra64 Menu"
ROM_EXT = "v64"

# include $(N64_INST)/include/n64.mk


# Override this to use a toolchain installed separately from libdragon
N64_GCCPREFIX ?= $(N64_INST)
N64_ROOTDIR = $(N64_INST)
N64_BINDIR = $(N64_ROOTDIR)/bin
N64_INCLUDEDIR = $(N64_ROOTDIR)/mips64-elf/include
N64_LIBDIR = $(N64_ROOTDIR)/mips64-elf/lib
N64_HEADERPATH = $(N64_LIBDIR)/header
N64_GCCPREFIX_TRIPLET = $(N64_ROOTDIR)/bin/mips64-elf-

COMMA:=,

N64_CC = $(N64_GCCPREFIX_TRIPLET)gcc
N64_CXX = $(N64_GCCPREFIX_TRIPLET)g++
N64_AS = $(N64_GCCPREFIX_TRIPLET)as
N64_AR = $(N64_GCCPREFIX_TRIPLET)ar
N64_LD = $(N64_GCCPREFIX_TRIPLET)ld
N64_OBJCOPY = $(N64_GCCPREFIX_TRIPLET)objcopy
N64_OBJDUMP = $(N64_GCCPREFIX_TRIPLET)objdump
N64_SIZE = $(N64_GCCPREFIX_TRIPLET)size
N64_NM = $(N64_GCCPREFIX_TRIPLET)nm

N64_CHKSUM = $(N64_BINDIR)/chksum64
N64_ED64ROMCONFIG = $(N64_BINDIR)/ed64romconfig
N64_MKDFS = $(N64_BINDIR)/mkdfs
N64_TOOL = $(N64_BINDIR)/n64tool
N64_SYM = $(N64_BINDIR)/n64sym
N64_AUDIOCONV = $(N64_BINDIR)/audioconv64



SRCDIR = ./src
INCDIR = ./inc
RESDIR = ./res
OBJDIR = ./obj
BINDIR = ./bin
TOOLSDIR = ./tools

EXTRA_LIBS = -lmad -lmikmod -lyaml


CFLAGS = -std=gnu99 $(SET_CART_TYPE) $(SET_DEBUG)
CFLAGS += -march=vr4300 -mtune=vr4300 -I$(N64_INCLUDEDIR) -I$(INCDIR) -I$(N64_ROOTDIR)/include
CFLAGS += -falign-functions=32   # NOTE: if you change this, also change backtrace() in backtrace.c
CFLAGS += -ffunction-sections -fdata-sections -g -ffile-prefix-map=$(BINDIR)=
CFLAGS += -DN64 -O2 -Wno-error=deprecated-declarations -fdiagnostics-color=always
# CFLAGS += -Wall #-Werror
ASFLAGS = -mtune=vr4300 -march=vr4300 -I$(N64_INCLUDEDIR)
RSPASFLAGS = -march=mips1 -mabi=32 -Wa,--fatal-warnings -I$(N64_INCLUDEDIR)
LDFLAGS = -g -L$(N64_LIBDIR) -L$(N64_ROOTDIR)/lib -ldragon $(EXTRA_LIBS) -lc -lm -ldragonsys -Tn64.ld --gc-sections # --wrap __do_global_ctors

SOURCES := $(wildcard $(SRCDIR)/*.c)
OBJECTS = $(SOURCES:$(SRCDIR)/%.c=$(OBJDIR)/%.o)

$(PROG_NAME).$(ROM_EXT): $ $(PROG_NAME).elf $(PROG_NAME).dfs
	$(N64_OBJCOPY) $(BINDIR)/$(PROG_NAME).elf $(BINDIR)/$(PROG_NAME).bin -O binary
	rm -f $(BINDIR)/$(PROG_NAME).v64
	$(N64_TOOL) -l 4M -t $(N64_ROM_TITLE) -h $(N64_HEADERPATH) -o $(BINDIR)/$(PROG_NAME).$(ROM_EXT) $(BINDIR)/$(PROG_NAME).bin -s 1M $(BINDIR)/$(PROG_NAME).dfs
	$(N64_CHKSUM) $(BINDIR)/$(PROG_NAME).$(ROM_EXT)

$(PROG_NAME).elf : $(OBJECTS)
	@mkdir -p $(BINDIR)
	$(N64_LD) -o $(BINDIR)/$(PROG_NAME).elf $(OBJECTS) $(LDFLAGS)

$(OBJECTS): $(OBJDIR)/%.o : $(SRCDIR)/%.c
	@mkdir -p $(OBJDIR)
	$(N64_CC) $(CFLAGS) -c $< -o $@

# copy: $(PROG_NAME).$(ROM_EXT)
# 	sh $(TOOLSDIR)/upload.sh

$(PROG_NAME).dfs:
	$(N64_MKDFS) $(BINDIR)/$(PROG_NAME).dfs $(RESDIR)/filesystem/

all: $(PROG_NAME).$(ROM_EXT)
.PHONY: all

ed64: $(PROG_NAME).$(ROM_EXT)

ed64p: $(PROG_NAME).$(ROM_EXT)

ed64p: SET_CART_TYPE=-DED64PLUS
#	PROG_NAME = OS64P

# sc64: $(PROG_NAME).$(ROM_EXT)
# 	@mkdir -p $(BINDIR)/sc64/
# 	-DSC64

debug: $(PROG_NAME).$(ROM_EXT)


debug: SET_DEBUG=-DDEBUG

clean:
	rm -f $(BINDIR)/*.$(ROM_EXT) $(BINDIR)/*.elf $(OBJDIR)/*.o $(BINDIR)/*.bin $(BINDIR)/*.dfs
.PHONY: clean

-include $(wildcard $(OBJDIR)/*.d)
