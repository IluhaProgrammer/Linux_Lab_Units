[Unit]
Description=timer for backup.sh
After=network.target

[Timer]
OnBootSec=5min
OnCalendar=hourly
TimeoutStartSec=30
Persistent=true

[Install]
WantedBy=timers.target
