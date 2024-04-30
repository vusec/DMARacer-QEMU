set -e

CC=gcc
CXX=g++
CFLAGS=' -g -O0 '
CXXFLAGS=' -g -O0 '
BUILD_DIR=$(realpath $PWD/build)
INST_DIR="$BUILD_DIR/inst"

cd $BUILD_DIR
ninja qemu-system-x86_64
#ninja install

#./inst/usr/bin/qemu-system-x86_64
#lldb -o "b qemu_fuzz_generate_random_event" -o r -- 
echo "Starting qemu"
./qemu-system-x86_64 -L ../pc-bios/ -m 4G -hda "$1" -vnc :0
#./qemu-system-x86_64 -device usb-ehci,id=ehci -L ../pc-bios/ -m 4G -hda "$1" -display none -vnc :0
#lldb -o r -- ./qemu-system-x86_64 -device usb-ehci,id=ehci -L ../pc-bios/ -m 4G -hda "$1" -display gtk,grab-on-hover=off
