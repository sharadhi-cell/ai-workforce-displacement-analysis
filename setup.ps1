# One-time project setup for Windows (PowerShell)
# Run from the "Data cleaning" folder:  .\setup.ps1

$ErrorActionPreference = "Stop"
$ProjectRoot = $PSScriptRoot
Set-Location $ProjectRoot

Write-Host "=== Data Cleaning project setup ===" -ForegroundColor Cyan
Write-Host "Project folder: $ProjectRoot"

# Step 1: Check Python
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCmd) {
    Write-Host "ERROR: Python is not installed or not on PATH." -ForegroundColor Red
    Write-Host "Install Python 3.10+ from https://www.python.org/downloads/ (check 'Add to PATH')."
    exit 1
}
python --version

# Step 2: Create virtual environment
if (-not (Test-Path ".venv\Scripts\python.exe")) {
    Write-Host "`nCreating virtual environment (.venv)..." -ForegroundColor Yellow
    python -m venv .venv
} else {
    Write-Host "`nVirtual environment already exists (.venv)." -ForegroundColor Green
}

$venvPython = Join-Path $ProjectRoot ".venv\Scripts\python.exe"
$venvPip = Join-Path $ProjectRoot ".venv\Scripts\pip.exe"

# Step 3: Upgrade pip and install packages
Write-Host "`nInstalling packages from requirements.txt..." -ForegroundColor Yellow
& $venvPython -m pip install --upgrade pip
& $venvPip install -r requirements.txt

# Step 4: Register Jupyter kernel for VS Code / Cursor notebooks
Write-Host "`nRegistering Jupyter kernel 'data-cleaning'..." -ForegroundColor Yellow
& $venvPython -m ipykernel install --user --name data-cleaning --display-name "Data Cleaning (.venv)"

# Step 5: Verify imports
Write-Host "`nVerifying imports..." -ForegroundColor Yellow
& $venvPython -c @"
import numpy, pandas, matplotlib, seaborn, plotly, openpyxl
print('OK: numpy', numpy.__version__)
print('OK: pandas', pandas.__version__)
print('OK: matplotlib', matplotlib.__version__)
print('OK: seaborn', seaborn.__version__)
print('OK: plotly', plotly.__version__)
print('OK: openpyxl', openpyxl.__version__)
"@

Write-Host "`n=== Setup complete ===" -ForegroundColor Green
Write-Host "Next in VS Code / Cursor:"
Write-Host "  1. File -> Open Folder -> select 'Data cleaning'"
Write-Host "  2. Open analysis.ipynb"
Write-Host "  3. Kernel picker (top right) -> 'Data Cleaning (.venv)'"
Write-Host "  4. Run All cells"
