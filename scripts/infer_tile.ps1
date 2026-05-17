param(
    [Parameter(Mandatory = $false)]
    [string]$ConfigPath = ".\configs\paths.local.psd1",

    [Parameter(Mandatory = $false)]
    [string]$Gpu = "0",

    [Parameter(Mandatory = $false)]
    [string]$InputDir = "",

    [Parameter(Mandatory = $false)]
    [string]$OutputDir = ""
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

if (-not (Test-Path $repoRoot)) {
    throw "hover_net repository not found: $repoRoot"
}
if (-not (Test-Path $cfg.ModelPath)) {
    throw "Model checkpoint not found: $($cfg.ModelPath)"
}

$useInput = if ([string]::IsNullOrWhiteSpace($InputDir)) { $cfg.TileInputDir } else { $InputDir }
$useOutput = if ([string]::IsNullOrWhiteSpace($OutputDir)) { $cfg.TileOutputDir } else { $OutputDir }
Ensure-Dir $useOutput

$typeInfoPath = Join-Path (Split-Path -Parent $PSScriptRoot) "configs\type_info_consep.json"

$inferCmd = @(
    "python run_infer.py",
    "--gpu=$Gpu",
    "--nr_types=$($cfg.NrTypes)",
    "--type_info_path=`"$typeInfoPath`"",
    "--model_path=`"$($cfg.ModelPath)`"",
    "--model_mode=$($cfg.ModelMode)",
    "tile",
    "--input_dir=`"$useInput`"",
    "--output_dir=`"$useOutput`"",
    "--save_qupath"
) -join " "

Push-Location $repoRoot
try {
    conda run -n $($cfg.CondaEnvName) powershell -NoProfile -Command $inferCmd
} finally {
    Pop-Location
}

