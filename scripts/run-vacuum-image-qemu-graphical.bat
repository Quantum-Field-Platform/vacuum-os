@echo off
setlocal

:: --- CHECK FOR QEMU ---
:: Verify if the QEMU executable is in the system PATH
where qemu-system-x86_64 >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: qemu-system-x86_64 not found in PATH.
    echo Please install QEMU and ensure it is added to your environment variables.
    pause
    exit /b 1
)

:: --- RUN VACUUM OS ---
:: -m 512: Allocate 512MB of RAM.
:: -cpu IvyBridge: Emulates a modern CPU to support SSE4.2/AVX instructions used by systemd.
:: -kernel: Path to the Linux kernel image (bzImage).
:: -drive: Path to the root filesystem (ext4) in raw format.
:: -append: Boot arguments (root partition on sda, read-write mode, serial console redirection).
:: -netdev: User-mode networking configuration:
::    net=10.0.1.0/24: Defines the virtual subnet to match the OS static IP.
::    dhcpstart=10.0.1.20: Sets the start of the DHCP range (avoiding conflicts with .250).
::    hostfwd=tcp::2222-10.0.1.250:22: Maps Host port 2222 specifically to Guest IP 10.0.1.250:22 (SSH).
:: -device: Uses VirtIO network interface for better performance.
:: -nographic: Disables VGA and redirects the OS console to this terminal window.
qemu-system-x86_64 ^
    -m 512 ^
    -cpu IvyBridge,-tsc-deadline ^
    -kernel kernel\bzImage ^
    -drive file=image\vacuum-os.ext4,format=raw ^
    -append "root=/dev/sda rw console=tty1 console=ttyS0 quiet splash" ^
    -netdev user,id=net0,net=10.0.1.0/24,dhcpstart=10.0.1.20,hostfwd=tcp::2222-10.0.1.250:22,hostfwd=tcp::1234-10.0.1.250:1234 ^
    -device virtio-net-pci,netdev=net0 ^
    -device virtio-vga,xres=1920,yres=1080 ^
    -display sdl

if %errorlevel% neq 0 (
    echo QEMU exited with an error.
    pause
)
endlocal