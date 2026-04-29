# Operations

This guide covers the day-to-day commands for running the local GPT-like stack.

## Prerequisites

- Docker installed.
- Docker Compose installed.
- Internet access for the first image downloads and the `phi3:mini` model download.
- Optionally, `make` installed to use the `Makefile` shortcuts.

On Windows, `make` may not be available by default. In that case, use the `docker compose` commands directly.

## Start the Services

With Make:

```sh
make up
```

Without Make:

```sh
docker compose up -d --build
```

After startup, open the local chat interface:

```text
http://localhost:3000
```

## Check Containers

```sh
docker compose ps
```

You can also test the local Ollama API:

```sh
curl http://localhost:11434/api/tags
```

## Inspect Logs

Logs for all services:

```sh
docker compose logs -f
```

Ollama logs:

```sh
docker compose logs -f ollama
```

Open WebUI logs:

```sh
docker compose logs -f openwebui
```

## Stop the Services

With Make:

```sh
make down
```

Without Make:

```sh
docker compose down --remove-orphans
```

This stops containers while preserving downloaded models and Open WebUI data.

To stop and remove volumes intentionally:

```sh
make reset
```

## Clean Docker Resources

With Make:

```sh
make clean
```

Without Make:

```sh
docker system prune -f
```

This command removes unused Docker resources. Use it carefully because it can affect other Docker projects on the machine.

## Configuration

The stack works without a `.env` file, but these optional environment variables are supported:

| Variable | Default | Purpose |
| --- | --- | --- |
| `OLLAMA_MODEL` | `phi3:mini` | Model pulled automatically when Ollama starts. |
| `OPEN_WEBUI_TAG` | `main` | Open WebUI image tag. |
| `OLLAMA_PORT` | `11434` | Host port for the Ollama API. |
| `OPEN_WEBUI_PORT` | `3000` | Host port for the Open WebUI chat interface. |

Example:

```sh
OLLAMA_MODEL=llama3.2:3b OPEN_WEBUI_PORT=8080 docker compose up -d --build
```

## Change the Initial Model

The initial local model is controlled by `OLLAMA_MODEL`:

```sh
OLLAMA_MODEL=llama3.2:3b docker compose up -d --build
```

If the stack is already running, pull another model with Make:

```sh
make pull-model OLLAMA_MODEL=llama3.2:3b
```

Or directly with Docker Compose:

```sh
docker compose exec ollama ollama pull llama3.2:3b
```

## Enable NVIDIA GPU

1. Install NVIDIA Container Toolkit on the host.
2. Uncomment the NVIDIA-related environment entries and `deploy.resources.reservations.devices` block for the `ollama` service in `compose.yml`.
3. Recreate the containers:

```sh
docker compose down
docker compose up -d --build
```

4. Check the Ollama logs:

```sh
docker compose logs -f ollama
```
