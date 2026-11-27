#!/usr/bin/env bash
# Regenerates the typed API models in lib/api/models from openapi/linguist.json.
#   1. (optional) refresh the schema from a running backend:  tool/generate_api.sh --fetch
#   2. swagger_parser writes freezed models (and Retrofit clients, which we drop: requests use dio directly)
#   3. build_runner writes the .freezed.dart / .g.dart files
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ "${1:-}" == "--fetch" ]]; then
  curl -sf "${API_BASE_URL:-http://localhost:8080}/v3/api-docs" | python3 -m json.tool > openapi/linguist.json
fi

rm -rf lib/api
dart run swagger_parser
find lib/api -name '*_client.dart' -delete
find lib/api -type d -empty -delete
grep -v '_client.dart' lib/api/export.dart > lib/api/export.dart.tmp && mv lib/api/export.dart.tmp lib/api/export.dart
dart run build_runner build -d
