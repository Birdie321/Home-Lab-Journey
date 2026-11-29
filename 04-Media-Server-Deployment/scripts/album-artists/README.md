# Compilation Album Artist Utility

## Purpose

`album-artists.sh` is the Bash utility developed on Day 6. It collects distinct ARTIST credits from FLAC files in one directory and replaces ALBUMARTIST tags on all matching files with that same set of credits. This is a custom Jellyfin display preference, not standard compilation tagging.

## Simple Explanation (Revision Guide)

The script collects artist names from the songs in a compilation album, removes duplicates and displays the resulting list in the SSH terminal. After I confirm the changes, it adds the complete list of artists to every track as album artist metadata.

### How it works

1. Finds the FLAC files in the selected album directory.
2. Reads the existing ARTIST tags from those files.
3. Removes duplicate artist credits and prepares ALBUMARTIST tags.
4. Displays the number of FLAC files and the list of unique artist credits.
5. Asks for confirmation: y to apply the changes or n to cancel.
6. Replaces the ALBUMARTIST tags on every FLAC file with the collected list.

### Before and after example

| Song | Original ARTIST tag (unchanged) | ALBUMARTIST tags after running the script |
|---|---|---|
| Song 1 | Artist A | Artist A, Artist B |
| Song 2 | Artist B | Artist A, Artist B |
| Song 3 | Artist A | Artist A, Artist B |

The script writes two separate ALBUMARTIST tags to each file in this example. After a Jellyfin metadata refresh, both artists can appear at the album level, while each song retains its individual artist. The script modifies metadata, not the audio, and does not refresh Jellyfin automatically.

**When to use it:** Multi-artist compilations such as Crave Vol. 5 or Crave Vol. 9. Single-artist albums such as U2 or Seal II do not need this workflow.

**Remember:** From inside the compilation album directory, run `~/scripts/album-artists.sh .`. The dot represents the current directory. Review the preview before confirming.

### Visual example in Jellyfin

![Labelled screenshot of the compilation album artist list and individual track artist credit](images/album-artists-annotated.png)

The blue annotation identifies the album-level ALBUMARTIST credits updated by the script. The green annotation identifies the original ARTIST credit of an individual song, which the script preserves. The workflow panel summarises the process for future revision.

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

See [Day 6 documentation](../../Day-006-Multi-Device-Administration-and-Bash-Automation.md).
