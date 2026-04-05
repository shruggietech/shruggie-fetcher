# Shared venv initialization helper for PowerShell scripts
# Dot-sources this file from other scripts to ensure venv is active
# Sets $env:VENV_PATH for reference in calling scripts

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent $ScriptDir
$env:VENV_PATH = Join-Path $ProjectRoot ".venv"

# Create venv if it doesn't exist
if (-not (Test-Path $env:VENV_PATH)) {
    Write-Host "[venv-init] Creating virtual environment at $env:VENV_PATH..."
    python -m venv $env:VENV_PATH
    Write-Host "[venv-init] Virtual environment created."
}

# Activate venv
$ActivateScript = Join-Path $env:VENV_PATH "Scripts" "Activate.ps1"
if (Test-Path $ActivateScript) {
    & $ActivateScript
    Write-Host "[venv-init] Virtual environment activated."
} else {
    Write-Error "[venv-init] ERROR: Could not find venv activation script at $ActivateScript"
    exit 1
}

# Ensure pip is up to date
python -m pip install --upgrade pip setuptools wheel 2>&1 | Out-Null
