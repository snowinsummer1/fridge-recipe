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

%PYCMD% serve.py
echo.
echo The server stopped. Read the message above for the reason.
pause
