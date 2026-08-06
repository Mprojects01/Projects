#!/usr/bin/env bash
# Installs Claude Code on macOS, Linux, or Windows (WSL).
# Usage: bash setup-claude.sh
set -euo pipefail

echo "==> Setting up Claude Code"

if command -v claude >/dev/null 2>&1; then
    echo "Claude Code is already installed: $(claude --version)"
    echo "Run 'claude update' if you want the latest version."
    exit 0
fi

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is required. Install it first (e.g. 'sudo apt install curl' or 'brew install curl')." >&2
    exit 1
fi

echo "==> Downloading and running the official installer..."
curl -fsSL https://claude.ai/install.sh | bash

# The installer puts the binary in ~/.local/bin; make sure it's on PATH for this shell
export PATH="$HOME/.local/bin:$PATH"

if command -v claude >/dev/null 2>&1; then
    echo ""
    echo "==> Installed successfully: $(claude --version)"
else
    echo ""
    echo "==> Installed, but 'claude' isn't on your PATH yet."
    echo "    Restart your terminal, or add this to your shell profile (~/.zshrc or ~/.bashrc):"
    echo '    export PATH="$HOME/.local/bin:$PATH"'
fi

echo ""
echo "Next steps:"
echo "  1. Open a new terminal (or run: source ~/.zshrc / ~/.bashrc)"
echo "  2. cd into a project folder"
echo "  3. Run: claude"
echo "  4. Sign in with your Claude account when prompted"
