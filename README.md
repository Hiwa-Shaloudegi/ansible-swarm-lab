# Docker Swarm & Ansible

A learning project focused on Ansible automation and Docker Swarm, using Vagrant to provision and manage a multi-node environment.

## Architecture

| Node | Role | IP |
|---|---|---|
| ansible-vm | Ansible Controller | `192.168.100.5` |
| manager-vm | Swarm Manager | `192.168.100.10` |
| worker-vm-1 | Swarm Worker | `192.168.100.20` |
| worker-vm-2 | Swarm Worker | `192.168.100.30` |

## Tech Stack

- Vagrant & VirtualBox
- Ansible
- Docker Engine & Docker Swarm
- Traefik Whoami

## Deployment

```bash
vagrant up
```

Run on the Ansible Controller:

```bash
ansible-playbook playbooks/docker.yml
ansible-playbook playbooks/swarm.yml
ansible-playbook playbooks/web.yml
```

## Note
ssh-keygen is required to generate an SSH key pair on the Ansible Controller. The public key must be copied to all Swarm nodes to enable passwordless SSH authentication.

## Access

Web application: `http://192.168.100.10:8080`