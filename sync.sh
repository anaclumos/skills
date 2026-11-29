#!/usr/bin/env sh
set -eu

root=$(git rev-parse --show-toplevel)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

git clone --depth 1 --quiet https://github.com/anaclumos/skills.git "$tmp"
rm -rf "$root/AGENTS.md" "$root/.agents/skills"
mkdir -p "$root/.agents"
cp "$tmp/AGENTS.md" "$root/AGENTS.md"
cp -R "$tmp/.agents/skills" "$root/.agents/skills"
