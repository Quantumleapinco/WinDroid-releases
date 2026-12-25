# Installs the latest WinDroid for this user. No administrator rights needed.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$base = 'https://github.com/Quantumleapinco/WinDroid-releases/releases/latest/download'
$download = Join-Path $env:TEMP 'WinDroid.exe'
$web = New-Object Net.WebClient
$latest = $web.DownloadString("$base/latest.json") | ConvertFrom-Json
$web.DownloadFile("$base/WinDroid.exe", $download)
if ((Get-FileHash $download -Algorithm SHA256).Hash -ne $latest.sha256) { throw 'The download is damaged.' }
$folder = Join-Path $env:LOCALAPPDATA 'Programs\WinDroid'
New-Item -ItemType Directory -Force $folder | Out-Null
$exe = Join-Path $folder 'WinDroid.exe'
Move-Item $download $exe -Force
$link = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path ([Environment]::GetFolderPath('Programs')) 'WinDroid.lnk'))
$link.TargetPath = $exe
$link.Save()
Write-Host "WinDroid $($latest.version) installed. Find it in the Start menu."
