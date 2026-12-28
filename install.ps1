param(
    [string[]]$Targets = @(
        "$env:USERPROFILE\.gemini\config\skills",
        "$env:USERPROFILE\.gemini\antigravity\scratch\qwen4-workstation\skills",
        "$env:USERPROFILE\.dsh\skills",
        "$env:USERPROFILE\.pilotdeck\skills"
    )
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsRoot = Join-Path $RepoRoot "skills"

$skillDirs = Get-ChildItem -Path $SkillsRoot -Directory | ForEach-Object {
    Get-ChildItem -Path $_.FullName -Directory
} | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") }

Write-Host "Found $($skillDirs.Count) unified skills in $SkillsRoot"

foreach ($target in $Targets) {
    if (-not (Test-Path $target)) {
        New-Item -ItemType Directory -Force -Path $target | Out-Null
    }
    $count = 0
    foreach ($sd in $skillDirs) {
        $dst = Join-Path $target $sd.Name
        if (Test-Path $dst) {
            Remove-Item -Recurse -Force $dst
        }
        Copy-Item -Recurse -Force -Path $sd.FullName -Destination $dst
        $count++
    }
    Write-Host "Installed $count skills -> $target"
}
