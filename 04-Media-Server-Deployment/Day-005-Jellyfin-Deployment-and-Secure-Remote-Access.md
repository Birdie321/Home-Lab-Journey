# Day 5: Jellyfin Deployment and Secure Remote Access

**Date:** 28 November 2026  
**Project:** Home Lab Journey  
**Phase:** Self-Hosted Media Server  
**Status:** Completed (HP laptop SSH authorisation pending)

## 1. Objective

Deploy a self-hosted family media server, organise personal media, configure standard user accounts and validate local and remote streaming.

## 2. Environment

| Component | Specification |
|---|---|
| Laptop | Acer Aspire S5-371T |
| Processor | Intel Core i7-6500U |
| CPU Cores | 2 |
| CPU Threads | 4 |
| Memory | 8 GB RAM |
| Storage | Samsung 512 GB SSD |
| Operating System | Ubuntu Server 24.04.5 LTS |
| External Optical Drive | ORIGBELIE BT524 |
| Optical Drive Interface | USB-A (USB 3.0) |
| Optical Drive Use | Audio CD reading and extraction |
| Network | Gigabit Ethernet |
| Media Software | Jellyfin |
| Private Networking | Tailscale |
| Audio Format | FLAC |
| Clients | Windows and iOS |

### Physical Setup

![ORIGBELIE external optical drive and Acer media server](images/optical-drive.jpg)

The ORIGBELIE BT524 external USB optical drive is used to import audio CDs into the FLAC music library.

## 3. Tasks Performed

- Verified server connectivity and system health.
- Reviewed and applied an available Secure Boot database update.
- Verified successful reboot and service health.
- Downloaded Jellyfin and verified the installation script checksum.
- Installed and configured the media server.
- Reviewed firewall protection and media directory permissions.
- Configured music and family video libraries.
- Connected and tested an external USB optical drive.
- Imported two CDs into lossless FLAC files.
- Configured and tested a standard family account.
- Tested lid-closed operation and monitored resource usage.
- Established private remote access using Tailscale.
- Verified streaming over mobile data in the browser and mobile application.
- Added scanned front-cover artwork to both albums.
- Installed Tailscale on the desktop and verified SSH over the private network.
- Generated a separate ED25519 SSH key on the HP laptop.

## 4. Troubleshooting

### Issue 1: Firmware Update Pending Reboot

The firmware update command was accidentally suspended.

### Resolution

Resumed the command, inspected the update history and rebooted the server after confirming the update status. Verified successful installation and zero failed services.

### Issue 2: Music Library Initially Empty

The audio files were present, but Jellyfin had not indexed the first album.

### Resolution

Verified file presence and permissions, triggered a manual library scan and confirmed successful playback.

### Issue 3: Compilation Track Metadata

The second CD required manual metadata entry. An omitted track title caused twelve track labels to be incorrect.

### Resolution

Compared the filenames and embedded tags against the original CD, corrected the affected artist and title tags using metaflac, renamed the files and verified the track order. No audio re-encoding was necessary.

### Issue 4: Compilation Album Grouping

The compilation did not initially display the individual songs correctly.

### Resolution

Identified missing album artist metadata, assigned a consistent compilation album artist and rescanned the library. Verified all fifteen song titles and artists.

### Issue 5: Mobile App Connectivity

The application initially retained the local server address when switching to mobile data.

### Resolution

Updated the application's server connection for private remote access and confirmed playback over 5G.

### Issue 6: Tailscale CLI Not Recognised

PowerShell did not recognise the Tailscale command immediately after installation.

### Resolution

Reopened PowerShell and confirmed all four devices appeared in the tailnet.

### Issue 7: HP Laptop SSH Authentication

The HP laptop reached the server through Tailscale, but SSH returned `Permission denied (publickey)`. The laptop generated its own ED25519 key pair. Server-side authorisation is pending because the existing administrative workstation was unavailable.

## 5. Verification and Results

| Verification | Result |
|---|---|
| System updates | Up to date |
| Secure Boot database update | Successful |
| Failed system services after reboot | 0 |
| Jellyfin deployment | Successful |
| Desktop playback | Passed |
| Mobile playback on home network | Passed |
| Standard user playback | Passed |
| Administrator dashboard restriction | Passed |
| Headless operation | Passed |
| Remote playback over 5G | Passed |
| Albums imported | 2 |
| FLAC tracks imported | 31 |
| Compilation metadata | Verified |
| Custom album artwork | Both albums displayed correctly |
| Tailscale devices registered | 4 |
| Desktop Tailscale ping | Passed (2 ms) |
| Desktop SSH over Tailscale | Passed |
| HP laptop SSH authentication | Pending public-key authorisation |

### System Performance

| Metric | Lid Open | Lid Closed |
|---|---:|---:|
| CPU idle | 99.4% | 99.7% |
| Jellyfin resident memory | 387 MiB | 386 MiB |
| Swap usage | 0 MiB | 0 MiB |

CPU package temperature measured 33°C during the lid-closed test. These measurements represent a light music streaming workload.

### Security Concepts Applied

- Least-privilege user access.
- Firewall management.
- Software integrity verification.
- Secure Boot maintenance.
- Encrypted private networking.

Network addresses, account identifiers, credentials and detailed access policies are excluded from this public documentation.

### Screenshots and Verification

#### Audio CD Import

![CD extraction, encoding and tagging completed](images/cd-ripping-completed.png)

The final track of the first CD completed extraction, encoding and tagging successfully.

![Sixteen FLAC track filenames](images/flac-track-files.png)

Verified the sixteen FLAC files created during the first album import.

#### Jellyfin Library

![First album indexed in Jellyfin](images/jellyfin-music-library.png)

Confirmed the first album appeared following a library scan.

#### Headless Server Monitoring

![CPU and memory usage during lid-closed operation](images/lid-closed-resource-usage.png)

The server remained responsive with 99.7% CPU idle during the lid-closed test.

![Hardware temperature readings](images/cpu-temperature.png)

The CPU package temperature measured 33°C during the test.

#### Private Remote Access

<img src="images/remote-access-over-5g.png" alt="Jellyfin sign-in page loaded over 5G" width="300">

Verified the Jellyfin sign-in page loaded over mobile data using Tailscale. The server address is obscured for privacy.

#### Custom Album Artwork

![Two albums with scanned cover artwork in Jellyfin](images/album-artwork.jpg)

Scanned the original CD covers, converted the images to JPEG and uploaded them as primary album images in Jellyfin.

#### Desktop Tailscale Troubleshooting

![PowerShell Tailscale command not recognised](images/tailscale-cli-error.jpg)

Reopening PowerShell resolved the command availability issue. A subsequent Tailscale ping returned a response in 2 ms, and an authenticated SSH session succeeded.

#### HP Laptop Authentication

![SSH public-key authentication error](images/hp-ssh-authentication-error.png)

The separate laptop key has been generated. Authentication remains pending; password authentication was not enabled.

## 6. Commands Learned

| Command | Purpose |
|---|---|
| `apt update` | Refresh package information |
| `fwupdmgr` | Manage firmware updates |
| `sha256sum` | Verify file integrity |
| `systemctl` | Inspect system services |
| `lsblk` | Identify storage devices |
| `cdparanoia` | Inspect audio CDs |
| `abcde` | Import CD audio |
| `metaflac` | Edit FLAC metadata |
| `nano` | Edit text files |
| `find` | Locate files |
| `du` | Inspect storage usage |
| `top` | Monitor resource usage |
| `sensors` | Inspect hardware temperatures |
| `tailscale status` | Inspect private network device status |
| `tailscale ping media-server` | Verify private connectivity |
| `ssh-keygen` | Generate a device-specific SSH key pair |
| `exit` | Disconnect an SSH session without shutting down the server |

## 7. Challenges and Lessons Learned

- Verify firmware updates following a reboot.
- Confirm software integrity before installation.
- Distinguish embedded media tags from filenames.
- Use consistent album artist tags for compilations.
- Review resource usage before restarting a service.
- Test application permissions using separate user accounts.
- Verify services across different client devices and networks.
- Distinguish network connectivity from SSH authentication.
- Keep SSH keys separate for each client device.

This session involved AI-assisted guidance and independent practical troubleshooting. I executed commands, corrected metadata, configured services and verified results on physical hardware.

## 8. Outcome

Successfully deployed a functioning family media server using repurposed hardware. Verified local and remote music playback, standard account access and headless operation. Imported 31 FLAC tracks, resolved compilation metadata issues, added album artwork and verified desktop SSH over Tailscale. HP laptop authentication remains pending.

## 9. Next Steps

*Progress updated through 1 December 2026; unchecked items remain pending.*

- [x] Complete firmware maintenance.
- [x] Deploy Jellyfin.
- [x] Configure media libraries.
- [x] Verify local media playback.
- [x] Test standard user accounts.
- [x] Verify private remote streaming.
- [x] Authorise the HP laptop public key using existing administrative access and verify SSH.
- [x] Import additional CDs and add album covers.
- [ ] Verify service persistence and restart recovery.
- [ ] Review access policies.
- [ ] Configure HTTPS.
- [x] Establish backups.
- [x] Add privacy-reviewed setup photographs.
- [ ] Develop Python maintenance automation.
