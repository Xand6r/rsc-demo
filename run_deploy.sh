#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

# Load env values
# shellcheck disable=SC1091
. "$SCRIPT_DIR/.env"

if [ -z "${PRIVATE_KEY:-}" ]; then
  echo "PRIVATE_KEY is required in .env" >&2
  exit 1
fi

forge script script/BasicDemoReactiveContract.s.sol:BasicDemoReactiveContractScript \
  --rpc-url https://lasna-rpc.rnk.dev/ \
  --private-key "$PRIVATE_KEY" \
  --broadcast
