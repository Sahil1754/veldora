#!/usr/bin/env sh
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"
export AETHERDORA_HOST="${AETHERDORA_HOST:-127.0.0.1}"
export AETHERDORA_PORT="${AETHERDORA_PORT:-8000}"
export AETHERDORA_LOG_LEVEL="${AETHERDORA_LOG_LEVEL:-INFO}"

echo "Starting AETHERDORA Phase 1 on http://${AETHERDORA_HOST}:${AETHERDORA_PORT}"
exec python3 -m uvicorn aetherdora.main:create_app --factory --reload \
  --host "${AETHERDORA_HOST}" --port "${AETHERDORA_PORT}" \
  --app-dir "${ROOT}/aetherdora-api/src"
