#!/usr/bin/env bash
# Etapa E3.3 — Mapeamento benigno de cabeçalhos HTTP para variáveis de ambiente CGI
set -euo pipefail

TARGET_URL="${1:-http://10.9.0.80/cgi-bin/getenv.cgi}"

echo "=== Teste 1: User-Agent customizado ==="
curl -s -A "SEED_SHELLSHOCK_DATA_12345" "$TARGET_URL" | grep -E "HTTP_USER_AGENT|REMOTE_ADDR|REQUEST_METHOD"

echo "=== Teste 2: Cabeçalho customizado X-Test ==="
curl -s -H "X-Test: HELLO_FROM_REMOTE" "$TARGET_URL" | grep -E "HTTP_X_TEST"
