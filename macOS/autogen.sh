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

arch -"$arch" ./configure "$@"
arch -"$arch" make
