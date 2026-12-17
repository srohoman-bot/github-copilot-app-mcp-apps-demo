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
echo "【A】Copilot app（または CLI）が、このマシンと同じ OS で動いている場合:"
echo "  copilot mcp add commit-chart -- \"$dir/.venv/bin/python\" \"$dir/server.py\""
echo "  （Customize > MCP > カスタムサーバー（STDIO）なら、コマンド: $dir/.venv/bin/python / 引数: $dir/server.py）"

if [ -n "${WSL_DISTRO_NAME:-}" ]; then
  echo
  echo "【B】Copilot app が Windows 側で動いていて、サーバーを WSL（$WSL_DISTRO_NAME）に置いている場合:"
  echo "  Windows のプロセスは /home/... のパスを起動できません（os error 3）。wsl.exe 経由にします。"
  echo "  コマンド: wsl.exe"
  echo "  引数:     --exec $dir/.venv/bin/python $dir/server.py"
  echo
  echo "  Windows 側の設定ファイル（%USERPROFILE%\\.copilot\\mcp-config.json）に書く場合:"
  cat <<JSON
    "commit-chart": {
      "type": "local",
      "command": "wsl.exe",
      "args": ["--exec", "$dir/.venv/bin/python", "$dir/server.py"],
      "tools": ["*"]
    }
JSON
fi
