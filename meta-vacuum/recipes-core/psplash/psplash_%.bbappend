FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://splash-vacuum-img.h \
            file://framebuf.conf \
           "

EXTRA_OECONF:remove = "--disable-progress-bar"
TARGET_CFLAGS += "-DPSPLASH_BAR_BOTTOM"

python do_compile:prepend() {
    import shutil
    import os
    
    s_dir = d.getVar('S')
    header_src = os.path.join(d.getVar('WORKDIR'), 'splash-vacuum-img.h')
    header_dest = os.path.join(s_dir, 'psplash-poky-img.h')
    
    if os.path.exists(header_src):
        with open(header_src, 'r') as f:
            content = f.read()
        content = content.replace('POKE_', 'POKY_')
        with open(header_dest, 'w') as f:
            f.write(content)
        bb.note("VacuumOS: Splash header successfully replaced.")
    else:
        bb.fatal("VacuumOS: splash-vacuum-img.h not found!")
}

FILES:${PN} += "${bindir}/psplash*"

do_install:append() {
    if [ -e ${D}${bindir}/psplash-raspberrypi ]; then
        ln -sf psplash-raspberrypi ${D}${bindir}/psplash
    elif [ -e ${D}${bindir}/psplash-poky ]; then
        ln -sf psplash-poky ${D}${bindir}/psplash
    fi
    rm -rf ${D}${systemd_unitdir}/system/psplash-start.service.d
}