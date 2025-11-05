#!/usr/bin/env bash
set -euo pipefail

source "/scripts/backup/log.sh"

SOURCE=(/etc)
DEST=(production/backup)
RSYNC_BIN=/usr/bin/rsync
RSYNC_OPTS=(-aHAX --delete --one-file-system)

trap log_error "Safety exit with code" SIGINT SIGTERM EXIT

backup() {
   mkdir -p "$DEST"

   log_info "Starting for backup src=${SOURCE[0]} to dst=${DEST[0]}"
   if ! "$RSYNC_BIN" "${RSYNC_OPTS[@]}" "${SOURCE[0]}" "${DEST[0]}"; then
      log_error "Failed to backup src=${SOURCE[0]} to dst=${DEST[0]}"
      return 1
   fi

   log_info "Backup created"
   return 0
}

if backup; then
   log_info "Successfully backup"
fi