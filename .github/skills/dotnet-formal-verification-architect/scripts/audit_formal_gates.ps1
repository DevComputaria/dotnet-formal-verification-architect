param([string]$FormalRoot = "formal", [string]$SourceRoot = "src")
$ErrorActionPreference = "Stop"
$python = Get-Command python3, python -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (!$python) { throw "Instale Python 3 e adicione-o ao PATH." }
& $python.Source "$PSScriptRoot/analyze_dotnet_boundaries.py" --audit --formal-root $FormalRoot --source-root $SourceRoot
exit $LASTEXITCODE
