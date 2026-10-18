#!/bin/sh
set -eux

export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y --no-install-recommends \
    wget ca-certificates build-essential llvm-dev clang bison flex libreadline-dev zlib1g-dev libipc-run-perl
