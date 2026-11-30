#!/usr/bin/env bash
# Integração com o instalador real, sem credenciais nem chamadas ao MCP/modelo.
set -euo pipefail
repo_dir=$(cd "$(dirname "$0")/.." && pwd)
validation_dir=$(mktemp -d "${TMPDIR:-/tmp}/combinado-gemini-check.XXXXXX")
trap 'rm -rf "${validation_dir:?}"' EXIT
export GEMINI_CLI_HOME="$validation_dir/profile"
mkdir -p "$GEMINI_CLI_HOME"
npm install --prefix "$validation_dir/runtime" --ignore-scripts --no-audit --no-fund @google/gemini-cli@0.71.1
cli="$validation_dir/runtime/node_modules/@google/gemini-cli/bundle/gemini.js"
run_cli() { node "$cli" "$@"; }
# Só se confia na pasta desta extensão, inspecionada e sem hooks, no perfil descartável.
printf 'y\n' | run_cli extensions install "$repo_dir" --consent
run_cli extensions list > "$validation_dir/list.txt" 2>&1
cat "$validation_dir/list.txt"
grep -Fq 'Enabled (User): true' "$validation_dir/list.txt"
grep -Fq 'Enabled (Workspace): true' "$validation_dir/list.txt"
installed="$GEMINI_CLI_HOME/.gemini/extensions/combinado"
cmp "$repo_dir/gemini-extension.json" "$installed/gemini-extension.json"
cmp "$repo_dir/GEMINI.md" "$installed/GEMINI.md"
run_cli extensions disable combinado
run_cli extensions list > "$validation_dir/disabled.txt" 2>&1
grep -Fq 'Enabled (User): false' "$validation_dir/disabled.txt"
run_cli extensions enable combinado
run_cli extensions list > "$validation_dir/enabled.txt" 2>&1
grep -Fq 'Enabled (User): true' "$validation_dir/enabled.txt"
run_cli extensions uninstall combinado
test ! -e "$installed"
echo 'Gemini CLI 0.71.1: instalar, listar, desligar, ligar e remover aprovados; manifesto/contexto intactos.'
