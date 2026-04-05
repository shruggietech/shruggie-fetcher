# Developer setup script: Initialize venv and install dev dependencies
# Usage: powershell -ExecutionPolicy Bypass -File scripts\dev\setup.ps1

$ErrorActionPreference = "Stop"

Write-Host "=== Shruggie Fetcher Developer Setup (Windows) ===" -ForegroundColor Cyan
Write-Host ""

# Get script directory and project root
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $ScriptDir)

# Dot-source venv init helper
. "$ScriptDir\..\\_venv-init.ps1"

Write-Host ""
Write-Host "Installing project in development mode..."
Push-Location $ProjectRoot
python -m pip install -e . 2>&1 | Out-Null
Pop-Location
Write-Host "  ✓ Project installed in editable mode" -ForegroundColor Green

Write-Host ""
Write-Host "Installing dev dependencies..."
python -m pip install -e ".[dev]" 2>&1 | Out-Null
Write-Host "  ✓ Dev dependencies installed (pytest, pylint, flake8, etc.)" -ForegroundColor Green

Write-Host ""
Write-Host "Installing build dependencies..."
python -m pip install -e ".[build]" 2>&1 | Out-Null
Write-Host "  ✓ Build dependencies installed (PyInstaller, etc.)" -ForegroundColor Green

Write-Host ""
Write-Host "=== Setup Complete ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Your virtual environment is active. To deactivate, run: deactivate"
Write-Host "To rebuild, activate venv and run: pip install -e .[dev,build]"
Write-Host ""
Write-Host "Available commands:"
Write-Host "  • powershell -ExecutionPolicy Bypass -File scripts\build\build-windows.ps1  - Build Windows binary"
Write-Host "  • powershell -ExecutionPolicy Bypass -File scripts\test\run-tests.ps1       - Run tests"
Write-Host "  • powershell -ExecutionPolicy Bypass -File scripts\test\lint.ps1            - Run linters"
