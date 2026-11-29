# Propriedades sobre o código C#

O teste exaustivo lê todas as linhas da tabela do Lean. A propriedade diferencial usa essa tabela como oráculo em sequências de comandos geradas pelo FsCheck. Os testes financeiros exercitam a implementação referenciada em src e verificam movimento exato, conservação, solvência e erros sem mutação.

Construa entradas válidas por composição. No exemplo, o saldo de origem é valor mais sobra, garantindo uma transferência bem-sucedida inclusive quando a sobra é zero. Os parâmetros primitivos e os arrays mantêm o shrinking nativo. Para um Arbitrary de domínio, registre gerador e shrinker que preservem suas restrições. Filtrar extensivamente com When tende a descartar os casos de interesse.

Para idempotência, reaplique a mesma chave e compare os efeitos persistidos. Para round-trip, compare o DTO após serializar e desserializar, definindo a normalização permitida. Para comutatividade, explicite por que as operações são independentes. Ao encontrar falha, salve a seed/replay emitida pela versão instalada, o tamanho da amostra e a entrada mínima como regressão.

[Documentação do FsCheck](https://fscheck.github.io/FsCheck/)
