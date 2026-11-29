# Inserção em uma coleção ordenada

Propriedade: para toda lista inicialmente ordenada e toda chave, inserir a chave preserva a ordem e acrescenta exatamente uma ocorrência. Empates são permitidos. Um teste que verifica apenas a ordem aceitaria uma função que sempre retorna a lista vazia.

Em um projeto FsCheck.Xunit, adapte a chamada Insert ao método real. A ordenação inicial constrói a precondição sem descartar amostras. A referência usa uma implementação distinta do algoritmo de inserção.

```csharp
[Property]
public bool InsertPreservesOrderAndOccurrences(int[] values, int key)
{
    var sorted = values.OrderBy(x => x).ToArray();
    var expected = sorted.Append(key).OrderBy(x => x).ToArray();
    return Insert(sorted, key).SequenceEqual(expected);
}
```

Registre revisão do método, runner, número de entradas, seed e contraexemplo reduzido. Para estabilidade de elementos com chaves iguais, transporte também um identificador de posição e compare a ordem relativa.
