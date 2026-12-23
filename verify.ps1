param(
    [string]$TargetDir = (Join-Path $env:USERPROFILE ".gemini\config\skills"),
    [switch]$CheckSync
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

$ForbiddenPatterns = @(
    @{ Label = "Cursor disable-model-invocation"; Pattern = "disable-model-invocation" },
    @{ Label = "Cursor generalPurpose subagent";  Pattern = "subagent_type:\s*generalPurpose" },
    @{ Label = "Cursor arena phase reference";    Pattern = "arena\s+Phase" },
    @{ Label = "Hardcoded Windows user path";     Pattern = "[A-Za-z]:\\Users\\[^\\\s""'`]+" }
)

$RepoSkillsDir = Join-Path $PSScriptRoot "skills"
$Failures = New-Object System.Collections.Generic.List[string]
$Results = @()

foreach ($skill in $ExpectedSkills) {
    $skillFile = Join-Path (Join-Path $TargetDir $skill) "SKILL.md"
    $status = "OK"
    $notes = @()

    if (-not (Test-Path -LiteralPath $skillFile)) {
        $status = "FAIL"
        $notes += "missing SKILL.md"
        $Failures.Add("${skill}: missing file $skillFile")
        $Results += [pscustomobject]@{ Skill = $skill; Status = $status; Bytes = 0; Sha256 = "-"; Notes = ($notes -join "; ") }
        continue
    }

    $raw = Get-Content -LiteralPath $skillFile -Raw -Encoding UTF8
    $bytes = (Get-Item -LiteralPath $skillFile).Length
    $sha = (Get-FileHash -LiteralPath $skillFile -Algorithm SHA256).Hash.Substring(0, 12)

    if ($raw -notmatch "(?s)\A---\r?\n(.*?)\r?\n---") {
        $status = "FAIL"
        $notes += "invalid YAML frontmatter delimiters"
        $Failures.Add("${skill}: invalid YAML frontmatter delimiters")
    } else {
        $fm = $Matches[1]
        if ($fm -notmatch "(?m)^name:\s*$([regex]::Escape($skill))\s*$") {
            $status = "FAIL"
            $notes += "frontmatter name mismatch"
            $Failures.Add("${skill}: frontmatter name does not match directory '$skill'")
        }
        if ($fm -notmatch "(?m)^description:\s*.+") {
            $status = "FAIL"
            $notes += "missing description"
            $Failures.Add("${skill}: missing frontmatter description")
        }
    }

    foreach ($rule in $ForbiddenPatterns) {
        if ($raw -match $rule.Pattern) {
            $status = "FAIL"
            $notes += $rule.Label
            $Failures.Add("${skill}: matched forbidden pattern '$($rule.Label)'")
        }
    }

    if ($CheckSync) {
        $repoFile = Join-Path (Join-Path $RepoSkillsDir $skill) "SKILL.md"
        if (Test-Path -LiteralPath $repoFile) {
            $repoSha = (Get-FileHash -LiteralPath $repoFile -Algorithm SHA256).Hash.Substring(0, 12)
            if ($sha -ne $repoSha) {
                $status = "FAIL"
                $notes += "sha mismatch (installed=$sha, repo=$repoSha)"
                $Failures.Add("${skill}: checksum mismatch against repo ($sha != $repoSha)")
            }
        }
    }

    $Results += [pscustomobject]@{
        Skill  = $skill
        Status = $status
        Bytes  = $bytes
        Sha256 = $sha
        Notes  = if ($notes.Count -gt 0) { $notes -join "; " } else { "verified" }
    }
}

$Results | Format-Table -AutoSize

if ($Failures.Count -gt 0) {
    Write-Error ("Verification failed with {0} issue(s):`n - {1}" -f $Failures.Count, ($Failures -join "`n - "))
    exit 1
}

Write-Host ("PASS: All {0} skills verified in '{1}'." -f $ExpectedSkills.Count, $TargetDir)
exit 0
