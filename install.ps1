# Installs Violet Dial for Windows: downloads the latest VioletDial.exe, checks it, adds Start menu and Desktop shortcuts, and opens it.
# Run (copy this whole line into PowerShell):
#   powershell -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/danieladickey/violet-dial/main/install.ps1 | iex"
# Safe to run again: it updates to the latest version. Nothing else on your PC is changed. To remove it, delete the folder below and the shortcuts.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repo = 'danieladickey/violet-dial'
$folder = if ($env:VIOLETDIAL_FOLDER) { $env:VIOLETDIAL_FOLDER } else { Join-Path $env:LOCALAPPDATA 'Programs\VioletDial' }
$exe = Join-Path $folder 'VioletDial.exe'

Write-Host 'Finding the latest Violet Dial...'
$latest = Invoke-RestMethod "https://raw.githubusercontent.com/$repo/main/latest.json"
New-Item -ItemType Directory -Force $folder | Out-Null

$running = Get-Process -Name VioletDial -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe }
if ($running) { Write-Host 'Violet Dial is open. Closing it to update...'; $running | ForEach-Object { [void]$_.CloseMainWindow() }; Start-Sleep 5 }

Write-Host "Downloading Violet Dial $($latest.version) (about 55 MB)..."
$part = "$exe.part"
Invoke-WebRequest $latest.url -OutFile $part
$hash = (Get-FileHash $part -Algorithm SHA256).Hash
if ($hash -ne $latest.sha256) { Remove-Item $part; throw "The download wasn't the expected file (checksum differs). Nothing was installed. Try again." }
Move-Item $part $exe -Force

if (-not $env:VIOLETDIAL_NO_SHORTCUTS) {
    $shell = New-Object -ComObject WScript.Shell
    foreach ($dir in [Environment]::GetFolderPath('Programs'), [Environment]::GetFolderPath('DesktopDirectory')) {
        $link = $shell.CreateShortcut((Join-Path $dir 'Violet Dial.lnk'))
        $link.TargetPath = $exe; $link.WorkingDirectory = $folder; $link.IconLocation = "$exe,0"; $link.Description = 'Violet Dial'
        $link.Save()
    }
}
Write-Host "Installed Violet Dial $($latest.version) in $folder."
if (-not $env:VIOLETDIAL_NO_START) { Start-Process $exe; Write-Host 'Opening it now. Log in with your RyTel login (like 1000@air2data), and connect your headset.' }
Write-Host 'Want the live call transcript? In Violet Dial: the ... menu > Settings > AI helper > Install Whisper.'
