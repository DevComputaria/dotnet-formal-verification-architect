# Escalonamento controlado no CLR

O cenário dispara duas tarefas com a chave a e outra com b. Verifica qual par de resultados é permitido e quantos efeitos foram observados. O TryAdd em ConcurrentDictionary protege a decisão por chave e Interlocked.Increment protege o contador entre chaves distintas.

Compile em Release, reescreva as cópias dos assemblies de produção e de teste no diretório de saída da suíte e execute dotnet test --no-build. Uma recompilação poderia substituir os assemblies instrumentados. O teste inicia TestingEngine com 500 iterações e limite de passos. O playbook inclui os comandos completos.

Modele cancelamentos por um evento controlado e injete TimeProvider com relógio de teste. Use IDs previsíveis, o gerador controlado do Coyote quando precisar de aleatoriedade e adaptadores de I/O em memória. Para testar janelas críticas de um adaptador, introduza SchedulingPoint.Interleave() no ponto de disputa. Guarde o agendamento que falhou para replay. O resultado cobre os agendamentos explorados para as operações suportadas pela instrumentação.

[Documentação do Microsoft Coyote](https://microsoft.github.io/coyote/)
