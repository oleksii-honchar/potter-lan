# Open WebUI Service

Chat interface for LLMs. Connects to lite-llm backend.

## Overview

| Component | Details |
|-----------|---------|
| Purpose | Chat interface |
| Port | 3000 |
| Backend | lite-llm (port 4000) |
| Auth | Enabled |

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
- lite-llm service running

## Configuration

### Environment Variables

| Variable | Value | Purpose |
|----------|-------|---------|
| `WEBUI_NAME` | Open WebUI | Display name |
| `WEBUI_BASEURL` | http://localhost:3000 | Base URL |
| `OLLAMA_BASE_URL` | http://lite-llm:4000 | Backend URL |
| `WEBUI_AUTH` | true | Enable authentication |

### Initial Setup

1. Start lite-llm first: `../lite-llm/start.sh`
2. Start Open WebUI: `./start.sh`
3. Access at http://localhost:3000
4. Create admin account on first login

## Features

- Chat interface with model selection
- Conversation history
- Model configuration per chat
- File upload support
- API access

## Architecture

```
Browser → Open WebUI (port 3000) → lite-llm (port 4000)
```

## Troubleshooting

### Backend Not Connected

Verify lite-llm is running:

```bash
curl http://lite-llm:4000/api/tags
```

### Container Won't Start

Check logs:

```bash
docker logs open-webui
```

### Authentication Issues

Reset by removing volume:

```bash
docker-compose down -v
docker-compose up -d
```

## File Structure

```
open-webui/
├── docker-compose.yaml
├── start.sh
├── stop.sh
├── restart.sh
└── open-webui.md
```

## References

- [Open WebUI GitHub](https://github.com/open-webui/open-webui)
- [Documentation](https://docs.openwebui.com/)