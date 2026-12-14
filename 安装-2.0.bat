@echo off
chcp 65001 >nul
title Install Hanshuang Pojia 2.0
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-App.ps1" -Version 2.0
echo.
pause
