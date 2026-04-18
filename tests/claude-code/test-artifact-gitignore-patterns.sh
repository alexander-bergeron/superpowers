#!/usr/bin/env bash
set -euo pipefail

TEST_REPO=$(mktemp -d)
trap 'rm -rf "$TEST_REPO"' EXIT

cd "$TEST_REPO"
git init --quiet

cat > .gitignore <<'EOF'
/.superpowers/*
/.worktrees/*
EOF

mkdir -p .superpowers/specs .worktrees/feature
touch .superpowers/specs/example.md .worktrees/feature/file.txt

echo "Checking .superpowers child path ignore behavior..."
git check-ignore -q .superpowers/specs/example.md

echo "Checking .worktrees child path ignore behavior..."
git check-ignore -q .worktrees/feature/file.txt

echo "Checking verification example path from using-git-worktrees..."
git check-ignore -q .worktrees/superpowers-check

echo "PASS: artifact ignore patterns match the documented verification flow"
