param(
    [ValidateSet("auto", "yolo", "heuristic")]
    [string]$Backend = "auto",
    [int]$Port = 8710,
    [string]$Device = "0"
)

$ErrorActionPreference = "Stop"
$serviceRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $serviceRoot

$python = Join-Path $serviceRoot "venv\Scripts\python.exe"
if (-not (Test-Path -LiteralPath $python)) {
    throw "Python venv not found: $python. Create it and install requirements first."
}

& $python -m perception_service --backend $Backend --port $Port --device $Device
