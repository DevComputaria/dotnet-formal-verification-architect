# Como classificar e registrar evidência

O **tipo** identifica o método usado. O **resultado** descreve o que aconteceu na execução. Registre ambos para cada combinação de propriedade, revisão e método.

| Tipo | Alcance da afirmação | O que anexar |
|---|---|---|
| PROVEN | O verificador aceitou o enunciado para todos os valores que satisfazem as precondições, sob os axiomas e a semântica declarados. | Enunciado e símbolo, versão do verificador, saída, axiomas e, quando aplicável, vínculo com o assembly. |
| CHECKED_UNDER_BOUNDS | Um verificador explorou um modelo ou agendamentos dentro de uma configuração. Indique se esgotou o espaço finito, atingiu um limite ou examinou apenas os caminhos selecionados. | Configuração exata, justificativa dos limites, estatísticas, veredito e traço ou replay quando houver falha. |
| PROPERTY_TESTED | A implementação foi comparada com uma propriedade ou oráculo nas entradas exercitadas. Explicite se foi uma amostra ou uma tabela finita inteiramente enumerada. | Projeto testado, gerador, origem do oráculo, quantidade de casos, seed e menor contraexemplo disponível. |
| STATIC_ANALYSIS | As regras habilitadas examinaram os arquivos ou símbolos indicados e emitiram os diagnósticos registrados. | Versão, IDs e severidades das regras, arquivos incluídos, supressões e saída do build ou da auditoria. |

Use **satisfeita** quando a execução cumprir o critério declarado no alcance indicado. Use **violada** quando houver um contraexemplo ou diagnóstico que infrinja a regra. Use **inconclusiva** quando timeout, erro de infraestrutura, obrigação de prova em aberto ou exploração incompleta impedir a conclusão pretendida. Use **não executada** quando nenhum comando de verificação tiver sido executado. Uma falha de compilação, isoladamente, deixa a propriedade inconclusiva.

## Preenchimento da ficha

1. Atribua um ID à propriedade e escreva a afirmação de modo que outra pessoa consiga descrever uma violação. Identifique revisão, arquivo, símbolo e precondições.
2. Registre tipo e resultado. Copie o comando executado, versões, plataforma e configuração. Vincule um log do job ou artefato da mesma revisão.
3. Delimite a conclusão. Em TLC, por exemplo, registre quantos componentes o modelo permite e por que esse número admite a interação em análise. Em Lean, identifique quais hipóteses ligam o modelo à implementação.
4. Se houver falha, preserve o traço ou caso reduzido. Se houver nova execução após a correção, registre a nova revisão para manter a origem de ambos os resultados.

Por exemplo, para “somente complete em loading chega a ready”, uma ficha PROVEN referencia o teorema ready_only_from_loading. Uma segunda ficha, com o mesmo ID, registra a comparação C# com as 16 linhas do oráculo como PROPERTY_TESTED. Se o C# aceitar complete em empty, a prova sobre o modelo continua válida e a conformidade do C# está violada. Revise o código, o oráculo e a revisão usada em cada execução antes de encerrar a divergência. [Ficha para copiar](../.github/skills/dotnet-formal-verification-architect/templates/evidence-card.md)
