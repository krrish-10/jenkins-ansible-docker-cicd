#!/bin/bash
set -e

echo "====== Verifying Docker Installation ======"

# Check Docker version
docker --version

# Check Docker daemon is running
docker ps

# Install Ansible if needed
python3 -m pip install ansible --quiet

# Test Ansible
ansible --version
