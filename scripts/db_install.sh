#!/usr/bin/env bash
set -euo pipefail
: "${DB_HOST:=127.0.0.1}"; : "${DB_PORT:=3306}"; : "${DB_NAME:=asibe}"; : "${DB_USER:=asibe}"
read -s -p "MySQL password for $DB_USER: " DB_PASS; echo
for f in database/001_schema.sql database/002_seed_master_obe.sql database/003_seed_curriculum.sql database/004_seed_demo_assessment.sql database/005_views_and_procedures.sql; do
  echo "Importing $f"
  MYSQL_PWD="$DB_PASS" mysql -h "$DB_HOST" -P "$DB_PORT" -u "$DB_USER" "$DB_NAME" < "$f"
done
echo "Database installed. Login prototype: admin / ASIBE2026! — change immediately."
