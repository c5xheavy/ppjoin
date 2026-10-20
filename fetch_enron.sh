#!/usr/bin/env bash
set -euxE -o pipefail

trap 'echo ERR LINENO: $LINENO exit status: $? >&2' ERR

cd "$(dirname "$0")"

PPJOIN_HOME="$(pwd)"
export PPJOIN_HOME
export LC_ALL=C

fetch_enron() {

wget --inet4-only --tries=3 --timeout=10 --no-verbose --show-progress --timestamping \
     'https://www2.cs.sfu.ca/~jnwang/data/adapt/enron.format(data+query).tar.gz'

sha256sum --check <<< 'b1aa235ca6f3443992c270846d8ff40b62408867741ef0a1b5574e50f8e23933  enron.format(data+query).tar.gz'

rm -rf datasets/enron/
mkdir -p datasets/enron/
tar xf 'enron.format(data+query).tar.gz' -C datasets/enron/

}

fetch_enron; exit
