param([ValidateSet("Repo", "User")][string]$Scope = "Repo", [string]$TargetPath = ".")
$ErrorActionPreference = "Stop"
$name = "dotnet-formal-verification-architect"
$src = Join-Path $PSScriptRoot ".github/skills/$name"
if ($Scope -eq "Repo") {
    $repo = (Resolve-Path -LiteralPath $TargetPath).Path
    $parents = @("$repo/.github/skills", "$repo/.claude/skills")
} else {
    $parents = @("$HOME/.copilot/skills", "$HOME/.claude/skills")
}
foreach ($parent in $parents) {
    $dest = Join-Path $parent $name
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    if ((Resolve-Path -LiteralPath $src).Path -cne (Resolve-Path -LiteralPath $dest).Path) {
        Get-ChildItem -LiteralPath $src -Force | Copy-Item -Destination $dest -Recurse -Force
    }
}
if ($Scope -eq "Repo" -and $repo -cne $PSScriptRoot) {
    $dir = New-Item -ItemType Directory -Force -Path "$repo/.github/instructions"
    Copy-Item -LiteralPath "$PSScriptRoot/.github/instructions/formal-verification.instructions.md" -Destination $dir.FullName -Force
}
Write-Output "Skill instalado em $($parents -join ' e ')."
