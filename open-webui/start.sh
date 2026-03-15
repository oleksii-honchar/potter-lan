#!/bin/bash
# Start Open WebUI service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting Open WebUI..."

docker-compose up -d

echo "✓ Open WebUI started"
echo "  → http://localhost:3000"