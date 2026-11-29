# Da fronteira do projeto à propriedade verificável

Comece por um comportamento que o consumidor consegue observar. Em um catálogo paginado, por exemplo, duas consultas com os mesmos filtros podem devolver páginas diferentes se o comparador deixa empates sem critério de desempate. A propriedade precisa dizer quais dados permanecem fixos entre as chamadas.

| Etapa | Aplicação ao catálogo | Produto da etapa |
|---|---|---|
| Triagem | Siga a chamada da API até a consulta, o comparador e o recorte da página. Identifique leituras de banco e dependência da cultura atual. | Símbolos envolvidos e efeitos observados |
| Isolamento | Faça o adaptador obter uma fotografia do catálogo. Entregue itens, comparador e limites da página à função de seleção. | Função determinística que o serviço realmente chama |
| Propriedade | Para uma fotografia fixa, IDs únicos e tamanho de página positivo, concatenar todas as páginas reproduz a sequência ordenada por chave e ID, inclusive nos empates. | Enunciado, precondições e definição de igualdade |
| Ferramenta | Use FsCheck para gerar entradas com empates e páginas incompletas. Compare o resultado com uma ordenação de referência. Se precisar de uma garantia para todos os tamanhos de coleção, formalize a propriedade do modelo em Lean. | Teste sobre a implementação ou teorema sobre o modelo |
| Evidência | Ligue enunciado e resultado à revisão, ao símbolo executado e ao artefato de saída. Registre a hipótese de fotografia fixa. | Ficha que outro desenvolvedor consegue reproduzir |

A mesma API pode apresentar outra questão: o que acontece se o catálogo mudar entre páginas? Isso altera a hipótese de fotografia fixa. Se a garantia depender da ordem de leitura e escrita entre componentes, modele essas ações em TLA+. Se depender de duas tarefas que alteram o mesmo cache em memória, explore o escalonamento local com Coyote. Para uma garantia sobre o método já compilado, considere uma prova em LeanCIL vinculada ao assembly.

Ao aplicar o método pela primeira vez, escolha uma propriedade, uma fronteira e uma revisão. O núcleo genérico do pacote permite praticar o fluxo completo com quatro estados, erros explícitos e um oráculo gerado pelo Lean. [Núcleo executável](../.github/skills/dotnet-formal-verification-architect/templates/generic-core/README.md) · [Adoção incremental](adocao.md)
