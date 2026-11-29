---
name: dotnet-formal-verification-architect
description: Use para analisar projetos .NET, identificar e isolar núcleos puros, escolher ferramentas por propriedade e produzir evidência rastreável com Lean 4, FsCheck, TLA+, Coyote, LeanCIL, Dafny ou Roslyn.
---

# Verificação formal do núcleo em projetos .NET

1. **Faça a triagem de fronteiras.** Qual estado precisa permanecer consistente? Que operações o alteram? O que um consumidor observa? Onde a mesma rotina combina cálculo com I/O, tempo, aleatoriedade, estado compartilhado ou concorrência? Percorra os pontos de entrada e os projetos referenciados. Para C#, execute `python3 scripts/analyze_dotnet_boundaries.py --root <solução> --format markdown` a partir desta pasta. Em F# e VB, inspecione os módulos e chamadas manualmente. Confirme no código as sugestões textuais.
2. **Isole a decisão.** Extraia uma função de estado e entrada para resultado, próximo estado ou erro. Passe relógio, identificadores e dados externos como valores. Faça o adaptador executar os efeitos e explicite a ordem observável e a fronteira atômica, quando houver. Marque com [FormalCore] os arquivos C# que devem obedecer ao contrato de núcleo exato. Preserve erros, cancelamento e comportamento dos chamadores.
3. **Formule uma propriedade refutável.** Especifique domínio, precondições, operação e observação. Para inserção ordenada, exija ordem e preservação das ocorrências. Para serialização, defina a equivalência após normalização. Para contratos de API, inclua resultados de erro e efeitos permitidos.

| Tipo de propriedade | Ferramenta prioritária | Evidência mínima |
|---|---|---|
| Invariante local, limites, monotonicidade ou forma de uma coleção | [Lean 4](references/lean4-guide.md) + [FsCheck](references/fscheck-guide.md) | Especificação, teorema compilado e propriedade diferencial sobre o C# real |
| Round-trip, parsing ou equivalência observável de API | [FsCheck](references/fscheck-guide.md) | Gerador, oráculo, política de igualdade e contraexemplo ou resultado amostral |
| Protocolo, ordem de eventos, reentrega ou falha entre componentes | [TLA+](references/tla-plus-guide.md) | Modelo e configuração de TLC ou Apalache com limites justificados e resultado ou traço |
| Disputa de tarefas no mesmo processo | [Coyote](references/coyote-guide.md) | Assemblies instrumentados, cenário, orçamento, veredito e replay em caso de falha |
| Propriedade sobre IL emitido | [LeanCIL](references/leancil-guide.md) | Assembly, extração vinculada, teorema verificado e axiomas |
| Contratos em código novo que deve gerar C# | [Dafny](references/leancil-guide.md) | Pré/pós-condições, obrigações de terminação e C# gerado |
| Higiene, dependências e efeitos do núcleo | [Roslyn e FormalCore](references/analise-estatica.md) | Regras habilitadas, diagnósticos do build e auditoria dos tipos e chamadas no núcleo marcado |

4. **Aplique o método em escala mínima.** Parta do [núcleo genérico](templates/generic-core/README.md) e escolha a ferramenta conforme a obrigação. Consulte o [exemplo de ordenação](templates/examples/ordering/README.md) ou o [caso de Settlement](templates/examples/settlement/) quando o cenário corresponder.
5. **Registre a evidência.** Copie a [ficha de evidência](templates/evidence-card.md) para cada propriedade e método. Associe a propriedade à revisão, arquivo/símbolo, comando, versão da ferramenta e artefato de saída. Classifique a evidência em PROVEN, CHECKED_UNDER_BOUNDS, PROPERTY_TESTED ou STATIC_ANALYSIS. Registre separadamente o resultado (satisfeita, violada, inconclusiva ou não executada), as hipóteses, os limites e o contraexemplo quando disponível. Uma compilação de teste e uma exploração interrompida não estabelecem a propriedade.
6. **Detecte deriva.** Regenere o oráculo quando o contrato ou a implementação mudar. Compare com a versão aprovada e execute a propriedade diferencial. Trate divergência como falha até reconciliar modelo, código e contrato. [Playbook de CI e ficha de evidência](references/cicd-playbook.md)
