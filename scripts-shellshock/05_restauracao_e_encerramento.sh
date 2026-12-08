#!/usr/bin/env bash
# Etapa E0.2 / S5.4(d) — Limpeza de artefatos de teste e encerramento do laboratório
set -euo pipefail

CONTAINER="${1:-victim-10.9.0.80}"
LAB_DIR="${2:-$HOME/Labsetup}"

echo "=== Removendo cópias de teste no contêiner ==="
docker exec "$CONTAINER" rm -f /usr/lib/cgi-bin/getenv_patched.cgi /usr/lib/cgi-bin/vul_patched.cgi /usr/lib/cgi-bin/myprog.cgi

echo "=== Verificando portas em escuta (9090/9091 devem estar livres) ==="
ss -ltn | grep -E "9090|9091" || echo "Nenhum listener ativo nas portas 9090/9091."

echo "=== Parando contêineres do laboratório ==="
if [ -d "$LAB_DIR" ]; then
  (cd "$LAB_DIR" && docker compose stop)
else
  docker stop "$CONTAINER" || true
fi

echo "=== Status final dos contêineres ==="
docker ps -a
