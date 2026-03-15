# llama.cpp Service

AMD GPU-optimized llama.cpp service running Qwen3.5-27B UD-Q4_K_XL model with Vulkan backend.

## Overview

| Component | Details |
|-----------|---------|
| Model | Qwen3.5-27B UD-Q4_K_XL (GGUF) |
| Backend | Vulkan (AMD RX 7600 XT) |
| Port | 8010 |
| Context Size | 16384 tokens |
| GPU Layers | 33 (full offload) |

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
- AMD GPU with Vulkan support (RX 7600 XT or similar)
- 16GB VRAM minimum
- `potter-net` Docker network
- Model files in `../models/`:
  - `Qwen3.5-27B-UD-Q4_K_XL.gguf`
  - `mmproj-F16.gguf`

## Configuration

### Sampling Parameters (Server Defaults)

| Parameter | Value | Description |
|-----------|-------|-------------|
| `temp` | 0.6 | Temperature for randomness |
| `top_p` | 0.95 | Nucleus sampling threshold |
| `top_k` | 20 | Top-K sampling limit |
| `min_p` | 0.0 | Minimum probability threshold |

These can be overridden per-request in the chat/completions body.

### Environment Variables

| Variable | Value | Purpose |
|----------|-------|---------|
| `LLAMA_ARG_THREADS` | 4 | CPU threads |
| `LLAMA_ARG_THREADS_BATCH` | 4 | Batch processing threads |
| `LLAMA_ARG_N_PARALLEL` | 2 | Parallel requests |
| `LLAMA_CPP_USE_VULKAN` | 1 | Enable Vulkan backend |
| `VULKAN_DEVICE_INDEX` | 0 | GPU device index |

## API Endpoints

### Health Check

```bash
curl http://localhost:8010/health
```

### Chat Completions (OpenAI-compatible)

```bash
curl http://localhost:8010/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-27b",
    "messages": [
      {"role": "user", "content": "Hello!"}
    ],
    "temperature": 0.6,
    "top_p": 0.95
  }'
```

### Text Completions

```bash
curl http://localhost:8010/v1/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-27b",
    "prompt": "Once upon a time",
    "max_tokens": 100
  }'
```

## Troubleshooting

### GPU Not Detected

Check Vulkan device access:

```bash
# List Vulkan devices
vulkaninfo | grep "deviceName"

# Check /dev/dri permissions
ls -la /dev/dri/

# Add user to video group (if needed)
sudo usermod -aG video $USER
```

### Model Loading Fails

Verify model files exist:

```bash
ls -lh ../models/Qwen3.5-27B-UD-Q4_K_XL.gguf
ls -lh ../models/mmproj-F16.gguf
```

### Container Won't Start

Check logs:

```bash
docker logs llamacpp-qwen35-27b
```

### Poor Performance

Verify GPU offload is working:

```bash
# Check container logs for GPU initialization
docker logs llamacpp-qwen35-27b | grep -i vulkan
```

## Build Information

The Dockerfile builds llama.cpp from source with Vulkan support:

- Base: Ubuntu 22.04
- Vulkan drivers: mesa-vulkan-drivers
- Build flags: `GGML_VULKAN=ON`, `GGML_CUDA=OFF`

To rebuild the image:

```bash
docker-compose -f docker-compose/qwen3_5-27b.ud-q4_k_xl-latest.yaml build --no-cache
```

## File Structure

```
llama.cpp/
├── docker-compose/
│   └── qwen3_5-27b.ud-q4_k_xl-latest.yaml
├── docker-files/
│   └── Dockerfile.latest-llama-vulkan
├── start.sh
├── stop.sh
├── restart.sh
└── llama.cpp.md
```

## References

- [llama.cpp GitHub](https://github.com/ggml-org/llama.cpp)
- [Unsloth Qwen3.5 Guide](https://github.com/unslothai/unsloth)
- [Vulkan GPU Programming](https://vulkan.gpu.org/)