#!/bin/bash
set -e

# 1. Configuration
PREFIX="$HOME/Documents/Projects/osdev/cross"
TARGET=x86_64-elf
PATH="$PREFIX/bin:$PATH"

# Versions
BINUTILS_VER="2.43"
GCC_VER="14.2.0"

mkdir -p $PREFIX
mkdir -p build-binutils build-gcc

# 2. Download Source Code
echo "Downloading Binutils..."
wget -nc https://ftp.gnu.org/gnu/binutils/binutils-$BINUTILS_VER.tar.xz
echo "Downloading GCC..."
wget -nc https://ftp.gnu.org/gnu/gcc/gcc-$GCC_VER/gcc-$GCC_VER.tar.xz

# Extract
echo "Extracting..."
tar -xf binutils-$BINUTILS_VER.tar.xz
tar -xf gcc-$GCC_VER.tar.xz

# 3. Build Binutils
echo "Building Binutils (This is fast)..."
cd build-binutils
../binutils-$BINUTILS_VER/configure --target=$TARGET --prefix="$PREFIX" --with-sysroot --disable-nls --disable-werror
make -j$(nproc)
make install
cd ..

# 4. Build GCC
echo "Building GCC (This takes a while, grab a coffee)..."
cd build-gcc
../gcc-$GCC_VER/configure --target=$TARGET --prefix="$PREFIX" --disable-nls --enable-languages=c,c++ --without-headers
make -j$(nproc) all-gcc
make install-gcc
make -j$(nproc) all-target-libgcc
make install-target-libgcc
cd ..

echo "Done! Add this to your .bashrc:"
echo 'export PATH="$HOME/Documents/Projects/osdev/cross/bin:$PATH"'
