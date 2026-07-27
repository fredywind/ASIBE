#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CSS="$ROOT/assets/asibe/css/asibe.css"
LAYOUT="$ROOT/application/modules/asibe/views/layouts/admin.php"
DASH="$ROOT/application/modules/asibe/views/dashboard/index.php"
LOGIN="$ROOT/application/modules/asibe/views/auth/login.php"
for f in "$CSS" "$LAYOUT" "$DASH" "$LOGIN"; do test -s "$f" || { echo "Missing/empty: $f"; exit 1; }; done
for token in '.asibe-dashboard-grid' '.asibe-metrics-grid' '.asibe-cpl-row' '.asibe-login-shell' '@media(max-width:767.98px)'; do grep -Fq "$token" "$CSS" || { echo "CSS token missing: $token"; exit 1; }; done
grep -Fq 'viewport-fit=cover' "$LAYOUT"
grep -Fq 'asibe-dashboard-grid' "$DASH"
grep -Fq 'asibe-login-shell' "$LOGIN"
echo "ASIBE UI static checks passed."
