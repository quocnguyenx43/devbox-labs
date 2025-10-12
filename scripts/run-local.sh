#!/bin/bash
# Run with local mounts
# Usage: ./scripts/run-local.sh [base|k8s|terraform|codespace]

FLAVOR=${1:-base}

echo "🚀 Starting DevBox flavor: ${FLAVOR}"
docker compose -f compose/docker-compose.${FLAVOR}.yml up -dc
