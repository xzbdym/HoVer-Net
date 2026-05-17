param(
    [Parameter(Mandatory = $false)]
    [string]$ConfigPath = ".\configs\paths.local.psd1",

    [Parameter(Mandatory = $false)]
    [string]$Gpu = "0",

    [Parameter(Mandatory = $false)]
    [switch]$ViewTrain
)

$ErrorActionPreference = "Stop"

function Resolve-ConfigPath([string]$pathValue) {
    if (Test-Path $pathValue) {
        return (Resolve-Path $pathValue).Path
    }
    throw "Config file not found: $pathValue"
}

$configFile = Resolve-ConfigPath $ConfigPath
$cfg = Import-PowerShellDataFile -Path $configFile
$repoRoot = if ($cfg.ExistingHoverNetRepoRoot -and (Test-Path $cfg.ExistingHoverNetRepoRoot)) {
    $cfg.ExistingHoverNetRepoRoot
} else {
    $cfg.HoverNetRepoRoot
}

if (-not (Test-Path $repoRoot)) {
    throw "hover_net repository not found: $repoRoot"
}

Write-Host "Training config:"
Write-Host "  Repo: $repoRoot"
Write-Host "  Env:  $($cfg.CondaEnvName)"
Write-Host "  GPU:  $Gpu"
Write-Host ""
Write-Host "Remember to edit hover_net config files first:"
Write-Host "  - config.py (data/checkpoint paths)"
Write-Host "  - models/hovernet/opt.py (lr/epochs/pretrained weights)"
Write-Host ""

$trainCmd = if ($ViewTrain) {
    "python run_train.py --view=train"
} else {
    "python run_train.py --gpu=$Gpu"
}

Push-Location $repoRoot
try {
    conda run -n $($cfg.CondaEnvName) powershell -NoProfile -Command $trainCmd
} finally {
    Pop-Location
}

