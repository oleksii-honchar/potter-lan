# llama-swap Service

Dynamic model switching for LLM inference. Automatically swaps between models based on demand.

## Overview

| Component | Details |
|-----------|---------|
| Purpose | Dynamic model switching |
| Port | 7860 |
| Backend | llama.cpp (integrated) |
| Model | Qwen3.5-27B-UD |

## Quick Start

```bash
# Start the service
./start.sh

# Stop the service
./stop.sh

# Restart the service
./restart.sh
```

## Requirements

- Docker and Docker Compose
- `potter-net` Docker network
- Model files in `../models/` directory

## Configuration

### Config File

llama-swap uses a YAML config file at `configs/config.yaml` to define models and their settings.

**Current Configuration:**

| Setting | Value |
|---------|-------|
| Model | Qwen3.5-27B-UD-Q4_K_XL |
| Context Size | 16384 tokens |
| GPU Layers | 33 (AMD Vulkan) |
| Temperature | 0.6 |
| Top-P | 0.95 |

### Config File Structure

```yaml
healthCheckTimeout: 60
logToStdout: "both"
logLevel: "info"

groups:
  always-on:
    swap: false
    members:
      - qwen3.5-27b-ud

models:
  qwen3.5-27b-ud:
    name: "Qwen3.5-27B-UD Q4_K_XL"
    cmd: >
      llama-server
      --port ${PORT}
      --host 0.0.0.0
      --model /models/Qwen3.5-27B-UD-Q4_K_XL.gguf
      -c 16384
      -ub 16384
      -ngl 33
      --no-mmap
      --mlock
      --temp 0.6
      --top-p 0.95
      --warmup
      --no-webui
    checkEndpoint: /health
    proxy: http://127.0.0.1:${PORT}
    ttl: 600
```

### Adding More Models

To add additional models:

1. Place model files in `../models/`
2. Add model entry to `configs/config.yaml`
3. Add model to appropriate group (always-on or swap group)
4. Restart the service

## API Endpoints

### Health Check

```bash
curl http://localhost:7860/health
```

### Model List

```bash
curl http://localhost:7860/v1/models
```

### Chat Completions

```bash
curl http://localhost:7860/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-27b",
    "messages": [
      {"role": "user", "content": "Hello!"}
    ]
  }'
```

## Model Management

llama-swap can automatically switch between multiple models. To add more models:

1. Place model files in `../models/`
2. Update `LLAMA_CPP_ARGS` with model-specific settings
3. Add model name to `MODELS` environment variable

## Architecture

```
Client → llama-swap (port 7860) → llama.cpp (embedded)
                                ↓
                         Model Files (/models)
```

## Troubleshooting

### Model Not Found

Verify the model file exists:

```bash
ls -lh ../models/Qwen3.5-27B-UD-Q4_K_XL.gguf
```

### Container Won't Start

Check logs:

```bash
docker logs llama-swap
```

### GPU Not Utilized

Verify `--n-gpu-layers` is set correctly for your GPU.

## File Structure

```
llama-swap/
├── docker-compose.yaml
├── start.sh
├── stop.sh
├── restart.sh
└── llama-swap.md
```

## References

- [llama-swap GitHub](https://github.com/mostlygeek/llama-swap)