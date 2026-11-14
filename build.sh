#!/usr/bin/env bash
set -euxE -o pipefail

trap 'echo ERR LINENO: $LINENO exit status: $? >&2' ERR

cd "$(dirname "$0")"

PPJOIN_HOME="$(pwd)"
export PPJOIN_HOME
export LC_ALL=C

build() {

rm -rf postgresql-18.6/
rm -rf build-debug/
rm -rf build-debug-prefix/
rm -rf build-release/
rm -rf build-release-prefix/


wget --inet4-only --tries=3 --timeout=10 --no-verbose --show-progress --timestamping \
     https://ftp.postgresql.org/pub/source/v18.6/postgresql-18.6.tar.gz

sha256sum --check <<< '983ee554ec53dbeb9b70797bef9fcf4e67e117e7e48ca1463cc80b3ff8e8ff3f  postgresql-18.6.tar.gz'

tar xf postgresql-18.6.tar.gz


# Debug build

mkdir -p build-debug
cd build-debug/

"$PPJOIN_HOME"/postgresql-18.6/configure --prefix "$PPJOIN_HOME"/build-debug-prefix \
                               CFLAGS=-O0 --with-llvm --enable-tap-tests \
                               --enable-debug --enable-depend --without-icu \
                               --enable-cassert

make -j"$(nproc)"
make check
make install

make -C contrib/intarray -j"$(nproc)"
make -C contrib/intarray check
make -C contrib/intarray install

cd ../


# Release build

mkdir -p build-release
cd build-release/

"$PPJOIN_HOME"/postgresql-18.6/configure --prefix "$PPJOIN_HOME"/build-release-prefix \
                               CFLAGS=-O2 --with-llvm --enable-tap-tests \
                               --enable-debug --enable-depend --without-icu

make -j"$(nproc)"
make check
make install

make -C contrib/intarray -j"$(nproc)"
make -C contrib/intarray check
make -C contrib/intarray install

cd ../

}

build; exit
