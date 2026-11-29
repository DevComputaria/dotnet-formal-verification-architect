# Lean 4 para o núcleo puro

Leia primeiro CoreSpec/Spec.lean. Absorbing quantifica sobre todo comando. ConservesBalance compara a soma em centavos e SourceSolvent exige saldo de origem não negativo. CoreSpec/Model.lean define a função total step e a transferência com erro explícito. Em CoreSpec/Proofs.lean, transfer_safe vale para toda execução bem-sucedida, inclusive com destino inicialmente negativo.

Use análise por casos para os estados Settled e Cancelled. Use decide em proposições decidíveis concretas e omega para desigualdades lineares sobre Int e Nat. simp reduz definições e igualdades. aesop e grind podem encurtar buscas estruturais e equacionais quando disponíveis na ferramenta fixada. Mantenha as táticas na camada de prova.

O executável oracle enumera a matriz de quatro estados por três comandos e extrai os resultados do próprio step. O build de CI regenera o JSON e compara com a cópia versionada antes dos testes diferenciais. O exemplo usa BigInteger no C# para representar centavos compatíveis com Int. Ao integrar long ou decimal, modele overflow, escala e arredondamento.

Para um oráculo aritmético de alto volume, uma alternativa é compilar o modelo com o backend C do Lean. Defina uma ABI estável que traduza tipos e gerencie a inicialização do runtime e o ciclo de vida dos objetos antes de chamar a biblioteca via LibraryImport. A ponte executável deste pacote usa JSON.

[Referência da linguagem Lean](https://lean-lang.org/doc/reference/latest/)
