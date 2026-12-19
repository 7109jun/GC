#!/bin/bash
set -euo pipefail

echo "Google Colab CLI installer for macOS"
echo "This script installs the official google-colab-cli package from PyPI."

if ! command -v curl >/dev/null 2>&1; then
  echo "ERROR: curl is required. Install it and run this script again."
  read -r -p "Press Enter to close..."
  exit 1
fi

if ! command -v uv >/dev/null 2>&1; then
  echo "Installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
fi

if ! command -v uv >/dev/null 2>&1; then
  echo "ERROR: uv could not be found after installation."
  echo "Open a new Terminal window and run this installer again."
  read -r -p "Press Enter to close..."
  exit 1
fi

echo "Installing/updating Google Colab CLI..."
uv tool install --upgrade google-colab-cli

echo
echo "Installation command completed."
echo "Close and reopen Terminal if the 'colab' command is not found."
if command -v colab >/dev/null 2>&1; then
  colab version || true
else
  echo "The 'colab' command may require a new Terminal session or PATH refresh."
fi
read -r -p "Press Enter to close..."
