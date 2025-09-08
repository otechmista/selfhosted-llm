up:
	docker-compose up -d --build
down:
	docker-compose down --volumes --remove-orphans
logs:
    docker log -n 200 ollama
clean:
	docker system prune -a --volumes -f
