# Dotnet Formal Verification Architect

Skill em português para GitHub Copilot e Claude Code. O exemplo acompanha uma liquidação desde a entrega duplicada de uma mensagem até a decisão de estado e a atualização de saldo.

## Instalação

Extraia o ZIP em uma pasta e rode um instalador a partir dela. O diretório de destino deve existir. A instalação atualiza os arquivos da skill com o mesmo nome. O escopo de repositório também copia as instruções por extensão do Copilot.

```bash
./install.sh --scope repo --target-path /caminho/da/solucao
# Instalação no perfil do usuário
./install.sh --scope user
```

```powershell
.\install.ps1 -Scope Repo -TargetPath 'C:\repos\MinhaSolucao'
.\install.ps1 -Scope User
```

As cópias de repositório ficam em .github/skills/ e .claude/skills/. No perfil, ficam em ~/.copilot/skills/ e ~/.claude/skills/. Também é possível copiar as pastas ocultas do pacote diretamente para a solução.

## Primeiro uso

Peça ao agente “Use dotnet-formal-verification-architect para verificar se uma entrega duplicada pode liquidar duas vezes”. Para executar a triagem diretamente, use Python 3.8+.

```bash
skill=.github/skills/dotnet-formal-verification-architect
python3 "$skill/scripts/analyze_dotnet_boundaries.py" --root . --format markdown
# Auditar o exemplo incluído
bash "$skill/scripts/audit_formal_gates.sh" "$skill/templates/formal" "$skill/templates/src"
```

No PowerShell, execute o mesmo gate com `pwsh -File .github/skills/dotnet-formal-verification-architect/scripts/audit_formal_gates.ps1 -FormalRoot formal -SourceRoot src` a partir da solução. Os dois gates usam Python 3 e retornam código de saída diferente de zero em falhas.

## Exemplo executável

Com .NET 8, Java e elan instalados, entre na pasta templates/ da skill. O projeto fixa Lean 4.19.0 no arquivo lean-toolchain. Os testes de propriedade incluem a tabela de decisão gerada para permitir execução independente.

```bash
(cd formal/lean && lake build && lake exe oracle > transitions.json)
dotnet test tests/PropertyTests -c Release
```

Os comandos de TLC, instrumentação de Coyote e comparação do oráculo estão no [workflow de exemplo](.github/skills/dotnet-formal-verification-architect/templates/formal-gates.yml). Para ativá-lo no repositório de destino, siga o [playbook de CI/CD](.github/skills/dotnet-formal-verification-architect/references/cicd-playbook.md). O [guia da skill](.github/skills/dotnet-formal-verification-architect/SKILL.md) indica qual ferramenta aplicar a cada fronteira.
