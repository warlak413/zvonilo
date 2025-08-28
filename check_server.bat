@echo off
echo Проверка доступности сервера Zvonilo...
echo.

echo 1. Проверка локального доступа (localhost:3001):
curl -s http://localhost:3001
if %errorlevel% equ 0 (
    echo ✅ Сервер доступен локально
) else (
    echo ❌ Сервер НЕ доступен локально
)
echo.

echo 2. Проверка сетевого доступа (192.168.50.212:3001):
curl -s http://192.168.50.212:3001
if %errorlevel% equ 0 (
    echo ✅ Сервер доступен по сети
) else (
    echo ❌ Сервер НЕ доступен по сети
)
echo.

echo 3. Проверка открытых портов:
netstat -an | findstr ":3001"
echo.

echo 4. Проверка брандмауэра:
netsh advfirewall firewall show rule name="Zvonilo Chat"
echo.

pause
