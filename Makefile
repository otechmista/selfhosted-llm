build:
	docker-compose build
up:
	docker-compose up -d
down:
	docker-compose down --volumes --remove-orphans
logs:
	docker-compose logs -f
clean:
	docker system prune -a --volumes -f
