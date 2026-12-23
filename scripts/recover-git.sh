#!/usr/bin/env bash
# Abort a stuck rebase/merge and align the working tree with origin/master.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

git rebase --abort 2>/dev/null || true
git merge --abort 2>/dev/null || true

git fetch origin master
git checkout master
git reset --hard origin/master

echo "On $(git rev-parse --short HEAD) — same as origin/master."
echo "Run: uv sync && npx cdk diff production-cluster"