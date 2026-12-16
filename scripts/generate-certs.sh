#!/usr/bin/env bash
set -euo pipefail

# Скрипт генерации самоподписанных сертификатов для локального GitLab.
# Использование:
#   ./scripts/generate-certs.sh [директория_для_сертификатов]
# Переменные окружения:
#   CN    - Common Name / DNS имя (по умолчанию: localhost)
#   DAYS  - срок действия сертификата в днях (по умолчанию: 365)
#   FORCE - перезаписать существующие файлы, если FORCE=1

CERT_DIR="${1:-certs}"
CN="${CN:-localhost}"
DAYS="${DAYS:-365}"
CRT_PATH="$CERT_DIR/gitlab.crt"
KEY_PATH="$CERT_DIR/gitlab.key"

if ! command -v openssl >/dev/null 2>&1; then
  echo "Ошибка: openssl не найден. Установите openssl и повторите." >&2
  exit 1
fi

mkdir -p "$CERT_DIR"

if [[ ( -f "$CRT_PATH" || -f "$KEY_PATH" ) && "${FORCE:-0}" != "1" ]]; then
  echo "Файлы сертификата уже существуют в '$CERT_DIR'." >&2
  echo "Используйте FORCE=1 для перезаписи." >&2
  exit 1
fi

openssl req -x509 -nodes -newkey rsa:2048 \
  -days "$DAYS" \
  -keyout "$KEY_PATH" \
  -out "$CRT_PATH" \
  -subj "/C=RU/ST=Local/L=Local/O=GitLab Local/CN=$CN" \
  -addext "subjectAltName=DNS:${CN},DNS:localhost,IP:127.0.0.1"

chmod 600 "$KEY_PATH"
chmod 644 "$CRT_PATH"

echo "Сертификаты созданы:"
echo "  CRT: $CRT_PATH"
echo "  KEY: $KEY_PATH"
