# Linux Admin Toolkit

Bash scripts for routine Linux administration, scheduled with Cron.

| Script | What it does | Usage |
| --- | --- | --- |
| `monitor.sh` | Shows CPU load, memory and disk usage, and warns when the root disk is over 80% | `./monitor.sh` |
| `backup.sh` | Backs up a directory to a dated `.tar.gz` archive | `sudo ./backup.sh [source_dir] [backup_dir]` |
| `cleanup.sh` | Deletes `*.log` files older than a number of days (default 7) | `./cleanup.sh <log_dir> [days]` |
| `service_check.sh` | Checks a systemd service and restarts it if it is down | `sudo ./service_check.sh [service]` |

`backup.sh` defaults to `/etc` and `~/backups`, and `service_check.sh` to `sshd`.

## Install

```bash
sudo git clone https://github.com/aayman10/linux-admin-toolkit.git /opt/linux-admin-toolkit
cd /opt/linux-admin-toolkit
./monitor.sh
```

## Schedule with Cron

[`crontab.example`](crontab.example) runs the service check every 5 minutes, the report every hour, the backup every day and the log cleanup every week.

```bash
sudo crontab -e                              # paste the lines from crontab.example
sudo crontab -l                              # confirm the schedule
sudo tail -f /var/log/admin-toolkit.log      # watch the output
```

## Notes

- The scripts exit with a non-zero code on failure, so Cron or a monitoring tool can detect it.
- `backup.sh` writes to a temporary file first, so a failed run never leaves a broken archive.
- Old backups are not deleted automatically.
- `/var/log/admin-toolkit.log` grows over time. In production, rotate it with `logrotate`.

## Test

```bash
shellcheck *.sh
```
