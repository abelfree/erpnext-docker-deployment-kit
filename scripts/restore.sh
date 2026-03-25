#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <backup-file.sql.gz>"
  exit 1
fi

FILE="$1"
gunzip -c "${FILE}" | docker exec -i erpnext-db mysql -uroot -p"${MYSQL_ROOT_PASSWORD}"
echo "Restore completed from ${FILE}"
