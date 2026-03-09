#!/usr/bin/env bash

set -e

CONTAINER_NAME="babymetry-postgres"
DB_NAME="babymetry"
DB_USER="babymetry"
DB_PASSWORD="babymetry"
DB_PORT="5432"
POSTGRES_VERSION="16"

# Stop and remove existing container if it exists
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
  echo "Removing existing container: ${CONTAINER_NAME}"
  docker rm -f "${CONTAINER_NAME}"
fi

echo "Starting PostgreSQL container: ${CONTAINER_NAME}"
docker run -d \
  --name "${CONTAINER_NAME}" \
  -e POSTGRES_DB="${DB_NAME}" \
  -e POSTGRES_USER="${DB_USER}" \
  -e POSTGRES_PASSWORD="${DB_PASSWORD}" \
  -p "${DB_PORT}:5432" \
  --restart unless-stopped \
  "postgres:${POSTGRES_VERSION}"

echo "Waiting for PostgreSQL to be ready..."
until docker exec "${CONTAINER_NAME}" pg_isready -U "${DB_USER}" -d "${DB_NAME}" > /dev/null 2>&1; do
  sleep 1
done

echo ""
echo "PostgreSQL is ready."
echo "  Container : ${CONTAINER_NAME}"
echo "  Database  : ${DB_NAME}"
echo "  User      : ${DB_USER}"
echo "  Password  : ${DB_PASSWORD}"
echo "  Port      : ${DB_PORT}"
echo ""
echo "Connect with:"
echo "  psql postgresql://${DB_USER}:${DB_PASSWORD}@localhost:${DB_PORT}/${DB_NAME}"
