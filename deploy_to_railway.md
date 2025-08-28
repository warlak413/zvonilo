# 🚂 Деплой на Railway без Docker

## ⚡ Быстрый способ (5 минут)

### **1. Подготовка GitHub репозитория**

Убедитесь, что ваш проект загружен на GitHub:
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/zvonilo.git
git push -u origin main
```

### **2. Деплой на Railway**

1. **Перейдите на [railway.app](https://railway.app)**
2. **Войдите через GitHub**
3. **Нажмите "New Project"**
4. **Выберите "Deploy from GitHub repo"**
5. **Выберите ваш `zvonilo` репозиторий**

### **3. Настройка переменных окружения**

В настройках проекта добавьте:
```
NODE_ENV=production
PORT=3001
HOST=0.0.0.0
ALLOWED_ORIGINS=https://your-app.railway.app
```

### **4. Настройка сборки**

Railway автоматически определит, что это Node.js проект, но если нужно настроить вручную:

- **Build Command:** `npm run build:prod`
- **Start Command:** `npm start`
- **Root Directory:** `server`

### **5. Деплой запустится автоматически!**

---

## 🔧 Если что-то не работает

### **Проблема: "Build failed"**
1. Проверьте логи сборки в Railway
2. Убедитесь, что все зависимости указаны в `package.json`
3. Проверьте, что скрипты `build` и `start` работают

### **Проблема: "Cannot find module"**
1. Убедитесь, что `node_modules` не загружен в Git
2. Проверьте, что все зависимости в `dependencies`, а не в `devDependencies`

### **Проблема: "Port already in use"**
1. Railway автоматически назначит порт
2. Используйте `process.env.PORT` в коде

---

## 🌐 После успешного деплоя

Railway даст вам URL вида:
```
https://zvonilo-production-1234.up.railway.app
```

**Это ваш рабочий чат в интернете! 🎉**

---

## 📱 Тестирование

1. **Откройте URL** в браузере
2. **Проверьте работу чата**
3. **Поделитесь ссылкой** с друзьями
4. **Проверьте с мобильного** устройства

---

## 🎯 Следующие шаги

1. **Добавьте домен** (опционально)
2. **Настройте мониторинг** (Uptime Robot)
3. **Добавьте базу данных** (PostgreSQL на Railway)
4. **Настройте CI/CD** (автоматический деплой)

---

**Удачи с деплоем! 🚀**
