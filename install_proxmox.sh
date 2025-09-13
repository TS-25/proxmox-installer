#!/bin/bash
# Proxmox VE Installer Script for Ubuntu (Non-interactive, no reboot)

set -e

echo "🔄 Updating system..."
sudo apt update && sudo apt upgrade -y

echo "📬 Pre-configuring Postfix to Local only..."
echo "postfix postfix/main_mailer_type select Local only" | sudo debconf-set-selections

echo "📦 Installing Postfix..."
sudo DEBIAN_FRONTEND=noninteractive apt install -y postfix

echo "➕ Adding Proxmox VE repository..."
echo "deb http://download.proxmox.com/debian/pve bookworm pve-no-subscription" | sudo tee /etc/apt/sources.list.d/pve-install-repo.list

echo "🔑 Adding Proxmox GPG key..."
wget -qO- http://download.proxmox.com/debian/proxmox-release-bookworm.gpg | sudo tee /etc/apt/trusted.gpg.d/proxmox-release-bookworm.gpg > /dev/null

echo "🔄 Updating repositories..."
sudo apt update

echo "🚀 Installing Proxmox VE..."
sudo apt install -y proxmox-ve open-iscsi

echo "✅ Installation complete!"
echo "⚠️ Please reboot your server manually with: sudo reboot"
echo "Then access Proxmox at: https://<your-server-ip>:8006"
