#!/usr/bin/env bash
set -euo pipefail
API_KEY="${1:?Usage: $0 <VECTIDE_API_KEY> [MODEL_ID]}"
MODEL="${2:-deepseek-v4-pro-0813}"
mkdir -p "$HOME/.codex"
cat > "$HOME/.codex/config.toml" <<EOF
model = "$MODEL"
model_provider = "vectide"

[model_providers.vectide]
name = "Vectide"
base_url = "https://vectide.cn/v1"
env_key = "VECTIDE_API_KEY"
wire_api = "responses"
EOF
echo "OK: Wrote $HOME/.codex/config.toml. Export VECTIDE_API_KEY=\"$API_KEY\" and run 'codex'."
