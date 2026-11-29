# Núcleo genérico com erro explícito

A função total `step` recebe um estado e um comando. A tabela mostra as cinco transições aceitas. Nos outros onze pares, a função devolve `invalidTransition`.

| Estado | Comando | Próximo estado |
|---|---|---|
| empty | start | loading |
| loading | complete | ready |
| loading | fail | failed |
| ready | reset | empty |
| failed | reset | empty |

**Propriedades provadas.** Para todo estado e comando, `ready_only_from_loading` estabelece que uma transição chega a ready se e somente se complete partir de loading. Para todo estado, `reset_from_terminal` estabelece que reset leva a empty se e somente se partir de ready ou failed.

**Contrato do oráculo.** Cada uma das 16 linhas JSON tem state, command, next e error. Somente um dos dois últimos campos tem valor. O teste exaustivo verifica a matriz inteira. O FsCheck compara o resultado a cada passo de uma sequência e encerra no primeiro erro. A função pura devolve o erro ao chamador, que decide como reagir.

## Execução

Com elan e .NET 8, execute nesta pasta em Bash:

```bash
set -e
lean --run Core.lean > oracle.generated.json
diff -u oracle.json oracle.generated.json
dotnet test GenericCore.csproj -c Release
```

Para adaptar, altere State e Command e explicite as precondições de sucesso e erro. Quando mudar o contrato, gere a tabela, revise o diff, atualize oracle.json e versione a implementação, a prova e os testes juntos.
