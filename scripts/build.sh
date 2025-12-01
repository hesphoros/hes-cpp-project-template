#!/bin/bash
# Build script for Linux/macOS

set -e

BUILD_TYPE="${1:-Debug}"
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$PROJECT_ROOT/build"

usage() {
    echo "Usage: $0 [Debug|Release] [--clean] [--test] [--install]"
    exit 1
}

CLEAN=false
TEST=false
INSTALL=false

for arg in "$@"; do
    case $arg in
        --clean)
            CLEAN=true
            ;;
        --test)
            TEST=true
            ;;
        --install)
            INSTALL=true
            ;;
        Debug|Release)
            BUILD_TYPE=$arg
            ;;
        --help|-h)
            usage
            ;;
    esac
done

cd "$PROJECT_ROOT"

if [ "$CLEAN" = true ] && [ -d "$BUILD_DIR" ]; then
    echo -e "\033[33mCleaning build directory...\033[0m"
    rm -rf "$BUILD_DIR"
fi

echo -e "\033[36mConfiguring CMake ($BUILD_TYPE)...\033[0m"
cmake -B "$BUILD_DIR" -DCMAKE_BUILD_TYPE="$BUILD_TYPE"

echo -e "\033[36mBuilding...\033[0m"
cmake --build "$BUILD_DIR" --config "$BUILD_TYPE"

if [ "$TEST" = true ]; then
    echo -e "\033[36mRunning tests...\033[0m"
    cd "$BUILD_DIR"
    ctest -C "$BUILD_TYPE" --output-on-failure
    cd "$PROJECT_ROOT"
fi

if [ "$INSTALL" = true ]; then
    echo -e "\033[36mInstalling...\033[0m"
    cmake --install "$BUILD_DIR" --config "$BUILD_TYPE"
fi

echo -e "\033[32mBuild completed successfully!\033[0m"
