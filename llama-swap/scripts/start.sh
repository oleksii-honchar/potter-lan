#!/usr/bin/env bash
# Start llama-swap with model loading (Qwen3.5-27B-UD).
# Ensures models exist, creates network, starts docker compose.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
COMPOSE_FILE="${ROOT}/docker-compose.yaml"

echo "------ Starting llama-swap (Qwen3.5-27B-UD for AMD GPU)"

# Ensure all required models exist (download if missing); exports MODELS_MOUNT_PATH for compose
. "${ROOT}/scripts/ensure-models.sh"

# Create docker network if it doesn't exist
docker network inspect potter-net >/dev/null 2>&1 || docker network create potter-net

cd "$ROOT" && docker compose -f "$COMPOSE_FILE" --project-directory "$ROOT" up -d --build

echo "------ Done. API: http://localhost:8014/v1"