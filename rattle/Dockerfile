# The Rattle compiler with its standard library and their licenses, and nothing else. get.sh gets these files into .rattle.
FROM scratch
LABEL org.opencontainers.image.title="Rattle" \
    org.opencontainers.image.description="The Rattle compiler and its standard library, for x86-64 Linux with AVX2. Not an official build." \
    org.opencontainers.image.source="https://github.com/dexxiklol/splash-arts" \
    org.opencontainers.image.licenses="Apache-2.0"
COPY notices /notices
COPY BUILD-INFO.txt /
COPY library /library
COPY rattle /
WORKDIR /work
ENTRYPOINT ["/rattle"]
CMD ["--help"]
