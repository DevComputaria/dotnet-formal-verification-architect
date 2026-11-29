# Adoção em quatro sprints

| Sprint | Entrega | Critério de aceitação |
|---|---|---|
| 1 | Triagem e separação do núcleo | Testes chamam a mesma função pura usada pelo serviço |
| 2 | Protocolo e disputa entre handlers | TLC verifica o limite escolhido e Coyote explora reentregas concorrentes |
| 3 | Provas e conformidade | Lean compila e o teste C# consome a tabela extraída |
| 4 | Gates no pull request | O workflow falha diante de prova incompleta, tabela divergente, invariante violado ou teste vermelho |

Copie formal/, src/ e tests/ de templates/ para uma solução de exemplo. Coloque templates/formal-gates.yml em .github/workflows/formal-gates.yml do repositório que contém esses diretórios e a skill. Em uma solução existente, adapte os caminhos e use o projeto de produção. Para bloquear merges, configure a verificação obrigatória do job formal no branch protegido.

O workflow contém comandos locais reproduzíveis para cada ferramenta. O gate textual busca palavras inteiras inclusive em comentários e verifica float/double no arquivo inteiro com [FormalCore]. Mantenha o código auditado em arquivos próprios. O build do Lean valida os teoremas e a comparação do JSON identifica uma alteração de regra que exige revisão.
