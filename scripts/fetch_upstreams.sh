#!/usr/bin/env bash
set -euo pipefail
DEST="${1:-./upstream}"
mkdir -p "$DEST"
[[ -d "$DEST/JACAT/.git" ]] || git clone --depth 1 --branch v2.0.0 https://github.com/Akir4d/JACAT "$DEST/JACAT"
[[ -d "$DEST/CodeIgniter/.git" ]] || git clone --depth 1 --branch 3.1.13 https://github.com/bcit-ci/CodeIgniter "$DEST/CodeIgniter"
[[ -d "$DEST/datatables-serverside-ci3/.git" ]] || git clone --depth 1 https://github.com/fauzan1892/datatables-serverside-ci3 "$DEST/datatables-serverside-ci3"
echo "Upstreams fetched to $DEST. Review licenses and checksums before integration."
