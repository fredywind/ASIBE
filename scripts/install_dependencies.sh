#!/usr/bin/env bash
set -euo pipefail
php -r 'if(version_compare(PHP_VERSION,"7.4.0","<") || version_compare(PHP_VERSION,"8.0.0",">=")){fwrite(STDERR,"Use PHP 7.4.x for the pinned runtime. Current: ".PHP_VERSION.PHP_EOL);exit(2);}'
command -v composer >/dev/null || { echo "Composer is required"; exit 3; }
command -v npm >/dev/null || { echo "npm is required"; exit 4; }
composer install --no-dev --prefer-dist --optimize-autoloader
npm install
npm run build:asibe
