# Núcleo mínimo

O estado indica se uma condição já foi observada. A transição recebe todos os dados por parâmetro. A hipótese é que a observação tem dois valores possíveis. Lean prova monotonicidade e idempotência para todo o domínio. O executável exporta as quatro entradas da tabela a partir da mesma função usada nos teoremas.

Execute nesta pasta com elan e .NET 8, em Bash:

```bash
set -e
lean --run Core.lean > oracle.generated.json
diff -u oracle.json oracle.generated.json
dotnet test GenericCore.csproj -c Release
```

O primeiro teste C# exige uma correspondência por par de entradas. O FsCheck compara sequências de observações com o oráculo. Para adaptar, substitua estado, transição e teoremas, depois referencie o projeto C# usado pelos consumidores. Após uma mudança intencional de contrato, revise o diff e versione a nova tabela com o modelo e os testes.
