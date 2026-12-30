# Task 10: step-by-step capstone guide

Use a disposable Kali Linux or CyberOps Workstation VM. The original PDF in `reference/` is the authoritative activity. Record your **actual commands and results**.

## Part 1: User management and files

**1.1 User:** As an existing administrator, check `id capstone01` and `getent passwd capstone01`. Only if absent, create with `sudo useradd -m -s /bin/bash -G sudo capstone01`, set password with `sudo passwd capstone01`, switch using `su - capstone01`, and verify `whoami` and `id`. Save real output in `evidence/01-user.txt`.

**1.2 Workspace:** As `capstone01`, run `bash scripts/01-workspace.sh` once, or manually create `~/capstone_lab/{docs,scripts,bin,backup,logs}`. Create report and notes, append the observation, edit `docs/report.txt` using Nano and **add at least one extra line**, then copy report to `backup/` and move notes to `bin/classified.txt`. Capture `ls -laR ~/capstone_lab` in `evidence/02-files.txt`.

## Part 2: Permissions, processes and network

**2.1 Permissions:** In `~/capstone_lab`, use harmless test content only:

```bash
echo 'Practice-only non-secret content' > docs/secure.txt
chmod 640 docs/secure.txt
ls -l docs/secure.txt
sudo chown root:root docs/secure.txt
ls -l docs/secure.txt
cat docs/secure.txt
sudo cat docs/secure.txt
sudo chown capstone01:capstone01 docs/secure.txt
chmod 600 docs/secure.txt
ls -l docs/secure.txt
```

Record the real permission-denied result from `cat` **without sudo**. Only run these privileged changes on the exercise file in your disposable VM. Save evidence and screenshots.

**2.2 Processes:** In an interactive Bash terminal run `sleep 300 &`, `jobs`, `ps aux | grep '[s]leep'`. Bring the actual job to foreground with `fg %1` (use the real job number), then Ctrl+C; alternatively terminate **only your own sleep process** with `kill PID`. Run `top` briefly and press `q`.

**2.3 Network:** Run `ip a`, `ss -tulnp` (or `sudo netstat -tunap` if available), `ps aux | grep -E 'nginx|sshd|apache'`, `curl -I --max-time 5 127.0.0.1:80 || echo 'No HTTP service'`, and `ping -c 3 127.0.0.1`. Do not scan external systems.

## Part 3: Logs, links, monitoring and scripting

**3.1 Logs:** Run `ls -la /var/log`, `sudo tail -20 /var/log/syslog` (or `/var/log/messages`), `sudo journalctl -b --no-pager | head -30`, and `sudo dmesg | tail -15`, as available. Create a clearly labelled **synthetic practice log** with an ERROR and WARNING in `~/capstone_lab/logs/practice.log`. Run `grep -i error` and `tail -f` (Ctrl+C to stop). The sample timestamps in the PDF are examples, not real event timestamps.

**3.2 Filesystems and links:** Run `lsblk`, `ls -ld /mnt`. From `~/capstone_lab`, create `docs/original.txt` with harmless content, then `ln -s original.txt docs/symlink.txt` and `ln docs/original.txt docs/hardlink.txt`. Note: using `original.txt` as the symlink target from inside `docs/` ensures the link initially resolves. Inspect `ls -li`, rename original to `docs/renamed.txt`, and compare `cat docs/symlink.txt` (broken) versus `cat docs/hardlink.txt` (still works).

**3.3 Monitoring:** Run `df -h`, `free -h`, `uptime`. Open `nano ~/capstone_lab/scripts/system-info.sh`, enter the content in `scripts/system-info-example.sh`, save and exit, then run `chmod +x ~/capstone_lab/scripts/system-info.sh` and execute it. Save the actual output.

## Evidence and submission
- Run `bash scripts/02-capture-evidence.sh` for a read-only snapshot, then supplement with real access-denial, `jobs`, `tail -f` and Nano screenshots.
- Complete `docs/ANSWERS.md`, `docs/COMMANDS-USED.md` and `docs/CHECKLIST.md`.
- Review for secrets and private details before pushing to GitHub.
