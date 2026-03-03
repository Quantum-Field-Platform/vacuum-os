#!/bin/bash

# 1. Get the absolute path of the project root
# This is crucial for TEMPLATECONF to work regardless of where you call the script
PROJECT_ROOT=$(pwd)

echo "Updating submodules..."
git submodule update --init --recursive

# 2. Set the template path (MUST be absolute)
export TEMPLATECONF="${PROJECT_ROOT}/meta-vacuum/conf/templates/vacuum-default"

# 3. Source the Yocto environment
# We pass the build directory name
source poky/oe-init-build-env build

# --- After this point, we are inside the 'build' directory ---

# 4. Check if the configuration was actually created from our template
if [ ! -f "conf/local.conf" ]; then
    echo "ERROR: Configuration files were not generated!"
else
    # We extract the values directly from the generated file to be sure
    ACTUAL_MACHINE=$(grep '^MACHINE' conf/local.conf | cut -d'"' -f2)
    ACTUAL_DISTRO=$(grep '^DISTRO' conf/local.conf | cut -d'"' -f2)

    echo "----------------------------------------------------"
    echo "VacuumOS build environment is ready!"
    echo "Target Machine: ${ACTUAL_MACHINE:-Not set}"
    echo "Target Distro:  ${ACTUAL_DISTRO:-Not set}"
    echo ""
    echo "IMPORTANT: If you just ran this as './setup-build.sh',"
    echo "you MUST run: source poky/oe-init-build-env build"
    echo "to access the 'bitbake' command."
    echo ""
    echo "Next step: bitbake vacuum-image"
    echo "----------------------------------------------------"
fi