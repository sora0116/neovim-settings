# Docker Neovim Config

Docker 上で Neovim を試すための設定リポジトリです。

Neovim 本体は Ubuntu 24.04 コンテナ内に入れ、設定ファイルは
`dotfiles/.config/nvim` から `/home/nvim/.config/nvim` にマウントします。

## 必要なもの

- Docker
- Docker Compose

## 初回セットアップ

必要に応じて `.env.example` をコピーして `.env` を作ります。

```bash
cp .env.example .env
```

UID/GID を変えたい場合は `.env` を編集してください。

```env
USER_UID=1000
USER_GID=1000
```

イメージをビルドします。

```bash
docker compose build nvim
```

## 起動

```bash
docker compose run --rm nvim nvim
```

設定の読み込みだけ確認したい場合:

```bash
docker compose run --rm nvim nvim --headless +qa
```

## 構成

Neovim 設定の入口:

```text
dotfiles/.config/nvim/init.lua
```

主な設定ファイル:

```text
dotfiles/.config/nvim/lua/config/options.lua
dotfiles/.config/nvim/lua/config/keymaps.lua
dotfiles/.config/nvim/lua/config/lazy.lua
```

プラグイン設定:

```text
dotfiles/.config/nvim/lua/plugins/
```

`lazy.nvim` を使ってプラグインを管理しています。プラグインの固定バージョンは
`dotfiles/.config/nvim/lazy-lock.json` に記録されます。

## 入っている主なプラグイン

- `lazy.nvim`: プラグインマネージャ
- `github-nvim-theme`: GitHub 風のカラースキーム
- `oil.nvim`: ディレクトリをバッファのように編集するファイラ
- `neo-tree.nvim`: VS Code 風の左サイドバー型ファイルツリー
- `toggleterm.nvim`: Neovim 内部ターミナル
- `bufferline.nvim`: 上部にバッファをタブ風表示

## キーマップ

`<leader>` はスペースキーです。

### 基本

| キー | 動作 |
| --- | --- |
| `Space h` | 検索ハイライトを消す |
| `Ctrl+h` | 左のウィンドウへ移動 |
| `Ctrl+j` | 下のウィンドウへ移動 |
| `Ctrl+k` | 上のウィンドウへ移動 |
| `Ctrl+l` | 右のウィンドウへ移動 |
| `Space bd` | 現在のバッファを安全に閉じる |

`Ctrl+w` は Vim 標準のウィンドウ操作用に残しています。

### ファイル操作

| キー | 動作 |
| --- | --- |
| `-` | Oil で親ディレクトリを開く |
| `Space e` | Neo-tree を左側に開閉する |
| `Space E` | 現在のファイルを Neo-tree で表示する |

### ターミナル

| キー | 動作 |
| --- | --- |
| `Space t` | フローティングターミナル |
| `Space th` | 横分割ターミナル |
| `Space tv` | 縦分割ターミナル |
| `Ctrl+\` | ToggleTerm の開閉 |
| `Esc` | ターミナルモードから抜ける |

### バッファ

| キー | 動作 |
| --- | --- |
| `Tab` | 次のバッファへ |
| `Shift+Tab` | 前のバッファへ |
| `Space bp` | バッファをピン留め |

## プラグインを更新する

Neovim 内で実行します。

```vim
:Lazy sync
```

更新後は `dotfiles/.config/nvim/lazy-lock.json` の差分を確認してください。

## Git 管理について

Git 管理するもの:

- Neovim 設定
- `lazy-lock.json`
- `Dockerfile`
- `compose.yaml`
- `.env.example`

Git 管理しないもの:

- `.env`
- Neovim のプラグイン実体
- Neovim の cache/state/log
- Codex/agent のランタイムメタデータ

`dotfiles/.local/share/nvim`、`dotfiles/.local/state/nvim`、
`dotfiles/.cache/nvim` は Docker の永続化用にマウントしていますが、中身は
基本的に生成物なので `.gitignore` で除外しています。
