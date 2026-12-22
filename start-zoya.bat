@echo off
title Zoya AI Starter
cd /d "%~dp0"
echo ======================================
echo          ZOYA AI STARTER
echo ======================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed.
  echo Install the LTS version from https://nodejs.org/
  pause
  exit /b 1
)
echo Installing project packages if needed...
call npm install
if errorlevel 1 (
  echo Package installation failed. Check your internet connection.
  pause
  exit /b 1
)
echo.
echo Starting Zoya. Keep this window open.
echo Open http://localhost:5173 in your browser.
call npm run dev
pause
