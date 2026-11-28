$ErrorActionPreference = "Stop"

Write-Host "=== AI Impact Platform - local bootstrap ===" -ForegroundColor Cyan

if (-not (Test-Path ".venv")) {
    py -3.12 -m venv .venv
}

& ".\.venv\Scripts\python.exe" -m pip install --upgrade pip
& ".\.venv\Scripts\python.exe" -m pip install -r requirements.txt
& ".\.venv\Scripts\python.exe" -m pip install -e .

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "Created .env. Review DATABASE_PASSWORD before starting PostgreSQL." -ForegroundColor Yellow
}

New-Item -ItemType Directory -Force "data\raw", "data\interim", "data\processed", "reports" | Out-Null

Write-Host "Bootstrap completed. Activate with: .\.venv\Scripts\Activate.ps1" -ForegroundColor Green
Write-Host "Then download the Kaggle CSV into data\raw\."
