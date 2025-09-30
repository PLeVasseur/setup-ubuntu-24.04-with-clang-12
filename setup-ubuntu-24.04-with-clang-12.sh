#!/bin/bash

# general build tooling

sudo apt install -y build-essential libssl-dev pkg-config

# install rust toolchain

curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# create folder to operate in and install from for clang12

mkdir -p ~/tmp/clang12 && cd ~/tmp/clang12

# Download focal’s 12.0.1 packages

base=https://archive.ubuntu.com/ubuntu/pool/universe/l/llvm-toolchain-12

wget ${base}/clang-12_12.0.1-19ubuntu3_amd64.deb
wget ${base}/libclang-12-dev_12.0.1-19ubuntu3_amd64.deb
wget ${base}/libclang1-12_12.0.1-19ubuntu3_amd64.deb
wget ${base}/libclang-cpp12_12.0.1-19ubuntu3_amd64.deb
wget ${base}/llvm-12_12.0.1-19ubuntu3_amd64.deb
wget ${base}/llvm-12-dev_12.0.1-19ubuntu3_amd64.deb
wget ${base}/llvm-12-tools_12.0.1-19ubuntu3_amd64.deb
wget ${base}/lld-12_12.0.1-19ubuntu3_amd64.deb
wget ${base}/libllvm12_12.0.1-19ubuntu3_amd64.deb
wget ${base}/libclang-common-12-dev_12.0.1-19ubuntu3_amd64.deb

# install llvm-12 with clang-12

sudo mkdir -p /opt/llvm-12

for f in *.deb; do sudo dpkg-deb -x "$f" /opt/llvm-12; done

# point /usr/include/clang → your extracted clang resource tree

sudo mkdir -p /usr/include

sudo ln -sfn /opt/llvm-12/usr/lib/llvm-12/lib/clang /usr/include/clang

# point tools at the extracted 12.x toolchain

export LLVM_CONFIG_PATH=/opt/llvm-12/usr/bin/llvm-config-12

export CLANG_PATH=/opt/llvm-12/usr/bin/clang-12

# libraries (shared + static) live here

export LIBCLANG_PATH=/opt/llvm-12/usr/lib/llvm-12/lib

export LIBCLANG_STATIC_PATH=/opt/llvm-12/usr/lib/llvm-12/lib
