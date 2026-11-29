FROM ghcr.io/formalsec/base

# Create OCaml 4.14 switch
RUN opam switch create 4.14 ocaml-variants.4.14.3+options ocaml-option-flambda

# CRITICAL FOR CI: This ensures 'dune', 'ocamlc', etc. are always in the PATH
# without needing to run 'opam exec' every time.
ENV OPAMROOT="/root/.opam"
ENV OPAM_SWITCH_PREFIX="/root/.opam/4.14"
ENV CAML_LD_LIBRARY_PATH="/root/.opam/4.14/lib/stublibs"
ENV OPAMCONFIRMLEVEL=unsafe-yes
ENV PATH="/root/.opam/4.14/bin:${PATH}"

# Pre-install Dune and ocamlformat from the lockfile
COPY image.opam image.opam.locked /opt/opam/
RUN opam install --deps-only --locked /opt/opam/image.opam

ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
CMD [ "bash" ]
