variable "REGISTRY" {
  default = "13mns13"
}

variable "IMAGE" {
  default = "node-bun"
}

variable "BUN_VERSION" {
  default = "1.4.5"
}

variable "ALPINE_VERSION" {
  default = "3.25"
}

variable "PLATFORMS" {
  default = ["linux/amd64", "linux/arm64"]
}

target "common" {
  context    = "."
  dockerfile = "Dockerfile"
  platforms  = PLATFORMS
  pull       = true

  args = {
    BUN_VERSION = BUN_VERSION
    FLAVOR      = "alpine"
  }

  labels = {
    "org.opencontainers.image.source"   = "https://github.com/13mns13/node-bun"
    "org.opencontainers.image.url"      = "https://hub.docker.com/r/13mns13/node-bun"
    "org.opencontainers.image.vendor"   = "13mns13"
    "org.opencontainers.image.licenses" = "MIT"
  }
}

# ---------------------------------------------------------------- Alpine 26 --

target "node26-alpine" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:26.15.0-alpine${ALPINE_VERSION}"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-alpine"
    NODE_VERSION = "26.15.0"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:26.15.0",
    "${REGISTRY}/${IMAGE}:26.15.0-alpine",
    "${REGISTRY}/${IMAGE}:26.15",
    "${REGISTRY}/${IMAGE}:26.15-alpine",
    "${REGISTRY}/${IMAGE}:26",
    "${REGISTRY}/${IMAGE}:26-alpine",
    "${REGISTRY}/${IMAGE}:lts",
    "${REGISTRY}/${IMAGE}:lts-alpine",
    "${REGISTRY}/${IMAGE}:latest",
    "${REGISTRY}/${IMAGE}:alpine",
  ]
}

target "node26-bookworm" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:26.15.0-bookworm-slim"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-debian"
    NODE_VERSION = "26.15.0"
    FLAVOR       = "bookworm"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:26.15.0-bookworm",
    "${REGISTRY}/${IMAGE}:26.15-bookworm",
    "${REGISTRY}/${IMAGE}:26-bookworm",
    "${REGISTRY}/${IMAGE}:lts-bookworm",
  ]
}

# ---------------------------------------------------------------- Alpine 24 --

target "node24-alpine" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:24.24.0-alpine${ALPINE_VERSION}"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-alpine"
    NODE_VERSION = "24.24.0"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:24.24.0",
    "${REGISTRY}/${IMAGE}:24.24.0-alpine",
    "${REGISTRY}/${IMAGE}:24.24",
    "${REGISTRY}/${IMAGE}:24.24-alpine",
    "${REGISTRY}/${IMAGE}:24",
    "${REGISTRY}/${IMAGE}:24-alpine",
  ]
}

target "node24-bookworm" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:24.24.0-bookworm-slim"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-debian"
    NODE_VERSION = "24.24.0"
    FLAVOR       = "bookworm"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:24.24.0-bookworm",
    "${REGISTRY}/${IMAGE}:24.24-bookworm",
    "${REGISTRY}/${IMAGE}:24-bookworm",
  ]
}

# ---------------------------------------------------------------- Alpine 22 --

target "node22-alpine" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:22.24.0-alpine${ALPINE_VERSION}"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-alpine"
    NODE_VERSION = "22.24.0"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:22.24.0",
    "${REGISTRY}/${IMAGE}:22.24.0-alpine",
    "${REGISTRY}/${IMAGE}:22.24",
    "${REGISTRY}/${IMAGE}:22.24-alpine",
    "${REGISTRY}/${IMAGE}:22",
    "${REGISTRY}/${IMAGE}:22-alpine",
  ]
}

target "node22-bookworm" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:22.24.0-bookworm-slim"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-debian"
    NODE_VERSION = "22.24.0"
    FLAVOR       = "bookworm"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:22.24.0-bookworm",
    "${REGISTRY}/${IMAGE}:22.24-bookworm",
    "${REGISTRY}/${IMAGE}:22-bookworm",
  ]
}

# ------------------------------------------------------------- Full Debian --

target "node26-full" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:26.15.0"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-debian"
    NODE_VERSION = "26.15.0"
    FLAVOR       = "full (Debian trixie)"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:26.15.0-full",
    "${REGISTRY}/${IMAGE}:26.15-full",
    "${REGISTRY}/${IMAGE}:26-full",
    "${REGISTRY}/${IMAGE}:lts-full",
  ]
}

target "node24-full" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:24.24.0"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-debian"
    NODE_VERSION = "24.24.0"
    FLAVOR       = "full (Debian bookworm)"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:24.24.0-full",
    "${REGISTRY}/${IMAGE}:24.24-full",
    "${REGISTRY}/${IMAGE}:24-full",
  ]
}

target "node22-full" {
  inherits = ["common"]
  args = {
    NODE_IMAGE   = "node:22.24.0"
    BUN_IMAGE    = "oven/bun:${BUN_VERSION}-debian"
    NODE_VERSION = "22.24.0"
    FLAVOR       = "full (Debian bookworm)"
  }
  tags = [
    "${REGISTRY}/${IMAGE}:22.24.0-full",
    "${REGISTRY}/${IMAGE}:22.24-full",
    "${REGISTRY}/${IMAGE}:22-full",
  ]
}

group "default" {
  targets = [
    "node26-alpine", "node26-bookworm",
    "node24-alpine", "node24-bookworm",
    "node22-alpine", "node22-bookworm",
    "node26-full", "node24-full", "node22-full",
  ]
}

group "latest" {
  targets = ["node26-alpine", "node26-bookworm"]
}
