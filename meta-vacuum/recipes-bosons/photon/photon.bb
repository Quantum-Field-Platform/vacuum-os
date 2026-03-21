SUMMARY = "Quantum Field Platform - Photon application"
DESCRIPTION = "C++ request/response server"
LICENSE = "CC-BY-NC-SA-4.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=31e852c1f4ea35f9dde6e8a7481929d5"

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

#SRC_URI = "git://github.com/Quantum-Field-Platform/photon.git;protocol=https;branch=devel \
#            file://api-rest-photon.json \
#            file://api-rest-photon.service \
#           "
#SRCREV = "c588b5c270e40907299fd4cace079436a0f3474f"

SRC_URI = "git://git@gitlab.com/quantum-field-platform/bosons/photon.git;protocol=ssh;branch=devel \
            file://api-rest-photon.json \
            file://api-rest-photon.service \
           "

SRCREV = "b05577bebeec35ed2eaf0eb0e7e1265d00b28edf"

S = "${WORKDIR}/git"

inherit cmake systemd
DEPENDS += "quantum-lib poco"
RDEPENDS:${PN} += "quantum-lib"
SYSTEMD_SERVICE:${PN} = "api-rest-photon.service"
SYSTEMD_AUTO_ENABLE = "enable"

do_install:append() {
    # Installazione config JSON
    install -d ${D}${sysconfdir}/photon/api-rest
    install -m 0644 ${WORKDIR}/api-rest-photon.json ${D}${sysconfdir}/photon/api-rest/settings.json

    # Installazione servizio systemd
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/api-rest-photon.service ${D}${systemd_system_unitdir}
}

FILES:${PN} += "${sysconfdir}/photon/api-rest/settings.json"
FILES:${PN} += "${systemd_system_unitdir}/api-rest-photon.service"