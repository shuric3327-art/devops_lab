# Базовий легкий офіційний образ Python
FROM python:3.12-slim

# Створюємо системного користувача всередині образу (безпека!)
RUN useradd --system --no-create-home appuser

# Встановлюємо робочу директорію
WORKDIR /app

# Копіюємо код додатку
COPY server.py .

# Перемикаємося на не-root користувача
USER appuser

# Документуємо порт, який слухає додаток
EXPOSE 8080

# Команда запуску контейнера
CMD ["python3", "-u", "server.py"]
