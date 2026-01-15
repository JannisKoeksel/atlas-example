#!/bin/sh
set -e

SERVICES="pg-typeid-prod pg-typeid-dev"
DB_USER=postgres
PSQL_CMD="CREATE EXTENSION typeid;"
DB_PORT=5432

# Start containers
docker compose up -d

# Wait until all containers are running
for SERVICE in $SERVICES; do
  until docker compose exec -T "$SERVICE" \
    pg_isready -U "$DB_USER" -h "$DB_HOST" -p "$DB_PORT" >/dev/null 2>&1
  do
    sleep 1
  done
done

docker compose exec -T pg-typeid-dev psql -U postgres -c "CREATE EXTENSION typeid;" 
docker compose exec -T pg-typeid-prod psql -U postgres -c "CREATE EXTENSION typeid;" 