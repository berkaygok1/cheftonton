#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

MSG="${1:-Oyun guncellemesi $(date '+%Y-%m-%d %H:%M')}"

cp ChefTonton_v5_Mobil.html index.html
git add -A
if git diff --cached --quiet; then
  echo "Gonderilecek yeni degisiklik yok."
  exit 0
fi
git commit -m "$MSG"
git push
echo "Tamamlandi! GitHub Pages ~30 saniye icinde guncellenecek."
