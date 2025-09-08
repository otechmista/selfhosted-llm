up:
	docker-compose up -d
down:
	docker-compose down --volumes --remove-orphans
clean:
	docker system prune -a --volumes -f
