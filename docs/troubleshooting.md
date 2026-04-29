# Troubleshooting

Use this guide when the local GPT-like stack starts incorrectly, the web UI cannot reach Ollama, or models do not appear as expected.

## Open WebUI Does Not Open at `localhost:3000`

Check whether the container is running:

```sh
docker compose ps
```

Inspect the logs:

```sh
docker compose logs -f openwebui
```

Possible causes:

- Port `3000` is already used by another process.
- The `ghcr.io/open-webui/open-webui:${OPEN_WEBUI_TAG:-main}` image is still downloading.
- The container restarted because of a configuration error.

## Open WebUI Opens but Does Not List Models

Confirm that Ollama is responding:

```sh
curl http://localhost:11434/api/tags
```

Inspect Ollama logs:

```sh
docker compose logs -f ollama
```

Possible causes:

- The `phi3:mini` model is still downloading.
- The download failed because of internet, DNS, or disk space issues.
- The Ollama container has not finished initializing.

## Model Needs to Be Downloaded Again

This happens when the Docker volumes are removed. The project mounts:

```text
ollama:/root/.ollama
open-webui:/app/backend/data
```

Commands like these remove volumes:

```sh
docker compose down --volumes
make reset
```

To preserve models, use:

```sh
docker compose down --remove-orphans
```

## `make` Does Not Work on Windows

If a message says that `make` is not recognized, use the direct commands:

```sh
docker compose up -d --build
docker compose down
docker compose logs -f
```

Another option is to install `make` through a tool such as Chocolatey, Scoop, MSYS2, or WSL.

## Error When Viewing Logs Through the Makefile

Use the Makefile log targets:

```sh
make logs
make logs-ollama
make logs-webui
```

Or use Docker Compose directly:

```sh
docker compose logs --tail 200 ollama
```

## Port `11434` Is Already in Use

If another Ollama process is already running on the host, port `11434` may be unavailable.

Options:

- Stop the local process using the port.
- Change the mapping in `compose.yml`, for example `11435:11434`.
- Keep only internal access through Open WebUI if you do not need to call the API from the host.

## GPU Is Not Being Used

Check:

- NVIDIA driver installed on the host.
- NVIDIA Container Toolkit installed.
- GPU block uncommented in `compose.yml`.
- Docker can see the GPU.

A common host test is:

```sh
docker run --rm --gpus all nvidia/cuda:12.0.0-base-ubuntu22.04 nvidia-smi
```

If this test fails, the issue is in the host Docker/NVIDIA configuration, not in Open WebUI.
