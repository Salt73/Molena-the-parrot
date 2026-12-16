@echo off
setlocal
title Molena the Parrot - One-Click Launcher
cd /d "%~dp0"

echo ==================================================
echo   Molena the Parrot - Bilingual Speech Companion
echo   One-Click Setup ^& Desktop Launcher
echo ==================================================
echo.

where py >nul 2>nul
if %errorlevel%==0 (
    set "PY_CMD=py -3"
) else (
    where python >nul 2>nul
    if %errorlevel%==0 (
        set "PY_CMD=python"
    ) else (
        echo [!] Python 3.10+ was not found on this computer.
        echo Please install Python from https://www.python.org/downloads/ ^(tick "Add python.exe to PATH"^)
        echo then double-click Start_Molena.bat again!
        pause
        exit /b 1
    )
)

if not exist "venv\Scripts\python.exe" (
    echo [1/2] Creating Molena's environment ^(first time only^)...
    %PY_CMD% -m venv venv
    if errorlevel 1 ( pause & exit /b 1 )
)

echo [2/2] Checking Molena's packages ^(requirements.txt^)...
"venv\Scripts\python.exe" -c "import speech_recognition, pyttsx3" >nul 2>nul
if errorlevel 1 (
    "venv\Scripts\python.exe" -m pip install --quiet --upgrade pip
    "venv\Scripts\python.exe" -m pip install -r requirements.txt
    if errorlevel 1 ( pause & exit /b 1 )
)

echo.
echo Waking Molena up...
start "" "venv\Scripts\pythonw.exe" "molena.py"
exit /b 0
