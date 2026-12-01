# Setup-AutoStart.ps1 — Adds a silent KyroPad auto-start shortcut to Windows Startup

$WshShell = New-Object -ComObject WScript.Shell
$StartupPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::Startup)
$ProjectDir = (Get-Item $PSScriptRoot).FullName
$ShortcutPath = Join-Path $StartupPath "KyroPad.lnk"

$Shortcut = $WshShell.CreateShortcut($ShortcutPath)
$Shortcut.TargetPath = "wscript.exe"
$Shortcut.Arguments = "`"$ProjectDir\Launch-KyroPad.vbs`""
$Shortcut.WorkingDirectory = "$ProjectDir"
$Shortcut.Description = "Auto-start KyroPad Server silently on Windows login"

$IconFile = "$ProjectDir\server\icon.ico"
if (Test-Path $IconFile) {
    $Shortcut.IconLocation = "$IconFile,0"
}

$Shortcut.Save()
Write-Host "Auto-start enabled! Created Startup shortcut: $ShortcutPath" -ForegroundColor Cyan
