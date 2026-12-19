#!/usr/bin/env bash
set -euo pipefail

echo "Google Colab CLI installer for Linux"
echo "This script installs the official google-colab-cli package from PyPI."

if ! command -v curl >/dev/null 2>&1; then
  echo "ERROR: curl is required. Install curl and run this script again."
  exit 1
fi

if ! command -v uv >/dev/null 2>&1; then
  echo "Installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
fi

if ! command -v uv >/dev/null 2>&1; then
  echo "ERROR: uv could not be found after installation."
  echo "Open a new terminal or add ~/.local/bin to PATH, then run again."
  exit 1
fi

echo "Installing/updating Google Colab CLI..."
uv tool install --upgrade google-colab-cli

echo
echo "Installation command completed."
echo "If 'colab' is not found, open a new terminal or refresh PATH."
if command -v colab >/dev/null 2>&1; then
  colab version || true
fi
