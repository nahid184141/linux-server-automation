
# Installation Guide

## 1. Project Overview

This project demonstrates Linux server administration
and automation using Ubuntu Linux.

It includes:
- System information monitoring
- CPU, RAM and disk monitoring
- Linux service monitoring
- Nginx web server deployment
- Automated backups
- Cron job scheduling

## 2. Operating System

- OS: Ubuntu Linux
- Shell: Bash
- Package Manager: APT

To check Ubuntu version:

```bash
lsb_release -a
```

## 3. Required Packages

Install the required packages:

```bash
sudo apt update

sudo apt install nginx openssh-server cron \
git curl tar -y
```

## 4. Clone the Project

```bash
git clone YOUR_REPOSITORY_URL

cd linux-server-automation
```

## 5. Project Structure

- scripts/: Bash scripts
- logs/: Monitoring logs
- backups/: Backup archives
- docs/: Documentation
- config/: Configuration files

## 6. Give Execution Permissions

```bash
chmod +x scripts/*.sh
```

## 7. Execute Scripts

System information:

```bash
./scripts/system-info.sh
```

Server monitoring:

```bash
./scripts/monitor.sh
```

Service monitoring:

```bash
./scripts/service-check.sh
```

Website backup:

```bash
./scripts/backup.sh
```

## 8. Install and Start Nginx

```bash
sudo apt install nginx -y

sudo systemctl enable --now nginx
```

Test:

```bash
curl http://localhost
```

## 9. Verify Installation

```bash
systemctl status nginx

systemctl status cron

systemctl status ssh
```

Installation completed successfully.
