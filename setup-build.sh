#!/bin/bash

# 1. Map input aliases to actual Yocto MACHINE names
# Supported inputs: pi4, pi5, qemu
INPUT_ARG=$1
ACTION=$2  # Optional: "clean"

case $INPUT_ARG in
    pi4)
        TARGET_MACHINE="raspberrypi4-64"
        BUILD_DIR="build-pi4"
        ;;
    pi5)
        TARGET_MACHINE="raspberrypi5"
        BUILD_DIR="build-pi5"
        ;;
    qemu)
        TARGET_MACHINE="qemux86-64"
        BUILD_DIR="build-qemu"
        ;;
    *)
        # Default fallback if no argument is provided
        echo "Usage: ./setup-build.sh [pi4|pi5|qemu] [clean]"
        echo "No valid machine specified. Defaulting to qemu (qemux86-64)."
        TARGET_MACHINE="qemux86-64"
        BUILD_DIR="build-qemu"
        ;;
esac

# 2. Handle the 'clean' action if requested
if [ "$ACTION" == "clean" ]; then
    echo "CAUTION: You are about to remove the directory: $BUILD_DIR"
    read -p "Are you sure? (y/N): " confirm
    if [[ $confirm == [yY] || $confirm == [yY][eE][sS] ]]; then
        rm -rf "$BUILD_DIR"
        echo "Directory $BUILD_DIR deleted."
    else
        echo "Clean aborted."
    fi
    # Exit after cleaning, or remove 'exit 0' to continue with setup
    return 0
fi

# 3. Export MACHINE for Bitbake environment override
export MACHINE=$TARGET_MACHINE

# 4. Get the absolute path of the project root
PROJECT_ROOT=$(pwd)

echo "Updating submodules..."
git submodule update --init --recursive --remote --progress

# 5. Set the template path (MUST be absolute)
export TEMPLATECONF="${PROJECT_ROOT}/meta-vacuum/conf/templates/vacuum-default"

# 6. Source the Yocto environment
# Using separate build directories prevents architecture conflicts
source poky/oe-init-build-env "$BUILD_DIR"

# --- After this point, the shell context is inside the $BUILD_DIR ---

# 7. Final verification and instructions
if [ ! -f "conf/local.conf" ]; then
    echo "ERROR: Configuration files were not generated correctly!"
else
    echo "----------------------------------------------------"
    echo "VacuumOS build environment is ready!"
    echo "Target Machine: $MACHINE"
    echo "Build Directory: $BUILD_DIR"
    echo "----------------------------------------------------"
    echo "COMMANDS:"
    echo "1. Build Image:      bitbake vacuum-image"
    echo "2. Generate SDK:     bitbake vacuum-image -c populate_sdk"
    echo "----------------------------------------------------"
    echo "WSL & CLION INTEGRATION:"
    echo "After 'populate_sdk' finishes, install the SDK inside WSL."
    echo "The CMake Toolchain file will be located at:"
    echo "/opt/poky/x.y.z/sysroots/x86_64-pokysdk-linux/usr/share/cmake/OEToolchainConfig.cmake"
    echo "----------------------------------------------------"
fi