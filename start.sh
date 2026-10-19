#!/usr/bin/env bash
set -euxE

trap 'echo ERR LINENO: $LINENO exit status: $? >&2' ERR

cd "$(dirname "$0")"

PPJOIN_HOME="$(pwd)"
export PPJOIN_HOME

start() {

# Debug start

if ! "$PPJOIN_HOME"/build-debug-prefix/bin/pg_ctl status -D pgsql-debug/data; then
    "$PPJOIN_HOME"/build-debug-prefix/bin/pg_ctl start -D pgsql-debug/data -l debuglog
fi


# Release start

if ! "$PPJOIN_HOME"/build-release-prefix/bin/pg_ctl status -D pgsql-release/data; then
    "$PPJOIN_HOME"/build-release-prefix/bin/pg_ctl start -D pgsql-release/data -l releaselog
fi

}

start; exit
