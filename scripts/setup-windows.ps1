# Settle — installation outils Windows (D:\APPSTORE\Spill)
# Exécuter : powershell -ExecutionPolicy Bypass -File .\scripts\setup-windows.ps1

$ErrorActionPreference = "Stop"
$Root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

Write-Host ""
Write-Host "=== Settle — setup Windows ===" -ForegroundColor Cyan
Write-Host "Dossier: $Root"
Write-Host ""

function Ensure-WingetPackage {
  param([string]$Id, [string]$Name)
  $installed = winget list --id $Id --accept-source-agreements 2>$null | Select-String $Id
  if ($installed) {
    Write-Host "[OK] $Name deja installe" -ForegroundColor Green
    return
  }
  Write-Host "[..] Installation $Name..." -ForegroundColor Yellow
  winget install --id $Id -e --accept-source-agreements --accept-package-agreements
}

Ensure-WingetPackage "Git.Git" "Git"
Ensure-WingetPackage "GitHub.cli" "GitHub CLI"

$git = "C:\Program Files\Git\bin\git.exe"
$gh = "C:\Program Files\GitHub CLI\gh.exe"
if (-not (Test-Path $git)) { $git = "git" }
if (-not (Test-Path $gh)) { $gh = "gh" }

Set-Location $Root
Write-Host ""
Write-Host "[..] npm install..." -ForegroundColor Yellow
& npm install
if ($LASTEXITCODE -ne 0) { throw "npm install a echoue" }

Write-Host ""
Write-Host "=== Prochaines etapes ===" -ForegroundColor Cyan
Write-Host "1. Fermer et rouvrir le terminal (PATH Git/gh)"
Write-Host "2. cd D:\APPSTORE\Spill"
Write-Host "3. gh auth login"
Write-Host "4. npx eas login"
Write-Host "5. npm run eas:init"
Write-Host "6. git add app.json && git commit -m 'EAS project' && git push"
Write-Host ""
Write-Host "Guide TestFlight : docs\TESTFLIGHT.md"
Write-Host ""
