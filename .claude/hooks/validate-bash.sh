#!/usr/bin/env bash
# Hook PreToolUse para a ferramenta Bash.
# Só funciona porque está registrado em .claude/settings.json; a pasta hooks/ sozinha não faz nada.
#
# Recebe o JSON do evento pela entrada padrão. Para bloquear: sai com código 2 e
# escreve o motivo na saída de erro (o Claude recebe essa mensagem).
#
# É uma proteção por padrão de texto: pega erros comuns, não é barreira de segurança.
# Um comando disfarçado passa. Para isolamento de verdade, use permissões e sandbox.

set -u

entrada=$(cat)

if command -v jq >/dev/null 2>&1; then
  comando=$(printf '%s' "$entrada" | jq -r '.tool_input.command // empty')
elif command -v python3 >/dev/null 2>&1; then
  comando=$(printf '%s' "$entrada" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))')
else
  echo "validate-bash: instale jq ou python3; sem eles o hook não consegue ler o comando e bloqueia por precaução." >&2
  exit 2
fi

[ -z "$comando" ] && exit 0

bloquear() {
  echo "Bloqueado pelo hook validate-bash: $1" >&2
  exit 2
}

# 1. Apagar recursivamente a raiz, a home ou a pasta inteira do projeto.
#    ($HOME abaixo é texto literal a procurar, não expansão.)
# shellcheck disable=SC2016
if printf '%s' "$comando" | grep -Eq '(^|[;&|[:space:]])(sudo[[:space:]]+)?rm[[:space:]]' &&
   printf '%s' "$comando" | grep -Eq '[[:space:]](-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)([[:space:]]|$)' &&
   printf '%s' "$comando" | grep -Eq '[[:space:]]("?(/|/\*|~|~/|\$HOME|\$\{HOME\}|\.|\.\.|\*)/?"?)([[:space:]]|;|&|\||$)'; then
  bloquear "rm recursivo em /, ~, \$HOME, . ou *. Apague caminhos específicos."
fi

# 2. Push forçado (--force-with-lease continua permitido).
if printf '%s' "$comando" | grep -Eq 'git[[:space:]]+push([[:space:]].*)?[[:space:]](--force|-f)([[:space:]]|$)'; then
  bloquear "git push --force. Use --force-with-lease, e só se o usuário pedir."
fi

# 3. Baixar e executar direto no shell.
if printf '%s' "$comando" | grep -Eq '(curl|wget)[^|]*\|[[:space:]]*(sudo[[:space:]]+)?(ba|z|da)?sh([[:space:]]|$)'; then
  bloquear "download enviado direto para o shell (curl | sh). Baixe, leia e só então execute."
fi

# 4. Arquivos .env pelo shell. A regra deny Read(./.env) só vale para a ferramenta Read;
#    sem este bloqueio, "cat .env" passaria.
if printf '%s' "$comando" | grep -Eq "(^|[[:space:]/'\"=<>])\\.env(\\.[[:alnum:]_-]+)?([[:space:]'\";|&<>)]|\$)"; then
  bloquear "acesso a arquivo .env pelo shell. Segredos ficam fora do alcance do agente."
fi

exit 0
