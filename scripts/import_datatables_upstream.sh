#!/usr/bin/env bash
set -euo pipefail
if [[ $# -lt 2 ]]; then
  echo "Usage: $0 /path/to/datatables-serverside-ci3 /path/to/JACAT"
  exit 1
fi
SRC="$(cd "$1" && pwd)"; TARGET="$(cd "$2" && pwd)"
FILE="$(find "$SRC" -type f \( -iname 'Datatables.php' -o -iname '*datatable*.php' \) | head -1 || true)"
[[ -n "$FILE" ]] || { echo "Datatables library file was not found in upstream clone"; exit 2; }
mkdir -p "$TARGET/application/libraries"
cp "$FILE" "$TARGET/application/libraries/Datatables_upstream.php"
echo "Copied upstream DataTables CI3 helper as Datatables_upstream.php. Review its class name/config and license before enabling."
