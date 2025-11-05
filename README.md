# 📦 Smart Backup System

**Smart Backup System** — это надёжная система резервного копирования директорий на Bash с поддержкой:
- автоматического архивирования данных;
- очистки старых бэкапов;
- ежедневного запуска через `systemd timer`;
- логирования и ротации логов;
- строгой обработки ошибок и сигналов.

---

## 🧩 Структура проекта

bash-backup/
├── backup.sh
├── cleanup.sh
├── /etc/systemd/system/backup.service
├── /etc/systemd/system/backup.timer
├── /etc/logrotate.d/backup
└── README.md

yaml
Копировать код

---

## ⚙️ Установка и настройка

### 1. Скопировать файлы
```bash
sudo mkdir -p /opt/bash-backup
sudo cp backup.sh cleanup.sh /opt/bash-backup/
sudo chmod 700 /opt/bash-backup/*.sh
2. Настроить systemd юниты
bash
Копировать код
sudo cp backup.service /etc/systemd/system/
sudo cp backup.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now backup.timer
3. Проверить статус таймера
bash
Копировать код
systemctl list-timers | grep backup
🚀 Использование
Создание бэкапа вручную
bash
Копировать код
sudo /opt/bash-backup/backup.sh /home/user/documents
Очистка старых версий
bash
Копировать код
sudo /opt/bash-backup/cleanup.sh 7
# Удалит бэкапы старше 7 дней
Просмотр логов
bash
Копировать код
cat /var/log/backup.log
🛠 Логирование и ротация
Логи хранятся по пути:

lua
Копировать код
/var/log/backup.log
Ротация логов настраивается через /etc/logrotate.d/backup:

conf
Копировать код
/var/log/backup.log {
    weekly
    rotate 4
    compress
    missingok
    notifempty
    create 600 root root
}
🔒 Безопасность
Скрипты имеют права доступа 700

Используется строгий режим Bash:

bash
Копировать код
set -euo pipefail
Обработка сигналов SIGINT и SIGTERM:

bash
Копировать код
trap 'echo "[ERROR] Backup interrupted" >> /var/log/backup.log; exit 1' SIGINT SIGTERM
🧹 Автоматическая очистка
cleanup.sh удаляет старые архивы или каталоги, используя find:

bash
Копировать код
find "$BACKUP_DIR" -mindepth 1 -maxdepth 1 -type d -mtime +$DAYS_TO_KEEP -print -exec rm -rf {} \;
Можно задать количество дней хранения:

bash
Копировать код
./cleanup.sh 7
📅 Автоматизация через systemd
/etc/systemd/system/backup.service
ini
Копировать код
[Unit]
Description=Daily Backup Service
After=network.target

[Service]
Type=oneshot
ExecStart=/opt/bash-backup/backup.sh /home/user/data
ExecStartPost=/opt/bash-backup/cleanup.sh 7
StandardOutput=append:/var/log/backups.log
StandardError=append:/var/log/backups.log
/etc/systemd/system/backup.timer
ini
Копировать код
[Unit]
Description=Run backup daily

[Timer]
OnCalendar=daily
Persistent=true

[Install]
WantedBy=timers.target
📊 Проверка работы
bash
Копировать код
sudo systemctl start backup.service
sudo systemctl status backup.service
sudo cat /var/log/backups.log
🧠 Автор
Разработчик: Илья Рябинин
Роль: DevSecOps Engineer (учебный linux проект)
Год: 2025