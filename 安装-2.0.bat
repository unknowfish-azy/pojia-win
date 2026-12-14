@echo off
chcp 65001 >nul
title Install Hanshuang Pojia 2.0
echo.
echo  ==========================================
echo   Hanshuang Pojia 2.0 - One-click Installer
echo  ==========================================
echo.

rem Standalone: works even if this .bat is the only file downloaded.
set "PS1=%~dp0Install-App.ps1"
if exist "%PS1%" goto RUN

echo Fetching installer from GitHub...
set "PS1=%TEMP%\pojia-Install-App.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-RestMethod -UseBasicParsing -Uri 'https://raw.githubusercontent.com/unknowfish-azy/pojia-win/workbuddy2.0/Install-App.ps1' -OutFile (Join-Path $env:TEMP 'pojia-Install-App.ps1')"
if errorlevel 1 goto FAIL

:RUN
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Version 2.0
if errorlevel 1 goto FAIL
echo.
echo Done. Close this window when finished.
pause
exit /b 0

:FAIL
echo.
echo Install failed. Check your network connection and try again.
pause
exit /b 1
