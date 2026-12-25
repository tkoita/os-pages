#!/bin/bash
# カーネルをビルドして，QEMUの中で起動する．
# 使い方：./run.sh（./check.sh は，kernel.c の代わりに check_kernel.c を渡す）
set -eu
cd "$(dirname "$0")"

MAIN="${1:-kernel.c}"
CC="${CC:-clang}"
QEMU="${QEMU:-qemu-system-riscv32}"
CFLAGS="-std=c11 -O1 -g -Wall -Wextra -Wno-unused-parameter --target=riscv32-unknown-elf -march=rv32ima_zicsr -mabi=ilp32 -mno-relax -ffreestanding -fno-stack-protector -nostdlib"

mkdir -p build
$CC $CFLAGS -fuse-ld=lld -static -Wl,-T,kernel.ld -Wl,-Map,build/kernel.map \
    -o build/kernel.elf boot.S "$MAIN" lib.c printf.c

# Ubuntuでは32ビット版のOpenSBIが別の場所に入っている
BIOS=default
UBUNTU_BIOS=/usr/lib/riscv32-linux-gnu/opensbi/generic/fw_dynamic.bin
if [ -f "$UBUNTU_BIOS" ]; then BIOS="$UBUNTU_BIOS"; fi

echo "=== QEMUを起動します（終了：Ctrl+C） ==="
exec "$QEMU" -machine virt -bios "$BIOS" -display none -monitor none -serial stdio \
    --no-reboot -kernel build/kernel.elf
