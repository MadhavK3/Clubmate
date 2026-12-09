param(
    [switch]$ForceVenv
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$BackendDir = Join-Path $RepoRoot "backend"
$VenvDir = Join-Path $BackendDir ".venv"
$VenvPython = Join-Path $VenvDir "Scripts\python.exe"
$RequirementsFile = Join-Path $BackendDir "requirements.txt"
$EnvTemplate = Join-Path $BackendDir "env.template"
$EnvFile = Join-Path $BackendDir ".env"

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Error "Python is not installed or not in PATH."
}

if ($ForceVenv -and (Test-Path $VenvDir)) {
    Write-Host "Removing existing virtual environment..."
    Remove-Item -Recurse -Force $VenvDir
}

if (-not (Test-Path $VenvPython)) {
    Write-Host "Creating virtual environment in $VenvDir..."
    python -m venv $VenvDir
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
} else {
    Write-Host "Using existing virtual environment in $VenvDir."
}

Write-Host "Upgrading pip..."
& $VenvPython -m pip install --upgrade pip
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Installing backend dependencies from requirements.txt..."
& $VenvPython -m pip install -r $RequirementsFile
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if (-not (Test-Path $EnvFile)) {
    if (Test-Path $EnvTemplate) {
        Copy-Item $EnvTemplate $EnvFile
        Write-Host "Created $EnvFile from env.template. Fill in your Supabase and Gemini keys before starting."
    } else {
        Write-Warning "env.template not found at $EnvTemplate."
    }
} else {
    Write-Host "$EnvFile already exists."
}

Write-Host "Backend setup complete."
