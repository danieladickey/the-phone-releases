# Installs what Violet Dial's live call transcript needs (Whisper speech-to-text), then you turn the transcript on in
# Violet Dial: Settings > AI helper. Safe to run again; it skips what's already there. The Install Whisper button in
# Violet Dial does the same thing, so you only need this script if you prefer it.
# Run:  powershell -ExecutionPolicy Bypass -File install-whisper.ps1
# For the "Better for accents" model, first run:  $env:WHISPER_MODEL = 'better'
# Source: whisper.cpp (MIT license) https://github.com/ggml-org/whisper.cpp and its models on Hugging Face.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Folder = if ($env:WHISPER_DIR) { $env:WHISPER_DIR } else { Join-Path $env:LOCALAPPDATA 'VioletDial\whisper' }
# The same files and checksums as the app (Transcriber.cs).
$zipUrl = 'https://github.com/ggml-org/whisper.cpp/releases/download/b5907/whisper-bin-x64.zip'
$zipSha = 'ecca07b277d943e9b9f4712856a144b857271a6b333104e511e1988e80db582b'
if ($env:WHISPER_MODEL -eq 'better') { $name = 'ggml-small.en-q5_1.bin'; $sha = 'bfdff4894dcb76bbf647d56263ea2a96645423f1669176f4844a1bf8e478ad30'; $size = '190 MB' }
else { $name = 'ggml-base.en.bin'; $sha = 'a03779c86df3323075f5e796cb2ce5029f00ec8869eee3fdfb897afe36c6d002'; $size = '148 MB' }
$modelUrl = "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/$name"
$cli = Join-Path $Folder 'bin\Release\whisper-cli.exe'
$model = Join-Path $Folder $name
New-Item -ItemType Directory -Force $Folder | Out-Null

function Get-Checked($url, $file, $expected, $what) {
    Invoke-WebRequest $url -OutFile $file
    if ((Get-FileHash $file -Algorithm SHA256).Hash -ne $expected) { Remove-Item $file; throw "The $what download wasn't the expected file (checksum differs). Nothing was installed. Try again." }
}

if (Test-Path $cli) { Write-Host 'Whisper program: already installed.' }
else {
    Write-Host 'Downloading the Whisper program (9 MB)...'
    $zip = Join-Path $env:TEMP 'whisper-bin-x64.zip'
    Get-Checked $zipUrl $zip $zipSha 'Whisper program'
    Expand-Archive $zip -DestinationPath (Join-Path $Folder 'bin') -Force
    Remove-Item $zip
    if (-not (Test-Path $cli)) { throw "whisper-cli.exe isn't where Violet Dial expects it ($cli)." }
}
if (Test-Path $model) { Write-Host 'Speech model: already installed.' }
else {
    Write-Host "Downloading the speech model ($size, a minute or two)..."
    Get-Checked $modelUrl "$model.part" $sha 'speech model'
    Move-Item "$model.part" $model
}
Write-Host 'Done. In Violet Dial: Settings > AI helper > turn on the live call transcript.'
