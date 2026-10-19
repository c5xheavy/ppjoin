#!/usr/bin/env bash
set -euxE

trap 'echo ERR LINENO: $LINENO exit status: $? >&2' ERR

cd "$(dirname "$0")"

PPJOIN_HOME="$(pwd)"
export PPJOIN_HOME

stop() {

# Debug stop

if "$PPJOIN_HOME"/build-debug-prefix/bin/pg_ctl status -D pgsql-debug/data; then
    "$PPJOIN_HOME"/build-debug-prefix/bin/pg_ctl stop -D pgsql-debug/data
fi


# Release stop

if "$PPJOIN_HOME"/build-release-prefix/bin/pg_ctl status -D pgsql-release/data; then
    "$PPJOIN_HOME"/build-release-prefix/bin/pg_ctl stop -D pgsql-release/data
fi

}

stop; exit
