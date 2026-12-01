# Media Backup Utility

## Purpose

The Day 7 Bash utility copies media from the primary HDD to the backup HDD using rsync. The installed copy runs daily through cron.

## Simple Explanation (Revision Guide)

1. Enable strict shell error handling.
2. Define the source and destination directories.
3. Check both mount points before copying.
4. Record the start time.
5. Copy new and changed files while retaining destination-only files.
6. Record successful completion.

## Requirements

Linux, Bash, rsync, mounted primary and backup storage, and appropriate permissions. See [Day 7](../../Day-007-Storage-Expansion-and-Backup-Automation.md) for the deployed configuration.

## Usage

Confirm both intended drives are mounted before running the script. Validate syntax with `bash -n media-backup.sh`. The root-owned installed copy uses the paths documented in Day 7.

Check the scheduled job and backup log following the first overnight run.

## Test Results

| Test | Outcome |
|---|---|
| Bash syntax check | Passed |
| Initial source-to-backup checksum comparison | No differences |
| Manual incremental backup | Passed |
| Manual logged invocation | Passed |
| Cron configuration | Configured |
| First scheduled execution | Pending |
| Recovery test | Pending |
| Missing-mount handling | Implemented; disconnect test pending |

## Limitations

The script relies on mount points rather than validating drive UUIDs. The local copy does not provide version history, protection against all accidental overwrites, or off-site recovery. Future improvements include recovery testing, log rotation and mount identity validation.

[Source code](media-backup.sh) | [Return to scripts](../README.md)
