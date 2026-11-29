# Provar propriedades de métodos .NET com LeanCIL

Use LeanCIL quando a propriedade precisa estar ligada ao corpo de um método de um assembly específico. Comece pelo contrato. Para Add(ulong, ulong) em contexto unchecked, a pós-condição correta é a soma módulo 2⁶⁴ para todo par de entradas de 64 bits. Para um método financeiro com rejeição de overflow, escreva essa outra semântica no contrato.

## Reproduzir o exemplo upstream

A revisão abaixo fixa Lean 4.35.0 em lean-toolchain e o SDK .NET 11.0.100 com rollForward patch em global.json. Instale o SDK compatível e elan. Execute em checkout próprio do LeanCIL, com o diretório de ferramentas globais do .NET no PATH. O template financeiro da skill usa seu próprio lean-toolchain.

```bash
git clone https://github.com/NethermindEth/LeanCIL.git
cd LeanCIL
git checkout 3b9ae8c894ade711d3c6c386b599daf334c3bd29
elan toolchain install leanprover/lean4:v4.35.0
dotnet pack Extractor -c Release -o artifacts/packages
dotnet tool update --global Nethermind.LeanCIL --add-source artifacts/packages --prerelease
dotnet build Examples/Assembly -c Release
leancil list Examples/Assembly/bin/Examples.dll
leancil extract Examples/Assembly/bin/Examples.dll "Arithmetic::Add(ulong,ulong)" artifacts/Add
leancil check artifacts/Add
leancil verify artifacts/Add --proof Examples/Proofs/Add.lean
```

A primeira verificação pode levar vários minutos para construir a biblioteca. No relatório, confira Subject, Statement, Axioms e Binding. O resultado esperado do exemplo é ExampleProof.correctness sobre Examples.Arithmetic::Add. Guarde o assembly, a revisão e artifacts/Add/verified.json. Para um controle negativo em uma cópia de trabalho, troque a soma por subtração, recompile, extraia novamente e verifique a mesma prova. [Roteiro e saída de referência](https://github.com/NethermindEth/LeanCIL/blob/3b9ae8c894ade711d3c6c386b599daf334c3bd29/docs/GETTING-STARTED.md)

## Escrever e revisar uma prova

1. Depois de extrair o método, gere o esqueleto com `leancil new-proof artifacts/MeuMetodo Proofs/MeuMetodo.lean`. Defina entradas, memória inicial, regiões graváveis e pós-condição. Vincule o corpo usado pela prova às definições geradas pela extração.
2. Use CIL.Safety.invoke ou Ensures para execução verificada. Avance trechos lineares com cil_checked_steps. Em chamadas, aplique um MethodContract já provado no ponto da chamada com cil_contract_call. Use OutcomeContract quando houver resultados excepcionais especificados.
3. Para ref, out e spans, estabeleça as permissões de leitura e escrita e quais sobreposições são permitidas (ValidCall). Expresse quais regiões devem manter seu conteúdo após a chamada. SpanSum e DepositBoth exemplificam obrigações sobre memória.
4. Para loops, escolha o ponto em que o invariante vale, prove que cada iteração o preserva e que uma medida natural diminui até a saída. Consulte Countdown para um exemplo completo.
5. Use `leancil verify artifacts/MeuMetodo --proof Proofs/MeuMetodo.lean --goals` durante a edição. Feche todas as obrigações, confira `#print axioms` e execute verify sobre o artefato final. A auditoria deve considerar também os axiomas aceitos e os fatos de binding marcados como confiados. [Guia de provas](https://github.com/NethermindEth/LeanCIL/blob/main/docs/PROOFS.md) · [Comandos e watch](https://github.com/NethermindEth/LeanCIL/blob/main/docs/CLI.md)

A garantia cobre o teorema nomeado, suas precondições e a semântica CIL modelada. Considere o extrator, os metadados confiados, o modelo de instruções e o kernel na análise. A execução nativa do JIT e o CLR completo ficam fora dessa fronteira. Verifique o suporte aos opcodes e aos recursos do método antes de investir na prova. Fuel esgotado e operações sem suporte exigem análise explícita. [Opcodes](https://github.com/NethermindEth/LeanCIL/blob/main/docs/OPCODES.md) · [Fronteira de confiança](https://github.com/NethermindEth/LeanCIL/blob/main/docs/SOUNDNESS.md)

## Escolher a direção da verificação

| Ponto de partida | Caminho | Evidência a revisar |
|---|---|---|
| Assembly .NET existente | LeanCIL extrai CIL para Lean | Vínculo com o assembly e teorema verificado |
| Fonte C# pura | O protótipo LeanVerify traduz um subconjunto para Lean | Cobertura das construções usadas e tratamento de overflow. [Experimento](https://github.com/slang25/csharp-lean-experiment) |
| Função definida em Lean | lean2il usa Tenet para rechecagem e gera IL chamável em C# | Teorema, tipos interoperáveis e hipóteses da compilação. [lean-to-dot-net](https://github.com/keithadler/lean-to-dot-net) · [Tenet](https://github.com/keithadler/tenet) |
| Código novo com contratos e destino C# | Dafny verifica a implementação e gera C# | Pré/pós-condições, terminação e contratos na fronteira com código externo. [Dafny](https://github.com/dafny-lang/dafny) |

Dafny 4.11.0, publicado em 25/08/2025, melhorou a seleção automática de triggers para obrigações de `:|`, acrescentou bibliotecas como Std.Actions, Std.Frames e Std.Parsers e corrigiu problemas de solidez. Com a ferramenta instalada pelo NuGet, execute `dafny verify Regras.dfy` e `dafny build --target:cs Regras.dfy` em um projeto compatível. SharpProof também oferece análise simbólica limitada de C# com Z3. Avalie os limites de cada análise e registre exatamente qual propriedade foi demonstrada. A indicação de CS-FV com cvc5 requer uma referência primária identificável antes de ser adotada como procedimento. [Release do Dafny](https://github.com/dafny-lang/dafny/releases/tag/v4.11.0) · [Ferramenta .NET](https://www.nuget.org/packages/Dafny) · [SharpProof](https://github.com/alexyorke/SharpProof)
