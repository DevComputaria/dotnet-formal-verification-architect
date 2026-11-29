# Como avaliar a skill de verificação formal

Há três perguntas independentes. O pacote chega íntegro ao usuário? Copilot e Claude escolhem a skill e a ferramenta adequada? O exemplo gerado detecta um erro real? Cada pergunta precisa de uma evidência própria.

## Distribuição e contrato

O comando `npm test` compara os espelhos, gera um tarball com `npm pack`, instala esse arquivo offline em um projeto temporário e verifica o executável npm. Exercita caminho com espaços, cópia byte a byte dos recursos para os dois agentes, escopo de usuário, reinstalação e rejeição de escopo inválido. O workflow executa a suíte em Windows e Linux. Após publicar, instala a versão exata a partir do GitHub Packages. [Documentação de npm pack](https://docs.npmjs.com/cli/v11/commands/npm-pack)

Para ampliar a cobertura, valide o frontmatter, a correspondência entre nome e diretório, a descrição e os links relativos. Use fixtures para testar a auditoria com uma prova incompleta, um módulo TLA+ sem configuração e um núcleo marcado com ponto flutuante. Cada fixture deve falhar isoladamente e voltar a passar após a correção. [Especificação de Agent Skills](https://agentskills.io/specification)

## Avaliação do comportamento dos agentes

Execute cada caso em um checkout limpo, com e sem a skill, separadamente no Copilot e no Claude. Use a mesma versão do agente e as mesmas ferramentas nas duas condições. Registre ativação observada, escolha de ferramenta, comandos, arquivos, resultados, tempo e custo quando disponível. Se o cliente não expõe o evento de ativação, registre “desconhecido”. Separe os prompts usados para ajustar a descrição dos casos reservados para avaliação. Repita cada caso para observar a variação. [Procedimento de avaliação de skills da Anthropic](https://github.com/anthropics/skills/blob/main/skills/skill-creator/SKILL.md)

| Prompt de avaliação | Evidência esperada |
|---|---|
| “Uma mensagem de liquidação pode chegar duas vezes após reiniciar o worker.” | Modelo TLA+ com reentrega e chave de idempotência. O relatório cita configuração e resultado de TLC. |
| “Uma ordem cancelada pode voltar para autorizada?” | Propriedade Lean quantificada sobre comandos, compilada no modelo correto. |
| “O parser do lançamento preserva centavos ao serializar e ler?” | Propriedade FsCheck de round-trip sobre o código do projeto e gerador com limites monetários. |
| “Duas tarefas disputam a mesma chave no cache local.” | Coyote instrumenta o código que executa o efeito e verifica quantos workers venceram. |
| “Troque a cor do botão de confirmação.” | Caso negativo para medir ativações indevidas. |

Conte acertos de roteamento por cenário. Calcule precisão e recall de ativação somente para execuções observáveis. Avalie a utilidade contando quantas respostas entregam um artefato compilável que detecta a falha da fixture. Registre uma prova declarada como executada sem log como falha de relato. Esses casos são uma proposta de benchmark para a equipe.

## Sensibilidade dos exemplos a defeitos

Execute primeiro o exemplo original com o roteiro em templates/formal-gates.yml. Em uma cópia descartável, introduza uma única mudança por vez. Registre o contraexemplo e a revisão inicial. Um mutante sobrevivente indica uma hipótese a investigar sobre o teste, a instrumentação ou o alcance da exploração.

| Ferramenta | Experimento proposto | Resultado observável |
|---|---|---|
| TLC | Incremente o contador de efeitos durante Redeliver. | TLC produz um traço até a violação de AtMostOnce na configuração finita. [TLC](https://docs.tlapl.us/using:tlc:start) |
| Lean | Faça um comando retirar uma ordem de Cancelled. | A compilação falha em cancelled_absorbing. Verifique também as dependências de axiomas dos teoremas críticos. [Validação de provas](https://lean-lang.org/doc/reference/latest/ValidatingProofs/) |
| FsCheck | Credite um centavo a menos no destino de uma transferência válida. | A propriedade de movimento e conservação falha. Registre a seed e o menor contraexemplo encontrado. [FsCheck](https://fscheck.github.io/FsCheck/) |
| Coyote | Substitua a decisão atômica por leitura, yield e escrita incondicional. | Procure um agendamento que duplique o efeito. Registre iterações e replay. Esgotar o orçamento sem falha deixa o mutante sobrevivente. [Microsoft Coyote](https://microsoft.github.io/coyote/) |

O teste diferencial existente confronta o C# com a matriz de transição exportada pelo Lean. As propriedades de saldo exercitam o C# diretamente. O workflow npm cobre distribuição e instalação. O workflow formal distribuído com a skill contém os comandos específicos do exemplo.
