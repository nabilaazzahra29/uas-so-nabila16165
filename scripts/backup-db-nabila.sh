#!/bin/bash
set -euo pipefail

BACKUP_DIR="/home/nabila/backup"
DB="db_nabila16165"
STAMP="$(date +%Y%m%d_%H%M%S)"
OUT="${BACKUP_DIR}/${DB}_${STAMP}.sql.gz"

mkdir -p "$BACKUP_DIR"

/usr/bin/mysqldump \
  --defaults-extra-file=/root/.my.cnf \
  --single-transaction --quick --routines --triggers \
  "$DB" | gzip > "$OUT"

find "$BACKUP_DIR" -type f -name "${DB}_*.sql.gz" -mtime +7 -delete

echo "[$(date '+%F %T')] OK $OUT" >> "${BACKUP_DIR}/backup.log"
