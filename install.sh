#!/bin/sh
# Applies this folder's settings to PAL, Ollama and Claude. Safe to rerun after any edit.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
pal=${PAL_DIR:-$HOME/pal-mcp-server}

[ -x "$pal/.pal_venv/bin/pip" ] || { echo "PAL isn't set up in $pal. See README.md, Install." >&2; exit 1; }

# PAL 9.8.2 was written for the 1.x connector library and crashes on 2.x.
"$pal/.pal_venv/bin/pip" install -q 'mcp>=1.0,<2'

# Ollama reads only 4096 tokens by default, so make copies that read 16384.
# The copies share the originals' downloads. local_models.json states the same number.
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
for pair in "llama3.1:8b llama3.1-16k" "mistral-nemo mistral-nemo-16k"; do
  set -- $pair
  printf 'FROM %s\nPARAMETER num_ctx 16384\n' "$1" > "$tmp"
  ollama create "$2" -f "$tmp" > /dev/null
done

# PAL's old settings may hold provider keys: keep the first copy.
[ ! -f "$pal/.env" ] || [ -f "$pal/.env.before-claude-pal" ] || cp -p "$pal/.env" "$pal/.env.before-claude-pal"
{ cat "$here/pal.env"; echo "CUSTOM_MODELS_CONFIG_PATH=$here/local_models.json"; } > "$pal/.env"

claude plugin marketplace add "$here" > /dev/null 2>&1 || true  # fails when already added
claude plugin install pal@claude-pal

echo "Done. Restart Claude to load the changes."
