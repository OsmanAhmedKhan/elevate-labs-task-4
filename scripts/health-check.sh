#!/usr/bin/env bash
set -euo pipefail

echo "=== DevOps Environment Health Check ==="
echo "Date (UTC): $(date -u)"
echo "Hostname:   $(hostname)"
command -v git >/dev/null 2>&1 && echo "Git:        $(git --version)" || echo "Git:        not installed"
echo "Health check passed."
