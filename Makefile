.PHONY: build test preview docker-up docker-down

build:
	@mkdir -p bin
	go build -o bin/axiloom-spec-sync ./tools/spec-sync

test:
	go test -race -count=1 ./...

preview:
	python3 -m http.server -d site 8090

docker-up:
	docker compose up -d --build

docker-down:
	docker compose down
