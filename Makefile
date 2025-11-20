# =====================================================
# Makefile for Paxeer Wallet System
# Author: Code GPT 🧠
# =====================================================

APP_NAME = paxeer-wallet
BUILD_DIR = ./bin

GO_FILES = $(shell find . -name '*.go' -not -path "./vendor/*")

# --- Targets ---
.PHONY: all build run clean test docker-up docker-down lint

all: build

build:
	@echo "⚙️  Building $(APP_NAME)..."
	@mkdir -p $(BUILD_DIR)
	@go build -o $(BUILD_DIR)/$(APP_NAME) ./cmd/main.go

run:
	@echo "🚀 Running $(APP_NAME)..."
	@go run ./cmd/main.go

test:
	@echo "🧪 Running tests..."
	@go test ./... -v

lint:
	@echo "🔍 Linting..."
	@golangci-lint run || true

clean:
	@echo "🧹 Cleaning build artifacts..."
	@rm -rf $(BUILD_DIR)

docker-up:
	@echo "🐋 Starting local dev environment..."
	@docker-compose up -d --build

docker-down:
	@echo "🧯 Stopping containers..."
	@docker-compose down

docker-logs:
	@docker-compose logs -f wallet-api

fmt:
	@echo "🎨 Formatting code..."
	@go fmt ./...

deploy:
	@echo "🚀 Deploying to production..."
	@docker build -t paxeer-wallet:latest .
