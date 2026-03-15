#!/bin/bash
# Stop llama.cpp service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Stopping llama.cpp..."

docker-compose -f docker-compose/qwen3_5-27b.ud-q4_k_xl-latest.yaml down

echo "✓ llama.cpp stopped"