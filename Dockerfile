# -----------------------------------------------
# Paxeer Wallet System - Dockerfile
# -----------------------------------------------

FROM golang:1.22-alpine AS builder
LABEL stage=builder
RUN apk add --no-cache git build-base

WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN go build -o paxeer-wallet ./cmd/main.go

# --- Production stage ---
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata
WORKDIR /app

COPY --from=builder /app/paxeer-wallet /usr/local/bin/paxeer-wallet
COPY configs/config.yaml /app/config.yaml

EXPOSE 8080
ENTRYPOINT ["paxeer-wallet"]
