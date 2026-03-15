#!/bin/bash
# Start lite-llm service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting lite-llm..."

# Check if potter-net network exists
if ! docker network ls --format '{{.Name}}' | grep -q '^potter-net$'; then
    echo "Creating potter-net network..."
    docker network create potter-net
fi

# Start the service
docker-compose up -d

echo "Waiting for lite-llm to be healthy..."
sleep 5

# Check health
for i in {1..30}; do
    if curl -sf http://localhost:4000/health > /dev/null 2>&1; then
        echo "✓ lite-llm is healthy and ready!"
        exit 0
    fi
    echo "  Waiting... ($i/30)"
    sleep 5
done

echo "✗ lite-llm did not become healthy in time"
echo "Check logs with: docker logs lite-llm"
exit 1