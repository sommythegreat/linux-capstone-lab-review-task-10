#!/usr/bin/env bash
set -u
[[ "$(uname -s)" == Linux ]] || { echo 'Run on your Linux VM.' >&2; exit 1; }
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
base="$HOME/capstone_lab"; out="$repo/evidence"
mkdir -p "$out"
{ date -u; whoami; id; hostname; pwd; } > "$out/01-user.txt"
if [[ -d "$base" ]]; then
 ls -laR "$base" > "$out/02-files.txt" 2>&1
 [[ -f "$base/docs/secure.txt" ]] && { ls -l "$base/docs/secure.txt"; stat -c 'mode=%a owner=%U group=%G' "$base/docs/secure.txt"; } > "$out/03-permissions.txt"
fi
{ ps aux | grep '[s]leep' || true; } > "$out/04-processes.txt"
{ ip a; ss -tulnp; curl -I --max-time 5 http://127.0.0.1:80 || true; ping -c 3 127.0.0.1; } > "$out/05-network.txt" 2>&1
{ ls -la /var/log; if command -v journalctl >/dev/null; then journalctl -b --no-pager -n 30; fi; } > "$out/06-logs.txt" 2>&1
{ lsblk; ls -ld /mnt; if [[ -d "$base/docs" ]]; then ls -li "$base/docs"; fi; } > "$out/07-filesystems-links.txt" 2>&1
{ df -h; free -h; uptime; } > "$out/08-monitoring.txt" 2>&1
if [[ -f "$base/scripts/system-info.sh" ]]; then bash "$base/scripts/system-info.sh" > "$out/09-system-info.txt" 2>&1; fi
echo 'Read-only outputs saved. Review for sensitive information before publishing.'
