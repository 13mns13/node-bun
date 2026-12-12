#!/usr/bin/env bash
# Smoke-test a node-bun image: both runtimes must execute real code, not just
# report a version string.
set -euo pipefail

image="${1:?usage: smoke.sh <image>[:<tag>]}"
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT

cat >"$workdir/index.ts" <<'TS'
const answer: number = 6 * 7;
console.log(`ts ok ${answer}`);
TS

cat >"$workdir/index.mjs" <<'JS'
console.log(`esm ok ${6 * 7}`);
JS

status=0

check() {
  local label="$1"
  shift
  local out
  if out=$("$@" 2>&1); then
    printf '  ok   %-12s %s\n' "$label" "$out"
  else
    printf '  FAIL %-12s %s\n' "$label" "$out"
    status=1
  fi
}

echo "smoke: $image"

check node   docker run --rm "$image" node -v
check npm    docker run --rm "$image" npm -v
check bun    docker run --rm "$image" bun -v
check bun-bin docker run --rm "$image" sh -c 'command -v bun'
check node-eval docker run --rm "$image" node -e 'console.log(process.versions.node, 6*7)'
check bun-eval  docker run --rm "$image" bun -e 'console.log(process.versions.bun, 6*7)'
check bun-ts docker run --rm --network none -v "$workdir:/app" -w /app "$image" bun run index.ts
check node-esm docker run --rm --network none -v "$workdir:/app" -w /app "$image" node index.mjs

size=$(docker image inspect "$image" --format '{{.Size}}' 2>/dev/null || echo 0)
printf '  size %-12s %.1f MB (uncompressed)\n' "" "$(awk -v s="$size" 'BEGIN{print s/1024/1024}')"

exit "$status"
