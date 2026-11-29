# TLA+ para protocolos e ordem de eventos

## Quando usar

Use para propriedades que dependem de passos em componentes distintos, inclusive ordem, recuperação e progresso. Identifique os estados externamente observáveis e diferencie segurança (“nunca ocorre”) de vivacidade (“eventualmente ocorre”).

## Como aplicar

Descreva estado inicial, ações atômicas e próximos estados. Modele a perda, repetição ou reordenação que estiver dentro do contrato. Especifique invariantes e, para progresso, as hipóteses de fairness. No TLC, fixe domínios finitos e registre estados distintos, profundidade alcançada e término. No Apalache, registre também o comprimento de execução analisado. Justifique os limites pela interação que tornam alcançável. Traduza cada passo do contraexemplo em uma chamada ou efeito observável no serviço. [TLC](https://docs.tlapl.us/using:tlc:start)

## Exemplo

Em um cache replicado, um leitor pode receber duas revisões em ordem inversa. Com dois nós e duas revisões distintas já é possível procurar um traço em que o leitor volta a uma revisão anterior. Para exercitar outro protocolo, o exemplo Settlement usa duas transações e reentregas limitadas. [Modelo e configuração de Settlement](../templates/examples/settlement/formal/tla/)

## Limites e falhas comuns

- **Explosão de estados.** TLC percorre estados alcançáveis. Réplicas, filas e domínios de dados podem multiplicar o espaço de busca. Justifique por que os limites escolhidos permitem as interações relevantes e registre se a exploração terminou.
- **Fairness.** Ao verificar progresso, descreva quais ações habilitadas acabam executando e por que o ambiente satisfaz essa hipótese. Sem ela, uma execução que nunca avança pode ser válida.
- **Atomicidade.** Uma ação que reúne duas gravações esconde os interleavings entre elas. Divida a ação quando uma falha ou um observador puder intervir nesse intervalo.
- **Abstração.** Inclua perda, reordenação e falhas permitidas pelo contrato ou registre quais comportamentos ficaram fora do modelo.
- **Traço e implementação.** Para reproduzir um contraexemplo, associe cada passo a uma chamada e ao efeito observável no adaptador. Use Coyote se o passo depender de disputa local.
- **Apalache.** O verificador simbólico usa SMT. Registre o comprimento máximo das execuções analisadas e as restrições do modelo.

Na [ficha de evidência](../templates/evidence-card.md), justifique o alcance de cada resultado CHECKED_UNDER_BOUNDS.
