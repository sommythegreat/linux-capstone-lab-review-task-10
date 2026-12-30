#!/usr/bin/env bash
set -euo pipefail
[[ "$(uname -s)" == Linux && "$(id -un)" == capstone01 ]] || { echo 'Run on Linux as capstone01.' >&2; exit 1; }
base="$HOME/capstone_lab"
[[ ! -e "$base" ]] || { echo "$base exists. Inspect it instead of re-running." >&2; exit 1; }
mkdir -p "$base"/{docs,scripts,bin,backup,logs}
touch "$base/docs/report.txt" "$base/docs/notes.txt" "$base/scripts/setup.sh"
echo 'Initial report content' > "$base/docs/report.txt"
echo 'Appended observation' >> "$base/docs/report.txt"
cp "$base/docs/report.txt" "$base/backup/"
mv "$base/docs/notes.txt" "$base/bin/classified.txt"
echo 'Workspace prepared. Add one more line to docs/report.txt using Nano, then follow the guide.'
