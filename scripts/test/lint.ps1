# Linting script (flake8, pylint)
# Usage: powershell -ExecutionPolicy Bypass -File scripts\test\lint.ps1 [target...]

$ErrorActionPreference = "Stop"

Write-Host "=== Running Linters ===" -ForegroundColor Cyan
Write-Host ""

# Get script directory and project root
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $ScriptDir)

# Dot-source venv init helper
. "$ScriptDir\..\\_venv-init.ps1"

Push-Location $ProjectRoot

# Default target is shruggie_fetcher and scripts
$Target = if ($args.Count -gt 0) { $args } else { @("shruggie_fetcher", "scripts") }

Write-Host "Running flake8..."
flake8 @Target
Write-Host "  ✓ flake8 passed" -ForegroundColor Green

Write-Host ""
Write-Host "Running pylint..."
pylint @Target
Write-Host "  ✓ pylint passed" -ForegroundColor Green

Pop-Location

Write-Host ""
Write-Host "=== Linting Complete ===" -ForegroundColor Cyan
