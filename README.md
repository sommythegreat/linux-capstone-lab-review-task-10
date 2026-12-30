# Linux Labs Capstone Review | Task 10

**Student:** Somtochukwu Ebereze Moses  
**GitHub:** sommythegreat  
**Focus:** Blue Team, Linux Administration, Cybersecurity

This capstone brings together the practical skills I have developed across Linux Tasks 01-09. It covers user management, file operations, permissions and ownership, process and network investigation, log analysis, filesystem links, Bash scripting and system monitoring.

## Important
Complete the practical on a **disposable Kali Linux or CyberOps Workstation VM**. The scripts and GitHub Actions workflow are helpers, not a replacement for actually completing the lab. **No evidence or screenshots are fabricated.**

## Getting started
1. Extract the ZIP and open the extracted repository in your Linux VM.
2. Read `docs/STEP-BY-STEP.md` and the original task PDF in `reference/`.
3. From an existing administrator account, create the dedicated user `capstone01` **only if it does not already exist**:

   ```bash
   id capstone01
   sudo useradd -m -s /bin/bash -G sudo capstone01
   sudo passwd capstone01
   su - capstone01
   whoami
   id
   ```

   The `id` command is a pre-check: if the account already exists, **do not run `useradd` again**. Never record your password.
4. As `capstone01`, copy/extract this repository into a location writable by that account, then run `bash scripts/01-workspace.sh` **once** to create the workspace and perform initial file operations. The script refuses to overwrite an existing `~/capstone_lab`.
5. Perform the manual Nano edit and privileged ownership demonstration from the guide. Then run `bash scripts/02-capture-evidence.sh` to capture real, read-only observations.
6. Complete `docs/ANSWERS.md` and `docs/COMMANDS-USED.md`. Place authentic screenshots in `screenshots/`.

## Assignment coverage
- **Part 1:** `capstone01`, home directory, Bash, sudo group, workspace (`docs`, `scripts`, `bin`, `backup`, `logs`), `touch`, `echo`, `nano`, `cp`, `mv`.
- **Part 2:** `chmod 640` and `600`, `chown`, access-denial observation, `sleep`, `jobs`, `fg`, `top`, `ip a`, `ss`, local `curl`, `ping`.
- **Part 3:** `grep`, `tail`, `journalctl`, `dmesg`, `lsblk`, symbolic and hard links, `df`, `free`, `uptime`, and a `system-info.sh` script.

## Project structure
- `.github/workflows/validate.yml`: static repository validation on GitHub.
- `scripts/`: workspace preparation, evidence capture, Bash script template, validation.
- `docs/`: walkthrough, answers, commands record and checklist.
- `evidence/`: real outputs captured on the VM; empty until generated.
- `screenshots/`: one folder for each major activity, ready for actual screenshots.
- `reference/`: the uploaded capstone assignment PDF.

## Safety and authenticity
- Do not run account creation or privileged ownership changes on a shared or production computer.
- Never put real secrets into `docs/secure.txt`; use harmless test content. Its root-ownership demonstration is temporary, and the guide restores ownership.
- Only stop the `sleep` process **you** started. Use `127.0.0.1` for connectivity checks, not external hosts.
- System logs and process listings may contain personal information. Review evidence before uploading to a public repository.
- GitHub Actions checks repository files and Bash syntax only. It does **not** execute the Linux practical or verify screenshots.

## Upload to GitHub
Create an **empty** repository and extract this ZIP. Open Git Bash or a Linux terminal **inside the extracted project folder** and check `pwd` first:

```bash
git init -b main
git add .
git commit -m "Document Linux capstone lab review"
git remote add origin YOUR_GITHUB_REPOSITORY_HTTPS_URL
git push -u origin main
```

Replace the placeholder URL with the actual HTTPS URL. If the remote already has commits, clone it first and add the files there instead.

## Completion checklist
See `docs/CHECKLIST.md` for every task and evidence requirement.
