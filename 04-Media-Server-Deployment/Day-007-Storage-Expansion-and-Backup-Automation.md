# Day 7: Storage Expansion and Backup Automation

**Date:** 30 November – 1 December 2026  
**Project:** Home Lab Journey  
**Phase:** Self-Hosted Media Server  
**Status:** Completed (hardware preparation and deployment; scheduled backup verification pending)

## 1. Objective

Expand the Acer media server with dedicated external storage, establish automated backups, migrate the existing music library and troubleshoot the optical drive.

## 2. Hardware Expansion

| Component | Specification / role |
|---|---|
| Internal SSD | Samsung 512 GB; Ubuntu, Jellyfin and applications |
| Primary HDD | WD Elements SE 2 TB; media storage |
| Backup HDD | WD Elements SE 2 TB; recovery copy |
| USB hub | TP-Link UH720 powered USB 3.0 hub |
| Optical drive | ORIGBELIE BT524 |
| Network | TP-Link TL-SG105 switch and UE300C Ethernet adapter |

On 30 November and 1 December, I reorganised the two-shelf setup, planned separate storage and networking areas, installed cable management accessories and purchased a second 2 TB HDD for backups. The upper shelf houses the Acer laptop and networking equipment; the lower shelf is reserved for storage and CD extraction. Additional replacement and extension cables were pending.

![Shelf layout during hardware preparation](images/day-007-shelf.jpg)

| Device | Connection |
|---|---|
| Primary HDD | Acer USB 3.0 directly |
| Backup HDD | Powered UH720 data port |
| Optical drive | UH720 data port plus auxiliary power |
| Gigabit Ethernet adapter | Acer USB-C |

## 3. Storage Configuration

I inspected devices using `lsblk`, `lsusb -t` and `/dev/disk/by-path/`, then matched the physical drive serial numbers before formatting. Both HDDs negotiated USB 3.0 (5 Gbps).

After confirming both external drives were empty, I formatted their existing NTFS partitions as ext4, assigning PRIMARY and BACKUP labels. The internal SSD was left unchanged.

```bash
# Example only: replace placeholders after verifying the intended empty drives.
sudo mkfs.ext4 -L PRIMARY /dev/<primary-partition>
sudo mkfs.ext4 -L BACKUP /dev/<backup-partition>
sudo mkdir -p /mnt/primary /mnt/backup
sudo cp /etc/fstab /etc/fstab.bak
```

I added UUID-based entries to `/etc/fstab` (actual UUIDs omitted here):

```text
UUID=<primary-uuid> /mnt/primary ext4 defaults,nofail 0 2
UUID=<backup-uuid> /mnt/backup ext4 defaults,nofail 0 2
```

```bash
sudo systemctl daemon-reload
sudo mount -a
df -h /mnt/primary /mnt/backup
```

Both drives mounted successfully, each reporting 1.8 TiB capacity and approximately 1.7 TiB available. UUIDs avoid dependence on changing device names, while nofail permits booting without the external drives. A reboot test remains pending.

## 4. Directory Structure and Permissions

```text
/mnt/primary/media/
├── music/
└── family/
    ├── photos/
    └── videos/
/mnt/backup/media/
```

```bash
sudo mkdir -p /mnt/primary/media/{music,family/photos,family/videos}
sudo mkdir -p /mnt/backup/media
sudo chown -R <media-owner>:jellyfin /mnt/primary/media
sudo chmod -R 2750 /mnt/primary/media
```

The directories were empty when permissions were applied. Setgid supports inherited group ownership; Jellyfin receives group read and traversal access.

## 5. Media Migration and Verification

I copied the existing collection without deleting the original:

```bash
sudo rsync -avh --progress /srv/media/music/ /mnt/primary/media/music/
sudo rsync -avnc --itemize-changes /srv/media/music/ /mnt/primary/media/music/
sudo rsync -avh --progress /mnt/primary/media/ /mnt/backup/media/
sudo rsync -avnc --itemize-changes /mnt/primary/media/ /mnt/backup/media/
```

| Test | Result |
|---|---|
| Files transferred | 144 |
| Collection size | 3,984,460,209 bytes |
| SSD to primary transfer | 109.19 MB/s reported |
| Primary to backup transfer | 91.62 MB/s reported |
| Checksum comparison (both copies) | No differences reported |

![Migration transfer summary](images/day-007-migration.jpg)

I updated Jellyfin music and family library paths to the primary HDD and verified music playback. Some artwork previously uploaded through Jellyfin was missing after the migration; restoring local cover.jpg files is deferred. I renamed the original music directory to /srv/media/music-old and confirmed playback again. The original copy has not been deleted.

## 6. Backup Automation

I wrote a Bash script with strict error handling and mount checks, tested its syntax and executed a manual backup. The script copies new and modified files without deleting destination-only files.

```bash
#!/bin/bash
set -euo pipefail
SOURCE="/mnt/primary/media/"
DEST="/mnt/backup/media/"
if ! mountpoint -q /mnt/primary || ! mountpoint -q /mnt/backup; then
    echo "Backup failed: Storage drive not mounted."
    exit 1
fi
echo "Backup started: $(date)"
rsync -avh -- "$SOURCE" "$DEST"
echo "Backup completed: $(date)"
```

I installed a root-owned copy, configured Sydney time and scheduled the job through root's crontab.

```bash
sudo timedatectl set-timezone Australia/Sydney
sudo install -o root -g root -m 750 ~/scripts/media-backup.sh /usr/local/sbin/media-backup
sudo crontab -e
```

```cron
0 3 * * * /usr/local/sbin/media-backup >> /var/log/media-backup.log 2>&1
```

The cron service was checked, and a manual invocation of the logged command recorded a successful backup at 18:59:48 AEDT on 1 December. The first scheduled 03:00 run is due the following morning. This is a local incremental copy, not a versioned or off-site backup. Further work includes a restore test, UUID validation and log rotation.

## 7. CD Extraction Configuration

I created ~/.abcde.conf:

```bash
OUTPUTDIR="/mnt/primary/media/music"
OUTPUTTYPE="flac"
WAVOUTPUTDIR="/var/tmp"
CDROMREADERSYNTAX="cdparanoia"
CDPARANOIA="cdparanoia"
```

The ripping command checks the primary mount before starting:

```bash
mountpoint -q /mnt/primary && abcde -d /dev/sr0
```

## 8. Optical Drive Troubleshooting

The optical drive repeatedly disconnected during disc detection and extraction. Kernel logs showed USB disconnects, reconnects and device resets. abcde reported no audio tracks, despite successful manual queries with cdparanoia and cd-discid.

I compared reader settings, inspected the abcde query logic, used Bash tracing to locate the metadata prompt, and manually populated the CDDB template for Chris Brown's Exclusive. Extraction subsequently failed with SCSI transport errors and “No such device”.

Moving USB ports alone did not resolve the issue. I connected the original auxiliary USB power cable alongside the data cable to the powered hub. The interrupted extraction resumed using cached metadata and completed. The previously failing Bon Jovi disc also completed, supporting the insufficient-power diagnosis.

![Optical extraction resumed successfully](images/day-007-optical.jpg)

## 9. Media Imports and Metadata

| Album / disc | Tracks |
|---|---:|
| Chris Brown – Exclusive (2007) | 16 |
| Bon Jovi – These Days (1995) | 14 |
| The Black Eyed Peas – Elephunk (2003) | 14 |
| Wild Volume 8 (Disc 1, 1999) | 19 |
| Wild Volume 8 (Disc 2, 1999) | 20 |
| **Total** | **83** |

I confirmed all five discs were extracted to the primary HDD. Full FLAC integrity output was captured for Chris Brown and Bon Jovi; Elephunk verification was confirmed, and the Wild discs were processed through the compilation metadata utility. The final scheduled backup and refreshed Jellyfin display remain to be checked.

The Wild compilation initially displayed Alex K as the album artist. I reused the Day 6 [album artist utility](scripts/album-artists/README.md) for both discs, preserving individual ARTIST tags while applying the custom multi-credit ALBUMARTIST display preference.

![Compilation artist tag preview](images/day-007-artists.jpg)

## 10. Results and Next Steps

- Dedicated 2 TB media and 2 TB backup drives configured and mounted.
- Existing music migrated and checksum-verified on both drives.
- Jellyfin playback confirmed from external storage.
- Daily backups configured and manually tested with logging.
- Optical drive power issue resolved during testing.
- Five discs imported, adding 83 tracks.
- Pending: verify scheduled backup, test mount persistence and restore, restore missing artwork, verify final compilation metadata display, and clean up the retained SSD copy only after all checks.

[Return to project overview](../README.md)
