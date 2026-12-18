@echo off
title RegTech Copilot Demo

cd /d "%~dp0"

echo.
echo ==========================================
echo          REGTECH COPILOT
echo ==========================================
echo.
if not exist "regtech.db" (
    echo Creating the demo database...
    py -m scripts.setup_demo
    echo.
)

echo Starting Flask server...
echo.

start "" cmd /c "py app.py"

timeout /t 3 /nobreak >nul

echo Opening RegTech Copilot...
start "" "http://127.0.0.1:5000"

echo.
echo ==========================================
echo  RegTech Copilot is running!
echo  http://127.0.0.1:5000
echo ==========================================
echo.
echo Keep the Flask window open while using the demo.
echo.

pause