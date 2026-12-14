# Home Lab Journey

## Project Overview

This repository documents my journey from building a virtual home lab to developing dedicated physical IT infrastructure.

My goal is to develop practical technical skills in preparation for a Bachelor of Information and Communications Technology, majoring in Networking and Cloud Computing.

The current project focuses on deploying a self-hosted family media server using repurposed hardware, Linux, secure networking and remote administration.

## Current Server Setup

![Acer media server with labelled external HDDs, powered USB hub, Ethernet switch and optical drive](04-Media-Server-Deployment/images/current-server-setup-day-008.jpg)

The Acer laptop operates with its lid closed, using wired Gigabit Ethernet, two 2 TB external HDDs, a powered USB hub and an ORIGBELIE BT524 external optical drive for CD imports. The console blanks after 60 seconds of inactivity while the server continues running. Replacement HDD cables and optical drive extensions complete the two-shelf layout.

## Learning Objectives

- Linux administration
- Computer networking
- Virtualisation
- Server administration
- Bash and Python automation
- Cybersecurity
- Cloud computing
- Infrastructure troubleshooting
- Technical documentation

## Current Hardware

### Desktop Workstation

| Component | Specification |
|---|---|
| Processor | AMD Ryzen 7 9800X3D |
| CPU Cores | 8 |
| CPU Threads | 16 |
| RAM | 32 GB |
| Storage | 2 NVMe SSDs |
| Host OS | Windows 11 |
| Virtualisation | Enabled |

### Physical Server

| Component | Specification |
|---|---|
| Laptop | Acer Aspire S5-371T |
| Processor | Intel Core i7-6500U |
| CPU Cores | 2 |
| CPU Threads | 4 |
| RAM | 8 GB |
| Internal Storage | Samsung 512 GB SSD |
| Operating System | Ubuntu Server 24.04.5 LTS |
| Hostname | media-server |
| Firmware | UEFI |
| Secure Boot | Enabled |

### Storage and USB Infrastructure

| Component | Specification |
|---|---|
| Primary HDD | WD Elements SE 2 TB |
| Backup HDD | WD Elements SE 2 TB |
| External HDD filesystem | ext4 |
| USB Hub | TP-Link UH720 (externally powered) |
| USB Data Ports | 7 × USB 3.0 |
| USB Charging Ports | 2 |
| Primary HDD Connection | Direct USB 3.0 |
| Backup HDD Connection | Powered USB hub |
| Backup Method | rsync |
| HDD cables | Replacement USB data cables |

### Optical Drive

| Component | Specification |
|---|---|
| Model | ORIGBELIE BT524 |
| Interface | USB-A (USB 3.0) |
| Use | Audio CD reading and extraction |
| Connections | Data and auxiliary power via USB extensions |

### Networking Equipment

| Component | Specification |
|---|---|
| Network Switch | TP-Link TL-SG105 |
| Switch Type | Unmanaged |
| Ethernet Ports | 5 |
| Port Speed | 10/100/1000 Mbps |
| Network Adapter | TP-Link UE300C |
| Adapter Interface | USB-C to Gigabit Ethernet |
| Network Cabling | Cat6 Ethernet |
| Negotiated Link Speed | 1 Gbps |
| IPv4 Address Assignment | DHCP with reservation |
| Remote Administration | OpenSSH |

## Project Roadmap

- [x] Phase 1: Virtual Home Lab
- [x] Phase 2: Physical Server Installation
- [x] Phase 3: Networking Infrastructure
- [x] Phase 4: Local Remote Server Administration
- [x] Phase 5: Initial Security Hardening
- [x] Phase 6: Headless Server Configuration
- [x] Phase 7: Self-Hosted Media Server
- [x] Phase 8: Secure Remote Access with Tailscale
- [ ] Phase 9: Python Automation
- [ ] Phase 10: Cloud Infrastructure

## Project Documentation

### 01 - Virtualisation

| Session | Documentation | Status |
|---|---|---|
| Day 1 | [Ubuntu Server Installation](01-Virtualisation/Day-001-Ubuntu-Server-Installation.md) | Completed |
| Day 2 | [Ubuntu Server Maintenance](01-Virtualisation/Day-002-Ubuntu-Server-Maintenance.md) | Completed |

### 02 - Physical Server Deployment

| Session | Documentation | Status |
|---|---|---|
| Day 3 | [Physical Server Installation and Troubleshooting](02-Physical-Server-Deployment/Day-003-Physical-Server-Installation.md) | Completed |

### 03 - Network Configuration

| Session | Documentation | Status |
|---|---|---|
| Day 4 | [Network Configuration and Server Hardening](03-Network-Configuration/Day-004-Network-Configuration-and-Server-Hardening.md) | Completed |

### 04 - Media Server Deployment

| Session | Documentation | Status |
|---|---|---|
| Day 5 | [Jellyfin Deployment and Secure Remote Access](04-Media-Server-Deployment/Day-005-Jellyfin-Deployment-and-Secure-Remote-Access.md) | Completed |
| Day 6 | [Multi-Device Administration and Bash Automation](04-Media-Server-Deployment/Day-006-Multi-Device-Administration-and-Bash-Automation.md) | Completed |
| Day 7 | [Storage Expansion and Backup Automation](04-Media-Server-Deployment/Day-007-Storage-Expansion-and-Backup-Automation.md) | Completed |
| Day 8 | [Storage Reliability and Server Maintenance](04-Media-Server-Deployment/Day-008-Storage-Reliability-and-Server-Maintenance.md) | Completed |
| Day 9 | [Media Server Health Check and Updates](04-Media-Server-Deployment/Day-009-Media-Server-Health-Check-and-Updates.md) | Completed |

### Automation

- [Media server scripts](04-Media-Server-Deployment/scripts/README.md)
  - [Compilation album artist utility](04-Media-Server-Deployment/scripts/album-artists/README.md) ([source code](04-Media-Server-Deployment/scripts/album-artists/album-artists.sh))
  - [Media backup utility](04-Media-Server-Deployment/scripts/media-backup/README.md) ([source code](04-Media-Server-Deployment/scripts/media-backup/media-backup.sh))

## Milestones Achieved

| Milestone | Date Completed |
|---|---|
| Virtual Ubuntu Server deployment | 22 November 2026 |
| Linux system maintenance | 23 November 2026 |
| Physical Ubuntu Server deployment | 25 November 2026 |
| Gigabit Ethernet connectivity | 27 November 2026 |
| Local SSH remote administration | 27 November 2026 |
| Initial server security hardening | 27 November 2026 |
| Headless server configuration | 27 November 2026 |
| DHCP reservation and network verification | 27 November 2026 |
| Jellyfin media server deployment | 28 November 2026 |
| Local and remote media streaming | 28 November 2026 |
| Standard user access verification | 28 November 2026 |
| FLAC audio import and metadata troubleshooting | 28 November 2026 |
| Custom album artwork in Jellyfin | 28 November 2026 |
| Desktop SSH administration over Tailscale | 28 November 2026 |
| HP laptop SSH authorisation and concurrent sessions | 29 November 2026 |
| Jellyfin private access troubleshooting | 29 November 2026 |
| Six additional CDs imported (101 tracks) | 29 November 2026 |
| HP laptop SSH verified from a separate network | 29 November 2026 |
| Live CPU temperature and system health verification | 29 November 2026 |
| Reusable Bash metadata automation | 29 November 2026 |
| Dedicated primary and backup storage | 1 December 2026 |
| Checksum-verified media migration and backup | 1 December 2026 |
| Daily backup scheduling and manual logging test | 1 December 2026 |
| Optical drive power troubleshooting and five CD imports (83 tracks) | 1 December 2026 |
| USB storage disconnect diagnosis and manual backup recovery | 3 December 2026 |
| Checksum verification of 7.44 GB of media | 3 December 2026 |
| Automatic console blanking and post-reboot service verification | 3 December 2026 |

## Technical Skills Developed

| Skill | Practical Application |
|---|---|
| Virtualisation | VirtualBox and virtual machines |
| Linux Administration | Ubuntu Server installation and maintenance |
| Storage Management | Disk partitioning and file systems |
| File Integrity | SHA256 checksum verification |
| Firmware Configuration | BIOS and UEFI configuration |
| Bootloader Management | Manual EFI bootloader registration |
| Computer Networking | Ethernet, IPv4 and IPv6 |
| Network Configuration | Netplan, DHCP reservations and routing |
| Network Diagnostics | Connectivity and DNS testing |
| Remote Administration | OpenSSH and Windows PowerShell |
| Firewall Management | UFW configuration |
| Authentication | ED25519 SSH keys |
| Security Hardening | Restricting SSH authentication methods |
| Service Management | systemd and journalctl |
| System Monitoring | Memory, storage and service health checks |
| Technical Troubleshooting | Kernel logs and configuration conflict diagnosis |
| Secure File Transfer | SCP and remote filename changes |
| Application Troubleshooting | HTTP status comparison and CIDR-based LAN classification |
| Bash Automation | Arrays, pipelines, confirmation and error handling |
| Media Integrity | FLAC testing and embedded tag management |
| Version Control | GitHub documentation and commit history |

## Current Milestone

As of 3 December 2026, the physical cable configuration is complete. A scheduled backup failure was traced to a USB disconnect and unmounted backup HDD. Both drives now mount correctly after reboot, and a manual backup and checksum comparison verified 7.44 GB of media. Automatic console blanking, SSH and Jellyfin playback have been verified. Confirmation of the next scheduled backup and a restore test remain pending.

Successfully deployed a self-hosted family media server with verified local and private remote streaming, standard user access and headless operation. By the end of Day 6, the documented music library contained 132 FLAC tracks, including 101 imported across six CDs during that session. Desktop and HP laptop SSH access over Tailscale are verified, including concurrent sessions and an HP laptop connection from a separate network. Jellyfin access was restored through device-specific LAN classification, and a reusable Bash metadata utility has been developed and tested.

### Upcoming Tasks

- [x] Configure DHCP reservation.
- [x] Review available firmware updates.
- [x] Install and configure Jellyfin.
- [x] Configure media storage and libraries.
- [x] Implement secure remote access using Tailscale.
- [x] Complete HP laptop SSH authentication.
- [x] Verify remote SSH from a separate network.
- [x] Expand the music library and add artwork.
- [x] Develop reusable Bash metadata automation.
- [ ] Verify service persistence and access policies.
- [ ] Configure HTTPS.
- [x] Establish backup procedures.
- [x] Diagnose scheduled backup failure and verify the manual backup.
- [x] Verify mount persistence and automatic console blanking.
- [ ] Verify the next successful scheduled backup and perform a recovery test.
- [x] Add setup photographs.

## Learning Approach

This project involves independent practical exercises, technical research and AI-assisted guidance.

I perform configurations, execute commands, investigate errors and verify results on virtual and physical infrastructure.

## Project Status

**In Progress**

The long-term objective is to develop a secure, reliable and remotely accessible self-hosted media server while building practical networking and infrastructure administration skills.
