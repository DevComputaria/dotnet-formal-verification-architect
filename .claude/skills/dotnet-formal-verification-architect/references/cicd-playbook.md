# Adoção incremental e registro de evidência

## Quando usar

Comece por uma operação observável de um projeto existente. Selecione um comportamento cuja violação possa ser reconhecida pelo chamador. Estabeleça como reproduzir o resultado antes de ampliar o alcance da verificação.

## Como aplicar

1. Registre o símbolo, os chamadores e os efeitos encontrados na triagem. Antes de extrair a função pura, capture resultados válidos e erros observáveis.
2. Especifique a propriedade, precondições, comparação de resultados e hipóteses de ambiente. Identifique uma implementação defeituosa que o teste ou modelo deveria rejeitar.
3. Escolha o menor gate que exercite essa propriedade. Fixe versões e entradas e publique o log ou artefato. Separe resultados inconclusivos de violações.
4. Rode o gate nos PRs que mudam o contrato ou a implementação. Se houver oráculo, regenere-o em arquivo temporário, compare e teste o consumidor contra a implementação usada em produção.
5. Copie a [ficha de evidência](../templates/evidence-card.md) para cada método aplicado à propriedade. Use o mesmo ID para relacionar a prova e o teste diferencial. Se os resultados se contradisserem para a mesma revisão, propriedade e hipóteses, trate a divergência como falha até reconciliar modelo, oráculo e implementação.

### Ficha de evidência por propriedade

| Campo | Conteúdo |
|---|---|
| Identidade | ID estável, propriedade, revisão Git, arquivo/símbolo e precondições |
| Método e resultado | PROVEN, CHECKED_UNDER_BOUNDS, PROPERTY_TESTED ou STATIC_ANALYSIS, acompanhado de satisfeita, violada, inconclusiva ou não executada |
| Reprodução | Versões, comando, plataforma, configuração, seed ou replay quando aplicável |
| Alcance | Axiomas para provas, processos/eventos para modelos, orçamento para agendamentos, amostra para testes ou regras habilitadas para análise |
| Hipóteses e saída | Atomicidade, dependências substituídas, fairness quando aplicável, link para log/relatório e contraexemplo mínimo |

## Exemplo

Para a propriedade de que somente complete em loading chega a ready, registre Core.lean#ready_only_from_loading como PROVEN após compilar. Registre a comparação de sequências em properties.cs separadamente como PROPERTY_TESTED. Inclua o resultado efetivo e o identificador do job em cada registro. [Comandos do núcleo genérico](../templates/generic-core/README.md)

Para reproduzir o caso completo de Settlement, copie formal/, src/ e tests/ do diretório do exemplo para a raiz de uma solução de demonstração. Copie formal-gates.yml para .github/workflows/ e instale a skill no repositório. O workflow usa esses caminhos relativos. [Arquivos do exemplo](../templates/examples/settlement/)
