#!/usr/bin/env bash
set -euxE

trap 'echo ERR LINENO: $LINENO exit status: $? >&2' ERR

cd "$(dirname "$0")"

PPJOIN_HOME="$(pwd)"
export PPJOIN_HOME

setup() {

if "$PPJOIN_HOME"/build-debug-prefix/bin/pg_ctl status -D pgsql-debug/data \
|| "$PPJOIN_HOME"/build-release-prefix/bin/pg_ctl status -D pgsql-release/data; then
    echo Stop running servers >&2
    exit 1
fi

rm -rf pgsql-debug/data
rm -rf pgsql-release/data


# Debug setup

mkdir -p pgsql-debug/data

"$PPJOIN_HOME"/build-debug-prefix/bin/initdb \
    --locale-provider builtin --locale=C.UTF-8 -E UTF8 \
    --set port=5432 \
    -D pgsql-debug/data


# Release setup

mkdir -p pgsql-release/data

"$PPJOIN_HOME"/build-release-prefix/bin/initdb \
    --locale-provider builtin --locale=C.UTF-8 -E UTF8 \
    --set port=5433 \
    -D pgsql-release/data

}

setup; exit
