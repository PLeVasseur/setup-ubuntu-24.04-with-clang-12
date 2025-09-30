#!/bin/bash
# create folder to operate in and install from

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

# install

sudo mkdir -p /opt/llvm-12

for f in *.deb; do sudo dpkg-deb -x "$f" /opt/llvm-12; done
