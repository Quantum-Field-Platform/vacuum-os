#!/bin/bash

# --- CHECK FOR QEMU ---
# Verify if the QEMU executable is installed
if ! command -v qemu-system-x86_64 &> /dev/null; then
    echo "Error: qemu-system-x86_64 is not installed or not in PATH."
    echo "Please install QEMU (e.g., 'sudo apt install qemu-system-x86')."
    exit 1
fi

# --- OPTIONAL ACCELERATION ---
# Enables KVM for near-native performance if the host supports it
ACCEL=""
if [ -e /dev/kvm ] && [ -w /dev/kvm ]; then
    ACCEL="-enable-kvm"
fi

# --- RUN VACUUM OS ---
# -m 512: Memory allocation.
# -cpu IvyBridge: Fixes "invalid opcode" by supporting modern instruction sets.
# -kernel: Path to the kernel image.
# -drive: Path to the root filesystem image.
# -append: Kernel boot parameters (root location and serial console).
# -netdev: Network stack configuration:
#    net=10.0.1.0/24: Aligns QEMU's virtual bridge with the OS static IP subnet.
#    hostfwd=tcp::2222-10.0.1.250:22: Directs SSH traffic to the specific static IP .250.
# -device: VirtIO network hardware emulation.
# -nographic: Redirects Guest I/O to the current shell.
qemu-system-x86_64 \
    $ACCEL \
    -m 512 \
    -cpu IvyBridge \
    -kernel kernel/bzImage \
    -drive file=image/vacuum-os.ext4,format=raw \
    -append "root=/dev/sda rw console=ttyS0" \
    -netdev user,id=net0,net=10.0.1.0/24,dhcpstart=10.0.1.20,hostfwd=tcp::2222-10.0.1.250:22,hostfwd=tcp::1234-10.0.1.250:1234 \
    -device virtio-net-pci,netdev=net0 \
    -nographic