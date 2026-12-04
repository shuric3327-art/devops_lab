#!/usr/bin/env bash
set -euo pipefail

# Кольори для зручного виводу в термінал
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # Без кольору

echo "=== Звіт про стан системи ($(date '+%Y-%m-%d %H:%M:%S')) ==="

# 1. Перевірка заповнення кореневого розділу (/)
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
echo -n "Заповнення диска (/): ${DISK_USAGE}% -> "
if [ "$DISK_USAGE" -lt 85 ]; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}УВАГА: мало місця!${NC}"
fi

# 2. Перевірка оперативної пам'яті (RAM)
MEM_TOTAL=$(free -m | awk '/^Mem:/ {print $2}')
MEM_AVAIL=$(free -m | awk '/^Mem:/ {print $7}')
echo "Оперативна пам'ять: доступно ${MEM_AVAIL} МБ із ${MEM_TOTAL} МБ"

# 3. Перевірка критичних служб (наприклад, ssh та nginx)
SERVICES=("ssh" "nginx")
echo "--- Статус служб ---"
for svc in "${SERVICES[@]}"; do
    if systemctl is-active --quiet "$svc"; then
        echo -e "Служба ${svc}: ${GREEN}працює (active)${NC}"
    else
        echo -e "Служба ${svc}: ${RED}не запущена або не встановлена${NC}"
    fi
done
