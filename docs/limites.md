# Limites práticos das ferramentas

Leia cada resultado em função de três elementos: o objeto verificado, o espaço examinado e a ligação com o código entregue. A coluna final mostra uma situação em que a equipe precisa restringir a conclusão ou complementar a verificação.

| Ferramenta | O que delimita a evidência | Situação que exige atenção |
|---|---|---|
| TLA+ com TLC ou Apalache | Ações, falhas e hipóteses de fairness do modelo. TLC explora estados alcançáveis da configuração finita. No uso limitado de Apalache, registre o comprimento da execução e as restrições simbólicas. | Se duas gravações reais aparecem como uma única ação atômica, uma interrupção entre elas fica fora do modelo. Divida a ação e reexecute. |
| Lean 4 | Enunciado, precondições, semântica dos tipos e axiomas do teorema. Um resultado sobre o modelo precisa de uma ligação explícita com o C#. | Usar Int para representar long deixa o overflow da CLR descoberto. Modele a aritmética pretendida, confira axiomas e compare o C# com a função provada. Uma dependência de sorryAx deixa a prova incompleta. |
| Microsoft Coyote | Operações suportadas, assemblies instrumentados, estratégia, iterações e limites de escalonamento. Preserve o veredito quando a versão o fornecer. | Um banco externo, um relógio real ou uma chamada fora do controle do escalonador pode introduzir eventos irreproduzíveis. Registre a fronteira e o replay disponível. |
| FsCheck | Geradores, distribuição, amostra e qualidade do oráculo. O shrinking procura reduzir uma entrada que já falhou. | Um gerador que produz apenas IDs distintos nunca exercita a política para duplicatas. Acrescente casos direcionados e verifique se um defeito nessa política é detectado. |
| LeanCIL | Teorema ligado ao método e ao assembly extraídos, opcodes suportados, contratos de memória e hipóteses do extrator e da semântica CIL. | Um teorema sobre a DLL de testes deixa a DLL entregue sem cobertura. Confira a identidade do assembly, o método, o binding e os axiomas. O CLR e o JIT completos ficam fora da garantia. |

**Como decidir o que relatar.** Se o TLC esgotou os estados do modelo para dois nós, registre os dois nós e a razão da escolha. Se uma execução do Coyote atingiu o orçamento com caminhos truncados, registre esse fato e a questão em aberto. Se o FsCheck encontrou uma divergência, guarde a seed, a entrada reduzida e a versão do oráculo para que outra pessoa possa verificar o comportamento.

Ao combinar ferramentas, mantenha a conclusão de cada execução identificável. Uma prova sobre o modelo e um teste sobre a implementação dão à equipe dois locais concretos onde investigar quando o comportamento observado diverge do contrato. [Como preencher a ficha](evidencia.md)
