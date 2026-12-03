# Day 8: Storage Reliability and Server Maintenance

**Date:** 3 December 2026  
**Project:** Home Lab Journey  
**Phase:** Self-Hosted Media Server  
**Status:** Completed (scheduled backup recovery verification pending)

## 1. Objective

Complete the physical cable configuration, diagnose failed scheduled backups, verify media integrity and configure automatic console blanking for headless operation.

## 2. Environment

| Component | Configuration |
|---|---|
| Server | Acer Aspire S5-371T, Ubuntu Server 24.04 LTS |
| Primary HDD | WD Elements SE 2 TB, direct USB connection |
| Backup HDD | WD Elements SE 2 TB, powered USB hub |
| USB hub | TP-Link UH720 |
| Optical drive | ORIGBELIE BT524, data and auxiliary power extensions |
| Media service | Jellyfin |
| Backup schedule | Daily at 03:00 Sydney time |

### Physical Setup

Shut down the server before replacing both HDD cables and installing two USB extensions for the optical drive. Organised the cabling, labelled the HDDs and arranged the storage and optical drive on the lower shelf. The laptop, switch and USB hub remain on the upper shelf.

![Completed physical server setup](images/current-server-setup-day-008.jpg)

## 3. Tasks Performed

### Storage and optical drive verification

Restarted the server, reconnected through SSH and confirmed both ext4 partitions mounted at their expected paths.

```bash
lsblk -o NAME,SIZE,FSTYPE,LABEL,MOUNTPOINTS
df -h /mnt/primary /mnt/backup
cdparanoia -Q -d /dev/sr0
```

The optical drive successfully read a 14-track audio CD. A subsequent different CD completed extraction, demonstrating sustained operation with the new extensions. The first disc remains incomplete as described below.

### Backup investigation and recovery

Inspected the backup log, root crontab, installed script, mount configuration and system journals.

```bash
tail -n 30 /var/log/media-backup.log
sudo crontab -l
sudo cat /usr/local/sbin/media-backup
cat /etc/fstab
sudo journalctl -u cron --since '2026-12-02 00:00:00'
sudo journalctl -u mnt-primary.mount -u mnt-backup.mount --since '2026-12-01'
```

Cron launched the backup at 03:00 on 3 December. The script correctly refused to copy when the backup HDD was unmounted. The UUID-based mount configuration and scheduled command were retained.

### Manual backup and checksum comparison

After the CD extraction finished, ran the installed script with logging. The first invocation failed because shell redirection ran with the ordinary user's permissions. Running the redirection inside an elevated shell resolved the permission error.

```bash
sudo bash -c '/usr/local/sbin/media-backup >> /var/log/media-backup.log 2>&1'
tail -n 20 /var/log/media-backup.log
sudo rsync -avnc /mnt/primary/media/ /mnt/backup/media/
```

The backup completed at 16:01:40 AEDT. The checksum dry run reported no source files requiring transfer. Destination-only files were not checked for removal.

### Automatic console blanking

Backed up the GRUB configuration and edited `/etc/default/grub`:

```bash
sudo cp /etc/default/grub /etc/default/grub.bak
sudo nano /etc/default/grub
```

```text
GRUB_CMDLINE_LINUX_DEFAULT="consoleblank=60"
```

```bash
sudo update-grub
sudo reboot
```

After rebooting, verified the active kernel argument, both storage mounts and Jellyfin service status.

```bash
cat /proc/cmdline
lsblk -o NAME,SIZE,LABEL,MOUNTPOINTS
systemctl is-active jellyfin
```

Confirmed the console blanked after inactivity while the server remained accessible over SSH. Jellyfin playback also worked after reboot.

## 4. Troubleshooting

### Issue 1: Scheduled backup failure

The backup log contained two missing-mount failures.

![Backup log showing missing-mount failures](images/day-008-backup-failure.webp)

The journal revealed the following sequence on 1 December:

| Time (AEDT) | Event |
|---|---|
| 19:10:55 | Backup HDD USB disconnect |
| 19:10:56 | EXT4 journal and write errors; backup filesystem unmounted |
| 19:11:00 | HDD rediscovered without remounting |
| 3 December, 03:00 | Scheduled backup invoked while storage was unavailable |
| 3 December, 14:13 | Both HDDs mounted after restart |

### Resolution

Replaced the cables and verified mount persistence. The kernel journal contained no matching USB disconnect or I/O errors during the initial post-replacement checks. Both external filesystems mounted read/write. The specific physical cause of the earlier disconnect was not established. Completed a manual backup and checksum comparison; overnight stability remains to be verified.

### Issue 2: Audio CD read stall

The Bobby Brown album *Bobby* (1992) stalled during extraction of track 14. The first 13 FLAC files were already present on the primary HDD. Cleaning the disc and retrying the remaining track reached a similar sector before stalling again.

![Repeated read stall on the final track](images/day-008-disc-read.webp)

### Resolution

Interrupted extraction with Ctrl+C, preserved the completed tracks and set the disc aside. A different CD completed extraction. The repeated stall near the same disc location suggests a disc-specific read problem, but another drive may be needed to confirm the cause and recover track 14.

## 5. Verification and Results

| Test | Result |
|---|---|
| HDD automatic mounts after reboot | Passed |
| Optical drive detection and CD query | Passed |
| Full extraction of a different CD | Passed |
| Manual backup | Completed |
| Data sent | 3.45 GB |
| Reported transfer rate | 113.17 MB/s |
| Source media size | 7,435,299,051 bytes |
| Source-to-backup checksum comparison | No differences reported |
| Console blanking | Confirmed |
| SSH and Jellyfin after reboot | Operational |
| Automated 03:00 backup after recovery | Pending |

## 6. Commands Learned

| Command | Purpose |
|---|---|
| `journalctl -k -b` | Inspect kernel messages for the current boot |
| `journalctl -u` | Inspect service and mount unit history |
| `crontab -l` | List scheduled jobs |
| `rsync -avnc` | Compare source and destination file checksums without copying |
| `abcde -d /dev/sr0 -o flac 14` | Retry an individual CD track |
| `update-grub` | Regenerate GRUB configuration |
| `cat /proc/cmdline` | Inspect active kernel parameters |
| `systemctl is-active jellyfin` | Verify service availability |

## 7. Challenges and Lessons Learned

- A USB device reconnect does not guarantee the filesystem remounts.
- Verify scheduled backup results rather than relying on the schedule alone.
- Preserve mount checks to prevent writes to the internal SSD when external storage is missing.
- Compare checksums after copying important files.
- Distinguish repeatable disc read errors from USB connection failures.
- Console blanking does not require suspending the server.

## 8. Outcome

- Physical cable configuration completed.
- Scheduled backup failure traced to an unmounted backup HDD following a USB disconnect.
- 7.44 GB of media verified against the backup copy.
- Automatic console blanking configured and tested.
- Storage mounts, SSH and Jellyfin verified after reboot.

## 9. Next Steps

*Progress updated through 3 December 2026; unchecked items remain pending.*

- [x] Complete cable replacements and physical organisation.
- [x] Diagnose the backup failure and verify the manual copy.
- [x] Confirm mount persistence across reboot.
- [x] Configure and test console blanking.
- [ ] Verify the next scheduled backup at 03:00.
- [ ] Perform a recovery test and consider improved backup logging and mount identity validation.
- [ ] Attempt recovery of the incomplete CD track and verify the latest FLAC files.
- [ ] Restore missing album artwork.

[Return to project overview](../README.md)
