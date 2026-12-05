@echo off
chcp 65001 >nul
cd /d "%~dp0"

set "PY_EXE=python"
set "PYW_EXE=pythonw"

if exist "%~dp0..\..\Python-Portable\python.exe" (
    set "PY_EXE=%~dp0..\..\Python-Portable\python.exe"
    set "PYW_EXE=%~dp0..\..\Python-Portable\pythonw.exe"
) else if exist "%~dp0..\Python-Portable\python.exe" (
    set "PY_EXE=%~dp0..\Python-Portable\python.exe"
    set "PYW_EXE=%~dp0..\Python-Portable\pythonw.exe"
)

"%PY_EXE%" -c "import selenium" >nul 2>&1
if errorlevel 1 (
    echo Instalowanie biblioteki selenium w lekkim Pythonie...
    "%PY_EXE%" -m pip install selenium
)

start "" "%PYW_EXE%" "%~dp0netflix.py"
