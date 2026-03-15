#!/bin/bash
# Stop lite-llm service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Stopping lite-llm..."

docker-compose down

echo "✓ lite-llm stopped"