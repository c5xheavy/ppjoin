#!/bin/sh
set -eux

export DEBIAN_FRONTEND=noninteractive

apt-get update

# postgres dependencies
apt-get install -y --no-install-recommends \
    wget ca-certificates build-essential llvm-dev clang bison flex libreadline-dev zlib1g-dev libipc-run-perl

# ssjoin dependencies
apt-get install -y --no-install-recommends \
    cmake libboost-dev libboost-program-options-dev libsparsehash-dev
