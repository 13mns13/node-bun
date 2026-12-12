# syntax=docker/dockerfile:1

# Base images come from docker-bake.hcl, which is the single source of truth
# for the version matrix. The defaults build the newest Alpine image.
ARG NODE_IMAGE=node:26.15.0-alpine3.25
ARG BUN_IMAGE=oven/bun:1.4.5-alpine

# Bun ships as one self-contained binary. Copying it from the official image
# avoids an install script, unzip and a toolchain layer in the result.
FROM ${BUN_IMAGE} AS bun

FROM ${NODE_IMAGE}

ARG NODE_IMAGE
ARG NODE_VERSION=26.15.0
ARG BUN_VERSION=1.4.5
ARG FLAVOR=alpine

LABEL org.opencontainers.image.title="node-bun" \
      org.opencontainers.image.description="Node.js ${NODE_VERSION} and Bun ${BUN_VERSION} in one image (${FLAVOR})" \
      org.opencontainers.image.version="${NODE_VERSION}-bun${BUN_VERSION}" \
      org.opencontainers.image.base.name="${NODE_IMAGE}"

COPY --from=bun /usr/local/bin/bun /usr/local/bin/bun

# Global installs (`bun add -g`) land in /usr/local/bin, matching the official
# Bun image and staying on the default PATH.
ENV BUN_INSTALL=/usr/local

RUN node --version \
 && npm --version \
 && bun --version \
 && bun -e 'console.log("bun runtime ok")'
