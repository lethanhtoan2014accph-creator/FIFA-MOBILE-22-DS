# Build with devkitARM + libnds:  make
ifeq ($(strip $(DEVKITARM)),)
$(error "Set DEVKITARM, e.g. export DEVKITARM=/opt/devkitpro/devkitARM")
endif
include $(DEVKITARM)/ds_rules
TARGET   := FIFA-Mobile-22
BUILD    := build
SOURCES  := src
INCLUDES := include
LIBS     := -lnds9
LIBDIRS  := $(LIBNDS)
ifneq ($(BUILD),$(notdir $(CURDIR)))
export OUTPUT := $(CURDIR)/$(TARGET)
export VPATH  := $(foreach d,$(SOURCES),$(CURDIR)/$(d))
export DEPSDIR := $(CURDIR)/$(BUILD)
export CPPFILES := $(foreach d,$(SOURCES),$(notdir $(wildcard $(d)/*.cpp)))
export OFILES := $(CPPFILES:.cpp=.o)
export INCLUDE := $(foreach d,$(INCLUDES),-I$(CURDIR)/$(d)) -I$(LIBNDS)/include -I$(CURDIR)/$(BUILD)
export LIBPATHS := -L$(LIBNDS)/lib
.PHONY: $(BUILD) clean
$(BUILD):
	@mkdir -p $@
	@if ls extra/*.nds >/dev/null 2>&1; then python3 tools/extract_intro.py "$$(ls extra/*.nds | head -1)" $(BUILD)/intro_assets.h; else echo "No ROM in extra/: building without the EA intro"; fi
	@$(MAKE) --no-print-directory -C $(BUILD) -f $(CURDIR)/Makefile
clean:
	@rm -rf $(BUILD) $(TARGET).nds $(TARGET).elf
else
ARCH   := -mthumb -mthumb-interwork
CFLAGS := -g -Wall -O2 -march=armv5te -mtune=arm946e-s -fomit-frame-pointer -ffast-math $(ARCH) $(INCLUDE) -DARM9
CXXFLAGS := $(CFLAGS) -fno-rtti -fno-exceptions
ASFLAGS := -g $(ARCH)
LDFLAGS := -specs=ds_arm9.specs -g $(ARCH) -Wl,-Map,$(notdir $*.map)
$(OUTPUT).nds: $(OUTPUT).elf
$(OUTPUT).elf: $(OFILES)
-include $(DEPSDIR)/*.d
endif
