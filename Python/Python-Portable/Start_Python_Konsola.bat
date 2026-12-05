@echo off
chcp 65001 >nul
set "PATH=%~dp0;%~dp0Scripts;%PATH%"
cd /d "%~dp0"
cls
echo ========================================================
echo   LEKKI PYTHON 3.13 PORTABLE (gotowy do pracy!)
echo ========================================================
"%~dp0python.exe" --version
echo.
echo   Wpisz:
echo     python przyklad.py   - aby uruchomic przykladowy skrypt
echo     python               - aby wejsc w tryb interaktywny
echo ========================================================
echo.
cmd /k
