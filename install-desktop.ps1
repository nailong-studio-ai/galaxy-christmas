# Galaxy Christmas - create a desktop shortcut with the custom icon.
# Run via the .bat file next to this script (double-click it).
$ErrorActionPreference = 'Stop'
$root   = Split-Path -Parent $MyInvocation.MyCommand.Path
$target = Join-Path $root 'GalaxyChristmas.html'
$icon   = Join-Path $root 'assets\icon.ico'
if (-not (Test-Path $target)) { Write-Host "GalaxyChristmas.html not found next to this script."; exit 1 }
# Shortcut name in Chinese, built from code points so this file stays ASCII-only
# (Windows PowerShell 5.1 misreads UTF-8 scripts without a BOM).
$name = -join ([char]0x94F6, [char]0x6CB3, [char]0x5723, [char]0x8BDE, [char]0x6811) + ' Galaxy Christmas'
$desktop = [Environment]::GetFolderPath('Desktop')
$shell = New-Object -ComObject WScript.Shell
$lnk = $shell.CreateShortcut((Join-Path $desktop ($name + '.lnk')))
$lnk.TargetPath = $target
$lnk.WorkingDirectory = $root
if (Test-Path $icon) { $lnk.IconLocation = "$icon,0" }
$lnk.Description = 'Galaxy Christmas Ultimate'
$lnk.Save()
Write-Host "Done. Desktop shortcut created: $name"
Write-Host "Double-click it any time to open the tree (no server needed)."
