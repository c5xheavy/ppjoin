#!/usr/bin/env bash
set -euxE -o pipefail

trap 'echo ERR LINENO: $LINENO exit status: $? >&2' ERR

cd "$(dirname "$0")"

PPJOIN_HOME="$(pwd)"
export PPJOIN_HOME
export LC_ALL=C

fetch_ssjoin_scripts() {

wget --inet4-only --tries=3 --timeout=10 --no-verbose --show-progress --timestamping \
     --recursive --no-parent --no-directories --level=1 -R 'index.html*' -P ssjoin-scripts/ \
     https://ssjoin.dbresearch.uni-salzburg.at/scripts/

cd ssjoin-scripts/

sha256sum --check <<< '23d94a7b66830eb4e0da43ab4169f21313cf3c6bb449f04f00f44f6b97d03e8c  aol-data.sh'
sha256sum --check <<< 'be7d058aa14429341f22935944182c658498ced9e564666c22d67f03fcc5e503  createraw.py'
sha256sum --check <<< '8576cc2f652e0ce9807dce89188b848ec9abbffc8d386521f204dcfff1afb4b5  dblp_author_title.xsl'
sha256sum --check <<< 'dc2aeedd303fcb780e84f7733611f494f8545c3e6ce14876d7a1adae2cbfd170  orkut.py'
sha256sum --check <<< '786c336bdab0ae40f514400fa7ea9285570fbfc841191c9a8e776dd207df1520  random_lines.py'
sha256sum --check <<< '62250da791b45b2d85a11e6f86c5e2b101609ec3bc05e7e58a17018a9b236810  shuflength.py'
sha256sum --check <<< '77473e9af04a20a645f9bd2604b52d3995a287e9a65fc613cd641f3c623606e8  spotify.py'
sha256sum --check <<< '75a431ffc2a94ba41d03bafedbe0cc07d89fbb299b85f882e068f610202abea3  uniform_dist.py'
sha256sum --check <<< 'b0fa9acb6f9977cf99e51b10240ad85d7408c4ae984f0c38d072a4283d3f6745  zipf_dist.py'

cd ../

}

fetch_ssjoin_scripts; exit
