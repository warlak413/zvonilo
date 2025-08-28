@echo off
echo 🚀 Сборка и запуск Zvonilo Chat...
echo.

echo 📦 Сборка Docker образа...
docker build -t zvonilo .

if %errorlevel% neq 0 (
    echo ❌ Ошибка сборки Docker образа
    pause
    exit /b 1
)

echo ✅ Docker образ собран успешно
echo.

echo 🐳 Запуск контейнера...
docker-compose up -d

if %errorlevel% neq 0 (
    echo ❌ Ошибка запуска контейнера
    pause
    exit /b 1
)

echo ✅ Контейнер запущен успешно
echo.
echo 🌐 Откройте http://localhost:3001 в браузере
echo 📱 Доступен из локальной сети по IP вашего компьютера
echo.
echo 🔍 Проверка статуса:
docker-compose ps
echo.
echo 📋 Логи контейнера:
docker-compose logs -f
