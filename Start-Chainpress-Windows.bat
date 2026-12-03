@echo off
setlocal
cd /d "%~dp0"
chcp 65001 >nul 2>&1
title Chainpress - Windows Launcher

echo ============================================
echo   Chainpress (Word-Chain Puzzle) - Windows
echo ============================================
echo.

where node >nul 2>&1
if errorlevel 1 (
  echo [!] Node.js is not installed on this PC.
  echo     Please download and install Node.js LTS from: https://nodejs.org
  echo     After installing Node.js, double-click this file again.
  echo.
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Installing dependencies for the first time...
  call npm install
  if errorlevel 1 (
    echo.
    echo [!] Failed to install dependencies. Check your internet connection and try again.
    pause
    exit /b 1
  )
)

echo Starting Chainpress on http://localhost:3000 ...
echo Press Ctrl+C in this window to stop the game server.
echo.
start "" "http://localhost:3000"
call npm run dev -- --port 3000

pause
