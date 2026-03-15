# Potter LLM

Local LLM stack optimized for AMD GPUs using Vulkan acceleration.

## Overview

| Component | Purpose | Port |
|-----------|---------|------|
| lite-llm | Ollama-compatible API server | 4000 |
| open-webui | Chat interface | 3000 |
| llama-swap | Multi-model switching (optional) | 5000 |

## Quick Start

```bash
# Start all services
./start.sh

# Stop all services
./stop.sh
```

## Services

### lite-llm

Ollama-compatible API server with AMD GPU support via Vulkan.

```bash
./lite-llm/start.sh
./lite-llm/stop.sh
./lite-llm/restart.sh
```

### open-webui

Chat interface connecting to lite-llm backend.

```bash
./open-webui/start.sh
./open-webui/stop.sh
./open-webui/restart.sh
```

### llama-swap (optional)

Multi-model switcher for running multiple models simultaneously.

```bash
./llama-swap/start.sh
./llama-swap/stop.sh
./llama-swap/restart.sh
```

## Configuration

### Environment Variables

Edit `.env` file:

```bash
# lite-llm configuration
LITE_LLM_MODEL=models/qwen3.5-0.6b.q4_0.gguf
LITE_LLM_CONTEXT_SIZE=4096
LITE_LLM_NUM_THREAD=4
```

### Model Files

Place models in `models/` directory:

```
models/
├── qwen3.5-0.6b.q4_0.gguf
└── ...
```

## Architecture

```
Browser → Open WebUI (3000) → lite-llm (4000) → AMD GPU (Vulkan)
```

## AMD GPU Requirements

- AMD GPU with Vulkan support
- Vulkan drivers installed
- Models in GGUF format with `ggml-vulkan` support

## Model Recommendations

### Small Models (4-8 GB RAM)

| Model | Size | RAM | Use Case |
|-------|------|-----|----------|
| Qwen2.5-0.5B | ~300 MB | 2 GB | Fast responses |
| Qwen2.5-1.5B | ~1 GB | 4 GB | General tasks |
| Phi-2-2.7B | ~1.8 GB | 6 GB | Better quality |

### Medium Models (8-16 GB RAM)

| Model | Size | RAM | Use Case |
|-------|------|-----|----------|
| Llama-3.1-3B | ~2 GB | 8 GB | Balanced |
| Qwen2.5-3B | ~2 GB | 8 GB | Good quality |
| Mistral-7B | ~4.5 GB | 12 GB | High quality |

### Large Models (16+ GB RAM)

| Model | Size | RAM | Use Case |
|-------|------|-----|----------|
| Llama-3.1-8B | ~5 GB | 16 GB | Best quality |
| Qwen2.5-7B | ~5 GB | 16 GB | Best quality |

## Download Models

```bash
# Using ollama (then convert to GGUF)
ollama pull qwen2.5:0.5b

# Download GGUF directly from HuggingFace
# Visit: https://huggingface.co/models?search=gguf
```

## Troubleshooting

### AMD GPU Not Detected

Check Vulkan support:

```bash
vulkaninfo | grep "deviceName"
```

### Model Won't Load

Verify model path in `.env`:

```bash
ls -lh models/
```

### Service Won't Start

Check Docker network:

```bash
docker network ls | grep potter-net
```

## File Structure

```
potter-lan/
├── .env
├── README.md
├── start.sh
├── stop.sh
├── lite-llm/
│   ├── docker-compose.yaml
│   ├── start.sh
│   ├── stop.sh
│   ├── restart.sh
│   └── lite-llm.md
├── open-webui/
│   ├── docker-compose.yaml
│   ├── start.sh
│   ├── stop.sh
│   ├── restart.sh
│   └── open-webui.md
├── llama-swap/
│   ├── docker-compose.yaml
│   ├── start.sh
│   ├── stop.sh
│   ├── restart.sh
│   ├── llama-swap.md
│   └── configs/
│       └── config.yaml
└── models/
    └── (your model files)
```

## References

- [lite-llm GitHub](https://github.com/abacusai/lite-llm)
- [Open WebUI](https://github.com/open-webui/open-webui)
- [llama-swap](https://github.com/mostlygeek/llama-swap)
- [HuggingFace GGUF Models](https://huggingface.co/models?search=gguf)