# Day 6: Multi-Device Administration and Bash Automation

**Date:** 29 November 2026  
**Project:** Home Lab Journey  
**Phase:** Self-Hosted Media Server  
**Status:** Completed (session checkpoint)

## 1. Objective

Extend secure administration to a second Windows computer, troubleshoot private Jellyfin access, expand the music library and develop a reusable Bash utility for compilation metadata.

## 2. Environment

| Component | Specification |
|---|---|
| Physical server | Acer Aspire S5-371T |
| Operating system | Ubuntu Server 24.04.5 LTS |
| CPU / memory | Intel Core i7-6500U / 8 GB RAM |
| Storage | Samsung 512 GB SSD |
| Network | Gigabit Ethernet and Tailscale |
| Clients | Windows desktop and HP laptop |
| Remote administration | OpenSSH with independent ED25519 keys |
| Media service | Jellyfin 12.4.0 (reported by HTTP endpoint) |
| Optical drive | ORIGBELIE BT524 |
| Optical drive interface | USB-A (USB 3.0) |
| Utilities | abcde, cdparanoia, flac, metaflac, nano, SCP, Bash |

## 3. Tasks Performed

- Located the HP laptop's existing SSH key pair in PowerShell and transferred only the public key to the desktop.
- Appended the laptop public key to the server's authorised keys without removing the desktop key or enabling password authentication.
- Verified two concurrent SSH sessions using `who`.
- Imported four audio CDs with manual CDDB metadata and FLAC encoding.
- Verified file integrity using `flac -t`.
- Converted scanned front and back covers to JPEG, transferred them with SCP, renamed files during transfer and reused artwork with local `cp`.
- Checked media ownership and permissions; the Jellyfin group retained access.
- Diagnosed a Jellyfin HTTP 503 response over Tailscale and added the two computers' individual addresses to the application's LAN classification.
- Verified Jellyfin access from both computers, including through the Tailscale address.
- Inspected embedded artist tags and automated compilation-specific album artist tagging.
- Created, permissioned and tested a reusable Bash script on the physical server.

### Media imports

| Album / disc | Tracks | Format |
|---|---:|---|
| Crave Vol. 5, Disc 1 | 22 | FLAC |
| Crave Vol. 5, Disc 2 | 19 | FLAC |
| Crave Vol. 5, Disc 3 | 18 | FLAC |
| Crave Vol. 9, Disc 2 | 19 | FLAC |
| **Total new tracks** | **78** | FLAC |

Crave Vol. 9 Disc 1 was missing from the case, so only Disc 2 was imported. With the 31 tracks recorded on Day 5, the cumulative documented import count is 109. Original audio and artwork remain on the private server and are not distributed through this repository.

## 4. Troubleshooting

### Issue 1: HP laptop public-key authentication failure

The laptop previously reached SSH but received `Permission denied (publickey)`.

### Resolution

Used the existing desktop session to append the laptop public key to `~/.ssh/authorized_keys`. Kept both keys separate and verified a new laptop login. No SSH service restart was necessary.

### Issue 2: MusicBrainz metadata lookup failure

The online lookup reported a busy server or no matching entry. abcde generated placeholder track titles.

### Resolution

Edited CDDB metadata using the physical track listings. Preserved disc identifiers and extended fields, used zero-based track numbering and selected the multi-artist Artist / Title format.

### Issue 3: Jellyfin unavailable over Tailscale

The web interface loaded, but the connection failed. The public server-information endpoint returned HTTP 503 over Tailscale and HTTP 200 over the LAN.

### Resolution

Inspected Jellyfin networking settings. Remote connections were disabled, and the LAN list previously included the local subnet and the phone's specific address. Added desktop and laptop Tailscale IPv4 addresses using /32 entries, retaining the existing restrictions. The endpoint then returned HTTP 200 over Tailscale. Browser access was verified on both computers. No router port forwarding or firewall changes were made during this fix. LAN classification is not a substitute for firewall rules or tailnet access policies.

### Issue 4: Missing compilation artist display

Jellyfin displayed the first track artist as the album artist and omitted artist labels from most track rows.

### Resolution

Inspected FLAC tags with metaflac and found individual ARTIST tags but missing ALBUMARTIST entries in the sampled files. Used a Bash pipeline to collect distinct track artist credits and assign the same set as repeated ALBUMARTIST tags on each disc. Refreshed Jellyfin metadata and verified the improved display. Disc 1 initially showed partial results while artists were gradually indexed. This is a deliberate custom display preference, not the conventional Various Artists compilation tagging scheme.

### Issue 5: Shell path and wildcard errors

Unquoted parentheses caused a Bash syntax error. Running the FLAC test in the parent directory produced a file-not-found error.

### Resolution

Used quoted paths, `pwd` and `cd` to confirm the correct album directory before expanding the FLAC wildcard.

### Issue 6: Repetitive tagging commands

Repeatedly pasting the same Bash commands increased the chance of mistakes.

### Resolution

Saved a reusable script at `~/scripts/album-artists.sh`, added argument and file checks, a preview, confirmation and an error message for failed updates. Checked syntax, granted owner execution permission and exercised success and cancellation paths.

## 5. Verification and Results

| Verification | Result |
|---|---|
| Desktop and HP SSH sessions | Both connected simultaneously |
| Local Jellyfin HTTP endpoint | 200 OK |
| Tailscale Jellyfin HTTP endpoint | 503 before / 200 after |
| Desktop and HP Jellyfin access | Confirmed |
| Audio CDs imported | 4 |
| New FLAC tracks | 78 |
| Crave Vol. 5 integrity checks | All three discs passed |
| Crave Vol. 9 Disc 2 integrity check | Completion reported |
| Artwork transfer and local copy | Verified |
| Bash syntax and executable permission | Passed |
| Script cancellation and metadata update | Passed |
| Post-update album artist count | 19 on test disc, reported successful |
| Missing argument and no-FLAC handling | Expected messages verified |
| Final post-script FLAC integrity check | Completion acknowledged; full output not captured |

The integrity command checks FLAC stream integrity, not bit-perfect agreement with the original disc. The script has not been tested against every possible filesystem or metadata failure.

### Screenshots and Verification

#### Concurrent SSH sessions

![Two simultaneous SSH terminal sessions, identifying information cropped](images/day-006-ssh-sessions.png)

The two pseudo-terminals demonstrate concurrent access. Usernames and network addresses are excluded.

#### Multi-artist CDDB configuration

![Multi-artist CDDB selection in the terminal](images/day-006-multi-artist-selection.png)

Selected Artist / Title to preserve the individual performers and titles.

#### Audio integrity validation

![Excerpt of successful FLAC integrity checks](images/day-006-flac-integrity.png)

Terminal excerpt showing successful checks from Disc 1. Screenshots are cropped and converted to monochrome for privacy and compactness; raw keys, addresses, account information and cover artwork are excluded.

### Reusable automation utility

[album-artists.sh](../scripts/album-artists.sh) and [usage guide](../scripts/README.md)

The script reads artist credits, previews the proposed tags and requests explicit confirmation. It does not re-encode audio.

## 6. Commands Learned

| Command | Purpose |
|---|---|
| `Get-ChildItem`, `Get-Content` | Locate files and read a public key in PowerShell |
| `who` | Inspect active login sessions |
| `curl.exe -i` | Inspect HTTP response headers |
| `cd ..`, `pwd`, `ls -lh` | Navigate and inspect files |
| `eject /dev/sr0` | Eject the optical disc |
| `lsblk` | Identify optical and storage devices |
| `cdparanoia -Q -d /dev/sr0` | Inspect audio track contents |
| `abcde -d /dev/sr0 -o flac` | Extract audio to FLAC |
| `flac -t -- *.flac` | Test file integrity |
| `scp` | Secure file transfer between devices |
| `cp` | Copy files within the server |
| `metaflac` | Read and modify embedded tags |
| `sort -u`, `sed`, `wc -l` | Process and count text |
| `mapfile`, arrays, loops, conditionals | Bash automation |
| `mkdir -p`, `nano` | Create directories and edit scripts |
| `bash -n` | Validate Bash syntax |
| `chmod u+x` | Grant owner execution permission |
| `exit` | Close a shell session |

## 7. Challenges and Lessons Learned

- Distinguish network reachability, application access policies and user authentication.
- Use a known working connection to compare HTTP responses before changing settings.
- Preserve existing access while adding device-specific credentials.
- Treat filenames and embedded media metadata as separate data.
- Verify working directories and quote special characters.
- Use pipelines, arrays and loops to reduce repetitive administration.
- Test cancellation and invalid inputs before trusting a script with real data.
- Allow background indexing to finish before repeating a refresh.

This session involved AI-assisted guidance. I executed the commands on physical hardware, inspected the results, tested the proposed fixes and practised repeating the workflow from both computers.

## 8. Outcome

Resolved the remaining HP laptop SSH issue and restored private Jellyfin access from both Windows clients. Imported 78 additional tracks across four discs, verified artwork transfers and developed a reusable Bash tagging utility. The cumulative documented library contains 109 tracks. The media server and automation remain in active development.

## 9. Next Steps

- [x] Authorise the HP laptop SSH key.
- [x] Verify simultaneous SSH connections.
- [x] Resolve private Jellyfin access failure.
- [x] Expand the music library and artwork.
- [x] Develop and test the reusable Bash tagging utility.
- [ ] Test missing directory, missing individual artist tags and partial-write failures on disposable copies.
- [ ] Establish backup and recovery procedures.
- [ ] Verify service persistence and restart recovery.
- [ ] Review tailnet and firewall access policies.
- [ ] Configure HTTPS when appropriate.
- [ ] Develop Python maintenance automation.
