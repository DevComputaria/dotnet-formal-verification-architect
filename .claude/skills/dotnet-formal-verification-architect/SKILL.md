---
name: dotnet-formal-verification-architect
description: Use ao modelar protocolos distribuídos em TLA+, provar regras financeiras em Lean 4 ou validar código .NET com FsCheck e Microsoft Coyote. Orienta também provas sobre CIL com LeanCIL, geração de C# com Dafny e análise estática com Roslyn.
---

# Verificação formal de sistemas .NET

1. Identifique o comando de negócio, o efeito observável e a fronteira de falha. Registre uma propriedade que um contraexemplo possa refutar, por exemplo “duas entregas da mesma chave produzem uma única liquidação”.
2. Execute `python3 scripts/analyze_dotnet_boundaries.py --root <solução> --format markdown` a partir desta pasta. Abra os arquivos indicados e confirme onde ocorrem I/O, transações e mutações. A triagem usa expressões regulares.
3. Separe decisões puras de persistência e transporte. No núcleo, explicite escala monetária, arredondamento, limites e precedência de erros. No adaptador, documente a fronteira atômica entre registro de idempotência e efeito.
4. Escolha a referência conforme a pergunta. Mais de uma ferramenta pode se aplicar ao mesmo fluxo.

| Pergunta | Referência | Evidência a entregar |
|---|---|---|
| Uma reentrega pode duplicar o efeito entre serviços? | [TLA+](references/tla-plus-guide.md) | Modelo, configuração finita, resultado do TLC ou traço |
| Uma transição ou cálculo preserva o invariante? | [Lean 4](references/lean4-guide.md) | Especificação, função executável e teorema compilado |
| O código C# concorda com o modelo? | [FsCheck](references/fscheck-guide.md) | Propriedade sobre o núcleo real, gerador e contraexemplo reduzido |
| Dois handlers locais podem disputar o mesmo recurso? | [Coyote](references/coyote-guide.md) | Assemblies instrumentados, cenário e resultado da exploração |
| Qual propriedade consigo provar sobre o método compilado, ou gerar a partir de contratos? | [LeanCIL e Dafny](references/leancil-guide.md) | Assembly vinculado ao teorema ou programa Dafny verificado e compilado para C# |
| Como integrar diagnósticos de C# ao build? | [Roslyn e formatadores](references/analise-estatica.md) | IDs de diagnósticos, severidades e resultado do build |

5. Use [os templates](templates/) como exemplo integrado. Ao aplicar a um serviço, aponte as referências de projeto para a implementação usada em produção. Preserve o exemplo original na pasta da skill.
6. Execute os gates relevantes e registre hipóteses, limites da exploração, versões e comandos. Para CI e adoção gradual, siga o [playbook](references/cicd-playbook.md).
