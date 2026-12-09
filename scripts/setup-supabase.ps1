param(
    [switch]$ResetDb
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot

$UseNpx = $false
if (-not (Get-Command supabase -ErrorAction SilentlyContinue)) {
    if (Get-Command npx -ErrorAction SilentlyContinue) {
        $UseNpx = $true
    } else {
        Write-Error "Supabase CLI is not installed and npx is not available."
    }
}

function Invoke-Supabase {
    param([string[]]$Arguments)
    if ($UseNpx) {
        & npx supabase @Arguments
    } else {
        & supabase @Arguments
    }
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
}

Push-Location $RepoRoot
try {
    Write-Host "Starting local Supabase services..."
    Invoke-Supabase @("start")

    if ($ResetDb) {
        Write-Host "Resetting local database and applying migrations..."
        Invoke-Supabase @("db", "reset")
    } else {
        Write-Host "Applying pending migrations..."
        Invoke-Supabase @("migration", "up")
    }

    Write-Host ""
    Write-Host "Supabase status (copy API URL, anon key, and JWT secret to backend/.env):"
    Invoke-Supabase @("status")
} finally {
    Pop-Location
}
