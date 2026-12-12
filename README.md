# node-bun

Node.js and Bun in a single image. The official Node.js base image, unchanged,
with the Bun runtime added as one self-contained binary.

Two variants for every Node.js line:

| Variant | Base | Runtime ABI | Compressed (per arch) |
| --- | --- | --- | --- |
| Alpine | `node:<version>-alpine3.25` | musl | ~105 MB |
| Bookworm | `node:<version>-bookworm-slim` | glibc | ~129 MB |
| Full | `node:<version>` (Debian) | glibc | ~432–472 MB |

## Supported tags and respective Dockerfile links

Every tag is built from the same [`Dockerfile`](https://github.com/13mns13/node-bun/blob/main/Dockerfile)
with the matrix in [`docker-bake.hcl`](https://github.com/13mns13/node-bun/blob/main/docker-bake.hcl).
Bun is pinned to **1.4.5** across the whole matrix.

Multi-arch: `linux/amd64`, `linux/arm64`.

### Node.js 26 — current LTS (26.15.0)

* `26.15.0`, `26.15.0-alpine`, `26.15`, `26.15-alpine`, `26`, `26-alpine`, `lts`, `lts-alpine`, `latest`, `alpine` — Alpine 3.25, 104.7 MB compressed per arch
* `26.15.0-bookworm`, `26.15-bookworm`, `26-bookworm`, `lts-bookworm` — Debian 12 bookworm-slim, 129.0 MB compressed per arch
* `26.15.0-full`, `26.15-full`, `26-full`, `lts-full` — Debian 13 trixie (full), 472.3 MB compressed per arch

### Node.js 24 — maintenance LTS (24.24.0)

* `24.24.0`, `24.24.0-alpine`, `24.24`, `24.24-alpine`, `24`, `24-alpine` — Alpine 3.25, 104.6 MB compressed per arch
* `24.24.0-bookworm`, `24.24-bookworm`, `24-bookworm` — Debian 12 bookworm-slim, 125.5 MB compressed per arch
* `24.24.0-full`, `24.24-full`, `24-full` — Debian 12 bookworm (full), 434.0 MB compressed per arch

### Node.js 22 — maintenance LTS (22.24.0)

* `22.24.0`, `22.24.0-alpine`, `22.24`, `22.24-alpine`, `22`, `22-alpine` — Alpine 3.25, 103.4 MB compressed per arch
* `22.24.0-bookworm`, `22.24-bookworm`, `22-bookworm` — Debian 12 bookworm-slim, 124.2 MB compressed per arch
* `22.24.0-full`, `22.24-full`, `22-full` — Debian 12 bookworm (full), 432.4 MB compressed per arch

### All tags

| Tag | Node.js | Bun | Variant | Compressed (per arch) | Architectures |
| --- | --- | --- | --- | --- | --- |
| `26.15.0`, `26.15.0-alpine` | 26.15.0 | 1.4.5 | Alpine 3.25 | 104.7 MB | amd64, arm64 |
| `26.15`, `26.15-alpine` | 26.15.0 | 1.4.5 | Alpine 3.25 | 104.7 MB | amd64, arm64 |
| `26`, `26-alpine` | 26.15.0 | 1.4.5 | Alpine 3.25 | 104.7 MB | amd64, arm64 |
| `lts`, `lts-alpine` | 26.15.0 | 1.4.5 | Alpine 3.25 | 104.7 MB | amd64, arm64 |
| `latest`, `alpine` | 26.15.0 | 1.4.5 | Alpine 3.25 | 104.7 MB | amd64, arm64 |
| `26.15.0-bookworm` | 26.15.0 | 1.4.5 | bookworm-slim | 129.0 MB | amd64, arm64 |
| `26.15-bookworm` | 26.15.0 | 1.4.5 | bookworm-slim | 129.0 MB | amd64, arm64 |
| `26-bookworm` | 26.15.0 | 1.4.5 | bookworm-slim | 129.0 MB | amd64, arm64 |
| `lts-bookworm` | 26.15.0 | 1.4.5 | bookworm-slim | 129.0 MB | amd64, arm64 |
| `26.15.0-full` | 26.15.0 | 1.4.5 | trixie (full) | 472.3 MB | amd64, arm64 |
| `26.15-full` | 26.15.0 | 1.4.5 | trixie (full) | 472.3 MB | amd64, arm64 |
| `26-full` | 26.15.0 | 1.4.5 | trixie (full) | 472.3 MB | amd64, arm64 |
| `lts-full` | 26.15.0 | 1.4.5 | trixie (full) | 472.3 MB | amd64, arm64 |
| `24.24.0`, `24.24.0-alpine` | 24.24.0 | 1.4.5 | Alpine 3.25 | 104.6 MB | amd64, arm64 |
| `24.24`, `24.24-alpine` | 24.24.0 | 1.4.5 | Alpine 3.25 | 104.6 MB | amd64, arm64 |
| `24`, `24-alpine` | 24.24.0 | 1.4.5 | Alpine 3.25 | 104.6 MB | amd64, arm64 |
| `24.24.0-bookworm` | 24.24.0 | 1.4.5 | bookworm-slim | 125.5 MB | amd64, arm64 |
| `24.24-bookworm` | 24.24.0 | 1.4.5 | bookworm-slim | 125.5 MB | amd64, arm64 |
| `24-bookworm` | 24.24.0 | 1.4.5 | bookworm-slim | 125.5 MB | amd64, arm64 |
| `24.24.0-full` | 24.24.0 | 1.4.5 | bookworm (full) | 434.0 MB | amd64, arm64 |
| `24.24-full` | 24.24.0 | 1.4.5 | bookworm (full) | 434.0 MB | amd64, arm64 |
| `24-full` | 24.24.0 | 1.4.5 | bookworm (full) | 434.0 MB | amd64, arm64 |
| `22.24.0`, `22.24.0-alpine` | 22.24.0 | 1.4.5 | Alpine 3.25 | 103.4 MB | amd64, arm64 |
| `22.24`, `22.24-alpine` | 22.24.0 | 1.4.5 | Alpine 3.25 | 103.4 MB | amd64, arm64 |
| `22`, `22-alpine` | 22.24.0 | 1.4.5 | Alpine 3.25 | 103.4 MB | amd64, arm64 |
| `22.24.0-bookworm` | 22.24.0 | 1.4.5 | bookworm-slim | 124.2 MB | amd64, arm64 |
| `22.24-bookworm` | 22.24.0 | 1.4.5 | bookworm-slim | 124.2 MB | amd64, arm64 |
| `22-bookworm` | 22.24.0 | 1.4.5 | bookworm-slim | 124.2 MB | amd64, arm64 |
| `22.24.0-full` | 22.24.0 | 1.4.5 | bookworm (full) | 432.4 MB | amd64, arm64 |
| `22.24-full` | 22.24.0 | 1.4.5 | bookworm (full) | 432.4 MB | amd64, arm64 |
| `22-full` | 22.24.0 | 1.4.5 | bookworm (full) | 432.4 MB | amd64, arm64 |

Unsuffixed tags (`26`, `latest`, `lts`) point at the Alpine variant. Tags
carrying `-alpine` are the same images as their unsuffixed counterparts, kept
for symmetry with the official `node` image.

## Quick reference

* **Maintained by**: [13mns13](https://github.com/13mns13)
* **Where to get help**: [GitHub issues](https://github.com/13mns13/node-bun/issues)
* **Source of this description**: [`README.md`](https://github.com/13mns13/node-bun/blob/main/README.md)
* **Supported architectures**: `amd64`, `arm64` (linux)
* **Base images**: [`node`](https://hub.docker.com/_/node), [`oven/bun`](https://hub.docker.com/r/oven/bun)

## What is node-bun?

`node-bun` is a drop-in replacement for the official `node` image that also has
`bun` on `PATH`. It exists because mixing the two runtimes usually means one of
two bad options: installing Bun over a Debian build image with `curl | bash`
(hundreds of megabytes of compilers and package metadata you never use), or
maintaining two separate images and switching between them.

This image is built the other way around: start from the official `node` image,
copy the Bun binary out of the official `oven/bun` image, and stop there. No
install script, no `unzip`, no build toolchain, no second package manager. The
result keeps the exact `node` entrypoint, user, environment and library set, and
adds Bun for roughly 45 MB over the same base (58.6 MB to 104.7 MB compressed
on Alpine).

Why it is small:

| Image | Compressed |
| --- | --- |
| `node-bun:26.5.0` (the previous `latest`: full Debian + `curl \| bash` Bun) | 457 MB |
| `node-bun:26-full` | 472 MB |
| `node-bun:26-bookworm` | 129 MB |
| `node-bun:26` / `latest` | 105 MB |

The `-full` variant is the same kind of image as the old tags, so it is not
smaller: it exists for people who need the stock Debian build image. The only
gain there is that Bun is copied in instead of installed with `curl | bash`,
and the base moved from Node.js 26.5.0 to 26.15.0.

Compressed sizes are per architecture, as measured on the amd64 image. The
figures on the Docker Hub tags page are the sum over every architecture in the
tag, so a multi-arch tag shows roughly twice the number above.

## How to use

Node works exactly like in the official image:

```bash
docker run --rm 13mns13/node-bun:26 node -v
docker run --rm -v "$PWD":/app -w /app 13mns13/node-bun:26 npm ci
```

Bun is on `PATH`, so it can be used the same way:

```bash
docker run --rm 13mns13/node-bun:26 bun -v
docker run --rm -v "$PWD":/app -w /app 13mns13/node-bun:26 bun install
docker run --rm -v "$PWD":/app -w /app 13mns13/node-bun:26 bun run dev
docker run --rm 13mns13/node-bun:26 bunx prisma generate
```

Global installs land in `/usr/local/bin` (`BUN_INSTALL=/usr/local`), so they are
on `PATH` without extra configuration:

```bash
docker run --rm 13mns13/node-bun:26 bun add -g typescript
```

As a build stage:

```dockerfile
FROM 13mns13/node-bun:24 AS build
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY . .
RUN bun run build

FROM 13mns13/node-bun:24-bookworm
WORKDIR /app
COPY --from=build /app/dist ./dist
COPY --from=build /app/node_modules ./node_modules
CMD ["node", "dist/server.js"]
```

`docker compose`:

```yaml
services:
  app:
    image: 13mns13/node-bun:26
    working_dir: /app
    volumes:
      - .:/app
    command: bun run dev
```

## Image variants

### `node-bun:<version>` / `node-bun:<version>-alpine`

Alpine 3.25, musl libc. The smallest option and the default. Use it for anything
whose native dependencies have musl prebuilds.

Alpine has no `git`, `bash`, `curl` or compiler. Add what you need explicitly:

```dockerfile
RUN apk add --no-cache git
```

### `node-bun:<version>-full`

The stock `node:<version>` image, only with `bun` added: full Debian (trixie for
26, bookworm for 22 and 24), including gcc, g++, make, git, curl and python3.
The largest variant at 432–472 MB per architecture. Pick it when the build
toolchain has to live in the same image as the runtimes; otherwise `-bookworm`
is equivalent for most native modules, and a plain `node:<version>` build stage
is cheaper.

### `node-bun:<version>-bookworm`

Debian 12 bookworm-slim, glibc. Pick this when a native module is published only
as a glibc build, or when you need Debian tooling. Node, npm and Bun behave
identically; only the libc and package manager differ (`apt-get` instead of `apk`).

## Differences from the official `node` image

* `bun` is added at `/usr/local/bin/bun`.
* `BUN_INSTALL=/usr/local` is set so global Bun installs resolve on `PATH`.
* Nothing is removed, replaced or reconfigured: `ENTRYPOINT`, `CMD`, `USER`
  (root by default, `node` as uid 1000), `NODE_VERSION`, `npm` and `corepack`
  are exactly the ones from the upstream base image.

Bun is a single binary, so it does not bring its own Node.js, package manager,
or `bun` user. `bunx` and `bun add -g` work; `bun install --production` and
`bun run` use the same `node_modules` layout as Node.js.

## Migrating from the old Debian-based tags

The previous `26.5.0`, `26.5.0-v2` and `latest` images were built on the full
`node:26.5.0` image and installed Bun with `curl -fsSL https://bun.sh/install`,
which produced a 479 MB image containing gcc, git, imagemagick and friends.

Changes to be aware of:

| | Old tags | This image |
| --- | --- | --- |
| Base | `node:<v>` (Debian, full) | `node:<v>-alpine3.25`, `-bookworm-slim`, or the identical `<v>-full` |
| Bun install | `curl \| bash` into `/root/.bun` | binary copied to `/usr/local/bin` |
| `PATH` | `/root/.bun/bin` prepended | default `PATH`, `/usr/local/bin` |
| Toolchain | gcc, g++, make, git, curl | none; add with `apk` / `apt-get` |
| Size | 457 MB | 105 MB (Alpine), 129 MB (bookworm), 472 MB (`-full`) |

If you were relying on the bundled compilers, `python3`, `git` or `curl`, use
`-full` — it is the stock `node` image with Bun added, so those tools are all
there. `-bookworm` plus `apt-get install` gives you the same tools on a smaller
base, and a plain `node:<v>` build stage is cheaper still.

If you were relying on a prebuilt glibc native binary (some `sharp`, `prisma`,
`bcrypt`, `canvas` versions), use the `-bookworm` variant — the Alpine variant
needs musl prebuilds.

## Versioning and rebuilds

* `NODE_VERSION`, `BUN_VERSION` and `ALPINE_VERSION` are pinned in
  [`docker-bake.hcl`](https://github.com/13mns13/node-bun/blob/main/docker-bake.hcl);
  nothing in the image floats on a `latest` base tag.
* Images are rebuilt every Monday from the pinned bases, so upstream Alpine and
  Node.js security updates reach the published tags without a version change.
* Every build runs a smoke test: `node -v`, `npm -v`, `bun -v`, a TypeScript
  script through Bun and an ES module through Node, offline.
* A build fails if the Bun binary does not execute on the base image's libc, so
  a mismatched Alpine/glibc pairing can never be published.

Reproduce a build locally:

```bash
make build NODE_MAJOR=26 FLAVOR=alpine   # host platform, then smoke-test
make build-all                           # whole matrix, host platform
make plan                                # print every target and its tags
make push                                # multi-arch build and push
```

## License

View [license information](https://github.com/13mns13/node-bun/blob/main/LICENSE)
for the software contained in this image. As with all Docker images, these likely
also contain other software which may be under other licenses (such as Bash, or
the Node.js and Bun runtimes and their dependencies), some of which may be
subject to different terms of use. Ensure that any use of this image complies
with all applicable licenses.
