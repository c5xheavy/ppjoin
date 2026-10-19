#!/usr/bin/env bash
set -euxE -o pipefail

trap 'echo ERR LINENO: $LINENO exit status: $? >&2' ERR

cd "$(dirname "$0")"

PPJOIN_HOME="$(pwd)"
export PPJOIN_HOME
export LC_ALL=C

build_ssjoin() {

rm -rf ssjoin-0.6/


wget --inet4-only --tries=3 --timeout=10 --no-verbose --show-progress --timestamping \
     https://ssjoin.dbresearch.uni-salzburg.at/downloads/projects/ssjoin/ssjoin-0.6.tar.xz

sha256sum --check <<< 'd4d2343053fce082b5ca73b0cbfc2e0e94fc41420c9a688fb88971ec78b542d5  ssjoin-0.6.tar.xz'

tar xf ssjoin-0.6.tar.xz

patch -p1 < ssjoin-0.6.patch


# Build ssjoin

cd ssjoin-0.6/

mkdir -p build/
cd build/

cmake -DCMAKE_BUILD_TYPE=Release ..

make -j"$(nproc)"

cd ../

}

build_ssjoin; exit
