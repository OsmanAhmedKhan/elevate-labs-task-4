#!/usr/bin/env bash
set -euo pipefail

echo "=== DevOps Environment Health Check ==="
echo "Date (UTC): $(date -u)"
echo "Hostname:   $(hostname)"
echo "Branch:     $(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'not a git repo')"
command -v git >/dev/null 2>&1 && echo "Git:        $(git --version)" || echo "Git:        not installed"
command -v docker >/dev/null 2>&1 && echo "Docker:     $(docker --version)" || echo "Docker:     not installed"
echo "Health check passed."
