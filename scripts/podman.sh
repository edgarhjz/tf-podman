#!/bin/bash
set -e # Exit immediately if a command exits with a non-zero status.

# Update package lists
apt-get update -y

# Install Podman
apt-get install -y podman

# Install Podman compose
apt-get install -y podman-compose

# Log success
echo "Podman installation completed successfully." > /var/log/podman_install.log
