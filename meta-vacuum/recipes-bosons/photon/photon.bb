SUMMARY = "Quantum Field Platform - Photon application"
DESCRIPTION = "C++ request/response server"
LICENSE = "CC-BY-NC-SA-4.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=31e852c1f4ea35f9dde6e8a7481929d5"

SRC_URI = "git://github.com/Quantum-Field-Platform/photon.git;protocol=https;branch=devel"
SRCREV = "c588b5c270e40907299fd4cace079436a0f3474f"
S = "${WORKDIR}/git"

inherit cmake
DEPENDS += "quantum-lib"
RDEPENDS:${PN} += "quantum-lib"