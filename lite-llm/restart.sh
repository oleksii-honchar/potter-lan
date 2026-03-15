#!/bin/bash
# Restart lite-llm service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Restarting lite-llm..."

./stop.sh
./start.sh