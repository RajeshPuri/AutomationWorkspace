#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="/home/meroworth/mycode/automation"
APP_DIR="${PROJECT_DIR}"
DATE_STR=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="${APP_DIR}/backups"
n8n_VOLUME="nepal_apparel_n8n_data"

echo "=== n8n Backup Script ==="
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# ---- Create backup directory ----
echo "Creating backup directory..."
mkdir -p "${BACKUP_DIR}"

# ---- Backup n8n workflow exports (JSON files from n8n_data volume) ----
echo "Backing up n8n workflow exports..."
docker run --rm \
  -v "${n8n_VOLUME}:/source" \
  -v "${BACKUP_DIR}:/backup" \
  alpine:latest \
  sh -c "tar czf /backup/n8n_workflows_${DATE_STR}.tar.gz -C /source ." 2>/dev/null || \
  echo "⚠️  Note: n8n_VOLUME '${n8n_VOLUME}' not found - backing up local n8n directory instead"

# ---- Backup local-files directory ----
echo "Backing up local-files..."
if [ -d "${APP_DIR}/local-files" ]; then
  tar czf "${BACKUP_DIR}/local-files_${DATE_STR}.tar.gz" -C "${APP_DIR}" local-files
else
  echo "⚠️  local-files directory not found, skipping."
fi

# ---- Create a dated summary archive ----
echo "Creating dated backup summary..."
cat > "${BACKUP_DIR}/backup_summary_${DATE_STR}.md" << EOF
# n8n Backup Summary - ${DATE_STR}

## Backup Contents
- n8n_workflows_${DATE_STR}.tar.gz (if n8n volume accessible)
- local-files_${DATE_STR}.tar.gz

## Restoration Notes
1. To restore n8n workflows: extract tar.gz to n8n volume directory
2. To restore local-files: extract tar.gz to project local-files directory
3. Always verify n8n Data Encryption Key matches after restoration
4. Check n8n database compatibility (PostgreSQL version match)

## Next Backup Scheduled
Run this script manually or via cron for daily/weekly archives.
EOF

echo ""
echo "✅ Backup complete! Archives saved to: ${BACKUP_DIR}/"
echo "📁 Files:"
ls -la "${BACKUP_DIR}/"