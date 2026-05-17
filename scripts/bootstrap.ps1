param(
    [Parameter(Mandatory = $false)]
    [string]$ConfigPath = ".\configs\paths.local.psd1"
)

$ErrorActionPreference = "Stop"

function Resolve-ConfigPath([string]$pathValue) {
    if (Test-Path $pathValue) {
        return (Resolve-Path $pathValue).Path
    }
    throw "Config file not found: $pathValue"
}

function Ensure-Dir([string]$dirPath) {
    if (-not (Test-Path $dirPath)) {
        New-Item -ItemType Directory -Path $dirPath | Out-Null
    }
}

$configFile = Resolve-ConfigPath $ConfigPath
$cfg = Import-PowerShellDataFile -Path $configFile

$repoRoot = if ($cfg.ExistingHoverNetRepoRoot -and (Test-Path $cfg.ExistingHoverNetRepoRoot)) {
    $cfg.ExistingHoverNetRepoRoot
} else {
    $cfg.HoverNetRepoRoot
}

Ensure-Dir (Split-Path -Parent $repoRoot)
Ensure-Dir $cfg.DataRoot
Ensure-Dir $cfg.OutputRoot
Ensure-Dir $cfg.WeightRoot
Ensure-Dir (Join-Path $cfg.OutputRoot "checkpoints")
Ensure-Dir (Join-Path $cfg.OutputRoot "inference")
Ensure-Dir (Join-Path $cfg.OutputRoot "logs")
Ensure-Dir (Join-Path $cfg.DataRoot "raw")
Ensure-Dir (Join-Path $cfg.DataRoot "patches")
Ensure-Dir (Join-Path $cfg.DataRoot "infer_input")

if (-not (Test-Path $repoRoot)) {
    Write-Host "[1/4] Cloning hover_net repository..."
    git clone https://github.com/vqdang/hover_net.git $repoRoot
} else {
    Write-Host "[1/4] Reusing existing hover_net repository at: $repoRoot"
}

Write-Host "[2/4] Creating conda environment from environment.yml if missing..."
$envName = $cfg.CondaEnvName
$envList = conda env list
if ($envList -notmatch "^\s*$envName\s") {
    conda env create -f (Join-Path $repoRoot "environment.yml")
} else {
    Write-Host "Conda env '$envName' already exists."
}

Write-Host "[3/4] Installing pinned torch packages in environment..."
conda run -n $envName pip install torch==1.6.0 torchvision==0.7.0

Write-Host "[4/4] Bootstrap complete."
Write-Host "Next steps:"
Write-Host "  1. Place checkpoint at: $($cfg.ModelPath)"
Write-Host "  2. Prepare patches under: $($cfg.DataRoot)\patches"
Write-Host "  3. Run train/infer scripts from this template."

