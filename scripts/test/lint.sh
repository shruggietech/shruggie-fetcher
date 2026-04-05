#!/bin/bash
# Linting script (flake8, pylint)
# Usage: bash scripts/test/lint.sh [target...]

set -e

echo "=== Running Linters ==="
echo ""

# Get script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Source venv init helper
source "$SCRIPT_DIR/../_venv-init.sh"

cd "$PROJECT_ROOT"

# Default target is shruggie_fetcher and scripts
TARGET=${@:-shruggie_fetcher scripts}

echo "Running flake8..."
flake8 $TARGET
echo "  ✓ flake8 passed"

echo ""
echo "Running pylint..."
pylint $TARGET
echo "  ✓ pylint passed"

echo ""
echo "=== Linting Complete ==="
