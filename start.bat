@echo off
rem Gets the newest server from GitHub, then starts it. Falls back to the last copy when offline.
title jaronaweb
set "URL=https://raw.githubusercontent.com/interloper-mym/jaronaweb/main/server.js"
set "FILE=%LOCALAPPDATA%\jaronaweb-server.js"
where node >nul 2>nul
if errorlevel 1 (
  echo Install Node.js from https://nodejs.org first, then run this again.
  pause
  exit /b 1
)
echo Getting the latest version from GitHub...
curl -fsSL "%URL%" -o "%FILE%.new"
if errorlevel 1 (echo Couldn't reach GitHub.) else (move /y "%FILE%.new" "%FILE%" >nul)
if not exist "%FILE%" (
  pause
  exit /b 1
)
set OPEN=1
node "%FILE%"
pause
