FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://photon.conf \
            file://quantum-field.crt \
            file://quantum-field.key"

do_install:append() {
    install -d ${D}${sysconfdir}/ssl/certs
    install -d ${D}${sysconfdir}/ssl/private
    install -m 0644 ${WORKDIR}/quantum-field.crt ${D}${sysconfdir}/ssl/certs/
    install -m 0600 ${WORKDIR}/quantum-field.key ${D}${sysconfdir}/ssl/private/

    install -d ${D}${sysconfdir}/nginx/sites-available
    install -d ${D}${sysconfdir}/nginx/sites-enabled
    install -m 0644 ${WORKDIR}/photon.conf ${D}${sysconfdir}/nginx/sites-available/
    
    ln -sf ${sysconfdir}/nginx/sites-available/photon.conf ${D}${sysconfdir}/nginx/sites-enabled/photon.conf
}

FILES:${PN} += "${sysconfdir}/ssl/certs/quantum-field.crt \
                ${sysconfdir}/ssl/private/quantum-field.key \
                ${sysconfdir}/nginx/sites-available/photon.conf \
                ${sysconfdir}/nginx/sites-enabled/photon.conf"