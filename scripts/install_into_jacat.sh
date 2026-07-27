#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 /path/to/JACAT /path/to/CodeIgniter-3.1.13"
  exit 1
fi
TARGET="$(cd "$1" && pwd)"
CI_SOURCE="$(cd "$2" && pwd)"
OVERLAY="$(cd "$(dirname "$0")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

[[ -f "$TARGET/index.php" && -d "$TARGET/application" ]] || { echo "Target bukan instalasi JACAT/CI3 yang valid"; exit 2; }
[[ -d "$CI_SOURCE/system" ]] || { echo "Source CodeIgniter 3.1.13 tidak memiliki folder system/"; exit 3; }

mkdir -p "$TARGET/.asibe-backup/$STAMP"
cp -a "$TARGET/system" "$TARGET/.asibe-backup/$STAMP/system"
cp -a "$TARGET/application/config/routes.php" "$TARGET/.asibe-backup/$STAMP/routes.php"
cp -a "$TARGET/application/config/config.php" "$TARGET/.asibe-backup/$STAMP/config.php"

rm -rf "$TARGET/system"
cp -a "$CI_SOURCE/system" "$TARGET/system"

cp -a "$OVERLAY/application/." "$TARGET/application/"
cp -a "$OVERLAY/assets/asibe" "$TARGET/assets/"
cp -a "$OVERLAY/database" "$TARGET/"
cp -a "$OVERLAY/docs" "$TARGET/"
cp -a "$OVERLAY/openapi" "$TARGET/"
cp -a "$OVERLAY/composer.json" "$TARGET/composer.asibe.json"
cp -a "$OVERLAY/package.json" "$TARGET/package.asibe.json"
cp -a "$OVERLAY/UPSTREAM.lock" "$TARGET/"

if ! grep -q "routes_asibe.php" "$TARGET/application/config/routes.php"; then
  printf "\n// ASIBE routes\nrequire APPPATH.'config/routes_asibe.php';\n" >> "$TARGET/application/config/routes.php"
fi

if ! grep -q "vendor/autoload.php" "$TARGET/application/config/config.php"; then
  printf "\n// ASIBE Composer autoload\n\$config['composer_autoload'] = FCPATH.'vendor/autoload.php';\n" >> "$TARGET/application/config/config.php"
fi

cat <<MSG
ASIBE overlay installed.
Backup: $TARGET/.asibe-backup/$STAMP
Next:
  1. Merge composer.asibe.json dependencies into composer.json (or replace after review).
  2. Merge package.asibe.json dependencies/scripts into package.json.
  3. Run composer install --no-dev --optimize-autoloader.
  4. Run npm install and npm run build:asibe (copy scripts/copy_assets.js first if needed).
  5. Configure database.php, base_url, encryption_key, CSRF, cookie and session security.
  6. Import database/001..005 SQL files.
  7. Validate JACAT/Ion Auth groups and map them to ASIBE roles.
MSG
