param(
    [string]$TargetDir = (Join-Path $env:USERPROFILE ".gemini\config\skills")
)

$ErrorActionPreference = "Stop"

$ManagedSkills = @(
    "blast-radius",
    "how",
    "in-your-own-words",
    "sharpen",
    "unslop",
    "why"
)

$removed = 0
foreach ($skill in $ManagedSkills) {
    $dir = Join-Path $TargetDir $skill
    if (Test-Path -LiteralPath $dir) {
        Remove-Item -LiteralPath $dir -Recurse -Force
        Write-Host "Removed: $dir"
        $removed++
    }
}

Write-Host "Uninstall complete. Removed $removed managed skill folder(s) from '$TargetDir'."
exit 0
