# Project Documentation

This folder documents `selfhosted-llm`, a Docker-based project that helps people run a private, ChatGPT-like assistant locally on their own machine.

The goal is practical: start the stack, open a browser, and chat with a local model through Open WebUI while Ollama handles model serving behind the scenes.

The stack supports optional environment variables for model, image tag, and host ports, while keeping beginner-friendly defaults.

## Contents

- [Overview](./overview.md): project goal, audience, components, and runtime flow.
- [Architecture](./architecture.md): services, ports, volumes, custom image, and internal communication.
- [Operations](./operations.md): how to start, stop, inspect logs, clean resources, and enable GPU support.
- [Troubleshooting](./troubleshooting.md): common issues and diagnostic steps.

## Recommended Reading

Start with [overview.md](./overview.md) to understand the project goal. Then read [architecture.md](./architecture.md) to understand how the containers connect to each other and which resources persist across runs.
