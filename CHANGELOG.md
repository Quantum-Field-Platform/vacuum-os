
# Changelog

All notable changes to **VacuumOS** will be documented in this file.

## [1.0.1] - 2026-03-07

### Added
- **Hardware Support:** Added support for Raspberry Pi 5 and Qemu (x86-64).
- **Tools:** Added `gdbserver` to the default image.
- **Scripts:** Added `run-vacuum-image-qemu` for running images on Windows and Linux hosts.
- **Filesystem:** Support for `ext4` format.

### Changed
- **Network:** Default IP changed from `192.168.1.250` to `10.0.1.250`.
- **Configuration:** Updated Ethernet settings for Raspberry Pi and Qemu builds.
- **Versioning:** Added patch versioning logic to the Yocto image.

## [1.0.0] - 2026-03-03

### Added
- **Hardware Support:** Full support for Raspberry Pi 4 (64-bit).
- **Tools:** Included `openssh`, `python3`, `nginx`, and `mosquitto` in the default image.
