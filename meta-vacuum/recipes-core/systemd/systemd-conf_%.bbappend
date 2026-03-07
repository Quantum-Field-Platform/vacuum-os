FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Default configurations (qemu)
SRC_URI = "file://10-static-qemu.network"
TARGET_NET_CONF = "10-static-vacuum.network"
SRC_NET_CONF = "10-static-qemu.network"

# Override for Raspberry Pi boards
SRC_URI:raspberrypi4-64 = "file://10-static-raspi.network"
SRC_URI:raspberrypi5 = "file://10-static-raspi.network"
TARGET_NET_CONF:raspberrypi4-64 = "10-static-eth0.network"
TARGET_NET_CONF:raspberrypi5 = "10-static-eth0.network"
SRC_NET_CONF:raspberrypi4-64 = "10-static-raspi.network"
SRC_NET_CONF:raspberrypi5 = "10-static-raspi.network"

do_install() {
    install -d ${D}${sysconfdir}/systemd/network/
    install -m 0644 ${WORKDIR}/${SRC_NET_CONF} ${D}${sysconfdir}/systemd/network/${TARGET_NET_CONF}
}

FILES:${PN}:append = " ${sysconfdir}/systemd/network/${TARGET_NET_CONF}"