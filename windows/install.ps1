# Builds the launcher with the C# compiler that comes with Windows and registers nuvio:// links for this user.
# To undo everything: install.ps1 -Uninstall
param([switch]$Uninstall)
$ErrorActionPreference = 'Stop'
$folder = Join-Path $env:LOCALAPPDATA 'NuvioLauncher'
$exe = Join-Path $folder 'NuvioLauncher.exe'
$key = 'HKCU:\Software\Classes\nuvio'

if ($Uninstall) {
    if (Test-Path $key) { Remove-Item $key -Recurse }
    if (Test-Path $exe) { Remove-Item $exe }
    if ((Test-Path $folder) -and -not (Get-ChildItem $folder -Force)) { Remove-Item $folder }
    'nuvio:// links are no longer registered.'
    return
}

$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
New-Item $folder -ItemType Directory -Force | Out-Null
& $csc /nologo /target:winexe /optimize "/out:$exe" (Join-Path $PSScriptRoot 'NuvioLauncher.cs')
if ($LASTEXITCODE) { throw 'The launcher could not be built.' }

New-Item "$key\shell\open\command" -Force | Out-Null
Set-Item $key 'URL:Nuvio'
New-ItemProperty $key 'URL Protocol' -Value '' -Force | Out-Null
Set-Item "$key\shell\open\command" "`"$exe`" `"%1`""
"nuvio:// links now open with $exe"
