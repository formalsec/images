#!/usr/bin/env bash
set -euo pipefail

# Use the live repo, like the base image does.
opam repo add live https://opam.ocaml.org --set-default -y
opam update -y

new_switch() {  # new_switch 5.4.1
  local v="$1" sw="lock-$1"
  opam switch create "$sw" --empty -y
  opam install --switch="$sw" --fake "ocaml-variants.$v+options" ocaml-option-flambda -y
}

fake() { local sw="$1"; shift; opam install --switch="$sw" --fake "$@" -y; }

lock() { ( cd "/repo/$1" && opam lock --switch="$2" -y ./image.opam ); }

new_switch 4.14.3
fake lock-4.14.3 dune.3.23.1 ocamlformat
lock ocaml-4.14 lock-4.14.3
fake lock-4.14.3 z3.5.1.0
lock ocaml-4.14-z3 lock-4.14.3

new_switch 5.3.0
fake lock-5.3.0 dune.3.23.1 ocamlformat
lock ocaml-5.3 lock-5.3.0
fake lock-5.3.0 z3.5.1.0
lock ocaml-5.3-z3 lock-5.3.0

new_switch 5.4.1
fake lock-5.4.1 dune.3.23.1 ocamlformat
lock ocaml-5.4 lock-5.4.1
fake lock-5.4.1 z3.5.1.0
lock ocaml-5.4-z3 lock-5.4.1
fake lock-5.4.1 cvc5.1.3.0-3
lock ocaml-5.4-cvc5 lock-5.4.1
