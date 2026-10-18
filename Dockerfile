FROM ubuntu:24.04

RUN useradd -ms /bin/bash ppjoin
USER ppjoin
WORKDIR /home/ppjoin

COPY deps.sh .
USER root
RUN ./deps.sh
USER ppjoin

COPY --chown=ppjoin:ppjoin build.sh .
RUN ./build.sh
