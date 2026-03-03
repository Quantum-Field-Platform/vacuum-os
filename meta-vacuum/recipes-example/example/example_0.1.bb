SUMMARY = "VacuumOS Example Recipe"
DESCRIPTION = "Recipe that prints a banner and installs a dummy file"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

# Task that prints a message during compilation
python do_display_banner() {
    bb.plain("***********************************************")
    bb.plain("* *")
    bb.plain("* VacuumOS Example Recipe is being built!    *")
    bb.plain("* *")
    bb.plain("***********************************************")
}
addtask display_banner before do_build

# To create a package, we MUST install at least one file
do_install() {
    install -d ${D}${bindir}
    echo "echo 'Hello from VacuumOS!'" > ${D}${bindir}/hello-vacuum
    chmod +x ${D}${bindir}/hello-vacuum
}

# Define that this package contains the file we just created
FILES:${PN} += "${bindir}/hello-vacuum"