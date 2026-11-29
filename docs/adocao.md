# Adoção incremental em uma solução existente

Escolha um ponto de entrada usado em produção e um defeito que a equipe reconheceria em revisão. Um bom piloto é uma consulta que perde itens na última página ou um parser que altera campos ao serializar novamente. Defina quem conhece o contrato e quem conseguirá reproduzir o teste após a mudança.

| Etapa | Trabalho na solução | Critério para avançar |
|---|---|---|
| 1. Caracterizar | Registre o comportamento atual, inclusive erros, entradas vazias e formatos anteriores. Localize chamadores e dependências externas. | A equipe consegue reproduzir o comportamento e identificar quais diferenças seriam regressões. |
| 2. Extrair uma decisão | Mantenha a assinatura pública e faça o adaptador passar dados, instante ou resultado de I/O para uma função determinística. Preserve a ordem dos efeitos e a propagação de cancelamento. | O caminho de produção chama a função extraída e os testes de caracterização passam. |
| 3. Validar a propriedade | Escolha uma ferramenta a partir do risco. Em uma cópia descartável, introduza uma violação pequena, como descartar o último item de uma página. | A versão original atende ao critério e a versão defeituosa produz um contraexemplo reproduzível. |
| 4. Incorporar ao trabalho da equipe | Rode a verificação no PR, publique o log e combine quem investiga falhas. Meça duração e variabilidade antes de torná-la obrigatória. | Outro mantenedor consegue repetir a execução e interpretar um resultado inconclusivo. |

**Quando a extração for difícil**, introduza primeiro uma fronteira estreita. Por exemplo, capture a resposta de um serviço no adaptador e exercite o cálculo com esse valor. Registre a integração externa como parte ainda descoberta e mantenha um teste do fluxo pelo ponto de entrada para detectar mudança de comportamento.

**Quando o contrato mudar**, revise o enunciado com quem consome a API. Atualize a especificação, regenere o oráculo em arquivo temporário e inspecione o diff. Execute novamente as propriedades contra o projeto de produção. Uma alteração de implementação que deveria preservar o contrato passa pelo mesmo teste diferencial.

Amplie a adoção quando o piloto oferecer evidência reutilizável. Uma segunda propriedade da mesma função pode aproveitar os geradores existentes. Acrescente um modelo de protocolo ou um teste de concorrência quando surgir uma obrigação sobre ordem de eventos ou disputa de tarefas. [Classificação da evidência](evidencia.md) · [Limites das ferramentas](limites.md)
