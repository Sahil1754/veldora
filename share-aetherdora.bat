@echo off
setlocal EnableDelayedExpansion
title AETHERDORA - Free Public Share URL (Cloudflare Tunnel)

cd /d "%~dp0"

if not defined AETHERDORA_PORT set "AETHERDORA_PORT=8000"
set "AETHERDORA_HOST=127.0.0.1"
set "AETHERDORA_ENVIRONMENT=production"
set "AETHERDORA_COOKIE_SECURE=true"

echo ============================================================
echo   AETHERDORA - FREE PUBLIC SHAREABLE HTTPS URL
echo   Powered by Cloudflare Quick Tunnel (trycloudflare.com)
echo ============================================================
echo.

where python >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH.
    pause
    exit /b 1
)

where cloudflared >nul 2>&1
if errorlevel 1 (
    echo [SETUP REQUIRED] cloudflared is not installed yet.
    echo Run this ONE command in PowerShell to install it free:
    echo.
    echo   winget install --id Cloudflare.cloudflared
    echo.
    echo Or download it from: https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/downloads/
    echo After installing, run share-aetherdora.bat again to get a free public HTTPS URL!
    pause
    exit /b 1
)

REM Ensure a strong 48+ char JWT secret exists before exposing publicly
if not defined AETHERDORA_JWT_SECRET_KEY (
    for /f "delims=" %%S in ('python -c "import secrets; print(secrets.token_urlsafe(48))"') do set "AETHERDORA_JWT_SECRET_KEY=%%S"
    echo [SECURITY] Generated a strong ephemeral JWT secret for this public session.
)

echo [SECURITY NOTICE]
echo   Anyone with the generated https://*.trycloudflare.com URL can reach this dashboard.
echo   Do NOT share your personal password or leave this window open when finished.
echo   Close both windows to stop sharing immediately.
echo.

start "AETHERDORA Backend (Public Session)" cmd /k "cd /d ""%~dp0"" && set AETHERDORA_JWT_SECRET_KEY=%AETHERDORA_JWT_SECRET_KEY% && set AETHERDORA_ENVIRONMENT=production && set AETHERDORA_COOKIE_SECURE=true && python -m uvicorn aetherdora.main:create_app --factory --host 127.0.0.1 --port %AETHERDORA_PORT% --app-dir ""%~dp0aetherdora-api\src"""

echo [INFO] Waiting for backend health check...
for /L %%I in (1,1,30) do (
    python -c "import sys, urllib.request; r = urllib.request.urlopen('http://127.0.0.1:%AETHERDORA_PORT%/api/v1/health', timeout=2); sys.exit(0 if r.status == 200 else 1)" >nul 2>&1
    if not errorlevel 1 goto :start_tunnel
    timeout /t 1 /nobreak >nul
)

echo [ERROR] Backend did not start in time. Check the backend window.
pause
exit /b 1

:start_tunnel
echo [OK] Backend healthy. Starting free HTTPS tunnel...
echo [INFO] Copy the https://*.trycloudflare.com URL printed below and share it!
echo.
cloudflared tunnel --url http://127.0.0.1:%AETHERDORA_PORT%
pause
