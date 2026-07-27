#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FAILED=0
while IFS= read -r -d '' f; do
  php -l "$f" >/dev/null || FAILED=1
done < <(find "$ROOT/application" "$ROOT/standalone_demo" -name '*.php' -print0)
[[ $FAILED -eq 0 ]] || { echo "PHP syntax check failed"; exit 1; }
for f in README.md database/001_schema.sql application/config/asibe.php application/modules/asibe/controllers/Dashboard.php openapi/siakad-asibe.yaml; do
  [[ -s "$ROOT/$f" ]] || { echo "Missing $f"; exit 2; }
done
echo "ASIBE static smoke test passed."
