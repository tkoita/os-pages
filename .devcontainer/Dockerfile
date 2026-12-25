FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# QEMU（エミュレータ），OpenSBI（ファームウェア），clang / lld（コンパイラとリンカ）
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        clang lld llvm qemu-system-misc opensbi \
    && rm -rf /var/lib/apt/lists/*
