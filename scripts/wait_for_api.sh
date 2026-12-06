#!/usr/bin/env bash
for i in $(seq 1 20); do
  if curl -fsS http://localhost:8000/db-check; then
    echo
    echo "La API y la base de datos se comunican correctamente."
    exit 0
  fi
  echo "Esperando a la API ($i/20)..."
  sleep 3
done
echo "La API no respondió a tiempo."
exit 1