# setup.ps1 - one-time setup for this repo on Windows.
# Run from the repo folder in PowerShell:   powershell -ExecutionPolicy Bypass -File .\setup.ps1
# Safe to run again; it skips steps that are already done.

$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repo
Write-Host "Setting up repo in $repo"

# 1. Link Claude Code's skills folder to the shared skills folder.
#    A directory junction works on Windows without admin rights or Developer Mode.
$claudeDir  = Join-Path $repo ".claude"
$claudeSkills = Join-Path $claudeDir "skills"
$sharedSkills = Join-Path $repo ".agents\skills"
if (-not (Test-Path $claudeDir)) { New-Item -ItemType Directory -Path $claudeDir | Out-Null }
if (Test-Path $claudeSkills) {
    Write-Host "[skip] .claude\skills already exists"
} else {
    cmd /c mklink /J "`"$claudeSkills`"" "`"$sharedSkills`"" | Out-Null
    Write-Host "[done] Linked .claude\skills -> .agents\skills"
}

# 2. Initialise git and make the first commit (local only; nothing is pushed).
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "[warn] git is not installed. Install Git for Windows, then run this script again."
    exit 1
}
if (Test-Path (Join-Path $repo ".git")) {
    Write-Host "[skip] git repo already initialised"
} else {
    git init -b main | Out-Null
    git add -A
    git commit -m "Initial import from Claude Project (strategy, docs, structure)" | Out-Null
    Write-Host "[done] git initialised with first commit on branch main"
}

Write-Host ""
Write-Host "All set. Open this folder in Claude Code, Antigravity or VS Code."
Write-Host "Keep raw footage OUTSIDE this folder (e.g. $env:USERPROFILE\Videos\nomso-okere-footage)."
