# Escalonamento controlado no CLR

## Quando usar

Investigue se duas tarefas podem disputar um recurso, observar atualização parcial ou bloquear uma à outra no mesmo processo.

## Como aplicar

Compile em Release, reescreva as cópias dos assemblies de produção e de teste no diretório de saída da suíte e execute dotnet test --no-build. Uma recompilação poderia substituir os assemblies instrumentados. Registre a estratégia, o orçamento e os assemblies realmente instrumentados.

Modele cancelamentos por um evento controlado e injete TimeProvider com relógio de teste. Use IDs previsíveis, o gerador controlado do Coyote quando precisar de aleatoriedade e adaptadores de I/O em memória. Para testar janelas críticas de um adaptador, introduza SchedulingPoint.Interleave() no ponto de disputa. Guarde o agendamento que falhou para replay. O resultado cobre os agendamentos explorados para as operações suportadas pela instrumentação.

[Documentação do Microsoft Coyote](https://microsoft.github.io/coyote/)

### Como interpretar o veredito da exploração

Consulta em 29/11/2026. A seção v1.8.0 do histórico em main descreve suporte a .NET 10 e ao alvo net11.0, retirada de netcoreapp3.1 e correções na instrumentação de métodos extern sem corpo IL, incluindo UnsafeAccessor. Na consulta, a release marcada como latest e as versões mais altas dos pacotes Microsoft.Coyote e Microsoft.Coyote.CLI eram 1.7.11, usada no exemplo desta skill. Confira a biblioteca e a CLI juntas antes de adotar as opções a seguir. [Histórico](https://github.com/microsoft/coyote/blob/main/History.md) · [Releases](https://github.com/microsoft/coyote/releases) · [CLI no NuGet](https://www.nuget.org/packages/Microsoft.Coyote.CLI)

Na implementação descrita em v1.8.0, TestReport.GetVerdict distingue bug, exploração incompleta e exploração concluída segundo os critérios do motor. Invocações fora de controle, caminhos truncados ou ausência de decisões de escalonamento podem tornar o resultado incompleto. Na CLI, `--strict` devolve código 4 quando a exploração é incompleta e nenhum bug foi encontrado. Preserve essa categoria no CI. Guarde o arquivo .report.json emitido por `--json-report`, junto ao orçamento e às configurações de replay. Em testes hospedados em xUnit via TestingEngine, leia o veredito e use a API GetJsonReport quando disponível. O código de saída 4 pertence à CLI. [Semântica do veredito e opções](https://github.com/microsoft/coyote/blob/main/History.md)

## Exemplo

Em um cache que carrega uma chave sob demanda, inicie duas leituras simultâneas e conte quantas vezes a fábrica foi chamada. Registre o agendamento que refuta a promessa de inicialização única. O caso Settlement exercita duas chaves e verifica os efeitos de chamadas concorrentes. [Suíte instrumentada](../templates/examples/settlement/tests/ConcurrencyTests/)
