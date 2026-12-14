@echo off
chcp 65001 >nul
title Hanshuang Pojia Installer

rem Standalone: works even if this .bat is the only file downloaded.
set "PS1=%~dp0Install-App.ps1"
if exist "%PS1%" goto MENU

echo Fetching installer from GitHub...
set "PS1=%TEMP%\pojia-Install-App.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-RestMethod -UseBasicParsing -Uri 'https://raw.githubusercontent.com/unknowfish-azy/pojia-win/workbuddy2.0/Install-App.ps1' -OutFile (Join-Path $env:TEMP 'pojia-Install-App.ps1')"
if errorlevel 1 goto FAIL

:MENU
cls
echo.
echo  ==========================================
echo   Hanshuang Pojia / Pojia-next Installer
echo  ==========================================
echo.
echo   [1] Install 2.0  - Hanshuang Pojia 2.0.2 (~344 MB)
echo   [2] Install 1.0  - Pojia-next v1.2.0 (~6 MB)
echo   [3] Install BOTH
echo   [0] Exit
echo.
set /p choice=Select [0-3]:
if "%choice%"=="1" goto v2
if "%choice%"=="2" goto v1
if "%choice%"=="3" goto both
if "%choice%"=="0" exit /b 0
goto MENU

:v2
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Version 2.0
if errorlevel 1 goto FAIL
goto done

:v1
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Version 1.0
if errorlevel 1 goto FAIL
goto done

:both
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Version 2.0
if errorlevel 1 goto FAIL
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Version 1.0
if errorlevel 1 goto FAIL

:done
echo.
echo Done. Close this window when finished.
pause
exit /b 0

:FAIL
echo.
echo Install failed. Check your network connection and try again.
pause
exit /b 1
