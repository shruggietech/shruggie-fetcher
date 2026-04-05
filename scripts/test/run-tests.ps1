# Test runner script for pytest
# Usage: powershell -ExecutionPolicy Bypass -File scripts\test\run-tests.ps1 [pytest args...]

$ErrorActionPreference = "Stop"

Write-Host "=== Running Tests ===" -ForegroundColor Cyan
Write-Host ""

# Get script directory and project root
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $ScriptDir)

# Dot-source venv init helper
. "$ScriptDir\..\\_venv-init.ps1"

Push-Location $ProjectRoot

# Run pytest with any passed arguments
$PytestArgs = if ($args.Count -gt 0) { $args } else { "." }
pytest -v @PytestArgs

Pop-Location

Write-Host ""
Write-Host "=== Tests Complete ===" -ForegroundColor Cyan
