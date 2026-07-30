#!/bin/bash
set -euo pipefail

# SessionStart hook para o painel TV Beladona.
#
# Este projeto e um site estatico de arquivo unico (index.html), sem
# package.json, dependencias, build, testes ou linter. Portanto nao ha
# nada para instalar. O hook apenas prepara o ambiente para as sessoes
# remotas (Claude Code na web) e disponibiliza um comando de preview.

# Roda apenas no ambiente remoto (Claude Code na web).
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Disponibiliza uma variavel de ambiente para servir o painel localmente.
# Uso durante a sessao:  $PREVIEW_CMD
if command -v python3 >/dev/null 2>&1; then
  echo 'export PREVIEW_CMD="python3 -m http.server 8000"' >> "$CLAUDE_ENV_FILE"
fi

echo "TV Beladona: site estatico (index.html). Nenhuma dependencia para instalar."
