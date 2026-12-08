#!/usr/bin/env bash
# Etapa E0.1 / E3.1 — Verificação do ambiente, rede, contêineres e interpretadores
set -euo pipefail

CONTAINER="${1:-victim-10.9.0.80}"

echo "=== Versões do ambiente na VM ==="
docker --version
docker-compose --version

echo "=== Contêineres ativos ==="
docker ps -a

echo "=== Resolução de nomes (/etc/hosts) ==="
getent hosts www.seedlab-shellshock.com || true

echo "=== Rota para o contêiner vítima ==="
ip -4 route get 10.9.0.80 || true

echo "=== Portas TCP em escuta na VM (antes dos testes) ==="
ss -ltn

echo "=== Scripts CGI e permissões no contêiner ==="
docker exec "$CONTAINER" ls -la /usr/lib/cgi-bin/

echo "=== Versões dos interpretadores dentro do contêiner ==="
docker exec "$CONTAINER" /bin/bash_shellshock --version | head -n 2
docker exec "$CONTAINER" /bin/bash --version | head -n 2
