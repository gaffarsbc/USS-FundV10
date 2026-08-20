#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Load optional Cloudflare/site environment configuration
if [ -f "$SCRIPT_DIR/sites-env.sh" ]; then
  source "$SCRIPT_DIR/sites-env.sh"
fi

# Run the project build using the configured framework command.
# This script is called from package.json build.
if command -v vinext >/dev/null 2>&1; then
  vinext build
elif [ -f "node_modules/.bin/vinext" ]; then
  ./node_modules/.bin/vinext build
else
  echo "Error: vinext build tool was not found."
  exit 1
fi
