---
paths:
  - "**/*.test.*"
  - "**/*.spec.*"
  - "**/test/**"
  - "**/tests/**"
  - "**/__tests__/**"
---

# Regras para testes

- Só dados fictícios. Nada de nome, CPF, resultado de exame ou empresa reais, nem dados "anonimizados à mão".
- Toda correção de bug vem com um teste que falha antes da correção.
- Nunca desative nem pule um teste para a suíte passar. Se o teste estiver errado, corrija-o e explique por quê.
- Teste a regra no servidor. Um teste que só exercita a validação do navegador não prova a regra.

## Casos de aceitação obrigatórios

Quem mexer nestes fluxos mantém estes casos passando:

1. Finalizar um ASO só com dados administrativos, sem escolher aptidão: recusado com mensagem clara, nada é emitido.
2. Escolher a aptidão e finalizar: o documento registra autor e versão.
3. Exame sem resultado disponível: continua não informado ou pendente e não gera conclusão de normalidade.
4. Exame revisado sem alterações: exige indicação explícita; campo vazio não basta.
5. Acesso cruzado: usuário de uma empresa não lê, não altera e não exporta dados de outra, inclusive por requisição direta à API e por anexos.
6. Usuário sem o papel necessário não assina, não emite e não exporta.
