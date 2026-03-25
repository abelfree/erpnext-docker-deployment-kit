# ERPNext Docker Deployment Kit

Production-style deployment template for ERPNext with Docker, Nginx, backups, and CI checks.

## Included
- `docker-compose.yml` for ERPNext + MariaDB + Redis + Nginx
- Nginx reverse proxy config
- Backup and restore scripts
- GitHub Actions workflow for lint/check scripts

## Usage
```bash
cp .env.example .env
docker compose up -d
```

## Backup
```bash
bash scripts/backup.sh
```

## Restore
```bash
bash scripts/restore.sh backups/backup_YYYYMMDD_HHMMSS.sql.gz
```
