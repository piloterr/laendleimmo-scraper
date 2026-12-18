#!/usr/bin/env bash
# Ländle Immo Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/laendleimmo/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.laendleimmo.at/immobilien/wohnung/allgemein/vorarlberg/bregenz/BYaq56IEM4X
