#!/bin/bash
# Stop all Potter LLM services

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Stopping Potter LLM Services..."

./open-webui/stop.sh
# ./lite-llm/stop.sh
# ./llama.cpp/stop.sh
./llama-swap/stop.sh

echo "All Potter services stopped"