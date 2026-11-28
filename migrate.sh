#!/usr/bin/env bash

set -euo pipefail

PG="$(nix eval --raw .#darwinConfigurations.Kens-MBP.config.services.hindsight.databasePackage.outPath)"
export PGHOST="$HOME/.local/share/hindsight/postgresql-18"
export PGUSER=kjohnson

for job in hindsight-control-plane hindsight-api; do
  sudo launchctl disable "system/org.nixos.$job"
  sudo launchctl bootout "system/org.nixos.$job"
done

# Leave PostgreSQL running. Wait for API/workers to exit before dumping.
umask 077
test ! -e "$HOME/hindsight-migration.dump"
"$PG/bin/pg_dump" --format=custom --dbname=hindsight \
  --file="$HOME/hindsight-migration.dump"

scp "$HOME/hindsight-migration.dump" kjohnson@Kens-Mac-mini:
