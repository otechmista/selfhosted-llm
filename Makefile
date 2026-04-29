.PHONY: up down reset ps logs logs-ollama logs-webui pull-model clean

OLLAMA_MODEL ?= phi3:mini

up:
	docker compose up -d --build

down:
	docker compose down --remove-orphans

reset:
	docker compose down --volumes --remove-orphans

ps:
	docker compose ps

logs:
	docker compose logs -f

logs-ollama:
	docker compose logs -f ollama

logs-webui:
	docker compose logs -f openwebui

pull-model:
	docker compose exec ollama ollama pull $(OLLAMA_MODEL)

clean:
	docker system prune -f
