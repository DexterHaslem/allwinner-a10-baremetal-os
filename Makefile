CC := gcc
AS := as
CROSS := arm-none-eabi-
CROSS_CC := $(CROSS)$(CC)
CFLAGS = -Os -marm -fpic -Wall # -std=c99
CFLAGS += -fno-common -fno-builtin -ffreestanding -nostdinc -fno-strict-aliasing
CFLAGS += -mno-thumb-interwork -fno-stack-protector -fno-toplevel-reorder
CFLAGS += -Wstrict-prototypes -Wno-format-nonliteral -Wno-format-security


.PHONY: all clean
.PHONY: check

all: main.elf

mksunxiboot:
	gcc mksunxiboot.c -Wall -Wextra -O2 -o mksunxiboot

main.elf: main.c mem.ld
	$(CROSS_CC) -g $(CFLAGS) $< -nostdlib -o $@ -T mem.ld -Wl,-N

bootable: mksunxiboot
	$(CROSS)objcopy -O binary main.elf main.bin
	./mksunxiboot main.bin main.sunxi

clean:
	rm -rf main.elf mksunxiboot main.sunxi main.bin

#frysdmac:  bootable
#dd if=./uart0-helloworld-sdboot.sunxi of=/dev/diskX bs=1024 seek=8 
# nuke any remaining
#	sudo dd if=/dev/zero of=/dev/disk4 bs=1m count=1
# write to 8k start on mmc
#	sudo dd if=main.sdraw of=/dev/disk4 bs=1024 seek=8
#	sync

# not going to leave in for unwittingly nuking disks
# fry:
# dd if=u-boot-sunxi-with-spl.bin of=/dev/sdb bs=1024 seek=8  
#

