#!/usr/bin/env bash
# 自作 MCP App サーバー（mcp-servers/commit-chart）の準備と、Copilot app への登録コマンドの表示。
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dir="$root/mcp-servers/commit-chart"

python3 - <<'PY'
import sys
if sys.version_info < (3, 11):
    sys.exit("Python 3.11 以上が必要です（FastMCP 4.2 の要件）")
PY

python3 -m venv "$dir/.venv"
"$dir/.venv/bin/pip" install -q -r "$dir/requirements.txt"

echo "OK: $dir/.venv を用意しました。"
echo
echo "Copilot app に登録するコマンド（CLI を使う場合）:"
echo "  copilot mcp add commit-chart -- \"$dir/.venv/bin/python\" \"$dir/server.py\""
echo
echo "Customize > MCP > カスタムサーバー（STDIO）に入れる場合:"
echo "  コマンド: $dir/.venv/bin/python"
echo "  引数:     $dir/server.py"
