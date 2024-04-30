set -e

cd "$(dirname "$0")"

CC=gcc
CXX=g++
CFLAGS='$2'
CXXFLAGS="$CFLAGS"
BUILD_DIR="$1"
INST_DIR="$BUILD_DIR/inst"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

../configure \
    --prefix=$INST_DIR/usr \
    --sysconfdir=$INST_DIR/etc \
    --libexecdir=$INST_DIR/usr/lib/qemu \
    --localstatedir=$INST_DIR/var \
    --docdir=$INST_DIR/usr/share/doc/qemu \
    --enable-attr \
    --enable-linux-user \
    --enable-tcg \
    --disable-bsd-user \
    --disable-capstone \
    --disable-docs \
    --disable-gcrypt \
    --disable-glusterfs \
    --disable-gnutls \
    --disable-install-blobs \
    --enable-kvm \
    --disable-libiscsi \
    --disable-libnfs \
    --disable-libssh \
    --disable-linux-io-uring \
    --disable-nettle \
    --disable-opengl \
    --disable-qom-cast-debug \
    --disable-sdl \
    --disable-tools \
    --disable-tpm \
    --disable-vde \
    --disable-vhost-crypto \
    --disable-vhost-kernel \
    --disable-vhost-net \
    --disable-vhost-user \
    --disable-werror \
    --disable-xen \
    --disable-gtk \
    --disable-zstd
ninja qemu-system-x86_64
