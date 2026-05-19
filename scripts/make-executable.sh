#!/bin/bash
# Make all scripts executable

echo "Setting executable permissions..."

# Manager
chmod +x ~/tools/omarchy-vda-manager/install.sh
chmod +x ~/tools/omarchy-vda-manager/bin/omarchy-vda

# WebApp extension
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/install.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/uninstall.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-install
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-launch
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-handler-mail
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-webapp/bin/omarchy-vda-webapp-handler-zoom

# VPN extension
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-vpn/install.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-vpn/uninstall.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-vpn/bin/omarchy-vda-vpn-toggle

# GitHub extension
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-github/install.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-github/uninstall.sh
chmod +x ~/tools/omarchy-vda-extensions/extensions/omarchy-vda-github/bin/omarchy-vda-github-list

echo "✓ All scripts are now executable"