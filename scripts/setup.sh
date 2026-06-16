#!/usr/bin/env bash
set -euo pipefail

REQUIRED_MAJOR=22

function echo_note() {
  echo "[setup] $1"
}

if command -v node >/dev/null 2>&1; then
  CURRENT_MAJOR=$(node -v | sed 's/^v//' | cut -d. -f1)
  if [ "$CURRENT_MAJOR" = "$REQUIRED_MAJOR" ]; then
    echo_note "Node $REQUIRED_MAJOR is already installed."
    exec "$SHELL"
  fi
  echo_note "Detected Node $CURRENT_MAJOR, but this project requires Node $REQUIRED_MAJOR.x."
fi

if [ -s "$HOME/.nvm/nvm.sh" ]; then
  # shellcheck source=/dev/null
  . "$HOME/.nvm/nvm.sh"
fi

if command -v nvm >/dev/null 2>&1; then
  echo_note "Installing Node $REQUIRED_MAJOR using nvm..."
  nvm install "$REQUIRED_MAJOR"
  nvm use "$REQUIRED_MAJOR"
  echo_note "Node is now $(node -v)."
  exit 0
fi

if command -v volta >/dev/null 2>&1; then
  echo_note "Installing Node $REQUIRED_MAJOR using Volta..."
  volta install "node@${REQUIRED_MAJOR}"
  echo_note "Node is now $(node -v)."
  exit 0
fi

if command -v brew >/dev/null 2>&1; then
  echo_note "Installing Node $REQUIRED_MAJOR using Homebrew..."
  brew install "node@${REQUIRED_MAJOR}"
  echo_note "If Homebrew installed node@${REQUIRED_MAJOR} but it's not on PATH, run:"
  echo_note "  brew link --force --overwrite node@${REQUIRED_MAJOR}"
  exit 0
fi

if command -v apt-get >/dev/null 2>&1; then
  echo_note "Installing Node $REQUIRED_MAJOR using apt-get..."
  sudo apt-get update
  sudo apt-get install -y curl
  curl -fsSL https://deb.nodesource.com/setup_${REQUIRED_MAJOR}.x | sudo -E bash -
  sudo apt-get install -y nodejs
  echo_note "Node is now $(node -v)."
  exit 0
fi

OS_NAME=$(uname -s)
if [[ "$OS_NAME" == MINGW* || "$OS_NAME" == CYGWIN* || "$OS_NAME" == MSYS* ]]; then
  echo_note "Detected Windows shell."
  echo_note "Please install Node 22 from https://nodejs.org/ or use nvm-windows."
  exit 1
fi

echo_note "No automatic Node installer found."
echo_note "Install Node ${REQUIRED_MAJOR}.x manually from https://nodejs.org/ or via nvm/Volta/Homebrew."
exit 1
