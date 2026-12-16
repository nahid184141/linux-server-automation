
# Linux Server Troubleshooting

## 1. Overview

This document records troubleshooting activities
performed during the Linux Server Automation project.

## 2. SSH Service Not Found

### Problem

The following command returned an error:

```bash
sudo systemctl status ssh
```

Error:

```text
Unit ssh.service could not be found.
```

### Cause

The OpenSSH server package was not installed.

### Solution

Install OpenSSH Server:

```bash
sudo apt update

sudo apt install openssh-server -y
```

Start and enable SSH:

```bash
sudo systemctl enable --now ssh
```

Verify:

```bash
systemctl is-active ssh
```

Expected result:

```text
active
```

## 3. Nginx Troubleshooting

Check service status:

```bash
sudo systemctl status nginx
```

Test configuration:

```bash
sudo nginx -t
```

Check error logs:

```bash
sudo tail -20 /var/log/nginx/error.log
```

## 4. Cron Troubleshooting

Check scheduled jobs:

```bash
crontab -l
```

Check Cron service:

```bash
systemctl status cron
```

Inspect logs:

```bash
journalctl -u cron -n 30
```

## 5. Disk Space Troubleshooting

Check disk usage:

```bash
df -h
```

Find large directories:

```bash
sudo du -sh /var/log
```

## 6. Monitoring Troubleshooting

Run monitoring script:

```bash
./scripts/monitor.sh
```

Check logs:

```bash
cat logs/monitor.log
```

## 7. Lessons Learned

- How to investigate failed Linux services.
- How to install missing packages.
- How to inspect system logs.
- How to troubleshoot web servers.
- How to monitor disk and memory usage.
