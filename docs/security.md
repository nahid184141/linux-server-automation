
# Linux Server Security

## 1. Overview

This document describes the security practices
used in the Linux Server Automation project.

## 2. Linux Users and Groups

Create a user:

```bash
sudo adduser developer
```

Create a group:

```bash
sudo groupadd developers
```

Add user to group:

```bash
sudo usermod -aG developers developer
```

Check groups:

```bash
groups developer
```

## 3. File Permissions

Linux permissions control who can read,
write and execute files.

Example:

```bash
chmod 750 scripts/monitor.sh
```

Check permissions:

```bash
ls -l scripts/
```

## 4. SSH Security

SSH provides secure remote access.

Check SSH service:

```bash
sudo systemctl status ssh
```

Use SSH key authentication where possible.

Never publish private SSH keys.

## 5. Firewall Configuration

Check firewall:

```bash
sudo ufw status
```

Allow SSH:

```bash
sudo ufw allow OpenSSH
```

Allow HTTP:

```bash
sudo ufw allow 'Nginx HTTP'
```

Enable firewall only after confirming
that your SSH access is allowed.

## 6. Backup Protection

- Keep backups protected.
- Restrict access to backup files.
- Test backup restoration.
- Avoid storing sensitive data in public repositories.
- Keep an additional copy of important backups.

## 7. Security Best Practices

- Use strong passwords.
- Avoid unnecessary root access.
- Keep Ubuntu packages updated.
- Use least-privilege permissions.
- Never commit secrets to GitHub.
- Monitor system logs.
