# Propriedades sobre o código C#

## Quando usar

Verifique round-trip, ordenação, invariantes de coleção, equivalência de API ou concordância com um modelo executável.

## Como aplicar

Construa entradas válidas e casos de erro por composição. Preserve shrinking e explicite a normalização permitida pela comparação. Para sequências, compare o estado observável após cada passo quando divergências intermediárias também forem falhas. Registre seed, configuração e menor contraexemplo.

### FsCheck 3.6 e alternativa para equipes C#

A release 3.6.0 de 21/10/2026 acrescentou os alvos netstandard2.1 e net8.0. No primeiro grupo, há geração e redução de Index, Range, Memory<T>, ReadOnlyMemory<T>, ReadOnlySequence<T> e ValueTask, inclusive ValueTask<T>. No alvo net8.0 há geradores para Half, Int128, UInt128, DateOnly, TimeOnly e Rune. NullableRef<T> facilita incluir referências nulas. Use esses tipos para testar limites de fatias, datas e mensagens. Mantenha um gerador de domínio quando o contrato exigir, por exemplo, que duas contas sejam distintas. [Release 3.6.0](https://github.com/fscheck/FsCheck/releases/tag/3.6.0)

A versão 3.5.0 acrescentou suporte a NUnit 5, timeout no xUnit v3 e Gen.delay para adiar a construção de geradores. Se o projeto usa TUnit, avalie o adaptador TUnit.FsCheck. Escolha o pacote de integração compatível com o runner da solução. O template deste pacote continua exercitando FsCheck.Xunit 3.2.0. [Release 3.5.0](https://github.com/fscheck/FsCheck/releases/tag/3.5.0) · [TUnit.FsCheck](https://www.nuget.org/packages/TUnit.FsCheck)

CsCheck oferece uma API orientada a C# com geração e shrinking baseados em PCG. Para testar um cache, compare sequências de operações com um modelo simples. Para uma transformação, teste uma relação metamórfica entre entradas relacionadas. Para operações paralelas, verifique se a história observada admite uma ordem sequencial compatível com o contrato. Registre a seed que reproduz o caso. Para controlar especificamente o escalonamento de tarefas CLR instrumentadas, use o roteiro de Coyote. [CsCheck e exemplos](https://github.com/AnthonyLloyd/CsCheck)

Como material de formação, a palestra do canal .NET aborda property-based testing e snapshots. Um snapshot registra a saída aprovada de um caso. Uma propriedade como conservação de saldo expressa uma relação a verificar em muitas entradas. [When Unit tests are not enough: Property-based testing and Snapshot tests](https://www.youtube.com/watch?v=Yd_fI485naI)

## Exemplo

Para inserir uma chave, verifique simultaneamente ordem e multiplicidade. Para uma máquina finita, teste todas as linhas da tabela extraída do Lean e depois sequências com FsCheck. [Inserção ordenada](../templates/examples/ordering/README.md) · [Oráculo executável](../templates/generic-core/README.md)

Ao usar um oráculo Lean, compare também erros e resultados intermediários. Por exemplo, rejeitar start em empty ainda respeitaria a restrição sobre como chegar a ready, mas diverge da transição prevista para loading. O teste diferencial deve falhar nesse par.
