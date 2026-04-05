#!/bin/bash
# Shared venv initialization helper for Bash scripts
# Sources this file from other scripts to ensure venv is active
# Sets VENV_PATH for reference in calling scripts

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
VENV_PATH="${PROJECT_ROOT}/.venv"

# Create venv if it doesn't exist
if [ ! -d "$VENV_PATH" ]; then
    echo "[venv-init] Creating virtual environment at $VENV_PATH..."
    python3 -m venv "$VENV_PATH"
    echo "[venv-init] Virtual environment created."
fi

# Activate venv
if [ -f "$VENV_PATH/bin/activate" ]; then
    source "$VENV_PATH/bin/activate"
    echo "[venv-init] Virtual environment activated."
else
    echo "[venv-init] ERROR: Could not find venv activation script at $VENV_PATH/bin/activate"
    exit 1
fi

# Ensure pip is up to date
python -m pip install --upgrade pip setuptools wheel > /dev/null 2>&1 || true
