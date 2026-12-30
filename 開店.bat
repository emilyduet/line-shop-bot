@echo off
chcp 65001 >nul
cd /d "%~dp0"
title LINE 機器人
where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo 這台電腦還沒有 Node.js。
  echo 請到 https://nodejs.org 下載左邊那個 LTS 版，裝好以後再點一次。
  echo.
  pause
  exit /b 1
)
node server.mjs --open
echo.
pause
