# traefik-distroless

[Traefik](https://github.com/traefik/traefik) on a distroless base: the static `traefik` binary
from the official image, copied onto `gcr.io/distroless/static-debian12` — no Alpine, no shell, no
package manager. Entrypoint `/traefik`, runs as root (meant for rootless podman, where container
root is an unprivileged host user).

```sh
podman pull ghcr.io/railcraft-tech/traefik-distroless:3.8
```

## Tags

Built from the Traefik minor version in [`VERSION`](VERSION) (`3.8` → upstream `traefik:v3.8`):

| Tag | Meaning |
|---|---|
| `3.8` | Traefik 3.8.x (latest patch at build time) |
| `3` | newest 3.x published from this repository |
| `latest` | the current `main` build |

Images are rebuilt weekly without cache and the tags are overwritten, so base-image and Traefik
patch updates arrive under the same tags. Pin a digest if you need a fixed image.

## Updating

Edit `VERSION`, push to `main`. The [`image`](.github/workflows/image.yml) workflow builds the image,
runs [`tests/smoke.sh`](tests/smoke.sh) and publishes it to GHCR. Branches and pull requests are
built and tested, never published.

Local build:

```sh
podman build --build-arg VERSION=$(cat VERSION) -t traefik-distroless .
tests/smoke.sh traefik-distroless "$(cat VERSION)"   # uses docker; alias docker=podman works
```

## Licence

The files in this repository are MIT-licensed. The image contains Traefik (MIT,
[source](https://github.com/traefik/traefik)) and the distroless base (Debian packages under their
own licences).
