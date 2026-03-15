#!/bin/bash
# Start llama.cpp service with Qwen3.5-27B UD-Q4_K_XL model

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting llama.cpp (Qwen3.5-27B UD-Q4_K_XL)..."

# Check if potter-net network exists
if ! docker network ls --format '{{.Name}}' | grep -q '^potter-net$'; then
    echo "Creating potter-net network..."
    docker network create potter-net
fi

# Start the service
docker-compose -f docker-compose/qwen3_5-27b.ud-q4_k_xl-latest.yaml up -d --build

echo "Waiting for llama.cpp to be healthy..."
sleep 5

# Check health
for i in {1..30}; do
    if curl -sf http://localhost:8010/health > /dev/null 2>&1; then
        echo "✓ llama.cpp is healthy and ready!"
        exit 0
    fi
    echo "  Waiting... ($i/30)"
    sleep 5
done

echo "✗ llama.cpp did not become healthy in time"
echo "Check logs with: docker logs llamacpp-qwen35-27b"
exit 1