#!/bin/bash
set -e

echo "==> Stopping all services..."
docker compose down

read -p "Remove volumes? [y/N] " CONFIRM
if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
  docker compose down -v
  echo "Volumes removed."
fi

read -p "Remove built images? [y/N] " CONFIRM_IMG
if [[ "$CONFIRM_IMG" =~ ^[Yy]$ ]]; then
  docker compose down --rmi local
  echo "Images removed."
fi

echo "==> Done."