---
name: revisar
description: Revisa as mudanças ainda não commitadas (git diff) em busca de bugs, quebras das invariantes clínicas, falhas de autorização e exposição de dados de saúde. Use quando o usuário pedir revisão de código, "revise antes do commit" ou /revisar.
argument-hint: "[arquivo, pasta ou ref git (opcional)]"
context: fork
agent: revisor
---

Revise as mudanças do repositório.

Escopo pedido: $ARGUMENTS
Se o escopo estiver vazio, revise tudo o que aparece em `git diff HEAD`. Se não houver mudanças, diga isso e pare.

Além de bugs comuns, confira em cada mudança:

1. Alguma decisão clínica (aptidão, estado de exame, conclusão) ganhou valor padrão ou passou a ser deduzida de campo vazio?
2. Alguma regra ficou só na interface, sem equivalente no servidor?
3. Alguma rota ou consulta deixou de conferir papel e empresa?
4. Algum dado pessoal ou de saúde pode ir para log, URL, mensagem de erro, e-mail ou webhook além do mínimo necessário?
5. Algum segredo ficou no código ou volta inteiro para a interface?
6. Os testes cobrem os casos de aceitação de `.claude/rules/testes.md` que a mudança toca?

Para cada problema, informe:
1. `arquivo:linha`
2. o que está errado e o cenário concreto em que falha
3. gravidade: bloqueia, deveria corrigir ou detalhe
4. a correção sugerida

Não altere arquivos. Termine com uma linha: pronto para commit ou não.
