@echo off
title Fridge Recipe (close this window to stop)
cd /d "%~dp0"

set PYCMD=py
py --version >nul 2>nul
if errorlevel 1 set PYCMD=python
%PYCMD% --version >nul 2>nul
if errorlevel 1 (
  echo Python is not installed. Install it from https://www.python.org/downloads/
  echo ^(check "Add python.exe to PATH" in the installer^) and run this again.
  pause
  exit /b 1
)

echo Starting Fridge Recipe at http://localhost:8000
echo Close this window or press Ctrl+C to stop.
start "" cmd /c "ping -n 3 127.0.0.1 >nul & start http://localhost:8000/"
%PYCMD% -m http.server 8000
echo.
echo The server stopped. If it is already running in another window, close that one and run this again.
pause
