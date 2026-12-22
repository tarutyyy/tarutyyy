#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
[[ "${GRASS_URL:?}" == "https://kusa.tarutyyy.boo/grass.svg" ]] || exit 1
# Ignore whitespace accidentally copied around the token values.
client_id=$(printf '%s' "${CF_ACCESS_CLIENT_ID:?}" | tr -d '[:space:]')
client_secret=$(printf '%s' "${CF_ACCESS_CLIENT_SECRET:?}" | tr -d '[:space:]')
[[ "$client_id" == *.access ]] || { echo 'Check the Client ID and its .access suffix' >&2; exit 1; }
[[ "$client_secret" != *.access ]] || { echo 'Check the Client Secret field' >&2; exit 1; }
meta=$(curl --silent --show-error --max-time 45 --proto '=https' \
 -H "CF-Access-Client-Id: $client_id" \
 -H "CF-Access-Client-Secret: $client_secret" \
 -o "$tmp" -w '%{response_code} %{content_type}' "${GRASS_URL:?}")
echo "Calendar endpoint HTTP ${meta%% *}"
[[ "${meta%%;*}" == '200 image/svg+xml' ]] || { echo 'Expected HTTP 200 and SVG' >&2; exit 1; }
python3 scripts/validate.py "$tmp"
install -m 644 "$tmp" assets/calendar.svg
