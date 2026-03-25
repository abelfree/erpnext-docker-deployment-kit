#!/usr/bin/env bash
set -euo pipefail

mkdir -p backups
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
OUTFILE="backups/backup_${TIMESTAMP}.sql.gz"

docker exec erpnext-db mysqldump -uroot -p"${MYSQL_ROOT_PASSWORD}" --all-databases | gzip > "${OUTFILE}"
echo "Backup created: ${OUTFILE}"
