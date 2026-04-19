#!/bin/bash
set -e

echo "==> Checking prerequisites..."
command -v docker >/dev/null 2>&1 || { echo "Docker not installed. Aborting."; exit 1; }
command -v docker compose >/dev/null 2>&1 || { echo "Docker Compose v2 not installed. Aborting."; exit 1; }

echo "==> Checking .env..."
if [ ! -f .env ]; then
  cp .env.example .env
  echo ".env created from .env.example. Edit it and re-run."
  exit 1
fi

echo "==> Building images..."
docker compose build --no-cache

echo "==> Starting services..."
docker compose up -d

echo "==> Waiting for health checks..."
sleep 10

docker compose ps

echo ""
echo "  Web App:    http://localhost:8080"
echo "  Grafana:    http://localhost:3000"
echo "  Prometheus: http://localhost:9090"
echo "  cAdvisor:   http://localhost:8081"