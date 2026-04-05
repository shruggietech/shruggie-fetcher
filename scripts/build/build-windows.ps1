# Build script for Windows binaries using PyInstaller
# Usage: powershell -ExecutionPolicy Bypass -File scripts\build\build-windows.ps1 [-Clean]

$ErrorActionPreference = "Stop"

Write-Host "=== Building Shruggie Fetcher Binary (Windows) ===" -ForegroundColor Cyan
Write-Host ""

# Get script directory and project root
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $ScriptDir)

# Dot-source venv init helper
. "$ScriptDir\..\\_venv-init.ps1"

# Handle -Clean option
if ($args -contains "-Clean") {
    Write-Host "Cleaning previous builds..."
    Remove-Item -Path "$ProjectRoot\build" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "$ProjectRoot\dist" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "$ProjectRoot\*.spec" -Force -ErrorAction SilentlyContinue
    Write-Host "  ✓ Cleaned" -ForegroundColor Green
    Write-Host ""
}

# Check for PyInstaller spec file
$SpecFile = Join-Path $ProjectRoot "pyinstaller-spec.spec"
if (-not (Test-Path $SpecFile)) {
    Write-Error "PyInstaller spec file not found at $SpecFile"
    exit 1
}

Push-Location $ProjectRoot

Write-Host "Building binary with PyInstaller..."
pyinstaller $SpecFile `
    --distpath "$ProjectRoot\dist\windows-x86_64" `
    --buildpath "$ProjectRoot\build" `
    --specpath $ProjectRoot

Pop-Location

Write-Host ""
Write-Host "=== Build Complete ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Binary location: $ProjectRoot\dist\windows-x86_64\shruggie-fetcher.exe"
Write-Host ""
Write-Host "To test the binary, run:"
Write-Host "  .\dist\windows-x86_64\shruggie-fetcher.exe --help"
