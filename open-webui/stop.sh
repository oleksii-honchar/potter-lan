#!/bin/bash
# Stop Open WebUI service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Stopping Open WebUI..."

docker-compose down

echo "✓ Open WebUI stopped"