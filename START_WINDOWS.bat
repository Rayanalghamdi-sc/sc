@echo off
chcp 65001 >nul
title Saudi Security Control Exhibition
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js غير مثبت على الجهاز.
  echo نزّل Node.js LTS ثم شغّل هذا الملف مرة أخرى.
  pause
  exit /b 1
)
if not exist node_modules (
  echo Installing dependencies...
  call npm install
  if errorlevel 1 (
    echo فشل تثبيت المتطلبات.
    pause
    exit /b 1
  )
)
echo.
echo الموقع سيعمل على: http://localhost:3000
echo لوحة الإدارة: http://localhost:3000/admin
echo.
start "" http://localhost:3000/admin
node server.js
pause
