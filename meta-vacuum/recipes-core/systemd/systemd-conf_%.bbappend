FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Default source and target configuration logic (e.g., for QEMU)
SRC_URI = "file://10-static-qemu.network"
TARGET_NET_CONF = "10-static-vacuum.network"
SRC_NET_CONF = "10-static-qemu.network"

# Overrides for Raspberry Pi boards to use hardware-specific settings
SRC_URI:raspberrypi4-64 = "file://10-static-raspi.network"
SRC_URI:raspberrypi5 = "file://10-static-raspi.network"
TARGET_NET_CONF:raspberrypi4-64 = "10-static-eth0.network"
TARGET_NET_CONF:raspberrypi5 = "10-static-eth0.network"
SRC_NET_CONF:raspberrypi4-64 = "10-static-raspi.network"
SRC_NET_CONF:raspberrypi5 = "10-static-raspi.network"

# Inherit systemd class to handle dependencies and service management
inherit systemd

do_install() {
    # 1. Install the network configuration file
    install -d ${D}${sysconfdir}/systemd/network/
    install -m 0644 ${WORKDIR}/${SRC_NET_CONF} ${D}${sysconfdir}/systemd/network/${TARGET_NET_CONF}

    # 2. Mask systemd-networkd-wait-online.service
    # This prevents the boot process from hanging while waiting for a network carrier,
    # which is critical for point-to-point connections without internet access.
    install -d ${D}${sysconfdir}/systemd/system/
    
    # Creating a symbolic link to /dev/null effectively masks the service at the image level
    ln -s /dev/null ${D}${sysconfdir}/systemd/system/systemd-networkd-wait-online.service
}

# Ensure all installed files are included in the package
FILES:${PN} += " \
    ${sysconfdir}/systemd/network/${TARGET_NET_CONF} \
    ${sysconfdir}/systemd/system/systemd-networkd-wait-online.service \
"