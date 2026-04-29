# Overview

## Purpose

The `selfhosted-llm` project helps people run a private, ChatGPT-like assistant locally on their own machine.

It is designed as a simple self-hosted LLM starter stack. You do not need to manually wire together model serving, a web UI, ports, or Docker volumes. The repository already connects the pieces:

- **Ollama** to serve and manage language models locally.
- **Open WebUI** to provide a web chat interface connected to Ollama.
- **Docker Compose** to orchestrate the containers and simplify operations.

When the stack starts, the Ollama container runs a local model server on port `11434` and automatically attempts to download the `phi3:mini` model. Open WebUI is available at `http://localhost:3000` and gives users a browser-based chat experience similar to hosted AI assistants, but backed by a model running on the local machine.

## Target Audience

This project is useful for people who want to:

- Run a local "GPT" without depending on a hosted chat service.
- Use a friendly web interface instead of only terminal commands.
- Keep model files, Ollama data, and Open WebUI data in persistent Docker volumes.
- Learn how a basic self-hosted LLM stack is assembled.
- Extend a simple base for experiments with other models, GPU support, or local automation.

## What Users Get

After startup, users get:

- A web chat interface at `http://localhost:3000`.
- A local Ollama API at `http://localhost:11434`.
- A default model, `phi3:mini`, downloaded on first startup.
- Persistent model storage through the `ollama` Docker volume.
- Persistent Open WebUI storage through the `open-webui` Docker volume.
- A foundation that can be adapted to other Ollama models.

## Repository Components

| File | Purpose |
| --- | --- |
| `compose.yml` | Defines the `ollama` and `openwebui` services, ports, volumes, healthcheck, and environment variables. |
| `Dockerfile` | Builds a custom image based on `ollama/ollama:latest` and adds an entrypoint that starts Ollama and downloads `phi3:mini`. |
| `Makefile` | Shortcuts to start, stop, inspect logs, and clean Docker resources. |
| `.dockerignore` | Removes unnecessary files from the Docker build context. |
| `README.md` | Initial project documentation. |
| `LICENSE` | Project license terms. |

## Main Flow

1. The user runs `docker compose up -d --build` or `make up`.
2. Compose builds the `custom-ollama:latest` image from the `Dockerfile`.
3. The `ollama` container starts the Ollama server.
4. The entrypoint waits for Ollama to respond and pulls `${OLLAMA_MODEL:-phi3:mini}`.
5. The `openwebui` container starts after Ollama is healthy and publishes port `3000` by default.
6. Open WebUI uses `OLLAMA_BASE_URL=http://ollama:11434` to access Ollama inside the Docker network.

## Local Endpoints

| Service | Local URL | Notes |
| --- | --- | --- |
| Open WebUI | `http://localhost:3000` | Main browser interface. |
| Ollama API | `http://localhost:11434` | API exposed locally by the Ollama container. |
