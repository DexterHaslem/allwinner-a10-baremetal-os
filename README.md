## allwinner-a10-baremetal
[a BROM](https://linux-sunxi.org/BROM#A10.2FA20) that handles initial boot. It used to be closed but allwinner [released some boot0 stuff later](https://github.com/allwinner-zh/bootloader/tree/master/basic_loader)
.
the a10 is ancient but not bad to work with! its fairly easy to sd boot - and far easier than eg, am335x devices with their weird TOCs.
but the raw binary still needs to be [headered correctly](https://linux-sunxi.org/EGON) by mksunxiboot.

Here's the sdcard layout, copied from sunxi wiki (because it goes down a LOT):

|start|sector|size|usage|
|-----|------|----|-----|
|0KB|0|8KB|	Unused, available for an MBR or (limited) GPT partition table|
|8KB|16|32KB|Initial SPL loader|     <- we write our bin (SPL) to this offset 
|40KB|80|....|this is where you put u-boot, stage2 or whatever|


furthermore, the generated binary can be loaded by FEL spl.

**NOTE:** this repo is hardcoded for Allwinner A10 - see the uart0-hello-world to see how to find sunXi version at runtime

tools used and references:
- [mksunxiboot](https://github.com/amery/mksunxiboot)
- init boot based on the uart0-hello-world-sdboot example from [sunxi-tools](https://github.com/linux-sunxi/sunxi-tools)
- https://linux-sunxi.org/Bootable_SD_card#Bootloader
