# Claude Code neste repositório

## Primeiros passos

1. Abra o Claude Code na raiz do repositório, no modo interativo, e aceite o diálogo de confiança da pasta.
   Até isso acontecer, as regras `allow` de `.claude/settings.json` são ignoradas.
2. Confira o hook na sua máquina: `bash .claude/hooks/validate-bash.test.sh` (precisa de `jq` ou `python3`).
3. Preferências só suas vão em `CLAUDE.local.md` (copie de `CLAUDE.local.md.example`) ou em `~/.claude/CLAUDE.md`.

## Mapa

```
CLAUDE.md                      invariantes do domínio e fluxo de trabalho; entra em toda sessão
docs/dominio.md                vocabulário de SST; importado pelo CLAUDE.md
CLAUDE.local.md                pessoal; fora do git
.claude/
  settings.json                permissões e registro do hook
  settings.local.json          pessoal; fora do git
  rules/testes.md              dados fictícios e casos de aceitação; entra só quando o Claude mexe em testes
  skills/revisar/SKILL.md      /revisar: revisão com as invariantes clínicas, feita pelo subagente revisor
  agents/revisor.md            revisor de código que só lê
  agents/auditor-seguranca.md  auditoria de segurança e privacidade que só lê
  hooks/validate-bash.sh       bloqueios no terminal; ativo porque está registrado no settings.json
```

## Orientação e garantia

| Mecanismo | Tipo | Quem aplica |
|---|---|---|
| `CLAUDE.md`, `rules/`, `skills/`, `agents/` | Orientação | O modelo lê e tende a seguir, mas pode não seguir |
| `permissions`, hooks | Garantia | O Claude Code executa; o modelo não contorna |

As invariantes clínicas do `CLAUDE.md` orientam o agente. A garantia de verdade está nos testes de aceitação
e na regra aplicada no servidor; por isso `rules/testes.md` lista os casos que precisam continuar passando.

O hook bloqueia no terminal: `rm` recursivo em `/`, `~`, `$HOME`, `.` ou `*`; `git push --force`; `curl | sh`;
e acesso a arquivos `.env`. A regra `deny` com `Read(./.env)` só vale para a ferramenta Read, então o hook cobre o `cat .env`.
É uma proteção por padrão de texto: pega erros comuns, mas não é barreira de segurança.

## O que ficou de fora, de propósito

Cada peça entra quando houver algo real para descrever. Conteúdo inventado orienta mal o agente.

- **Comandos no `CLAUDE.md`:** preencher quando o código for importado.
- **Regras por área** (`rules/` com `paths:` para ASO, exames, autorização, integrações): criar quando existirem as pastas.
- **Skill de deploy:** criar quando o processo de publicação estiver definido, com `disable-model-invocation: true`
  para que só uma pessoa possa dispará-la.
- **`.mcp.json`:** criar quando houver integração compartilhada pelo time. Tokens sempre por variável de ambiente
  (`${NOME}`), nunca escritos no arquivo. Evite ligar o agente a um banco com dados reais de saúde.

## O que vai para o git

| Arquivo | Versionado? |
|---|---|
| `CLAUDE.md`, `docs/`, `.claude/settings.json`, `rules/`, `skills/`, `agents/`, `hooks/` | Sim |
| `CLAUDE.local.md`, `.claude/settings.local.json`, `.env*` | Não (estão no `.gitignore`) |

Precedência das configurações, da mais forte para a mais fraca: gerenciadas pela empresa, linha de comando,
`.claude/settings.local.json`, `.claude/settings.json`, `~/.claude/settings.json`.
Um `deny` em qualquer nível vence qualquer `allow`.
