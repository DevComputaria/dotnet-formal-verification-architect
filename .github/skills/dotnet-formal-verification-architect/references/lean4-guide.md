# Lean 4 para invariantes locais

## Quando usar

Use quando uma transição, cálculo ou transformação deve preservar uma propriedade para todos os valores que satisfazem uma precondição. Decida se os inteiros são ilimitados, modulares ou sujeitos a overflow com erro.

## Como aplicar

Separe os tipos e predicados da implementação executável e das provas que os conectam. Modele erros e transições com funções totais. Para estados terminais, quantifique sobre todos os comandos. Use casos e simp para estrutura, decide para proposições concretas decidíveis e omega para aritmética linear de Nat ou Int. Guarde revisão, enunciado, axiomas e saída da compilação. Compare o C# usado pelo projeto com um oráculo extraído da função provada. [Referência Lean](https://lean-lang.org/doc/reference/latest/)

## Exemplo

O núcleo genérico prova que um sinal observado permanece verdadeiro e que repetir uma observação é idempotente. A tabela JSON provém da função que aparece nos teoremas. Em um modelo maior, o caso Settlement separa Spec, Model e Proofs e usa BigInteger no C# para corresponder aos centavos inteiros do modelo. [Núcleo mínimo](../templates/generic-core/) · [Provas em camadas](../templates/examples/settlement/formal/lean/CoreSpec/)
