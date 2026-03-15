#!/bin/bash
# Restart llama-swap service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Restarting llama-swap..."

./stop.sh
./start.sh