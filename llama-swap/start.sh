#!/bin/bash
# Start llama-swap service with model loading (Qwen3.5-27B-UD for AMD GPU)
# Uses ensure-models.sh to download models if missing, then starts docker compose.

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "------ Starting llama-swap (Qwen3.5-27B-UD for AMD GPU)"

# Ensure all required models exist (download if missing); exports MODELS_MOUNT_PATH for compose
. "${SCRIPT_DIR}/scripts/ensure-models.sh"

# Check if potter-net network exists
if ! docker network ls --format '{{.Name}}' | grep -q '^potter-net$'; then
    echo "Creating potter-net network..."
    docker network create potter-net
fi

# Start the service
docker-compose up -d

echo "Waiting for llama-swap to be healthy..."
sleep 5

# Check health
for i in {1..30}; do
    if curl -sf http://localhost:7860/health > /dev/null 2>&1; then
        echo "✓ llama-swap is healthy and ready!"
        echo "------ Done. API: http://localhost:7860/v1"
        exit 0
    fi
    echo "  Waiting... ($i/30)"
    sleep 5
done

echo "✗ llama-swap did not become healthy in time"
echo "Check logs with: docker logs llama-swap"
exit 1