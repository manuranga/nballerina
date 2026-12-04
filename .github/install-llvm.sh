#!/bin/sh
# Installs clang-$1 and llvm-$1 from apt.llvm.org
set -e
codename=`lsb_release -cs`
wget -qO- https://apt.llvm.org/llvm-snapshot.gpg.key | sudo tee /etc/apt/trusted.gpg.d/apt.llvm.org.asc >/dev/null
echo "deb http://apt.llvm.org/$codename/ llvm-toolchain-$codename-$1 main" | sudo tee /etc/apt/sources.list.d/llvm.list
sudo apt-get update
sudo apt-get install -y clang-$1 llvm-$1
