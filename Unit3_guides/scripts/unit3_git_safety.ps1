#!/usr/bin/env pwsh
# Purpose: Unit3 experiment safety harness that captures evidence and restores the pre-run workspace snapshot.

param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("bootstrap", "capture", "restore", "rollback", "status")]
    [string]$Action
)

$ErrorActionPreference = "Stop"

$Root = (git rev-parse --show-toplevel).Trim()
$SafetyDir = Join-Path $Root ".unit3_safety"
$BaselinePatch = Join-Path $SafetyDir "baseline_workspace.patch"
$BaselineUntracked = Join-Path $SafetyDir "baseline_untracked.txt"
$BaselineHead = Join-Path $SafetyDir "baseline_head.txt"
$RunDiff = Join-Path $Root "measurement_logs/unit3_run_diff.patch"

function Ensure-Dirs {
    New-Item -ItemType Directory -Force -Path $SafetyDir | Out-Null
    New-Item -ItemType Directory -Force -Path (Split-Path $RunDiff) | Out-Null
}

function Write-Status {
    git status --short --branch
}

function Save-Baseline {
    Ensure-Dirs
    git rev-parse HEAD | Set-Content -Encoding utf8 $BaselineHead
    git diff --binary | Set-Content -Encoding utf8 $BaselinePatch
    git ls-files --others --exclude-standard | Set-Content -Encoding utf8 $BaselineUntracked
}

function Require-Baseline {
    if (-not (Test-Path $BaselineHead)) {
        throw "Missing Unit3 baseline. Run scripts/unit3_git_safety.ps1 -Action bootstrap first."
    }
}

function Capture-Run-Diff {
    Ensure-Dirs
    Require-Baseline
    $currentPatch = Join-Path $SafetyDir "current_workspace.patch"
    git diff --binary | Set-Content -Encoding utf8 $currentPatch
    git diff --no-index --binary $BaselinePatch $currentPatch 2>$null | Set-Content -Encoding utf8 $RunDiff
    if ((Get-Item $RunDiff).Length -eq 0) {
        "No tracked workspace diff beyond Unit3 baseline snapshot." | Set-Content -Encoding utf8 $RunDiff
    }
    git ls-files --others --exclude-standard | Add-Content -Encoding utf8 $RunDiff
    Write-Output "Captured Unit3 diff evidence at measurement_logs/unit3_run_diff.patch"
}

function Restore-Baseline {
    Require-Baseline
    git apply -R --whitespace=nowarn $BaselinePatch 2>$null
    if ((Get-Item $BaselinePatch).Length -gt 0) {
        git apply --whitespace=nowarn $BaselinePatch
    }
    Write-Output "Restored tracked files to the Unit3 baseline snapshot."
}

switch ($Action) {
    "bootstrap" {
        Ensure-Dirs
        Save-Baseline
        if ((git rev-parse --abbrev-ref HEAD).Trim() -ne "unit3-lab") {
            git switch -C unit3-lab
        }
        Write-Output "Unit3 baseline saved in .unit3_safety."
        Write-Status
    }
    "capture" {
        Capture-Run-Diff
    }
    "restore" {
        Restore-Baseline
        Write-Status
    }
    "rollback" {
        Capture-Run-Diff
        Restore-Baseline
        Write-Status
    }
    "status" {
        Write-Status
    }
}
