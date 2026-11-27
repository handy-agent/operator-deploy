#!/usr/bin/env bash
# Finds this repo from the script's own location; runlife is expected at ~/runlife.
# What it does: Symlinks this repo's secrets to their git-crypt-encrypted copies in runlife
#   (~/runlife/claude-config/handyman/secrets/): .env and stages/develop/.env. Add a line here when
#   another stage gets a .env. Logic lives in runlife's claude-config/git-crypt/sh/link-secrets.sh.
# When it runs: once per laptop, after runlife is pulled and `git-crypt unlock`-ed. Safe to rerun.
# What calls it: Roman / Claude, by hand.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"   # this repo, wherever it is cloned

"$HOME/runlife/claude-config/git-crypt/sh/link-secrets.sh" \
  "$REPO/.env|operator-deploy/.env" \
  "$REPO/stages/develop/.env|operator-deploy/stages/develop/.env"
