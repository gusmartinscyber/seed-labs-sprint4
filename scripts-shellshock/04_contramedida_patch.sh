#!/usr/bin/env bash
# Etapa E3.7 — Aplicação da contramedida (shebang para /bin/bash corrigido) e verificação
set -euo pipefail

CONTAINER="${1:-victim-10.9.0.80}"
TARGET_URL="${2:-http://10.9.0.80/cgi-bin/vul_patched.cgi}"

echo "=== Criando cópias com shebang corrigido (#!/bin/bash) ==="
docker exec "$CONTAINER" cp /usr/lib/cgi-bin/getenv.cgi /usr/lib/cgi-bin/getenv_patched.cgi
docker exec "$CONTAINER" cp /usr/lib/cgi-bin/vul.cgi /usr/lib/cgi-bin/vul_patched.cgi
docker exec "$CONTAINER" sed -i '1s|.*|#!/bin/bash|' /usr/lib/cgi-bin/getenv_patched.cgi /usr/lib/cgi-bin/vul_patched.cgi
docker exec "$CONTAINER" chmod 755 /usr/lib/cgi-bin/getenv_patched.cgi /usr/lib/cgi-bin/vul_patched.cgi

echo "=== Conferindo shebangs ==="
docker exec "$CONTAINER" head -n 1 /usr/lib/cgi-bin/getenv_patched.cgi /usr/lib/cgi-bin/vul_patched.cgi

echo "=== Verificando resposta HTTP normal do CGI corrigido ==="
curl -i -s "$TARGET_URL"
