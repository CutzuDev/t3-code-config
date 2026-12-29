<#
.SYNOPSIS
  Install T3 Code themes, keybindings, and portable settings on Windows.
.DESCRIPTION
  Copies custom themes into %USERPROFILE%\.t3\userdata\themes, backs up and installs
  keybindings.json and client-settings.json, and safely merges portable settings into
  settings.json without overwriting machine-specific MCP servers, paths, or environmentName.
#>
[CmdletBinding()]
param(
  [switch]$ThemesOnly,
  [switch]$IncludeDesktop
)

$ErrorActionPreference = 'Stop'
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$T3Home = if ($env:T3CODE_HOME) { $env:T3CODE_HOME } else { Join-Path $HOME '.t3' }
$T3Userdata = Join-Path $T3Home 'userdata'
$ThemesDir = Join-Path $T3Userdata 'themes'

New-Item -ItemType Directory -Force -Path $ThemesDir | Out-Null

# 1. Install custom themes
foreach ($f in Get-ChildItem -Path (Join-Path $RepoDir 'themes') -File) {
  $dst = Join-Path $ThemesDir $f.Name
  Copy-Item -Force $f.FullName $dst
  Write-Host "Theme: installed $dst"
}

if ($ThemesOnly) {
  Write-Host "Done (themes only)."
  exit 0
}

function Backup-AndCopy {
  param([string]$Src, [string]$Dst)
  if (-not (Test-Path $Src)) { return }
  if (Test-Path $Dst) {
    Copy-Item -Force $Dst "$Dst.bak"
  }
  Copy-Item -Force $Src $Dst
  Write-Host "Installed $Dst (backup saved to $Dst.bak if existed)"
}

# 2. Keybindings & client settings
Backup-AndCopy (Join-Path $RepoDir 'keybindings.json') (Join-Path $T3Userdata 'keybindings.json')
Backup-AndCopy (Join-Path $RepoDir 'client-settings.json') (Join-Path $T3Userdata 'client-settings.json')

if ($IncludeDesktop) {
  Backup-AndCopy (Join-Path $RepoDir 'desktop-settings.json') (Join-Path $T3Userdata 'desktop-settings.json')
}

# 3. Safely merge portable settings into settings.json
$SrcSettings = Join-Path $RepoDir 'settings.json'
$DstSettings = Join-Path $T3Userdata 'settings.json'
if ((Test-Path $SrcSettings) -and (Get-Command node -ErrorAction SilentlyContinue)) {
  node -e '
    const fs = require("fs");
    const srcPath = process.argv[1];
    const dstPath = process.argv[2];
    const portable = JSON.parse(fs.readFileSync(srcPath, "utf8"));
    let existing = {};
    if (fs.existsSync(dstPath)) {
      fs.copyFileSync(dstPath, dstPath + ".bak");
      try { existing = JSON.parse(fs.readFileSync(dstPath, "utf8")); } catch {}
    }
    const keysToMerge = [
      "defaultTheme",
      "defaultThemeSetAt",
      "idleCompaction",
      "projectSettingsFolded",
      "githubStarPromptDismissed",
      "providerModelPreferences"
    ];
    for (const k of keysToMerge) {
      if (portable[k] !== undefined) existing[k] = portable[k];
    }
    fs.writeFileSync(dstPath, JSON.stringify(existing, null, 2) + "\n", "utf8");
    console.log("Merged portable settings into " + dstPath);
  ' $SrcSettings $DstSettings
}

Write-Host "Done. Restart T3 Code (or reload theme/settings) if it is currently running."
