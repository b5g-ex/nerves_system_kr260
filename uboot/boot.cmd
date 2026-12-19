setenv bootargs "earlycon root=/dev/sda2 rootwait console=ttyPS1,115200 console=tty1 fbcon=scrollback:1024k clk_ignore_unused uio_pdrv_genirq.of_id=generic-uio xilinx_tsn_ep.st_pcp=4 cma=1000M"

load usb 0:1 0x00200000 /Image
load usb 0:1 0x44000000 /zynqmp-smk-k26-revA-sck-kr-g-revB.dtb

# The boot firmware leaves the USB hubs attached. Linux (onboard_usb_dev)
# resets them while xHCI is already enumerating them, and the xHCI that
# holds the SD card reader can die. Hold both hubs in reset so that Linux
# brings them up from reset itself.
usb stop
gpio clear resetchip3
gpio clear resetchip4

booti 0x00200000 - 0x44000000
