#!/usr/bin/env bash
set -euo pipefail
API_KEY="${1:?Usage: $0 <VECTIDE_API_KEY> [MODEL_ID]}"
MODEL="${2:-deepseek-v4-pro-0813}"
SMALL_MODEL="${3:-deepseek-v4.1-flash-1017}"
mkdir -p "$HOME/.claude"
cat > "$HOME/.claude/settings.json" <<EOF
{
  "skipWebFetchPreflight": true,
  "env": {
    "ANTHROPIC_BASE_URL": "https://vectide.cn",
    "ANTHROPIC_AUTH_TOKEN": "$API_KEY",
    "ANTHROPIC_MODEL": "$MODEL",
    "ANTHROPIC_SMALL_FAST_MODEL": "$SMALL_MODEL"
  }
}
EOF
echo "OK: Wrote $HOME/.claude/settings.json (model=$MODEL). Run 'claude' to start!"
