# ERPNext Docker Deployment Kit

[![Docker Compose](https://img.shields.io/badge/Docker-Compose-blue)](https://docs.docker.com/compose/)
[![Nginx](https://img.shields.io/badge/Nginx-Reverse%20Proxy-009639)](https://nginx.org/)
[![CI](https://img.shields.io/badge/GitHub%20Actions-CI-2088FF)](https://github.com/features/actions)

Production-style deployment starter for ERPNext with container orchestration, reverse proxying, backups, and CI.

## Author
Abel Takele

## What This Project Demonstrates
- ERPNext infrastructure setup with Docker Compose
- Nginx reverse-proxy configuration
- Backup and restore operations scripts
- Basic CI quality checks for shell scripts

## Included Components
- `docker-compose.yml`: ERPNext, MariaDB, Redis, Nginx stack
- `nginx/default.conf`: reverse proxy configuration
- `scripts/backup.sh`: compressed full database backup
- `scripts/restore.sh`: restore from compressed backup
- `.github/workflows/ci.yml`: shell lint CI pipeline

## Quick Start
```bash
cp .env.example .env
docker compose up -d
```

## Backup and Restore
```bash
bash scripts/backup.sh
bash scripts/restore.sh backups/backup_YYYYMMDD_HHMMSS.sql.gz
```

## Recruiter Notes
This repo highlights deployment and reliability skills needed for maintaining ERPNext in production environments.
