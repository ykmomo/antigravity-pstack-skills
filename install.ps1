param(
    [string]$TargetDir = (Join-Path $env:USERPROFILE ".gemini\config\skills")
)

$ErrorActionPreference = "Stop"

$ExpectedSkills = @(
    "blast-radius",
    "how",
    "in-your-own-words",
    "sharpen",
    "unslop",
    "why"
)

$RepoSkillsDir = Join-Path $PSScriptRoot "skills"
if (-not (Test-Path -LiteralPath $RepoSkillsDir)) {
    Write-Error "Missing source skills directory: $RepoSkillsDir"
    exit 1
}

New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null

foreach ($skill in $ExpectedSkills) {
    $src = Join-Path (Join-Path $RepoSkillsDir $skill) "SKILL.md"
    if (-not (Test-Path -LiteralPath $src)) {
        Write-Error "Missing source skill file: $src"
        exit 1
    }
    $dstDir = Join-Path $TargetDir $skill
    New-Item -ItemType Directory -Path $dstDir -Force | Out-Null
    Copy-Item -LiteralPath $src -Destination (Join-Path $dstDir "SKILL.md") -Force
}

Write-Host "Installed $($ExpectedSkills.Count) skills to: $TargetDir"
Write-Host "Running verification..."
& (Join-Path $PSScriptRoot "verify.ps1") -TargetDir $TargetDir -CheckSync
exit $LASTEXITCODE
