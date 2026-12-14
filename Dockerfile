# Traefik on a distroless base: the official static binary, without Alpine,
# shell or package manager.
#
# VERSION is the Traefik minor version from the VERSION file (e.g. 3.8); the
# floating upstream tag v3.8 brings patch releases with every rebuild.
#   podman build --build-arg VERSION=$(cat VERSION) -t traefik-distroless .
ARG VERSION
FROM docker.io/library/traefik:v${VERSION} AS traefik

# Root variant on purpose: under rootless podman container root is an
# unprivileged user on the host, and it needs the podman socket.
FROM gcr.io/distroless/static-debian12
COPY --from=traefik /usr/local/bin/traefik /traefik
EXPOSE 80 443
ENTRYPOINT ["/traefik"]
