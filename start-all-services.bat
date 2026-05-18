@echo off
title AAAL Panel - Full Microservice Runner

echo ===================================================
echo   AAAL Panel - Tum Servisleri Baslatma Araci
echo ===================================================
echo.

echo 🚀 1/3: kapi-ng servisi (Port 3000) baslatiliyor...
start "kapi-ng (Port 3000)" cmd /k "cd kapi-ng && node server.js"

echo 🚀 2/3: aaal-envanter node-api servisi (Port 3001) baslatiliyor...
start "aaal-envanter node-api (Port 3001)" cmd /k "cd aaal-envanter\node-api && node server.mjs"

echo 🚀 3/3: aaal-panel Next.js arayuzu (Port 3002) baslatiliyor...
start "aaal-panel (Port 3002)" cmd /k "cd aaal-panel && npm run dev"

echo.
echo ===================================================
echo   TUM SERVISLER BASLATILDI!
echo   * Arayuz: http://localhost:3002
echo   * kapi-ng API: http://localhost:3000
echo   * Envanter API: http://localhost:3001
echo ===================================================
echo.
pause
