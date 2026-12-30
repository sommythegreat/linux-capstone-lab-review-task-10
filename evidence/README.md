# Evidence

This folder is intentionally empty apart from instructions. Running the capstone on a real VM and `bash scripts/02-capture-evidence.sh` generates actual output files:

- `01-user.txt`: identity and account information.
- `02-files.txt`: recursive workspace listing.
- `03-permissions.txt`: final permissions; add a separate actual access-denial capture.
- `04-processes.txt`: process observations.
- `05-network.txt`: interfaces, ports and local connectivity.
- `06-logs.txt`: bounded system log observations.
- `07-filesystems-links.txt`: block devices, `/mnt` and link details.
- `08-monitoring.txt`: disk, memory and uptime.
- `09-system-info.txt`: executable monitoring script output if present.

Add screenshots separately in `screenshots/`. Do not fabricate evidence. Check for secrets before publishing.
