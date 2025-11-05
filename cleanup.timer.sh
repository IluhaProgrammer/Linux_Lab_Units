[Unit]
Description=timer for cleaning backups
After=network.target

[Timer]
OnBootSec=5min
OnCalendar=daily
Persistent=true
TimeoutStartSec=30

[Install]
WantedBy=timers.target
