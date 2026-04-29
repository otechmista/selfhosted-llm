# Architecture

This project is intentionally small: one service runs the local model server, and another service provides the web chat interface. Together they create a local "GPT-like" experience that runs on the user's machine.

## Stack Diagram

```mermaid
flowchart LR
    User["Local browser user"] --> Web["Open WebUI chat\nlocalhost:3000 -> container:8080"]
    Web -->|OLLAMA_BASE_URL=http://ollama:11434| Ollama["Ollama\nlocalhost:11434 -> container:11434"]
    Ollama --> OllamaVolume["Docker volume\nselfhosted-llm_ollama\n/root/.ollama"]
    Web --> WebuiVolume["Docker volume\nselfhosted-llm_open-webui\n/app/backend/data"]
```

## `ollama` Service

The `ollama` service is the local model server. It is defined in `compose.yml` and uses a locally built image:

- **Final image:** `custom-ollama:latest`
- **Base image:** `ollama/ollama:latest`
- **Published port:** `${OLLAMA_PORT:-11434}:11434`
- **Volume:** `ollama:/root/.ollama`
- **Default model:** `${OLLAMA_MODEL:-phi3:mini}`
- **Restart policy:** `unless-stopped`
- **Healthcheck:** `ollama ps`

The `ollama` volume preserves downloaded models and internal Ollama data across container restarts.

## Custom Entrypoint

The `Dockerfile` creates the `/usr/local/bin/entrypoint.sh` script. This script:

1. Starts `ollama serve` in the background.
2. Waits until `ollama ps` responds.
3. Runs `ollama pull "${OLLAMA_MODEL:-phi3:mini}"`.
4. Keeps the server process running with `wait`.

The model pull is non-fatal. If the download fails, the container keeps running and prints a warning so beginners can retry later without losing the web stack.

## `openwebui` Service

The `openwebui` service is the browser interface users interact with. It uses an image published to GitHub Container Registry:

- **Image:** `ghcr.io/open-webui/open-webui:${OPEN_WEBUI_TAG:-main}`
- **Published port:** `${OPEN_WEBUI_PORT:-3000}:8080`
- **Volume:** `open-webui:/app/backend/data`
- **Dependency:** starts after the `ollama` service is healthy
- **Variable:** `OLLAMA_BASE_URL=http://ollama:11434`
- **Restart policy:** `unless-stopped`

The `ollama` hostname used in `OLLAMA_BASE_URL` works because Docker Compose creates an internal network and registers each service by name.

## Docker Network

When Compose starts the stack, it creates a default network named `selfhosted-llm_default`. Inside this network:

- `openwebui` can access `http://ollama:11434`.
- `ollama` does not need to know the host machine's `localhost` to serve Open WebUI.
- The host accesses services only through published ports, such as `localhost:3000` and `localhost:11434`.

## Persistence

The project uses two named volumes:

- `ollama:/root/.ollama` stores downloaded models plus Ollama metadata and cache.
- `open-webui:/app/backend/data` stores Open WebUI application data.

If these volumes are removed, models and UI data need to be recreated.

## GPU Support

The `compose.yml` file already contains a commented block for NVIDIA GPU usage:

- `NVIDIA_VISIBLE_DEVICES=all`
- `NVIDIA_DRIVER_CAPABILITIES=compute,utility`
- Device reservation with `driver: nvidia`

To use GPU acceleration, the host must have compatible NVIDIA drivers and NVIDIA Container Toolkit installed.
