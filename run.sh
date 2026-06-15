#!/usr/bin/env bash
# Setup and run helper for Unix-like systems
set -e
echo "Setting up virtual environment and running FormFit..."

if ! command -v python3 >/dev/null 2>&1; then
  echo "Python3 not found. Install Python 3.10+ and re-run." >&2
  exit 1
fi

VENV_DIR=venv
if [ ! -d "$VENV_DIR" ]; then
  python3 -m venv "$VENV_DIR"
fi

echo "Activating virtual environment..."
source "$VENV_DIR/bin/activate"

echo "Installing dependencies..."
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

echo "Running main.py (press 'q' in the window to quit)..."
python main.py

echo "Done."
