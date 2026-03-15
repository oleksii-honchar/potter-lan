#!/usr/bin/env bash
# Ensure all models required for llama-swap config exist; run download scripts if missing.
# Uses MODELS_MOUNT_PATH (default ./models in repo, gitignored). Export for docker compose.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
# Default: repo-local ./models (gitignored); override with MODELS_MOUNT_PATH
MODELS_DIR="${MODELS_MOUNT_PATH:-${ROOT}/models}"
export MODELS_MOUNT_PATH="$MODELS_DIR"

# Required models for config.yaml: file path relative to MODELS_DIR : script path relative to repo root
REQUIRED_MODELS=(
  "Qwen3.5-27B-UD-Q4_K_XL.gguf:scripts/download-qwen3.5-27b-ud-q4_k_xl.sh"
)

for entry in "${REQUIRED_MODELS[@]}"; do
  file="${entry%%:*}"
  script="${entry##*:}"
  path="${ROOT}/${script}"
  if [[ ! -f "${MODELS_DIR}/${file}" ]]; then
    echo "Model not found: ${MODELS_DIR}/${file}"
    if [[ -x "$path" ]]; then
      echo "Running: $script"
      "$path"
    else
      echo "Run manually: MODELS_MOUNT_PATH=${MODELS_DIR} ${path}" >&2
      exit 1
    fi
  fi
done

echo "All required models present."