#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

mode="${1:-}"
if [[ "$mode" == "clean" ]]; then
    make clean
    rm -f .configured .configured.mk
    exit 0
elif [[ "$mode" == "rebuild" ]]; then
    make clean
    rm -f .configured .configured.mk
    shift
fi

arch="$(uname -m)"
for arg in "$@"; do
    case "$arg" in
        --arch=*)
            arch="${arg#--arch=}"
            ;;
    esac
done

case "$arch" in
    x86_64|arm64) ;;
    *)
        echo "Unsupported architecture: $arch (choose x86_64 or arm64)." >&2
        exit 1
        ;;
esac

./configure "$@"
make ARCH="$arch"

if printf '%s\n' "$@" | grep -q -- "--patch-stock-python"; then
    printf "Patching stock macOS Python Tcl..."
    curl -L https://archive.org/download/misc-objects-storage/notepadee/tcl-tk-compile-macOS/patch-stock-python/0001-Patch-tcl-tk.patch | patch -p1
    echo "done"
fi
make ARCH="$arch"
