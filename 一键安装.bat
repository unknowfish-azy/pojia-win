@echo off
chcp 65001 >nul
title Hanshuang Pojia Installer
:menu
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
goto menu

:v2
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-App.ps1" -Version 2.0
goto done

:v1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-App.ps1" -Version 1.0
goto done

:both
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-App.ps1" -Version 2.0
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-App.ps1" -Version 1.0

:done
echo.
pause
exit /b 0
