
# Changelog

All notable changes to **VacuumOS** will be documented in this file.

## [1.0.4] - 2026-03-20

### Added
- **Photon v.1.0.0:** Production-ready implementation of the HTTPS REST Gateway.
- **Systemd Integration:** Added api-rest-photon.service to manage the Photon lifecycle. The service automatically initializes the REST API server at boot using the dedicated settings.json configuration.
- **Nginx Reverse Proxy:** Integrated Nginx configuration as a front-end proxy for Photon, including SSL termination and /api/ endpoint routing.

### Changed
- **Quantum Library v.1.0.2:** Updated the foundational C++ library. This version includes stability improvements for the reactive JSON engine and enhanced abstract interfaces for derived platform applications.

## [1.0.3] - 2026-03-14

### Added
- **Quantum Library v.1.0.0:** Integrated the foundational C++ shared library for the platform. It provides the core architectural building blocks, including the Server abstract base classes, a reactive JSON configuration engine, and the SystemInfo hardware abstraction layer. This library serves as the shared backbone for all future Quantum Field Platform applications.
- **Photon (beta):** Deployed the first devel implementation of the HTTPS REST Gateway.

## [1.0.2] - 2026-03-09

### Added
- **Splash Screen:** Added a splash screen with a progress bar to be displayed during the operating system's boot sequence.
- **Scripts:** Added `make-image-header.sh` used for generate splash screen include file (psplash).

### Known Issues
- **Raspberry Pi 5 Ethernet:** In some cases the Ethernet link negotiation may fail during boot.  
  If the device is not reachable over the network, unplug and reconnect the Ethernet cable to trigger a new link negotiation.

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
