# Selfhosted LLM

Run your own local, ChatGPT-like assistant on your machine using [Ollama](https://ollama.com/) and [Open WebUI](https://github.com/open-webui/open-webui).

This repository is meant to help people quickly spin up a private local LLM environment with Docker. It gives you a web chat interface, a local Ollama API, persistent model storage, and an optional path for NVIDIA GPU acceleration.

## What This Project Provides

- A ready-to-run Docker Compose stack for a local LLM.
- Ollama configured to serve models from your own machine.
- Open WebUI configured as the browser-based chat interface.
- Automatic first-start download of the `phi3:mini` model.
- Persistent Ollama and Open WebUI storage through Docker volumes.
- Optional NVIDIA GPU configuration comments in `compose.yml`.

## How It Works

The stack runs two containers:

- **Ollama** exposes a local model server on `http://localhost:11434`.
- **Open WebUI** exposes a chat interface on `http://localhost:3000`.

Open WebUI talks to Ollama through Docker's internal network using `http://ollama:11434`.

## Requirements

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)
- Internet access for the first image and model downloads

Optional:

- `make`, if you want to use the Makefile shortcuts.
- NVIDIA drivers and [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html), if you want GPU acceleration.

## Quick Start

Clone the repository:

```sh
git clone https://github.com/otechmista/selfhosted-llm.git
cd selfhosted-llm
```

Start the stack:

```sh
docker compose up -d --build
```

Or, if you have `make` installed:

```sh
make up
```

Open the local web interface:

```text
http://localhost:3000
```

The `phi3:mini` model is downloaded automatically when the Ollama container starts for the first time.

## Useful Commands

Start the stack:

```sh
docker compose up -d --build
```

Stop the stack without deleting downloaded models:

```sh
docker compose down
```

Stop the stack and remove downloaded models plus Open WebUI data:

```sh
docker compose down --volumes --remove-orphans
```

View logs:

```sh
docker compose logs -f
```

View Ollama logs only:

```sh
docker compose logs -f ollama
```

List downloaded models:

```sh
curl http://localhost:11434/api/tags
```

If you use Make, the most common shortcuts are:

```sh
make up
make ps
make logs
make logs-ollama
make logs-webui
make down
```

To intentionally remove volumes and reset local data:

```sh
make reset
```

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

## Changing the Default Model

The default model can be changed with `OLLAMA_MODEL`:

```sh
OLLAMA_MODEL=llama3.2:3b docker compose up -d --build
```

If the stack is already running, you can pull a model manually:

```sh
make pull-model OLLAMA_MODEL=llama3.2:3b
```

## NVIDIA GPU Support

To enable NVIDIA GPU acceleration:

1. Install NVIDIA drivers on the host.
2. Install NVIDIA Container Toolkit.
3. Uncomment the GPU-related block in `compose.yml`.
4. Recreate the stack:

```sh
docker compose down
docker compose up -d --build
```

GPU support depends on your hardware, drivers, Docker installation, and operating system.

## Documentation

More detailed documentation is available in [docs](./docs):

- [Overview](./docs/overview.md)
- [Architecture](./docs/architecture.md)
- [Operations](./docs/operations.md)
- [Troubleshooting](./docs/troubleshooting.md)

## References

- [Ollama](https://ollama.com/)
- [Open WebUI](https://github.com/open-webui/open-webui)
- [Docker](https://www.docker.com/)
- [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)

## License

This project is licensed under the terms described in [LICENSE](./LICENSE).
