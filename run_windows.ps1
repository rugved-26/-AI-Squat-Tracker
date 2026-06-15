<#
Setup and run the FormFit project on Windows (PowerShell).
Usage:
  Open PowerShell, navigate to the project folder, then:
    .\run_windows.ps1

This script will create a virtual environment, install dependencies,
and run `main.py`.
#>
param()

Write-Host "Setting up virtual environment and running FormFit..." -ForegroundColor Cyan

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Error "Python not found in PATH. Install Python 3.10+ and re-run this script."; exit 1
}

$venvDir = "venv"
if (-not (Test-Path $venvDir)) {
    python -m venv $venvDir
}

Write-Host "Activating virtual environment..."
.\$venvDir\Scripts\Activate.ps1

Write-Host "Installing dependencies from requirements.txt..."
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

Write-Host "Running main.py (press 'q' in the window to quit)..." -ForegroundColor Green
python main.py

Write-Host "Done." -ForegroundColor Cyan
