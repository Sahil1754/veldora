@echo off
setlocal EnableDelayedExpansion
title AETHERDORA - Command Center Launcher

cd /d "%~dp0"

if not defined AETHERDORA_HOST set "AETHERDORA_HOST=127.0.0.1"
if not defined AETHERDORA_PORT set "AETHERDORA_PORT=8000"
if not defined AETHERDORA_LOG_LEVEL set "AETHERDORA_LOG_LEVEL=INFO"

echo ============================================================
echo   AETHERDORA - THE GOD OF AI
echo   Starting local Command Center on http://%AETHERDORA_HOST%:%AETHERDORA_PORT%
echo ============================================================
echo.

where python >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH.
    echo Install Python 3.11+ from https://www.python.org/downloads/
    pause
    exit /b 1
)

if not exist ".env" (
    echo [INFO] No .env file found. Using secure local defaults.
    echo [TIP]  Copy .env.example to .env to customize settings.
)

REM Start backend in its own window so this script can wait for health and open the browser
start "AETHERDORA Backend" cmd /k "cd /d ""%~dp0"" && python -m uvicorn aetherdora.main:create_app --factory --host %AETHERDORA_HOST% --port %AETHERDORA_PORT% --app-dir ""%~dp0aetherdora-api\src"""

echo [INFO] Waiting for AETHERDORA backend health check...
set "READY=0"
for /L %%I in (1,1,30) do (
    python -c "import sys, urllib.request; r = urllib.request.urlopen('http://%AETHERDORA_HOST%:%AETHERDORA_PORT%/api/v1/health', timeout=2); sys.exit(0 if r.status == 200 else 1)" >nul 2>&1
    if not errorlevel 1 (
        set "READY=1"
        goto :open_browser
    )
    timeout /t 1 /nobreak >nul
)

:open_browser
if "%READY%"=="1" (
    echo [OK] Backend is healthy! Opening http://%AETHERDORA_HOST%:%AETHERDORA_PORT% in your browser...
    start "" "http://%AETHERDORA_HOST%:%AETHERDORA_PORT%"
) else (
    echo [WARNING] Backend did not answer health check within 30 seconds.
    echo           Check the "AETHERDORA Backend" window for errors.
)

echo.
echo API Docs: http://%AETHERDORA_HOST%:%AETHERDORA_PORT%/docs
echo Close the "AETHERDORA Backend" window when you want to stop AETHERDORA.
pause
