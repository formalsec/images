#!/usr/bin/env bash

docker run --rm --userns=keep-id \
  -v "$PWD:/repo" \
  --entrypoint bash \
  ocaml/opam:ubuntu-24.04-ocaml-5.4 \
  /repo/scripts/update-locks.sh
