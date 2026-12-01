#!/usr/bin/bash

set -e

echo "Updating package lists..."
sudo apt-get update

echo "Installing required packages..."
sudo apt-get install -y software-properties-common tree
sudo add-apt-repository --yes --update ppa:ansible/ansible

echo "Installing Ansible..."
sudo apt-get install -y ansible

echo "Create ansible.cfg..."
cat > /home/vagrant/ansible.cfg <<'EOF'
[defaults]
inventory = /home/vagrant/ansible/inventory/hosts.ini
roles_path = /home/vagrant/ansible/roles
host_key_checking = False
EOF


BASHRC="/home/vagrant/.bashrc"
ANSIBLE_CONFIG="export ANSIBLE_CONFIG=/home/vagrant/ansible.cfg"

if ! grep -qxF "$ANSIBLE_CONFIG" "$BASHRC"; then
    echo "$ANSIBLE_CONFIG" >> "$BASHRC"
fi

chown vagrant:vagrant /home/vagrant/ansible.cfg
chown vagrant:vagrant "$BASHRC"


echo "Ansible installation completed."
sudo -u vagrant bash -c '
    source /home/vagrant/.bashrc
    ansible --version
'