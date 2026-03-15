#!/usr/bin/env bash
# Download Qwen3.5-27B-UD Q4_K_XL GGUF for llama-swap (Unsloth distilled).
# Writes to MODELS_MOUNT_PATH (default from caller, or ./models in repo).
# Source: https://huggingface.co/unsloth/Qwen3.5-27B-GGUF
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODELS_DIR="${MODELS_MOUNT_PATH:-${SCRIPT_DIR}/../models}"
HF_BASE="https://huggingface.co/unsloth/Qwen3.5-27B-GGUF/resolve/main"
FILE="Qwen3.5-27B-UD-Q4_K_XL.gguf"
OUT="${MODELS_DIR}/${FILE}"

if [[ -f "$OUT" ]]; then
  echo "[download-qwen3.5-27b-ud-q4_k_xl] Already present: $OUT"
  exit 0
fi

mkdir -p "$MODELS_DIR"
if ! touch "${MODELS_DIR}/.write-test" 2>/dev/null; then
  echo "[download-qwen3.5-27b-ud-q4_k_xl] ERROR: Cannot write to $MODELS_DIR." >&2
  echo "Fix permissions or set MODELS_MOUNT_PATH to a writable path." >&2
  exit 1
fi
rm -f "${MODELS_DIR}/.write-test"

echo "[download-qwen3.5-27b-ud-q4_k_xl] Downloading $FILE (~17 GB) to $MODELS_DIR ..."
curl -# -L -o "$OUT" "${HF_BASE}/${FILE}"
echo "[download-qwen3.5-27b-ud-q4_k_xl] Done: $OUT"