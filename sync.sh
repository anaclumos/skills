#!/usr/bin/env sh
set -eu

root=$(git rev-parse --show-toplevel)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

git clone --depth 1 --quiet https://github.com/anaclumos/skills.git "$tmp/repo"
mkdir -p "$tmp/deps/.agents/skills"
before=$(node -e 'console.log(new Date(Date.now() - 7 * 86400e3).toISOString())')

while read -r dep || [ -n "$dep" ]; do
  case "$dep" in
    ''|'#'*) continue ;;
  esac
  (cd "$tmp/deps" && DISABLE_TELEMETRY=1 NO_COLOR=1 npx --before="$before" --yes skills@1.9.0 add "$dep" -a universal -y --json) </dev/null >"$tmp/log" 2>&1 || {
    cat "$tmp/log" >&2
    exit 1
  }
done < "$tmp/repo/deps.txt"

for skill in "$tmp/repo/.agents/skills"/*; do
  rm -rf "$tmp/deps/.agents/skills/$(basename "$skill")"
  cp -R "$skill" "$tmp/deps/.agents/skills/"
done

rm -rf "$root/AGENTS.md" "$root/.agents/skills"
mkdir -p "$root/.agents/skills"
cp "$tmp/repo/AGENTS.md" "$root/AGENTS.md"
cp -R "$tmp/deps/.agents/skills/." "$root/.agents/skills"
