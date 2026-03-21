# Base this image on core-image-base or core-image-minimal
SUMMARY = "VacuumOS custom development image"
DESCRIPTION = "A customized image for Raspberry Pi 4 with systemd, SSH, and basic tools."
LICENSE = "CC-BY-NC-SA-4.0"

inherit core-image

# Add basic image features
IMAGE_FEATURES:append = "ssh-server-openssh allow-root-login debug-tweaks splash"

# Core packages to install
IMAGE_INSTALL:append = " \
    packagegroup-core-boot \
    nginx \
    mosquitto \
    python3 \
    python3-modules \
    gdbserver \
    psplash \
    nano \
    ldd \
    spdlog \
    nlohmann-json \
    poco \
    libxcrypt \
    ${CORE_IMAGE_EXTRA_INSTALL} \
    photon \
"

TOOLCHAIN_TARGET_TASK:append = " \
    spdlog-dev \
    nlohmann-json-dev \
    poco-dev \
"

# We can also handle the root password here instead of local.conf
# This makes the image definition even more portable
inherit extrausers
EXTRA_USERS_PARAMS = "usermod -p '\$1\$/nuiFEJo\$8muXyzaYJ.11gQ5E47y5U1' root;"

# Funzione per eliminare il blocco psplash dal filesystem finale
zap_psplash_blocker() {
    bbnote "VacuumOS: Final purge of psplash framebuffer blockers..."
    rm -rf ${IMAGE_ROOTFS}${systemd_unitdir}/system/psplash-start.service.d
    rm -rf ${IMAGE_ROOTFS}${libdir}/systemd/system/psplash-start.service.d
    rm -rf ${IMAGE_ROOTFS}/usr/lib/systemd/system/psplash-start.service.d
}

# Inseriamo la funzione alla fine del processo di creazione rootfs
ROOTFS_POSTPROCESS_COMMAND += "zap_psplash_blocker; "