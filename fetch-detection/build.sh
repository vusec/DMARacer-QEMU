set -e

cd "$(dirname "$0")"

BUILD_DIR="$1"
cd "$BUILD_DIR"
ninja qemu-system-x86_64
