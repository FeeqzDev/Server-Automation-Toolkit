#!/bin/bash
# ------------------------------------------------------------------
# [Module] SSH Hardener & Key Reset
# [Description] Secures SSH config and clears conflicting host keys.
# ------------------------------------------------------------------

CONFIG_FILE="/etc/ssh/sshd_config"
BACKUP_FILE="/etc/ssh/sshd_config.bak.$(date +%F)"

echo "[1/4] Backing up SSH Config..."
cp $CONFIG_FILE $BACKUP_FILE

echo "[2/4] Hardening SSH Configuration..."
# Disable Root Login for security
sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' $CONFIG_FILE
# Disable Empty Passwords
sed -i 's/^PermitEmptyPasswords yes/PermitEmptyPasswords no/' $CONFIG_FILE
# Enforce Protocol 2
echo "Protocol 2" >> $CONFIG_FILE

echo "[3/4] Fixing 'Remote Host Identification' issues..."
# Generates new host keys if they are corrupted
ssh-keygen -A

echo "[4/4] Restarting SSH Daemon..."
if command -v systemctl &> /dev/null; then
    systemctl restart sshd
else
    service sshd restart
fi

echo "[DONE] Server hardened. Root login disabled."
