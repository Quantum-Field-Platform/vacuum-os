# Base this image on core-image-base or core-image-minimal
SUMMARY = "VacuumOS custom development image"
DESCRIPTION = "A customized image for Raspberry Pi 4 with systemd, SSH, and basic tools."
LICENSE = "CC-BY-NC-SA-4.0"

inherit core-image

# Add basic image features
IMAGE_FEATURES:append = "ssh-server-openssh allow-root-login debug-tweaks"

# Core packages to install
IMAGE_INSTALL:append = " \
    packagegroup-core-boot \
    nginx \
    mosquitto \
    python3 \
    python3-modules \
    gdbserver \
    ${CORE_IMAGE_EXTRA_INSTALL} \
    example \
"

# We can also handle the root password here instead of local.conf
# This makes the image definition even more portable
inherit extrausers
EXTRA_USERS_PARAMS = "usermod -p '\$1\$/nuiFEJo\$8muXyzaYJ.11gQ5E47y5U1' root;"