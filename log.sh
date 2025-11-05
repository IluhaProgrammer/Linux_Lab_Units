#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="/var/log/backups.log"
LOG_DIR=$(dirname "$LOG_FILE")
: "${LOG_LEVEL:=INFO}" # default level for logging

mkdir -p "$LOG_DIR"
umask 027
touch "$LOG_FILE"
chown root:backops-users "$LOG_FILE"
chmod 750 "$LOG_FILE"

sanitize() {
   local s="$1"
   printf "%s" "$s" | tr -d '\r' | tr -c '\t\n\040-\176' '?'
}

_log.append() {
   local level="$1"; shift
   local msg
   msg=$(sanitize "$*")
   local ts pid src
   ts=$(date --iso-8601-seconds)
   pid=$$
   src="${BASH_SOURCE[2]##*/}:${BASH_LINENO[1]}"
   exec 9>>"$LOG_FILE"
   flock -x 9
   printf "%s [%s] %s pid=%s src=%s %s\n" "$ts" "$level" "$(hostname -s)" "$pid" "$src" "$msg" >&9
   flock -u 9
   exec 9>&-
}

log_info() { [[ "$LOG_LEVEL" =~ ^(DEBUG|INFO)$ ]] && _log.append "INFO" "$*"; }
log_error() { _log.append "ERROR" "$*"; }
log_warn() { _log.append "WARN" "$*"; }
log_debug() { [[ "$LOG_LEVEL" == "DEBUG" ]] && _log.append "DEBUG" "$*"; }