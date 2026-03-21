SUMMARY = "Quantum Field Library (QFL)"
DESCRIPTION = "Common C++ shared library for Quantum Field Platform"
LICENSE = "CC-BY-NC-SA-4.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=31e852c1f4ea35f9dde6e8a7481929d5"

#SRC_URI = "git://github.com/Quantum-Field-Platform/quantum-library.git;protocol=https;user=git;branch=main"
#SRCREV = "a7b834e7e1bfde335b539218e828c8f104bab5ee"

SRC_URI = "git://git@gitlab.com/quantum-field-platform/quantum-library.git;protocol=ssh;branch=devel"
SRCREV = "4775400026bc0f4a8984355a892d1bcb6784b84e"

S = "${WORKDIR}/git"

inherit cmake
FILES:${PN} += "${libdir}/libquantum.so"
FILES:${PN}-dev += "${includedir}/quantum/*"
SOLIBS = ".so"
FILES_SOLIBSDEV = ""
DEPENDS += "spdlog nlohmann-json libxcrypt"