#!/usr/bin/env bash
set -euo pipefail
scope=repo
target=.
while (( $# )); do
    case "$1" in
        --scope) scope=${2:?Informe repo ou user}; shift 2 ;;
        --target-path) target=${2:?Informe o diretório}; shift 2 ;;
        *) echo "Uso: $0 [--scope repo|user] [--target-path diretório]" >&2; exit 2 ;;
    esac
done
base=$(cd "$(dirname "$0")" && pwd -P)
name=dotnet-formal-verification-architect
src="$base/.github/skills/$name"
case "$scope" in
    repo) repo=$(cd "$target" && pwd -P)
          copilot="$repo/.github/skills"; claude="$repo/.claude/skills" ;;
    user) copilot="$HOME/.copilot/skills"; claude="$HOME/.claude/skills" ;;
    *) echo "Escopo inválido: $scope" >&2; exit 2 ;;
esac
for parent in "$copilot" "$claude"; do
    mkdir -p "$parent/$name"
    if ! [[ "$src" -ef "$parent/$name" ]]; then
        cp -R "$src/." "$parent/$name/"
    fi
done
if [[ "$scope" == repo && "$base" != "$repo" ]]; then
    mkdir -p "$repo/.github/instructions"
    cp "$base/.github/instructions/formal-verification.instructions.md" "$repo/.github/instructions/"
fi
echo "Skill instalado em $copilot e $claude."
