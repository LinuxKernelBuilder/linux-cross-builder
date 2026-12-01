#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf '#include <stdio.h>\nint main(void){puts("cross-native-abi");}\n' > "$tmp/probe.c"
for arch in arm64 riscv64; do
  ./run.sh "$arch" "$tmp/probe.c" "$tmp/$arch" | tee "$tmp/$arch.out"
  grep -Fx cross-native-abi "$tmp/$arch.out"
done
if ./run.sh unknown "$tmp/probe.c" "$tmp/bad"; then exit 1; fi
