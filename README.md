# Server Automation Toolkit

## Overview
A collection of production-grade Bash scripts utilized for managing high-availability VPS environments (AlmaLinux/Ubuntu) and CyberPanel clusters. These scripts were developed to automate routine maintenance, resolve dependency conflicts, and harden server security protocols.

## Contents

### 1. `/setup`
- **install_ffmpeg_alma.sh**: Automates the complex installation of FFmpeg on RHEL-based systems (AlmaLinux 8/9). Handles EPEL/CRB/PowerTools repository management and dependency resolution automatically.

### 2. `/maintenance`
- **cyberpanel_toolbox.sh**: An interactive CLI utility for CyberPanel administration. streamlined tasks include Litespeed service management, password resets via Python API, and permission auditing.

### 3. `/security`
- **ssh_guard_harden.sh**: A hardening script that secures the SSH daemon by disabling root login, enforcing protocol 2, and regenerating host keys to resolve "Remote Host Identification Changed" errors.

## Usage
Ensure scripts are executable before running:
```bash
chmod +x setup/install_ffmpeg_alma.sh
./setup/install_ffmpeg_alma.sh
