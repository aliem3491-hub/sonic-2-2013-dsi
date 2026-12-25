ifeq ($(strip $(DEVKITARM)),)
$(error Run this in the devkitPro shell: DEVKITARM is not set)
endif

TARGET  := s2dsi
LIBNDS  := $(DEVKITPRO)/libnds
CALICO  := $(DEVKITPRO)/calico
PREFIX  := $(DEVKITARM)/bin/arm-none-eabi-
ARCH    := -march=armv5te -mtune=arm946e-s -mthumb -mthumb-interwork

CFLAGS  := -O2 -Wall $(ARCH) -ffunction-sections -fdata-sections -D__NDS__ -DARM9 \
           -Iinclude -I$(LIBNDS)/include -I$(CALICO)/include -I$(DEVKITPRO)/portlibs/nds/include

LDFLAGS := -specs=$(CALICO)/share/ds9.specs -g $(ARCH) -Wl,--gc-sections \
           -L$(LIBNDS)/lib -L$(CALICO)/lib

LIBS    := -lfat -lnds9 -lcalico_ds9

SRC     := $(wildcard source/*.c)
OBJ     := $(SRC:.c=.o)

$(TARGET).nds: $(TARGET).elf
	$(DEVKITPRO)/tools/bin/ndstool -c $@ -9 $< -7 $(CALICO)/bin/ds7_maine.elf

$(TARGET).elf: $(OBJ)
	$(PREFIX)gcc $(LDFLAGS) $^ $(LIBS) -o $@

source/%.o: source/%.c
	$(PREFIX)gcc $(CFLAGS) -c $< -o $@

clean:
	rm -f source/*.o $(TARGET).elf $(TARGET).nds
