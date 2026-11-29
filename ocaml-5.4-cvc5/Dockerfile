FROM ghcr.io/formalsec/ocaml-5.4

# Install cvc5 from the lockfile
COPY image.opam image.opam.locked /opt/opam/
RUN opam install --deps-only --locked /opt/opam/image.opam

ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
CMD [ "bash" ]
