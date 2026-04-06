#!/bin/bash
set -euo pipefail

BACKUP_DIR="./backups/$(date +%Y-%m-%d_%H-%M-%S)"
mkdir -p "$BACKUP_DIR"

docker exec mongodb mongodump \
  --username="${MONGO_ROOT_USER}" \
  --password="${MONGO_ROOT_PASSWORD}" \
  --authenticationDatabase=admin \
  --archive \
  --gzip > "${BACKUP_DIR}/dump.gz"

echo "Backup saved to ${BACKUP_DIR}/dump.gz"

# keep only last 7 days of backups
find ./backups -type d -mtime +7 -exec rm -rf {} + 2>/dev/null || true
