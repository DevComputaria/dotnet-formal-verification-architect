# Propriedades sobre o código C#

O teste exaustivo lê todas as linhas da tabela do Lean. A propriedade diferencial usa essa tabela como oráculo em sequências de comandos geradas pelo FsCheck. Os testes financeiros exercitam a implementação referenciada em src e verificam movimento exato, conservação, solvência e erros sem mutação.

Construa entradas válidas por composição. No exemplo, o saldo de origem é valor mais sobra, garantindo uma transferência bem-sucedida inclusive quando a sobra é zero. Os parâmetros primitivos e os arrays mantêm o shrinking nativo. Para um Arbitrary de domínio, registre gerador e shrinker que preservem suas restrições. Filtrar extensivamente com When tende a descartar os casos de interesse.

Para idempotência, reaplique a mesma chave e compare os efeitos persistidos. Para round-trip, compare o DTO após serializar e desserializar, definindo a normalização permitida. Para comutatividade, explicite por que as operações são independentes. Ao encontrar falha, salve a seed/replay emitida pela versão instalada, o tamanho da amostra e a entrada mínima como regressão.

[Documentação do FsCheck](https://fscheck.github.io/FsCheck/)

## FsCheck 3.6 e alternativa para equipes C#

A release 3.6.0 de 21/10/2026 acrescentou os alvos netstandard2.1 e net8.0. No primeiro grupo, há geração e redução de Index, Range, Memory<T>, ReadOnlyMemory<T>, ReadOnlySequence<T> e ValueTask, inclusive ValueTask<T>. No alvo net8.0 há geradores para Half, Int128, UInt128, DateOnly, TimeOnly e Rune. NullableRef<T> facilita incluir referências nulas. Use esses tipos para testar limites de fatias, datas e mensagens. Mantenha um gerador de domínio quando o contrato exigir, por exemplo, que duas contas sejam distintas. [Release 3.6.0](https://github.com/fscheck/FsCheck/releases/tag/3.6.0)

A versão 3.5.0 acrescentou suporte a NUnit 5, timeout no xUnit v3 e Gen.delay para adiar a construção de geradores. Se o projeto usa TUnit, avalie o adaptador TUnit.FsCheck. Escolha o pacote de integração compatível com o runner da solução. O template deste pacote continua exercitando FsCheck.Xunit 3.2.0. [Release 3.5.0](https://github.com/fscheck/FsCheck/releases/tag/3.5.0) · [TUnit.FsCheck](https://www.nuget.org/packages/TUnit.FsCheck)

CsCheck oferece uma API orientada a C# com geração e shrinking baseados em PCG. Para testar um cache, compare sequências de operações com um modelo simples. Para uma transformação, teste uma relação metamórfica entre entradas relacionadas. Para operações paralelas, verifique se a história observada admite uma ordem sequencial compatível com o contrato. Registre a seed que reproduz o caso. Para controlar especificamente o escalonamento de tarefas CLR instrumentadas, use o roteiro de Coyote. [CsCheck e exemplos](https://github.com/AnthonyLloyd/CsCheck)

Como material de formação, a palestra do canal .NET aborda property-based testing e snapshots. Um snapshot registra a saída aprovada de um caso. Uma propriedade como conservação de saldo expressa uma relação a verificar em muitas entradas. [When Unit tests are not enough: Property-based testing and Snapshot tests](https://www.youtube.com/watch?v=Yd_fI485naI)
