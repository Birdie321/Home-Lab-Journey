# Day 9: Media Server Health Check and Updates

**Date:** 14 December 2026  
**Project:** Home Lab Journey  
**Phase:** Self-Hosted Media Server  
**Status:** Completed

## 1. Objective

Check the Acer media server after a break, review scheduled backup results and apply pending package updates. Verify storage, services and music playback after reboot.

## 2. System Health and Backups

Before maintenance, the server had been up for 11 days. The internal SSD had 432 GB available, and systemd reported zero failed units. Both external ext4 drives were mounted at their expected paths.

```bash
uptime
systemctl --failed
df -h /
findmnt --mountpoint /mnt/primary -o TARGET,SOURCE,FSTYPE,LABEL
findmnt --mountpoint /mnt/backup -o TARGET,SOURCE,FSTYPE,LABEL
sudo tail -n 20 /var/log/media-backup.log
```

The backup log recorded daily completions from 11 to 14 December. The latest run completed at 03:00:01 AEDT on 14 December. Rsync reported 7.44 GB in the file set and 13.60 KB sent in the latest incremental run. These completion entries follow the backup recovery documented on [Day 8](Day-008-Storage-Reliability-and-Server-Maintenance.md).

## 3. Package Updates and Restart

Refreshed the package lists and reviewed 17 available upgrades, including Tailscale. Used SSH over the local network for the upgrade to keep the session independent of Tailscale. APT reported that the running kernel was `6.8.0-151-generic` and a reboot was needed to load `6.8.0-155-generic`.

```bash
sudo apt update
apt list --upgradable
sudo apt upgrade
sudo reboot
```

## 4. Verification and Results

| Check | Result |
|---|---|
| Local SSH after reboot | Reconnected successfully |
| Active kernel | `6.8.0-155-generic` |
| Failed systemd units | 0 |
| Jellyfin and Tailscale services | Both active |
| Primary drive | `PRIMARY` mounted at `/mnt/primary` |
| Backup drive | `BACKUP` mounted at `/mnt/backup` |
| Jellyfin music playback | Passed before and after reboot |
| Standard package updates available after reboot | 0 reported at login |

```bash
uname -r
systemctl --failed
systemctl is-active jellyfin tailscaled
findmnt --mountpoint /mnt/primary -o TARGET,LABEL
findmnt --mountpoint /mnt/backup -o TARGET,LABEL
```

## 5. Next Steps

- [ ] Review the Jellyfin interface and choose a small change for the next session.
