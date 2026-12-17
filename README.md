# github-copilot-app-mcp-apps-demo

Qiita 記事「GitHub Copilot app の MCP Apps」の検証用リポジトリです。**中身はすべてダミー**で、public です。
記事と手順書は、[shahin99991/Qiita-github](https://github.com/shahin99991/Qiita-github) の `github-copilot-app-mcp-apps/` にあります。

## 中身

小さな「Task Board」です。Excalidraw にアーキテクチャ図を描いてもらうときの、題材として使います。

- `web/`: タスクの一覧と追加フォーム（静的ファイルと nginx の設定）
- `api/`: タスクの API（Node.js、依存パッケージなし）と、そのテスト
- `worker/`: 期限を過ぎたタスクを見つけて、リマインドをログに出すワーカー
- `docker-compose.yml`: `web`・`api`・`worker` を動かす構成
- `mcp-servers/commit-chart/`: 記事の「試す④」で使う、自作の MCP App サーバー（FastMCP）
- `scripts/`: デモ用のスクリプト

`npm test` で、テストを動かせます（Node.js 22 以降）。

## デモの準備

### 自作の MCP App サーバー（試す④）

```bash
./scripts/setup-mcp-server.sh
```

仮想環境を作って、Copilot app に登録するコマンドを表示します（Python 3.11 以上が必要です）。

**Copilot app が Windows で、このリポジトリを WSL に置いている場合**は、`/home/...` のパスを Windows のプロセスが起動できません（`os error 3`）。スクリプトが表示する【B】の `wsl.exe --exec …` の形で登録してください。

### PR 作成フォーム（試す②）

```bash
./scripts/prepare-pr-branch.sh   # feature/task-stats を作って push（PR は作らない）
./scripts/reset-pr-demo.sh       # 後片付け（PR を閉じて、ブランチを消す）
```

## 注意

- Excalidraw の公開サーバー（`mcp.excalidraw.com`）には、図にする内容が送られます。このリポジトリはダミーなので問題ありませんが、**社外秘のリポジトリでは試さないでください**。
- トークンや API キーは、このリポジトリに入れないでください。
