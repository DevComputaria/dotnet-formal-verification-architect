# TLA+ para protocolos e ordem de eventos

## Quando usar

Use para propriedades que dependem de passos em componentes distintos, inclusive ordem, recuperação e progresso. Identifique os estados externamente observáveis e diferencie segurança (“nunca ocorre”) de vivacidade (“eventualmente ocorre”).

## Como aplicar

Descreva estado inicial, ações atômicas e próximos estados. Modele a perda, repetição ou reordenação que estiver dentro do contrato. Especifique invariantes e, para progresso, as hipóteses de fairness. No TLC, fixe domínios finitos e registre estados distintos, profundidade alcançada e término. No Apalache, registre também o comprimento de execução analisado. Justifique os limites pela interação que tornam alcançável. Traduza cada passo do contraexemplo em uma chamada ou efeito observável no serviço. [TLC](https://docs.tlapl.us/using:tlc:start)

## Exemplo

Em um cache replicado, um leitor pode receber duas revisões em ordem inversa. Com dois nós e duas revisões distintas já é possível procurar um traço em que o leitor volta a uma revisão anterior. Para exercitar outro protocolo, o exemplo Settlement usa duas transações e reentregas limitadas. [Modelo e configuração de Settlement](../templates/examples/settlement/formal/tla/)
