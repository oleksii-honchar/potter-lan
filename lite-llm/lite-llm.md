# lite-llm Service

Lightweight LLM proxy/router that connects to the llama.cpp backend.

## Overview

| Component | Details |
|-----------|---------|
| Purpose | LLM proxy/router |
| Port | 4000 |
| Backend | llama.cpp (Qwen3.5-27B) |
| Backend URL | http://llamacpp-qwen35-27b:8010 |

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
- llama.cpp service running on port 8010

## Configuration

### Environment Variables

| Variable | Value | Purpose |
|----------|-------|---------|
| `LLM_BACKENDS` | llama-cpp | Enable llama.cpp backend |
| `LLM_BACKENDS_LLAMA_CPP_URL` | http://llamacpp-qwen35-27b:8010 | Backend URL |
| `LLM_BACKENDS_LLAMA_CPP_NAME` | qwen3.5-27b | Model name |

## API Endpoints

### Health Check

```bash
curl http://localhost:4000/health
```

### Chat Completions (OpenAI-compatible)

```bash
curl http://localhost:4000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen3.5-27b",
    "messages": [
      {"role": "user", "content": "Hello!"}
    ]
  }'
```

## Architecture

```
Client → lite-llm (port 4000) → llama.cpp (port 8010)
```

lite-llm acts as a proxy, routing requests to the llama.cpp backend.

## Troubleshooting

### Backend Not Reachable

Verify llama.cpp is running:

```bash
curl http://localhost:8010/health
```

### Container Won't Start

Check logs:

```bash
docker logs lite-llm
```

## File Structure

```
lite-llm/
├── docker-compose.yaml
├── start.sh
├── stop.sh
├── restart.sh
└── lite-llm.md
```

## References

- [lite-llm GitHub](https://github.com/lite-llm/lite-llm)