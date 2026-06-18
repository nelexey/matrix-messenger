#!/bin/bash
# Cleans Synapse media cache older than 30 days.
# Requires MATRIX_ADMIN_TOKEN env var or pass token as first argument.
# Usage: bash cleanup.sh [admin_token]

MATRIX_URL="https://matrix.YOUR_DOMAIN"
TOKEN="${1:-$MATRIX_ADMIN_TOKEN}"

if [ -z "$TOKEN" ]; then
    echo "Error: no admin token provided."
    echo "Usage: bash cleanup.sh <admin_token>"
    echo "   or: MATRIX_ADMIN_TOKEN=<token> bash cleanup.sh"
    exit 1
fi

BEFORE_TS=$(date -d '30 days ago' +%s%3N 2>/dev/null || date -v-30d +%s%3N)

curl -s -X POST \
    "${MATRIX_URL}/_synapse/admin/v1/purge_media_cache?before_ts=${BEFORE_TS}" \
    -H "Authorization: Bearer ${TOKEN}"
