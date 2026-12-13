#!/usr/bin/env bash
# Instala a extensao OFS (oficial, sem alteracao) no VS Code ou VSCodium.
set -euo pipefail
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
editor="${1:-}"
if [ -z "$editor" ]; then
  for c in code codium code-oss; do command -v "$c" >/dev/null && { editor="$c"; break; }; done
fi
[ -n "$editor" ] || { echo "Nenhum editor encontrado (code, codium, code-oss). Instale o VS Code ou o VSCodium e rode de novo."; exit 1; }
"$editor" --install-extension obsidian-fault-script-3.0.13.vsix --force
echo "Extensao instalada em $editor. Para o servidor de linguagem, use settings.recomendado.json."
