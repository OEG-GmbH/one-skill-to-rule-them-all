#!/usr/bin/env bash
# fork carries no patch; guard asserts only that the plugin manifest exists
# (a sync that deletes or moves it must not be merged unseen).
# Runs in an export of the tree without .git and with an empty environment: no git calls here.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

MANIFEST=.claude-plugin/plugin.json

[ -f "$MANIFEST" ] || {
  echo "fork-guard: $MANIFEST is missing" >&2
  exit 1
}

echo "fork-guard: ok"
