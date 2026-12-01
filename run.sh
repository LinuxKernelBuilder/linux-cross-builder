#!/usr/bin/env bash
set -euo pipefail
arch=${1:?arm64 or riscv64}
source=${2:?C source file}
out=${3:?ELF output}
case "$arch" in
  arm64) triplet=aarch64-linux-gnu; emulator=qemu-aarch64; machine=AArch64;;
  riscv64) triplet=riscv64-linux-gnu; emulator=qemu-riscv64; machine=RISC-V;;
  *) echo "Unsupported architecture: $arch" >&2; exit 2;;
esac
"$triplet-gcc" -static -O2 -Wall -Wextra "$source" -o "$out"
LC_ALL=C readelf -h "$out" | grep -E "Machine:.*$machine"
"$emulator" "$out"
