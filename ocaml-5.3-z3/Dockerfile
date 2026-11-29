FROM ghcr.io/formalsec/ocaml-5.3

# Install z3 from the lockfile
COPY image.opam image.opam.locked /opt/opam/
RUN opam install --deps-only --locked /opt/opam/image.opam

ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
CMD [ "bash" ]
