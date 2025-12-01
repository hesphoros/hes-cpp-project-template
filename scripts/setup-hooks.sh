#!/bin/bash
# Setup Git hooks

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HOOKS_DIR="$PROJECT_ROOT/.githooks"

if [ -d "$HOOKS_DIR" ]; then
    git config core.hooksPath "$HOOKS_DIR"
    chmod +x "$HOOKS_DIR"/*
    echo "✅ Git hooks configured successfully!"
    echo "Hooks directory: $HOOKS_DIR"
else
    echo "❌ Hooks directory not found: $HOOKS_DIR"
    exit 1
fi
