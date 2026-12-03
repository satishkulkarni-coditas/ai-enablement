<#
.SYNOPSIS
    Onboards a project repository to the AI Engineering Enablement assets and keeps it in sync.

.DESCRIPTION
    init      Copies agent instruction files, PR template, context pack skeleton, standards and skills.
              Existing project files are never overwritten.
    update    Refreshes shared standards and shared skills to this repository's version.
              Never touches AGENTS.md, docs/engineering or project-specific skills.
    validate  Reports missing or unfilled context files. Writes nothing.

.EXAMPLE
    .\tools\ai-enablement.ps1 init -Target C:\src\my-project -Stack dotnet-angular
    .\tools\ai-enablement.ps1 update -Target C:\src\my-project -Version 0.1.0
    .\tools\ai-enablement.ps1 validate -Target C:\src\my-project
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateSet('init', 'update', 'validate')]
    [string] $Command,

    [Parameter(Mandatory = $true)]
    [string] $Target,

    [ValidateSet('dotnet-angular')]
    [string] $Stack = 'dotnet-angular',

    [string] $Version
)

$ErrorActionPreference = 'Stop'

$RepoRoot      = Split-Path -Parent $PSScriptRoot
$RepoVersion   = (Get-Content -Path (Join-Path $RepoRoot 'VERSION') -Raw).Trim()
$Templates     = Join-Path $RepoRoot '04-templates'
$Standards     = Join-Path $RepoRoot '02-engineering-standards'
$SkillsRoot    = Join-Path $RepoRoot '05-skills'
# Claude Code: .claude/skills | GitHub Copilot: .github/skills | Codex: .agents/skills
# Validate per tool in 01-governance/approved-tools.md
$SkillTargets  = @('.claude/skills', '.github/skills', '.agents/skills')
$ContextFiles  = @('architecture.md', 'domain-overview.md', 'security.md', 'database.md',
                   'development-guide.md', 'testing-guide.md', 'known-constraints.md')

function Write-Step([string] $Status, [string] $Message) {
    $color = switch ($Status) {
        'created' { 'Green' } 'updated' { 'Cyan' } 'skipped' { 'DarkGray' }
        'missing' { 'Red' }   'todo'    { 'Yellow' } default { 'White' }
    }
    Write-Host ('  [{0,-7}] {1}' -f $Status, $Message) -ForegroundColor $color
}

function Copy-IfMissing([string] $Source, [string] $Destination) {
    $full = Join-Path $Target $Destination
    if (Test-Path -LiteralPath $full) {
        Write-Step 'skipped' "$Destination (exists)"
        return
    }
    $dir = Split-Path -Parent $full
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    Copy-Item -LiteralPath $Source -Destination $full
    Write-Step 'created' $Destination
}

function Sync-Directory([string] $Source, [string] $Destination) {
    # Replaces a directory owned by the enablement repository (shared assets only).
    $full = Join-Path $Target $Destination
    $existed = Test-Path -LiteralPath $full
    if ($existed) { Remove-Item -LiteralPath $full -Recurse -Force }
    New-Item -ItemType Directory -Path $full -Force | Out-Null
    Copy-Item -Path (Join-Path $Source '*') -Destination $full -Recurse -Force
    if ($existed) { Write-Step 'updated' $Destination } else { Write-Step 'created' $Destination }
}

function Get-SharedSkillNames {
    Get-ChildItem -LiteralPath $SkillsRoot -Directory |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') } |
        ForEach-Object { $_.Name }
}

function Sync-SharedAssets {
    Sync-Directory $Standards '.ai-enablement/standards'
    foreach ($skillTarget in $SkillTargets) {
        foreach ($name in Get-SharedSkillNames) {
            Sync-Directory (Join-Path $SkillsRoot $name) "$skillTarget/$name"
        }
    }
    $versionFile = Join-Path $Target '.ai-enablement/version'
    Set-Content -LiteralPath $versionFile -Value $RepoVersion -Encoding ASCII
    Write-Step 'updated' ".ai-enablement/version -> $RepoVersion"
}

function Invoke-Init {
    Write-Host "Onboarding $Target (stack: $Stack, enablement v$RepoVersion)"
    Copy-IfMissing (Join-Path $Templates 'AGENTS.md')                 'AGENTS.md'
    Copy-IfMissing (Join-Path $Templates 'CLAUDE.md')                 'CLAUDE.md'
    Copy-IfMissing (Join-Path $Templates 'copilot-instructions.md')   '.github/copilot-instructions.md'
    Copy-IfMissing (Join-Path $Templates 'pull-request-template.md')  '.github/pull_request_template.md'
    foreach ($file in $ContextFiles) {
        Copy-IfMissing (Join-Path $Templates "project-context/$file") "docs/engineering/$file"
    }
    Sync-SharedAssets
    Write-Host ''
    Write-Host 'Next: run the repository-onboarding skill (or tools/repository-onboarding-prompt.md),'
    Write-Host 'have the architect and tech lead review docs/engineering/, then run validate.'
}

function Invoke-Update {
    if (-not $Version) { throw 'update requires -Version.' }
    if ($Version -ne $RepoVersion) {
        throw "Requested version $Version but this checkout is $RepoVersion. Check out tag v$Version first."
    }
    $current = Join-Path $Target '.ai-enablement/version'
    if (-not (Test-Path -LiteralPath $current)) { throw 'Project is not onboarded. Run init first.' }
    $from = (Get-Content -LiteralPath $current -Raw).Trim()
    Write-Host "Updating $Target from v$from to v$RepoVersion"
    Sync-SharedAssets
    Write-Host ''
    Write-Host 'Review the changes and submit them through a pull request.'
}

function Invoke-Validate {
    Write-Host "Validating $Target"
    $problems = 0
    $required = @('AGENTS.md', '.ai-enablement/version') + ($ContextFiles | ForEach-Object { "docs/engineering/$_" })
    foreach ($rel in $required) {
        $full = Join-Path $Target $rel
        if (-not (Test-Path -LiteralPath $full)) {
            Write-Step 'missing' $rel
            $problems++
            continue
        }
        $todo = @(Select-String -LiteralPath $full -Pattern 'TODO' -SimpleMatch).Count
        if ($todo -gt 0) {
            Write-Step 'todo' "$rel ($todo TODO markers)"
            $problems++
        } else {
            Write-Step 'ok' $rel
        }
    }
    $agents = Join-Path $Target 'AGENTS.md'
    if (Test-Path -LiteralPath $agents) {
        $lines = @(Get-Content -LiteralPath $agents).Count
        if ($lines -gt 150) { Write-Step 'todo' "AGENTS.md has $lines lines; keep it concise and link to docs"; $problems++ }
    }
    # Codex concatenates one instruction file per directory (AGENTS.override.md, else AGENTS.md)
    # from the repo root down to the working directory and stops at project_doc_max_bytes (32 KiB default).
    $codexLimit = 32768
    $exclude = '\\(\.git|node_modules|bin|obj|dist)(\\|$)'
    $perDir = @{}
    Get-ChildItem -LiteralPath $Target -Recurse -File -Include 'AGENTS.md', 'AGENTS.override.md' -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch $exclude } |
        ForEach-Object {
            $dir = $_.DirectoryName
            if (-not $perDir.ContainsKey($dir) -or $_.Name -eq 'AGENTS.override.md') { $perDir[$dir] = $_.Length }
        }
    # Every key lies inside the target, so walking up to the drive root sums exactly the chain within it.
    # (No prefix comparison: $Target may be an 8.3 short path while FullName is the long path.)
    $worst = 0; $worstDir = $Target
    foreach ($dir in $perDir.Keys) {
        $sum = 0; $d = $dir
        while ($d) {
            if ($perDir.ContainsKey($d)) { $sum += $perDir[$d] }
            $d = Split-Path -Parent $d
        }
        if ($sum -gt $worst) { $worst = $sum; $worstDir = $dir }
    }
    if ($worst -gt $codexLimit) {
        Write-Step 'todo' ("Codex instruction chain to '{0}' is {1:N0} bytes (> 32 KiB default); Codex will truncate it" -f $worstDir, $worst)
        $problems++
    }
    $versionFile = Join-Path $Target '.ai-enablement/version'
    if (Test-Path -LiteralPath $versionFile) {
        $projectVersion = (Get-Content -LiteralPath $versionFile -Raw).Trim()
        if ($projectVersion -ne $RepoVersion) {
            Write-Step 'todo' "Project uses enablement v$projectVersion; latest checked out is v$RepoVersion"
        }
    }
    Write-Host ''
    if ($problems -eq 0) { Write-Host 'Context pack is complete.' -ForegroundColor Green; exit 0 }
    Write-Host "$problems item(s) need attention." -ForegroundColor Yellow
    exit 1
}

if (-not (Test-Path -LiteralPath $Target)) { throw "Target '$Target' does not exist." }
$Target = (Resolve-Path -LiteralPath $Target).Path

switch ($Command) {
    'init'     { Invoke-Init }
    'update'   { Invoke-Update }
    'validate' { Invoke-Validate }
}
