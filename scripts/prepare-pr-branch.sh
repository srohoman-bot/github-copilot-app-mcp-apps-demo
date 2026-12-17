#!/usr/bin/env bash
# PR 作成フォームのデモ用に、変更つきのブランチ（feature/task-stats）を作って push する。
# PR は作らない。Copilot app に「この変更で PR を作って」と頼むところから、デモを始める。
set -euo pipefail

branch="feature/task-stats"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

git fetch origin --quiet
git switch main --quiet
git pull --ff-only --quiet origin main

if git ls-remote --exit-code --heads origin "$branch" >/dev/null 2>&1; then
  echo "origin/$branch が、すでにあります。やり直すなら、先に scripts/reset-pr-demo.sh を実行してください。" >&2
  exit 1
fi

git branch -D "$branch" >/dev/null 2>&1 || true
git switch -c "$branch" --quiet
git apply scripts/task-stats.patch
git add -A
git commit --quiet -m "feat: add GET /api/tasks/stats"
git push --quiet -u origin "$branch"

echo "OK: origin/$branch を作りました（PR はまだ作っていません）。"
