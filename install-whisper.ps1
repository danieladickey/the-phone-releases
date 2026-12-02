# Installs what Violet Dial's live call transcript needs (Whisper speech-to-text, about 170 MB), then you turn the
# transcript on in Violet Dial: Settings > Claude. Safe to run again; it skips what's already there.
# Run:  powershell -ExecutionPolicy Bypass -File install-whisper.ps1
# Source: whisper.cpp (MIT license) https://github.com/ggml-org/whisper.cpp and its model on Hugging Face.
param([string]$Folder = (Join-Path $env:LOCALAPPDATA 'VioletDial\whisper'))
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$zipUrl = 'https://github.com/ggml-org/whisper.cpp/releases/download/b5907/whisper-bin-x64.zip'   # the version Violet Dial is tested with
$modelUrl = 'https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base.en.bin'
$cli = Join-Path $Folder 'bin\Release\whisper-cli.exe'
$model = Join-Path $Folder 'ggml-base.en.bin'
New-Item -ItemType Directory -Force $Folder | Out-Null

if (Test-Path $cli) { Write-Host 'Whisper program: already installed.' }
else {
    Write-Host 'Downloading the Whisper program...'
    $zip = Join-Path $env:TEMP 'whisper-bin-x64.zip'
    Invoke-WebRequest $zipUrl -OutFile $zip
    Expand-Archive $zip -DestinationPath (Join-Path $Folder 'bin') -Force
    Remove-Item $zip
    if (-not (Test-Path $cli)) { throw "whisper-cli.exe isn't where Violet Dial expects it ($cli)." }
}
if (Test-Path $model) { Write-Host 'Whisper model: already installed.' }
else {
    Write-Host 'Downloading the speech model (148 MB, a minute or two)...'
    Invoke-WebRequest $modelUrl -OutFile "$model.part"
    Move-Item "$model.part" $model
}
Write-Host 'Done. In Violet Dial: Settings > Claude > turn on the live call transcript.'
