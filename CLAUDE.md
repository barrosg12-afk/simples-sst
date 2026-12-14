# Simples SST

Sistema de gestão de saúde ocupacional (antes chamado Sistema PCMSO): empresas, trabalhadores, exames ocupacionais e emissão de ASO.

> O código ainda não foi importado para este repositório. Quando entrar, preencha "Comandos" com o que existir de fato e apague este aviso.

## Comandos
- Instalar dependências: `<preencher>`
- Rodar localmente: `<preencher>`
- Testes: `<preencher>`
- Lint e formatação: `<preencher>`

## Invariantes do domínio
O sistema registra decisões médicas. Ausência de informação nunca vira conclusão.

- **Aptidão:** todo ASO começa com aptidão "não definida". Nem APTO nem INAPTO podem ser valor padrão. Finalizar ou emitir sem decisão médica explícita é recusado, também no servidor.
- **Exames:** campo vazio não significa "normal". O estado do exame é explícito: não informado, não realizado ou indisponível, revisado sem alterações, revisado com alterações. O texto livre descreve achados; não decide o estado.
- **Rascunho e documento final:** rascunho fica pendente e nunca é tratado como ASO emitido. Documento emitido registra autor e versão.
- **Autorização:** toda leitura, alteração, assinatura e exportação confere papel e empresa no servidor, a cada requisição. Esconder menu não é controle de acesso.
- **Validação:** a regra vale no servidor. Validação na interface é conveniência, não garantia.

## Dados pessoais e de saúde
Dados de saúde são dados pessoais sensíveis (LGPD, art. 11).

- Nada de dado real em código, testes, fixtures, logs, mensagens de commit, URLs ou issues. Use pessoas e empresas fictícias.
- Formulário com dado clínico nunca envia por GET nem deixa campos na URL, nem quando o JavaScript falha.
- Logs, e-mails e webhooks levam só o mínimo necessário.
- Segredos (tokens de webhook, chaves de API) ficam fora do repositório e não voltam inteiros para a interface.

## Fluxo de trabalho
- Antes de concluir uma tarefa, rode testes e lint.
- Mudança em aptidão, exames, ASO, autorização, integrações ou formulários clínicos: rode `/revisar` e peça revisão humana antes do merge.
- Não faça commit nem push sem pedido explícito.

## Contexto
- Vocabulário do domínio: @docs/dominio.md
- Regras para testes: `.claude/rules/testes.md` (entram quando o Claude mexe em testes).
- Como o Claude Code está configurado aqui: `docs/claude-code.md`.
