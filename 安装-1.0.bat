@echo off
chcp 65001 >nul
title Install Pojia-next 1.0
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-App.ps1" -Version 1.0
echo.
pause
