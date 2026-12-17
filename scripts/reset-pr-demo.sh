#!/usr/bin/env bash
# PR 作成フォームのデモの後片付け。feature/task-stats の PR を閉じて、ブランチ（リモートとローカル）を消す。
set -euo pipefail

branch="feature/task-stats"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

# open な PR があれば、閉じる
for number in $(gh pr list --head "$branch" --state open --json number --jq '.[].number'); do
  gh pr close "$number" --comment "demo cleanup"
  echo "closed PR #$number"
done

git switch main --quiet
git push origin --delete "$branch" >/dev/null 2>&1 && echo "deleted origin/$branch" || true
git branch -D "$branch" >/dev/null 2>&1 && echo "deleted local $branch" || true
echo "OK"
