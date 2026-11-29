# Análise estática e formatação de C#

## Quando usar

Use diagnósticos Roslyn no build para dar feedback por arquivo e linha. Para um núcleo marcado, associe cada regra ao risco que ela cobre. A ausência de diagnósticos tem um alcance diferente de um teorema sobre conservação de saldo ou de uma exploração de agendamentos.

## Como aplicar

A triagem e o gate textual operam por arquivo e também podem encontrar comentários. Para verificar dependências indiretas, inspecione chamadas e configure um analyzer Roslyn com regras explícitas no build. O atributo sozinho não demonstra pureza.

| Ferramenta | Quando usar | Como avaliar o resultado |
|---|---|---|
| .NET Analyzers (CA) | Regras do SDK para qualidade, desempenho e uso de APIs | Fixe o SDK e ajuste as severidades CA relevantes. [Visão geral](https://learn.microsoft.com/dotnet/fundamentals/code-analysis/overview) |
| Roslynator | Análises adicionais e correções para padrões C# | Compare diagnósticos RCS com os já emitidos pelo SDK. [Projeto](https://github.com/dotnet/roslynator) |
| StyleCop.Analyzers | Convenções de nomenclatura, organização e documentação | Habilite as regras SA acordadas pela equipe. [Projeto](https://github.com/DotNetAnalyzers/StyleCopAnalyzers) |
| SonarAnalyzer.CSharp | Bugs, complexidade e diagnósticos de segurança | Revise cada ocorrência. O pacote roda no build. Consulte a licença da versão adotada. [Pacote](https://www.nuget.org/packages/SonarAnalyzer.CSharp) |
| CSharpier | Formatação uniforme por impressor opinativo | Fixe a versão da ferramenta e aplique o mesmo comando localmente e no CI. [CLI](https://csharpier.com/docs/CLI) |
| dotnet format | Formatação e correções disponíveis conforme a configuração da solução | Use os subcomandos whitespace, style ou analyzers para delimitar a alteração. [CLI do SDK](https://learn.microsoft.com/dotnet/core/tools/dotnet-format) |

## Exemplo

Em projetos SDK recentes, use Directory.Build.props para padronizar a análise e .editorconfig para promover diagnósticos individuais. Em projetos com Central Package Management, mantenha a versão de Roslynator em Directory.Packages.props. O exemplo abaixo usa versionamento direto.

```xml
<Project>
  <PropertyGroup>
    <EnableNETAnalyzers>true</EnableNETAnalyzers>
    <AnalysisLevel>latest-recommended</AnalysisLevel>
    <EnforceCodeStyleInBuild>true</EnforceCodeStyleInBuild>
    <RunAnalyzersDuringBuild>true</RunAnalyzersDuringBuild>
  </PropertyGroup>
  <ItemGroup>
    <PackageReference Include="Roslynator.Analyzers" Version="4.15.0" PrivateAssets="all" />
  </ItemGroup>
</Project>
```

Por exemplo, para falhar o build quando um argumento é passado incorretamente a uma exceção de argumento, configure a regra CA2208 e execute `dotnet build`.

```ini
[*.cs]
dotnet_diagnostic.CA2208.severity = error
```

Para CSharpier, crie um manifesto local com `dotnet new tool-manifest` se a solução ainda não tiver um, instale com `dotnet tool install csharpier` e versione o manifesto. Nos demais ambientes use `dotnet tool restore`. A CLI atual formata com `dotnet csharpier format .` e verifica com `dotnet csharpier check .`. Para equipes que adotam o formatador do SDK, execute `dotnet format MinhaSolucao.sln --verify-no-changes`. Escolha um responsável pelo whitespace para evitar alterações concorrentes dos formatadores. [Opções de análise](https://learn.microsoft.com/dotnet/core/project-sdk/msbuild-props#analysislevel) · [CSharpier](https://csharpier.com/docs/CLI)

Quando faltar cobertura específica, consulte Meziantou.Analyzer, ErrorProne.NET ou SecurityCodeScan e confira manutenção, compatibilidade com o SDK e sobreposição de diagnósticos na versão candidata. [Catálogo de analyzers](https://github.com/Cybermaxs/awesome-analyzers)

## Objetivo e alcance dos diagnósticos

| Objetivo | Regra ou verificação | O que observar |
|---|---|---|
| Núcleo sem I/O | Analyzer de chamadas proibidas em FormalCore e revisão das chamadas indiretas | CA2000 identifica recursos descartáveis que podem ficar sem descarte. Um arquivo lido e fechado corretamente ainda introduz I/O. |
| Tipos exatos | Gate textual de float/double nos arquivos marcados | Examine também as conversões e os tipos usados por dependências. |
| Pureza | CA1822 e revisão de campos estáticos mutáveis, relógio e aleatoriedade | CA1822 sugere tornar estáticos membros que dispensam dados da instância. Um método estático ainda pode ter efeitos. |
