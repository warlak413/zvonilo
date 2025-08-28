@echo off
echo 🔍 Проверка структуры проекта Zvonilo...
echo.

echo 📁 Корневая папка: %CD%
echo.

echo 📂 Проверяем наличие папок:
if exist "server" (
    echo ✅ server/ - найдена
) else (
    echo ❌ server/ - НЕ найдена
)

if exist "client" (
    echo ✅ client/ - найдена
) else (
    echo ❌ client/ - НЕ найдена
)

if exist "server\package.json" (
    echo ✅ server/package.json - найден
) else (
    echo ❌ server/package.json - НЕ найден
)

if exist "client\package.json" (
    echo ✅ client/package.json - найден
) else (
    echo ❌ client/package.json - НЕ найден
)

echo.
echo 📋 Содержимое корневой папки:
dir /b
echo.

echo 🐳 Готовность к Docker сборке:
if exist "server" if exist "client" if exist "server\package.json" if exist "client\package.json" (
    echo ✅ Проект готов к Docker сборке!
    echo.
    echo 🚀 Запустите: build_and_run.bat
) else (
    echo ❌ Проект НЕ готов к Docker сборке
    echo.
    echo 🔧 Проверьте структуру папок
)

echo.
pause
