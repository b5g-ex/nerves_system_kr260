# Changelog

This project does NOT follow semantic versioning. The version increases as
follows:

1. Major version updates are breaking updates to the build infrastructure.
   These should be very rare.
2. Minor version updates are made for every major Buildroot release. This
   may also include Erlang/OTP and Linux kernel updates. These are made four
   times a year shortly after the Buildroot releases.
3. Patch version updates are made for Buildroot minor releases, Erlang/OTP
   releases, and Linux kernel updates. They're also made to fix bugs and add
   features to the build infrastructure.

## Unreleased

* Changes
  * Linux: `/dev/ehls_usb` gives a USB device's bulk endpoint to a circuit in
    the FPGA (`linux/patches/0002` to `0004`, `CONFIG_USB_XHCI_SIDEBAND`)

## v0.2.0

This release updates the system to the current Nerves infrastructure,
Buildroot 2026.11 and Linux 6.18. Projects need Erlang/OTP 29 and Elixir
1.17 or later.

* Changes
  * Use the Nerves common Busybox configuration plus a small fragment
  * Replace `fwup-revert.conf` with `fwup-ops.conf` (`ops.fw`) and move the
    shared fwup definitions to `fwup_include/fwup-common.conf`. The partition
    layout is unchanged.
  * The device tree is now `zynqmp-smk-k26-revA-sck-kr-g-revB.dtb`, which
    linux-xlnx builds from the SOM device tree and the carrier overlay
  * Remove Mesa. Its V3D driver is for Raspberry Pi GPUs.
  * dfx-mgr is built without libsystemd
  * `platformstats` is now `xlnx_platformstats` (xilinx_v2023.2, the last
    release that does not need FreeIPMI)
  * configfs is mounted at `/sys/kernel/config` instead of `/configfs`, where
    libdfx now looks for device tree overlays
  * Enable the DisplayPort connector bridge, which the ZynqMP DisplayPort
    driver now needs
  * Require KR260 Boot FW 1.08 or later in QSPI. `boot.scr` loads the kernel
    and device tree at U-Boot's `kernel_addr_r` and `fdt_addr_r`, because the
    old fixed address overlaps memory that the new U-Boot reserves.
  * `boot.scr` holds both USB hubs in reset before starting Linux, so that
    Linux brings them up from reset instead of resetting them while xHCI
    enumerates them
  * Disconnect the I2C mux of the USB hubs when it is idle

* Primary constituent project versions
  * [nerves_system_br v1.36.1](https://github.com/nerves-project/nerves_system_br/releases/tag/v1.36.1)
  * [Buildroot 2026.11](https://lore.kernel.org/buildroot/877bhqpev7.fsf@dell.be.48ers.dk/T/)
  * [Erlang/OTP 29.2](https://erlang.org/download/OTP-29.2.README.md)
  * [nerves_toolchain_aarch64_nerves_linux_gnu 15.3.0](https://github.com/nerves-project/toolchains/releases/tag/v15.3.0)
  * [linux-xlnx xilinx-v2026.1 (6.18)](https://github.com/Xilinx/linux-xlnx/tree/xilinx-v2026.1)
  * [dfx-mgr / libdfx xilinx_v2026.1](https://github.com/Xilinx/dfx-mgr/tree/xilinx_v2026.1)

## v0.0.1

This is the initial Nerves System release for the Kria KR260.

* Primary constituent project versions
  * [nerves_system_br v1.20.6](https://github.com/nerves-project/nerves_system_br/releases/tag/v1.20.6)
  * [nerves_toolchain_aarch64_nerves_linux_gnu-linux_aarch64 1.6.0](https://github.com/nerves-project/toolchains/releases/tag/v1.6.0)

