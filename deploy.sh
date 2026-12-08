#!/usr/bin/env bash
# Збирає й викладає гру на zen4: ~/www/tidewater → https://web.ibotz.space/tidewater/ (лише dist/)
set -euo pipefail
cd "$(dirname "$0")"
npm run build >/dev/null
rsync -a --delete dist/ zen4:www/tidewater/ --rsync-path="mkdir -p ~/www/tidewater && rsync"
echo "Готово: https://web.ibotz.space/tidewater/"
