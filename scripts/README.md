# Compilation Album Artist Utility

## Purpose

`album-artists.sh` is the Bash utility developed on Day 6. It collects distinct ARTIST credits from FLAC files in one directory and replaces ALBUMARTIST tags on all matching files with that same set of credits. This is a custom Jellyfin display preference, not standard compilation tagging.

## Requirements

Ubuntu/Linux, Bash, metaflac (FLAC utilities), and write access to the selected album files.

## Usage

```bash
bash -n album-artists.sh
chmod u+x album-artists.sh
./album-artists.sh '/path/to/compilation'
```

If installed in ~/scripts, run from the album directory:

```bash
~/scripts/album-artists.sh .
```

Review the preview. Enter y to replace existing album artist tags, or n to cancel. Back up the original files or metadata before modifying a new album. The script does not re-encode audio.

Verify:

```bash
metaflac --show-tag=ARTIST --show-tag=ALBUMARTIST ./01.*.flac
flac -t -- *.flac
```

## Test results

| Test | Outcome |
|---|---|
| Syntax check | Passed |
| Owner execution permission | Passed |
| 19-track compilation preview | Passed |
| Cancellation | Passed |
| Metadata update and verification | Reported successful |
| No arguments | Usage message |
| Directory with no FLAC files | Error message |
| Post-update FLAC test | Completion acknowledged, full output not captured |

## Limitations

Version 1.0 intentionally replaces existing ALBUMARTIST tags. It does not back up files, validate every track has a nonempty ARTIST field, guarantee atomic changes across files, recurse into subdirectories, or split featured-artist credits. A failed update can leave a partially modified album. Use only with the intended compilation folder. Future improvements should include dry-run options, individual tag checks, backups, and tests on disposable fixtures.

See [Day 6 documentation](../04-Media-Server-Deployment/Day-006-Multi-Device-Administration-and-Bash-Automation.md).
