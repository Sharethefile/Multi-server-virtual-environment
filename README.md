# Multi-VM Environment

This reposotory documents a virtulized multi-server environment with an internal network built using three linux virtual machines interconnected with each other.This system provides internal service (Nextcloud, Pi-hole, Uptime-Kuma applications, a secure reverse proxy, monitoring (Prometheus + Grafana), and centrailzed automation via ansible. 

All configurations files, Ansible playbooks and notes are stored in this repository.

---

## 1. Overview of the Project

The environment consists of three virtual machines created through virtual box. Each machine has seperate roles:

### **VM1 - Service Node**
- OS: Ubuntu Server
- role: Runs internal services like:
- Pi-hole
- Nextcloud
- Uptime Kuma
- Further project: Add more services like vaultwarden, wireguard, immich, and more. 

Configuration docs:
`/docs/VM1-Services.md`

### **VM2 - Reverse Proxy**
- OS: Ubuntu Server
- Role: Handles all inbound traffic:
- Traefik reverse proxy
- HTTPS via self-signed cert
- Routes all traffik to VM1 and VM3

Configuration docs:
`/docs/VM2-Proxy.md`

### **VM3 - Automation and Monitoring Node**
- OS: Debian 13
- Role: Handles automation and monitoring
- Ansible
- Prometheus
- Grafana
- Further projects: Add backup automation, renew traefik certificates.

Configuration docs:
`/docs/VM3-Automation.md`

## 2. Repository Structure
```bash
/
├── README.md
├── ansible/
│   ├── hosts.md
│   ├── inventory.md
│   └── playbooks/
│       ├── Basic-setup.yml
│       ├── Docker-restart.yml
│       └── Update.yml
├── configs/
│   ├── ansible.conf
│   ├── grafana.conf
│   ├── nextcloud.conf
│   ├── pi-hole.conf
│   ├── prometheus.conf
│   ├── traefik.conf
│   └── uptime-kuma.conf
├── docs/
│   ├── Docker.md
│   ├── Networking.md
│   ├── SSH-Config.md
│   ├── VM1-Services.md
│   ├── VM2-Traefik.md
│   └── VM3-Automation.md
└── scripts/
    ├── ansible.sh
    ├── grafana.sh
    ├── nextcloud.sh
    ├── pi-hole.sh
    ├── prometheus.sh
    ├── traefik.sh
    └── uptime-kuma.sh
```

## 3. Networking

Internal network layout, IP addressing, domain names, and DNS are described in this section.


`/docs/Networking.md`

## 4. SSH Configuration

Connecting the three VMs through passwordless SSH, and ansible connectivity are described in this section.

`/docs/SSH-Config.md`

## 5. Docker

Most services in the VMs run in Docker. This seection covers Docker installation and usage.

## 6. Ansible

All automation is done through ansible.

Inventory can be found at `/ansible/inventory.md/`

Hosts management can be found at `/ansible/hosts.md`

Playbooks and be found at `/ansible/playbooks/`

## 7. Monitoring

Monitoring is done through Prometheus and Grafana that run in control node VM3.

Manual install scripts can be found at `/scripts/prometheus.sh` and `/scripts/grafana/`

Port configuration and Systemd services can be found at `/scripts/prometheus.conf` and `/scripts/grafana.conf`

## Future Improvements
- Add Reestic/borg for backup.
- Add Grafana Alertmanager for alert notifications.
- Automatic SSL certificate renewal.
- Add more playbooks for ansible.
- Add more services in VM1.

---

## 12. License

This repository is released under the MIT License. See `LICENSE`.
---