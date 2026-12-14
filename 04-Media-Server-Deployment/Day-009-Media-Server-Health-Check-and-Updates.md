# Day 9: Media Server Health Check and Updates

**Date:** 14 December 2026  
**Project:** Home Lab Journey  
**Phase:** Self-Hosted Media Server  
**Status:** Completed

## 1. Objective

Check the Acer media server after a break, review scheduled backup results and apply pending package updates. Verify storage, services and music playback after reboot.

## 2. Environment

| Component | Configuration |
|---|---|
| Server | Acer Aspire S5-371T, Ubuntu Server 24.04 LTS |
| Remote administration | OpenSSH over the local network |
| Storage | Internal SSD and two 2 TB external ext4 HDDs |
| Backup schedule | Daily at 03:00 Sydney time using rsync |
| Services | Jellyfin and Tailscale |

## 3. Tasks Performed

### System health and storage checks

Before maintenance, the server had been up for 11 days. The internal SSD had 432 GB available, and systemd reported zero failed units. Both external ext4 drives were mounted at their expected paths.

```bash
uptime
systemctl --failed
df -h /
findmnt --mountpoint /mnt/primary -o TARGET,SOURCE,FSTYPE,LABEL
findmnt --mountpoint /mnt/backup -o TARGET,SOURCE,FSTYPE,LABEL
```

### Scheduled backup verification

Reviewed the latest entries in the backup log after the missing-mount failure on Day 8.

```bash
sudo tail -n 20 /var/log/media-backup.log
```

The backup log recorded daily completions from 11 to 14 December. The latest run completed at 03:00:01 AEDT on 14 December. Rsync reported 7.44 GB in the file set and 13.60 KB sent in the latest incremental run. These completion entries follow the backup recovery documented on [Day 8](Day-008-Storage-Reliability-and-Server-Maintenance.md).

### Package updates and restart

Confirmed Jellyfin was active and played a music track before maintenance.

Refreshed the package lists and reviewed 17 available upgrades, including Tailscale. Used SSH over the local network for the upgrade to keep the session independent of Tailscale. APT reported that the running kernel was `6.8.0-151-generic` and a reboot was needed to load `6.8.0-155-generic`.

```bash
sudo apt update
apt list --upgradable
sudo apt upgrade
sudo reboot
```

### Post-reboot checks

Reconnected over SSH, checked the running kernel and services, and verified both drive labels. Played a track from the Jellyfin Music library again.

```bash
uname -r
systemctl --failed
systemctl is-active jellyfin tailscaled
findmnt --mountpoint /mnt/primary -o TARGET,LABEL
findmnt --mountpoint /mnt/backup -o TARGET,LABEL
```

## 4. Troubleshooting

### Issue 1: Shell continuation prompt

An unmatched single quote in the cron log command caused Bash to display the `>` prompt.

### Resolution

Cancelled the unfinished command with Ctrl+C and read the backup log directly with `sudo tail -n 20 /var/log/media-backup.log`.

### Issue 2: Service status command

Running `systemctl is active jellyfin tailscaled` returned an unknown command error because systemctl interpreted `is` as the command.

### Resolution

Ran `systemctl is-active jellyfin tailscaled` with the hyphen. Both services returned `active`.

## 5. Verification and Results

| Test | Result |
|---|---|
| Scheduled backup log | Completion entries for 11 to 14 December at 03:00 AEDT |
| Local SSH after reboot | Reconnected successfully |
| Active kernel | `6.8.0-155-generic` |
| Failed systemd units | 0 |
| Jellyfin and Tailscale services | Both active |
| Primary drive | `PRIMARY` mounted at `/mnt/primary` |
| Backup drive | `BACKUP` mounted at `/mnt/backup` |
| Jellyfin music playback | Passed before and after reboot |
| Standard package updates available after reboot | 0 reported at login |

## 6. Commands Learned

| Command | Purpose |
|---|---|
| `uptime` | Check time since boot and recent system load |
| `systemctl --failed` | List failed systemd units |
| `findmnt --mountpoint` | Check which filesystem occupies a mount point |
| `apt list --upgradable` | Review available package upgrades |
| `uname -r` | Identify the running kernel |
| `systemctl is-active jellyfin tailscaled` | Check both services in one command |

## 7. Challenges and Lessons Learned

- A backup log records completed runs. A restore test checks whether files can be recovered.
- Checking the running kernel after a restart confirms which version loaded.
- Playing a track tests access to the media library as well as the Jellyfin service.

## 8. Outcome

- Confirmed four consecutive daily backup completions following the Day 8 recovery.
- Applied Ubuntu package updates and verified the new kernel after reboot.
- Confirmed automatic mounting of both drives and successful Jellyfin playback.

## 9. Next Steps

*Progress updated through 14 December 2026; unchecked items remain pending.*

- [x] Check server health and available storage.
- [x] Verify scheduled backup completion after the Day 8 recovery.
- [x] Apply package updates and confirm the running kernel after reboot.
- [x] Verify both mounts, service status and music playback.
- [ ] Review the Jellyfin interface and choose a small change for the next session.
- [ ] Test recovery of a file from the backup drive.

[Return to project overview](../README.md)
