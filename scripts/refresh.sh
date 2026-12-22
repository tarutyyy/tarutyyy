#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
[[ "${GRASS_URL:?}" == "https://kusa.tarutyyy.boo/grass.svg" ]] || exit 1
meta=$(curl --silent --show-error --max-time 45 --proto '=https' \
 -H "CF-Access-Client-Id: ${CF_ACCESS_CLIENT_ID:?}" \
 -H "CF-Access-Client-Secret: ${CF_ACCESS_CLIENT_SECRET:?}" \
 -o "$tmp" -w '%{response_code} %{content_type}' "${GRASS_URL:?}")
[[ "${meta%%;*}" == '200 image/svg+xml' ]]
python3 scripts/validate.py "$tmp"
install -m 644 "$tmp" assets/calendar.svg
