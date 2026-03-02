# End-to-End DevOps Infrastructure Automation Project

---
Loom video: https://www.loom.com/share/3127257257164d6bbb1266ff4d4dcf3e

## Project Overview

- This project demonstrates a complete DevOps workflow where:

- Infrastructure is provisioned using Terraform

- Configuration management is handled using Ansible

- Application and database are separated into public/private subnets

- Secure SSH access is implemented using a Bastion Host

- Monitoring is configured using Prometheus + Grafana

- MySQL & PostgreSQL are configured automatically

- Docker Swarm is initialized

- Network security is enforced through proper security groups

- This setup reflects a real-world enterprise production architecture.

---

## Architecture Design

```text
Internet
   │
   ▼
Bastion Host (Public Subnet)
   │
   ├── Nginx
   ├── Docker Swarm
   ├── Prometheus
   ├── Grafana
   │
   ▼
Private Subnet
   │
   └── Database Server
        ├── MySQL
        ├── PostgreSQL
        ├── Node Exporter
```
---

### Why Bastion Host?

Initially, I tried accessing the private DB server using a direct jump proxy from my local machine.

#### Issue Faced:

- SSH to DB (private subnet) failed

- ProxyJump configuration was inconsistent

- SSH agent forwarding caused authentication failures

- Ansible had intermittent connection errors

- The DB server had:

No public IP

Only private IP

No direct internet exposure

#### Solution:

Implemented a Bastion Host in the public subnet.

- Benefits:

Only Bastion is exposed to the internet

DB remains fully private

Secure and production-standard design

Clean SSH routing

Simplified Ansible inventory.

---

## Project Structure
```bash
DevOps-project/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── dev.tfvars
│   ├── prod.tfvars
│   ├── outputs.tf
│   └── modules/
│       ├── vpc/
│       ├── ec2/
│       ├── security-group/
│       └── key-pair/
│
├── ansible/
│   ├── inventory.ini
│   ├── site.yml
│   ├── group_vars/
│   │   ├── app.yml
│   │   └── db.yml
│   └── roles/
│       ├── nginx/
│       ├── docker/
│       ├── mysql/
│       ├── postgresql/
│       └── monitoring/
│
└── ssh_config_example
```
---

### Infrastructure Provisioning (Terraform)
- Step 1: Initialize
```bash
cd terraform
terraform init
```
- Step 2: Plan
```bash
terraform plan -var-file=dev.tfvars
```
- Step 3: Apply
```bash
terraform apply -var-file=dev.tfvars
```
- Step 4: Destroy
```bash
terraform destroy -var-file=dev.tfvars
```
---

### Resources Created

- VPC

- Public Subnet

- Private Subnet

- Internet Gateway

- NAT Gateway

- Route Tables

- Bastion EC2

- DB EC2

- Security Groups

- SSH Key Pair

---

### Configuration Management (Ansible)

- Step 1: Update Inventory
```bash
[app]
bastion ansible_host=<BASTION_PUBLIC_IP> ansible_user=ubuntu

[db]
db ansible_host=<DB_PRIVATE_IP> ansible_user=ubuntu
```

- Step 2: Run Playbook
```bash
cd ansible
ansible-playbook -i inventory.ini site.yml
```

### Services Installed Automatically
On Bastion:

Nginx

Docker

Docker Swarm

Prometheus

Grafana

Node Exporter

On DB:

MySQL

PostgreSQL

Node Exporter

### Monitoring Setup

- Prometheus
Access:
```bash
http://<BASTION_PUBLIC_IP>:9090
```
Check:

Status → Targets
Grafana

Access:
```bash
http://<BASTION_PUBLIC_IP>:3000
```

Default Login:

admin / admin

Import Dashboard ID:
```bash
1860
```
---

### Log Locations
```bash
Service	Log Path
Nginx	/var/log/nginx/
MySQL	/var/log/mysql/
PostgreSQL	/var/log/postgresql/
Prometheus	journalctl -u prometheus
Grafana	journalctl -u grafana-server
```
---
### Log Rotation

Log rotation prevents logs from filling disk space.

Configured using:

/etc/logrotate.d/

Example for MySQL:

sudo nano /etc/logrotate.d/mysql

Log rotation:

Daily rotation

7 backups retained

Old logs compressed

---

### SSH Configuration File (Add to Repo)

Create file:

ssh_config
```bash
Host bastion
    HostName <BASTION_PUBLIC_IP>
    User ubuntu
    IdentityFile ~/.ssh/dev-key.pem

Host db
    HostName <DB_PRIVATE_IP>
    User ubuntu
    IdentityFile ~/.ssh/dev-key.pem
    ProxyJump bastion
```
Now locally just run:
```bash
ssh bastion
exit
ssh db
```
This simplifies access and demonstrates clean bastion routing.

---

### Complete Workflow

Provision infrastructure via Terraform

SSH into Bastion

Configure servers via Ansible

Verify monitoring

Validate DB connectivity

Monitor system health via Grafana


