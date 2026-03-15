#!/bin/bash
# Start all Potter LLM services

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting Potter LLM Services..."

# ./lite-llm/start.sh
# ./llama.cpp/start.sh
./open-webui/start.sh
./llama-swap/start.sh

echo "All Potter services started"
echo "Access points:"
echo "  → Open WebUI: http://localhost:3000"
echo "  → lite-llm API: http://localhost:4000"