#!/usr/bin/env pwsh
# Build script for Windows

param(
    [ValidateSet("Debug", "Release")]
    [string]$BuildType = "Debug",

    [switch]$Clean,
    [switch]$Test,
    [switch]$Install
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$BuildDir = Join-Path $ProjectRoot "build"

Push-Location $ProjectRoot

try {
    if ($Clean -and (Test-Path $BuildDir)) {
        Write-Host "Cleaning build directory..." -ForegroundColor Yellow
        Remove-Item -Recurse -Force $BuildDir
    }

    Write-Host "Configuring CMake ($BuildType)..." -ForegroundColor Cyan
    cmake -B $BuildDir -DCMAKE_BUILD_TYPE=$BuildType

    Write-Host "Building..." -ForegroundColor Cyan
    cmake --build $BuildDir --config $BuildType

    if ($Test) {
        Write-Host "Running tests..." -ForegroundColor Cyan
        Push-Location $BuildDir
        ctest -C $BuildType --output-on-failure
        Pop-Location
    }

    if ($Install) {
        Write-Host "Installing..." -ForegroundColor Cyan
        cmake --install $BuildDir --config $BuildType
    }

    Write-Host "Build completed successfully!" -ForegroundColor Green
}
catch {
    Write-Host "Build failed: $_" -ForegroundColor Red
    exit 1
}
finally {
    Pop-Location
}
