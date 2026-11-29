# Dotnet Formal Verification Architect

Skill em português para GitHub Copilot e Claude Code. Analisa fronteiras em projetos .NET, orienta a extração do núcleo puro e escolhe a ferramenta pelo tipo de propriedade. Cada resultado remete à propriedade, ao código verificado e aos limites da verificação.

## Documentação

- [Visão geral](docs/visao-geral.md) — da triagem de fronteiras à propriedade verificável.
- [Evidência](docs/evidencia.md) — como classificar o método, registrar o resultado e preencher a ficha.
- [Adoção](docs/adocao.md) — como introduzir o método em uma solução existente.
- [Limites](docs/limites.md) — como interpretar o alcance de cada ferramenta.
- [Testes da skill](docs/testes.md) — como avaliar a distribuição, os agentes e os exemplos.

## Instalação pelo GitHub Packages

Requer Node.js 22 ou superior. Configure o escopo e autentique o npm com seu usuário GitHub e um personal access token (classic) com `read:packages` e acesso de leitura ao pacote. Digite o token no prompt de senha.

```bash
npm config set @devcomputaria:registry https://npm.pkg.github.com --location=user
npm login --scope=@devcomputaria --registry=https://npm.pkg.github.com --auth-type=legacy
npm install --save-dev @devcomputaria/dotnet-formal-verification-architect
npx dotnet-formal-verification-architect --scope repo
```

Execute os comandos na raiz da solução. O CLI copia a skill para os dois agentes. Para instalar no perfil, use `npx dotnet-formal-verification-architect --scope user`. A instalação da dependência npm só disponibiliza o CLI. [Autenticação no GitHub Packages](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-npm-registry)

### Manutenção e publicação

Execute `npm test` para testar o tarball. Para uma nova versão a partir da main atualizada, use `npm version patch` (ou minor/major) e envie o commit e sua tag com `git push --follow-tags origin main`. O workflow valida o pacote em Linux e Windows, confere a versão da tag, publica usando o GITHUB_TOKEN e instala a versão publicada. O escopo npm usa o nome da organização em minúsculas. [Estratégia de testes da skill](docs/testes.md)

## Instalação pelos scripts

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

Peça ao agente “Identifique a decisão pura desta API, localize as dependências do relógio e proponha uma propriedade refutável para a coleção retornada”. O scanner Python 3.8+ produz sinais textuais para C#. A triagem de fontes F# e VB requer revisão dos módulos e dos chamadores.

```bash
skill=.github/skills/dotnet-formal-verification-architect
python3 "$skill/scripts/analyze_dotnet_boundaries.py" --root . --format markdown
```

Parta do [núcleo genérico](.github/skills/dotnet-formal-verification-architect/templates/generic-core/README.md) para provar a propriedade, gerar um oráculo e confrontá-lo com o código C#. O [playbook](.github/skills/dotnet-formal-verification-architect/references/cicd-playbook.md) contém a ficha de evidência. Há um [exemplo de ordenação](.github/skills/dotnet-formal-verification-architect/templates/examples/ordering/README.md) e um [caso integrado de Settlement](.github/skills/dotnet-formal-verification-architect/templates/examples/settlement/).

A partir da versão 0.2.0, os arquivos antes distribuídos em templates/{formal,src,tests} e templates/formal-gates.yml ficam em templates/examples/settlement/. Os instaladores mesclam arquivos. Em instalações anteriores, confira se há adaptações locais antes de remover as cópias antigas.
