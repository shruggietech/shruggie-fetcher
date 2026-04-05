#!/bin/bash
# Build script for Linux binaries using PyInstaller
# Usage: bash scripts/build/build-linux.sh [--clean]

set -e

echo "=== Building Shruggie Fetcher Binary (Linux) ==="
echo ""

# Get script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Source venv init helper
source "$SCRIPT_DIR/../_venv-init.sh"

# Handle --clean option
if [ "$1" = "--clean" ]; then
    echo "Cleaning previous builds..."
    rm -rf "$PROJECT_ROOT/build" "$PROJECT_ROOT/dist" "$PROJECT_ROOT/*.spec"
    echo "  ✓ Cleaned"
    echo ""
fi

# Check for PyInstaller spec file
SPEC_FILE="$PROJECT_ROOT/pyinstaller-spec.spec"
if [ ! -f "$SPEC_FILE" ]; then
    echo "ERROR: PyInstaller spec file not found at $SPEC_FILE"
    exit 1
fi

cd "$PROJECT_ROOT"

echo "Building binary with PyInstaller..."
pyinstaller "$SPEC_FILE" \
    --distpath "$PROJECT_ROOT/dist/linux-x86_64" \
    --buildpath "$PROJECT_ROOT/build" \
    --specpath "$PROJECT_ROOT"

echo ""
echo "=== Build Complete ==="
echo ""
echo "Binary location: $PROJECT_ROOT/dist/linux-x86_64/shruggie-fetcher"
echo ""
echo "To test the binary, run:"
echo "  ./dist/linux-x86_64/shruggie-fetcher --help"
