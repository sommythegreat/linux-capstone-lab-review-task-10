#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in README.md .github/workflows/validate.yml scripts/01-workspace.sh scripts/02-capture-evidence.sh scripts/system-info-example.sh docs/STEP-BY-STEP.md docs/ANSWERS.md docs/COMMANDS-USED.md docs/CHECKLIST.md evidence/README.md screenshots/README.md reference/LINUX-CAPSTONE-LAB-REVIEW-TASK-10.pdf; do
 [[ -f "$root/$f" ]] || { echo "Missing $f" >&2; exit 1; }
done
for d in 01-user 02-files 03-permissions 04-processes 05-network 06-logs 07-filesystems-links 08-monitoring-scripting; do
 [[ -f "$root/screenshots/$d/.gitkeep" ]] || { echo "Missing screenshots/$d" >&2; exit 1; }
done
bash -n "$root/scripts/01-workspace.sh" "$root/scripts/02-capture-evidence.sh" "$root/scripts/system-info-example.sh"
echo 'Static repository checks passed.'
