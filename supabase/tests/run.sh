#!/usr/bin/env bash
# Runs every migration on an EMPTY Postgres, then the rule checks.
# Usage: DATABASE_URL=postgres://postgres@localhost:5432/test supabase/tests/run.sh
# Never point it at the real Supabase database.
set -euo pipefail
cd "$(dirname "$0")/.."
: "${DATABASE_URL:?set DATABASE_URL to an empty test database}"
run() { psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -q "$@"; }

run -f tests/stubs.sql
for f in migrations/*.sql; do
  # pg_net and pg_cron exist only on Supabase; stubs.sql stands in for them.
  sed -E '/create extension if not exists (pg_net|pg_cron)/d' "$f" | run -o /dev/null
done
# The migrations must be safe to run twice (people re-run them in the SQL editor).
for f in migrations/*.sql; do
  case "$f" in *_init.sql|*_profile_self_heal.sql) continue ;; esac
  sed -E '/create extension if not exists (pg_net|pg_cron)/d' "$f" | run -o /dev/null
done
run -f tests/rules_test.sql
