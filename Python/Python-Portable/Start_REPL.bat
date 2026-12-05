@echo off
chcp 65001 >nul
set "PATH=%~dp0;%~dp0Scripts;%PATH%"
cd /d "%~dp0"
"%~dp0python.exe"
pause
