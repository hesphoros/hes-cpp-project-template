#!/usr/bin/env pwsh
# Setup Git hooks

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$HooksDir = Join-Path $ProjectRoot ".githooks"

if (Test-Path $HooksDir) {
    git config core.hooksPath $HooksDir
    Write-Host "✅ Git hooks configured successfully!" -ForegroundColor Green
    Write-Host "Hooks directory: $HooksDir" -ForegroundColor Cyan
}
else {
    Write-Host "❌ Hooks directory not found: $HooksDir" -ForegroundColor Red
    exit 1
}
