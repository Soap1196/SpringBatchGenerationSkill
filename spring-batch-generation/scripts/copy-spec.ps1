# Copies the blank project spec into a project as batch-project-spec.md.
# Never overwrites an existing spec.
#
# Usage: copy-spec.ps1 [-ProjectDir <path>]   (default: current directory)
# Prints "created: <path>" or "exists: <path>". Exits non-zero on error.
param(
    [string]$ProjectDir = "."
)
$ErrorActionPreference = "Stop"

$template = Join-Path $PSScriptRoot "..\references\project-spec-template.md"

if (-not (Test-Path -LiteralPath $template -PathType Leaf)) {
    [Console]::Error.WriteLine("error: template not found: $template")
    exit 1
}
if (-not (Test-Path -LiteralPath $ProjectDir -PathType Container)) {
    [Console]::Error.WriteLine("error: project directory not found: $ProjectDir")
    exit 1
}

$target = Join-Path $ProjectDir "batch-project-spec.md"

if (Test-Path -LiteralPath $target) {
    Write-Output "exists: $target"
} else {
    Copy-Item -LiteralPath $template -Destination $target
    Write-Output "created: $target"
}
