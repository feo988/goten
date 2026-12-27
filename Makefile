.PHONY: db-up db-down db-logs run build tidy

# Поднять PostgreSQL в фоне
dbup:
	docker compose up -d

# Остановить и убрать контейнер (данные в томе остаются)
dbdown:
	docker compose down

# Смотреть логи базы
dblogs:
	docker compose logs -f postgres

# Запустить сервер
run:
	go run ./cmd/app

# Собрать бинарник
build:
	go build -o bin/app ./cmd/app

# Причесать зависимости
tidy:
	go mod tidy
