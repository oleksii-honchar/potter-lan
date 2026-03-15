#!/bin/bash
# Stop llama-swap service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Stopping llama-swap..."

docker-compose down

echo "✓ llama-swap stopped"