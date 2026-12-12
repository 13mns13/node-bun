#!/usr/bin/env bash
# Sync the Docker Hub repository description from README.md.
# Requires a Docker Hub access token: https://hub.docker.com/settings/security
#   export DOCKERHUB_USER=13mns13
#   export DOCKERHUB_TOKEN=<token>
set -euo pipefail

: "${DOCKERHUB_USER:?set DOCKERHUB_USER}"
: "${DOCKERHUB_TOKEN:?set DOCKERHUB_TOKEN}"

repo="${DOCKERHUB_REPO:-${DOCKERHUB_USER}/node-bun}"
readme="${1:-README.md}"
short="${SHORT_DESCRIPTION:-Node.js and Bun in one small image. Alpine and Debian bookworm variants.}"

[ -f "$readme" ] || { echo "no such file: $readme" >&2; exit 1; }

jwt=$(
  python3 -c 'import json,os; print(json.dumps({"username": os.environ["DOCKERHUB_USER"], "password": os.environ["DOCKERHUB_TOKEN"]}))' \
    | curl -fsS -X POST https://hub.docker.com/v2/users/login \
        -H 'Content-Type: application/json' --data @- \
    | python3 -c 'import json,sys; print(json.load(sys.stdin)["token"])'
)

payload=$(
  python3 - "$short" "$readme" <<'PY'
import json, sys
short, path = sys.argv[1], sys.argv[2]
with open(path, encoding="utf-8") as fh:
    body = fh.read()
print(json.dumps({"description": short, "full_description": body}))
PY
)

curl -fsS -X PATCH "https://hub.docker.com/v2/repositories/${repo}/" \
  -H "Authorization: JWT ${jwt}" \
  -H 'Content-Type: application/json' \
  --data "$payload" \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); print("updated {}/{}: {} bytes of description".format(d["namespace"], d["name"], len(d["full_description"])))'
