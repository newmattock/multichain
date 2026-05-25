#!/usr/bin/env bash
set -euo pipefail

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git submodule update --init --recursive
fi

source ./infra/.env
docker-compose -f ./infra/docker-compose.yaml up --build -d
trap 'docker-compose -f ./infra/docker-compose.yaml down' EXIT
echo "Waiting for multichain to boot..."
sleep 30
go test -v ./...
echo "Done!"
