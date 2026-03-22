#!/bin/bash
set -euo pipefail

# Only run in remote (web) environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Verify Node.js is available
if ! command -v node &> /dev/null; then
  echo "Warning: Node.js not found. Install from https://nodejs.org before using website-builder-setup." >&2
  exit 0
fi

# Install dependencies if package.json exists
if [ -f "${CLAUDE_PROJECT_DIR}/package.json" ]; then
  cd "${CLAUDE_PROJECT_DIR}"
  npm install
fi
