#!/usr/bin/bash
set -euo pipefail

source "/scripts/backup/log.sh"

SOURCE="/production/backup"

trap log_error "Safety exit from code" SIGINT SIGTERM EXIT

cleaning_old_backups() {
   log_info "Started to cleanup backups"
   if [[ ! -d "$SOURCE" ]]; then
      log_error "This dir is not created"
      exit 1
   fi

   find "$SOURCE" -mindepth 1 -maxdepth 1 -type d -mtime +5 -print -exec rm -rf {} \;
   log_info "Cleanup in backups is successfully"
   return 0
}

if cleaning_old_backups; then
   log_info "Nice, waiting for next cleanup..."
fi