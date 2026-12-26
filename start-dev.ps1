# One-command development startup for AETHERDORA (Windows PowerShell)
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$ApiSrc = Join-Path $Root "aetherdora-api\src"

if (-not $env:AETHERDORA_HOST) { $env:AETHERDORA_HOST = "127.0.0.1" }
if (-not $env:AETHERDORA_PORT) { $env:AETHERDORA_PORT = "8000" }
if (-not $env:AETHERDORA_LOG_LEVEL) { $env:AETHERDORA_LOG_LEVEL = "INFO" }

Write-Host "Starting AETHERDORA Phase 1 on http://$($env:AETHERDORA_HOST):$($env:AETHERDORA_PORT)" -ForegroundColor Cyan
python -m uvicorn aetherdora.main:create_app --factory --reload --host $env:AETHERDORA_HOST --port $env:AETHERDORA_PORT --app-dir $ApiSrc
