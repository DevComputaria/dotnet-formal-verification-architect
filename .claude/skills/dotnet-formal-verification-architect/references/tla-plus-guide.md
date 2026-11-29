# TLA+ para liquidação distribuída

No exemplo, autorizar atualiza o estado e grava a intenção na outbox em um passo atômico. Consumir registra a chave e incrementa o efeito em outro passo atômico. Uma transação tem uma única intenção de liquidação, portanto seu ID basta como chave. Se o domínio admite múltiplos eventos por transação, use uma chave composta.

TLC escolhe qualquer transação habilitada a cada passo. Redeliver representa uma entrega duplicada já reconhecida e incrementa apenas o contador de reenvios. O cenário explora duas transações e até duas reentregas por transação. Done permite que a execução permaneça em repouso após o processamento. TypeOK verifica os domínios, SettledRequiresIdempotencyKey exige o registro da chave e AtMostOnce limita o número de efeitos.

Para representar uma gravação em dois bancos, divida o passo atômico, acrescente falhas entre as gravações e verifique novamente. Para progresso eventual, declare a propriedade temporal desejada e justifique a hipótese de fairness do consumidor. Guarde o traço do TLC e transforme a sequência observável em cenário C#.

[Documentação das ferramentas TLA+](https://docs.tlapl.us/)
