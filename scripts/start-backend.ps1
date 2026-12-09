param(
    [int]$Port = 8000,
    [string]$BindHost = "0.0.0.0",
    [switch]$NoReload
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$BackendDir = Join-Path $RepoRoot "backend"
$VenvPython = Join-Path $BackendDir ".venv\Scripts\python.exe"

if (-not (Test-Path $VenvPython)) {
    Write-Error "Virtual environment not found at $VenvPython. Run scripts/setup-backend.ps1 first."
}

if (Get-Command adb -ErrorAction SilentlyContinue) {
    $devicesOutput = & adb devices 2>&1
    $connectedDevices = $devicesOutput | Select-String -Pattern "\s+device$"
    if ($connectedDevices) {
        Write-Host "Forwarding port $Port via adb reverse..."
        & adb reverse "tcp:$Port" "tcp:$Port"
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "adb reverse failed with exit code $LASTEXITCODE."
        } else {
            Write-Host "adb reverse active: device localhost:$Port -> host localhost:$Port"
        }
    } else {
        Write-Warning "No connected adb device found. Skipping adb reverse."
    }
} else {
    Write-Warning "adb not found in PATH. Skipping adb reverse."
}

$uvicornArgs = @("-m", "uvicorn", "app.main:app", "--host", $BindHost, "--port", $Port.ToString())
if (-not $NoReload) {
    $uvicornArgs += "--reload"
}

Push-Location $BackendDir
try {
    Write-Host "Starting backend on http://${BindHost}:${Port}..."
    & $VenvPython @uvicornArgs
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
