# DEV-MEMO — Lean 4 Tutorial

Lean 4 入門サイト（Quarto）の開発・公開・検証メモ。

- **最終更新:** 2026-12-11
- **リポジトリ:** <https://github.com/watanabe3tipapa/lean4-tutorial>
- **公開URL:** <https://watanabe3tipapa.github.io/lean4-tutorial/>
- **ローカルパス:** `~/Github/lean4-tutorial`

---

## 1. 概要

| 項目 | 内容 |
|------|------|
| 目的 | 数学に明るくない人向けの Lean 4 入門サイト |
| 構成 | 全14章 + 6パート + トップページ + 用語集 + 参考文献 + 404ページ |
| ビルド | Quarto 1.11.9（website） |
| 公開 | GitHub Pages（GitHub Actions） |
| Lean | Lean 4.36.0 / Lake 5.0.0 / elan 4.5.0 |
| スコープ | Lean 4 本体のみ。Mathlib は原則対象外 |
| 言語 | 日本語（README のみ英日併記） |

### 設計方針

- 各章は「読む → 手元で動かす → 演習で確かめる」の順で構成する。
- コード例はコピーして実行できる形を基本とし、実行結果をコメントに残す。
- 数学の予備知識を前提にせず、記号は出てきた時点で説明する。
- エディター表記は「エディター」に統一する。
- Quarto のレンダリング時に Lean は実行しない（コードは静的に掲載）。

---

## 2. ディレクトリ構成

```text
lean4-tutorial/
├── _quarto.yml                  # サイト全体の設定
├── index.qmd                    # トップページ（LP）
├── part-*.qmd                   # パート見出し（6ファイル）
├── 01-what-is-lean4.qmd         # 第1章  Lean 4 とは
├── 02-setup.qmd                 # 第2章  インストールと準備
├── 03-types-terms.qmd           # 第3章  型と項
├── 04-functions.qmd             # 第4章  関数定義
├── 05-structures.qmd            # 第5章  構造体と帰納的型
├── 06-dependent-types.qmd       # 第6章  依存型の世界
├── 07-propositions.qmd          # 第7章  命題と証明
├── 08-basic-tactics.qmd         # 第8章  基本タクティク
├── 09-advanced-tactics.qmd      # 第9章  応用タクティク
├── 10-exercises.qmd             # 第10章 演習問題
├── 11-examples.qmd              # 第11章 具体例集
├── 12-language-analysis.qmd     # 第12章 言語分析の形式化
├── 13-macos-setup.qmd           # 第13章 macOS でのセットアップ
├── 14-editor-integration.qmd    # 第14章 Quarto Editor PE 連携
├── glossary.qmd                 # 用語集
├── references.qmd               # 参考文献
├── 404.qmd                      # 404 ページ
├── examples/
│   └── gachi_formalization.lean # 「〜がち」形式化の完全版
├── images/
│   ├── favicon.svg / .png       # ファビコン
│   ├── apple-touch-icon.png     # iOS 用アイコン
│   └── og-image.svg / .png      # SNS カード用画像（1200x630）
├── scripts/
│   └── check_links.py           # 生成 HTML のローカルリンク検査
├── includes/
│   ├── header.html              # <head> 追加分
│   └── after-body.html          # 本文後ろの追加分
├── styles/
│   ├── custom.scss              # テーマ拡張
│   └── index.css                # トップページ用
├── syntax/
│   └── lean.xml                 # Lean 4 シンタックス定義
├── .github/workflows/
│   └── publish.yml              # GitHub Pages 自動デプロイ
├── README.md / README.en.md     # 日英 README
├── LICENSE                      # MIT License
└── DEV-MEMO.md                  # 本ファイル
```

`_site/` と `.quarto/` は Git 管理対象外（`.gitignore` 済み）。

---

## 3. 実装・設定の要点

### 3.1 `_quarto.yml`

- `project.type: website`、`output-dir: _site`
- `render: "*.qmd"`（`README.md` は除外）
- `resources: examples/gachi_formalization.lean`（ダウンロード用に同梱）
- `site-url` / `repo-url` を実リポジトリへ設定済み
  - `https://watanabe3tipapa.github.io/lean4-tutorial`
  - `https://github.com/watanabe3tipapa/lean4-tutorial`
- `repo-actions: [edit, issue]`、`page-navigation: true`、`back-to-top-navigation: true`
- ナビゲーションバーは「入門編 / 基本構文 / 依存型 / タクティク / 実践 / 応用編 / リファレンス」の7メニュー
- サイドバーはパートごとに `docked` で切り替え（リファレンスも独立したサイドバーを持つ）
- フッターに GitHub リンクを配置

### 3.2 HTML 出力

```yaml
format:
  html:
    theme: [cosmo, styles/custom.scss]
    toc: true
    toc-depth: 3
    toc-location: right
    number-sections: true
    code-copy: true
    code-overflow: wrap
    code-block-bg: true
    code-block-border-left: "#31ac51"
    syntax-definitions: [syntax/lean.xml]
    highlight-style: github
    canonical-url: true
    include-in-header: [includes/header.html]
    include-after-body: [includes/after-body.html]
```

- 日本語ロケール（`lang: ja`）と見出しラベルを設定。
- 相互参照は `{#sec-xxx}` / `@sec-xxx`、表は `{#tbl-xxx}` / `@tbl-xxx` を使用。
- `canonical-url: true` により、`site-url` を基準に各ページへ canonical リンクを出力する。

### 3.3 シンタックスハイライト

- `syntax/lean.xml` に Lean 4 用の `syntax-definitions` を定義。
- `{lean}` / ```lean``` の両方のコードフェンスを Lean として扱う。
- コメント（`--` / `/- -/`）、文字列、数値、コマンド、キーワード、`#check` などを色分け。

### 3.4 トップページ / パートページ

- `index.qmd`: hero セクション、特徴カード3枚、学習の流れ表、動作環境。
- `part-*.qmd`: パートの導入、章リンク、到達目標。
- `styles/index.css` にヒーロー・カードのスタイルを分離。

### 3.5 GitHub Pages 公開ワークフロー

`.github/workflows/publish.yml`:

1. `actions/checkout@v5`
2. `quarto-dev/quarto-actions/setup@v2`（`version: 1.11.9` に固定）
3. `quarto render`
4. `python3 scripts/check_links.py`（ローカルリンク検査）
5. `actions/upload-pages-artifact@v5`（`./_site`）
6. `actions/deploy-pages@v5`

- トリガー: `main` への push と `workflow_dispatch`
- 権限: `contents: read` / `pages: write` / `id-token: write`
- 同時実行制御: `group: pages`、`cancel-in-progress: false`
- GitHub 側の Pages Source は **GitHub Actions**（`build_type: workflow`）に設定済み。

### 3.6 Git 管理

- 元々 Git 管理外だったため、`git init -b main` から開始。
- `origin` に `https://github.com/watanabe3tipapa/lean4-tutorial.git` を設定。
- 初回コミット `bd9de03`（`feat: publish Lean 4 tutorial site`、32ファイル）を push。
- 以降の変更も `main` に push し、Actions が自動デプロイ。

### 3.7 GitHub リポジトリ設定（About / Topics）

- **Description:** 数学に明るくない方のための Lean 4 入門サイト。Quarto 製、GitHub Pages で公開。
- **Website:** <https://watanabe3tipapa.github.io/lean4-tutorial/>
- **Topics:** `lean4` `lean` `theorem-proving` `interactive-theorem-proving` `dependent-types` `formal-verification` `functional-programming` `proof-assistant` `tactics` `curry-howard` `mathematics` `programming-language` `tutorial` `japanese` `quarto` `github-pages` `static-site` `education`

### 3.8 README のバッジと技術スタック

`README.md` / `README.en.md` の冒頭に shields.io バッジを配置し、技術スタック表を追加した。

- バッジ: Quarto 1.11.9 / Lean 4.36.0 / GitHub Pages / MIT License / Release
- 表: 静的サイト生成、Lean、Lake、elan、SCSS、Mermaid、シンタックスハイライト、ホスティング、CI/CD、サイトバージョン、ライセンス
- バージョンは 2026-12-11 時点の検証環境。CI の Quarto は `quarto-actions/setup` で導入している。

### 3.9 バージョンとタグ

- 初回公開バージョンを **v1.0.0** とする。
- annotated tag `v1.0.0` を作成し、GitHub Releases で公開する。
- `v1.1.0` では OGP / 404 / リンク検査 / 用語集・参考文献を追加し、README のサイトバージョンも更新した。
- README には release バッジとサイトバージョン行を追加している。
- 以降の更新は SemVer（`v1.2.0`、`v1.1.1` など）でタグを打つ。

### 3.10 メタデータ・404・リンク検査

- `website.favicon` に `images/favicon.png` を指定。`includes/header.html` で `apple-touch-icon` も指定する。
- `website.image` / `image-alt` / `open-graph` / `twitter-card` を設定し、全ページに OGP / Twitter Card を出力する。
  - 画像は `images/og-image.png`（1200x630）。元データは `images/og-image.svg`。
- `format.html.canonical-url: true` により、各ページに canonical リンクを出力する。
- `404.qmd` を追加し、`_site/404.html` を生成する。`noindex` を付与し、サイトマップには含めない。
- `index.qmd` と各パートページに `description` を追加し、検索結果・SNS カードの説明文を補完する。
- `scripts/check_links.py` は `_site/**/*.html` の `href` / `src` を検査する。
  - 外部 URL、`mailto:`、アンカーを除外。
  - `site-url` のパス接頭辞（`/lean4-tutorial/`）を `_site` に対応付ける。
  - GitHub Actions の `quarto render` 直後に実行する。

### 3.11 用語集・参考文献

- `glossary.qmd`: 基本概念・データ型・命題と証明・タクティク・Lean の仕組みの5分類で、約70語を定義リストとして整理。
  - 各分類の末尾から関連章へリンク。
  - ブラウザ内検索で用語・英語名を引ける旨を冒頭に記載。
- `references.qmd`: Lean 4 公式、学習教材、検索・コミュニティ、ツール、このサイトの関連リンクを整理。
- ナビゲーションに「リファレンス」メニューを追加し、両ページ専用のサイドバーを用意。
- `index.qmd` に「リファレンス」節を追加。

---

## 4. コンテンツ精査・修正履歴（2026-12-10 〜 12-11）

全章・パートページ・`examples/gachi_formalization.lean` を通読し、Lean 4.36 の実出力に合わせて修正した。

| ファイル | 修正内容 |
|----------|----------|
| `01-what-is-lean4.qmd` | 「エディタ」→「エディター」に統一 |
| `02-setup.qmd` | `lake new` の生成物ツリーを実態に合わせ更新。「エディター」表記統一。`#eval (10 : Float) / 3` の出力確認 |
| `03-types-terms.qmd` | `#check true` → `Bool.true : Bool`、`String.length` の型、Float 出力、演習の表示を実機に合わせ修正 |
| `04-functions.qmd` | `#check triple` の出力修正。`namespace MyMath` と `open MyMath in` を1ブロックに統合し単体実行可能に |
| `05-structures.qmd` | Float の `#eval` を小数6桁表示（`0.000000`）に修正し注記を追加 |
| `06-dependent-types.qmd` | `v.tail` の説明、`Vector Bool n`、`⟨3, ⋯⟩ : Fin 5` の出力コメントを修正 |
| `07-propositions.qmd` | `and_comm` が標準ライブラリと衝突するため `and_comm'` に改名し注記を追加 |
| `08-basic-tactics.qmd` | 同上（`and_comm'`） |
| `09-advanced-tactics.qmd` | `cases b` が `false` を先に生成する事実に合わせて証明を修正。`length_append` に `Nat.add_comm` を追加 |
| `10-exercises.qmd` | 関数適用の `#check` 出力と `#eval` の案内を修正 |
| `11-examples.qmd` | `length_append` の `simp` に `Nat.add_comm` を追加 |
| `12-language-analysis.qmd` | コードを本体のみでコンパイル確認。表ヘッダのレンダリングを確認 |
| `13-macos-setup.qmd` | `lake new` の生成物と `import` 手順を実態に合わせ調整 |
| `14-editor-integration.qmd` | `double_zero` 例を自己完結化。`unknown identifier` のエラーメッセージを Lean 4.36 の形式に更新 |
| `README.md` / `README.en.md` | 内容をブラッシュアップし、言語切替リンク・第13章の説明・公開手順を更新 |
| `index.qmd` / `part-*.qmd` | 検索・SNS 用の `description` を追加 |
| `404.qmd` | 404 ページを新規作成（`noindex`、主要ページへのリンク） |
| `glossary.qmd` / `references.qmd` | 用語集と参考文献を新規作成し、ナビゲーションとサイドバーに追加 |
| `examples/gachi_formalization.lean` | コンパイル成功と出力一致を確認 |

### 表記・命名の決定事項

- コード例のコメントは **Lean 4.36 の実際の出力**に合わせる。
- `and_comm` は標準ライブラリと衝突するため `and_comm'` を使用。
- Float の `#eval` は `0.000000` のように **小数6桁**で表示される。
- `cases b`（`b : Bool`）は **`false` のケースが先**に生成される。
- `#check String.length` は `String.length (b : String) : Nat`。
- `#check v.tail` は `Vector Nat (3 - 1)`。
- `#check ((fun (n : Nat) => n * 2) 5)` は `(fun n => n * 2) 5 : Nat`（`#check` は評価しない）。
- `length_append` の証明は `simp [ih, Nat.add_assoc, Nat.add_comm]` が必要。

---

## 5. 検証結果

### 5.1 ビルド

```bash
quarto render
```

- 24ページ生成（14章 + 6パート + トップページ + 用語集 + 参考文献 + 404ページ）
- 出力: `_site/index.html`
- 成功（警告なし）

### 5.2 リンクチェック

- `scripts/check_links.py` で生成 HTML 内のローカルリンク **1114件** を検査。
- リンク切れ **0件**。
- 同スクリプトを GitHub Actions に組み込み済み。

### 5.3 Lean コードブロック検査

`*.qmd` 内の `lean` コードブロックを1ブロックずつ `lean` でコンパイルした。

| 項目 | 結果 |
|------|------|
| 総ブロック数 | 172 |
| 単体でコンパイル成功 | 131 |
| 単体で失敗 | 41 |

失敗41件の内訳（すべて想定内）:

- **意図的なエラー例**（5件）: 型エラー・停止性エラー・`Mathlib` 未導入・`unknown identifier` の説明用。
- **問題文・抜粋スニペット**（8件）: `:=` を省略した定理シグネチャ、`import` 行のみ、`lakefile.lean` の `require` 例など。
- **同一章内の前ブロックに依存**（28件）: `Point` / `Tree` / `Shape` / `GachiPrefix` などの定義を前提とする後続ブロック。
  - 章単位で通しで読めば成立する。単体ブロックとしては未定義なだけ。
- **Mathlib 前提**（1件）: 第12章の `ℝ` / `Fintype` を使う統計モデルの例。

→ 自己完結ブロックに真正の構文・型エラーは検出されなかった。

### 5.4 形式化サンプル

```bash
cd examples
lean gachi_formalization.lean
```

- コンパイル成功。
- `#eval` の出力が本文の記載と一致。

### 5.5 本番公開

| 項目 | 結果 |
|------|------|
| GitHub Actions | run `48700002209` / **success（build 51秒 + deploy 10秒）** |
| 公開URL | `https://watanabe3tipapa.github.io/lean4-tutorial/` → **200** |
| 第1章 | `/01-what-is-lean4.html` → 200 |
| 第14章 | `/14-editor-integration.html` → 200 |
| 用語集 | `/glossary.html` → 200 |
| 参考文献 | `/references.html` → 200 |
| 404 | `/404.html` → 200、未知パス → 404 |
| サンプル | `/examples/gachi_formalization.lean` → 200 |
| OGP 画像 | `/images/og-image.png` → 200 |
| favicon | `/images/favicon.png` → 200 |

### 5.6 メタデータ

| 項目 | 結果 |
|------|------|
| OGP | `og:title` / `og:description` / `og:image` / `og:image:width` / `og:image:height` を出力 |
| Twitter Card | `summary_large_image` と `twitter:image` を出力 |
| canonical | `site-url` を基準に各ページへ出力 |
| favicon | `_site/images/favicon.png` を `rel="icon"` で参照 |
| 404 | `_site/404.html` を生成。`noindex` を付与し、サイトマップには含めない |

---

## 6. 既知の制約・注意点

- **Mathlib は原則対象外。** 第13章で導入手順のみ紹介。
- **Quarto は Lean を実行しない。** `{lean}` ブロックは静的なコード掲載。型チェックはエディター側の機能。
- **コードブロックは章内で文脈を共有する。** 単体でコピーすると未定義エラーになるブロックがある（意図的な段階的説明のため）。
- **Float の表示は6桁。** 環境によって見え方が変わる可能性があるため、本文に注記済み。
- **サイトは日本語のみ。** `README.en.md` はあるが、サイト本体の英語ページは未作成。
- **ライセンスは MIT。** `LICENSE` を追加し、README から参照している。
- **Lean ブロックの自動検証は CI 未組込み。** 現状は手動またはローカルスクリプトで確認。
- **OGP 画像は 1200x630 の PNG。** SNS 側のプレビューキャッシュが更新されるまで時間がかかる場合がある。
- **404 ページは GitHub Pages のカスタム 404 として配信される。** `404.html` に `noindex` を付与している。

---

## 7. 残作業（TODO）

### 優先度: 高

- [x] **ライセンスの決定と `LICENSE` の追加**
  - MIT License を採用。`LICENSE` を追加し、`README.md` / `README.en.md` の「ライセンス」節を更新。
- [ ] **Lean コード検証の CI 化**
  - 章ごとに文脈を引き継いでコンパイルするスクリプトを `scripts/` に追加。
  - 意図的なエラー例・問題文スニペットを除外するマーカー（例: `<!-- lean-check: skip -->`）を導入。
  - GitHub Actions に `lean` セットアップと検証ステップを追加。
- [x] **リンクチェックの自動化**
  - `scripts/check_links.py` を追加。`quarto render` 後に GitHub Actions で実行する。

### 優先度: 中

- [ ] **サイト本体の英語版**
  - `README.en.md` は整備済み。`index.en.qmd` や章単位の英語ページは未作成。
  - 言語切替 UI の設計が必要。
- [ ] **演習問題の自動テスト化**
  - `10-exercises.qmd` の解答を `examples/exercises/` に切り出し、CI でコンパイル。
- [x] **Quarto バージョンの固定**
  - CI の `quarto-actions/setup` に `version: 1.11.9` を指定した。
  - `checkout` / `upload-pages-artifact` / `deploy-pages` も Node 24 対応のメジャーへ更新した。
- [x] **OGP / SEO の整備**
  - OGP / Twitter Card、canonical、favicon、404、各ページの `description` を追加。
  - `robots.txt` とサイトマップは Quarto が自動生成する。
- [x] **用語集・参考文献ページ**
  - `glossary.qmd` と `references.qmd` を追加し、ナビゲーションとサイドバーに「リファレンス」を用意した。

### 優先度: 低（任意）

- [ ] **PDF / ePub 版の同時出力**
- [ ] **Lean 4 をブラウザで実行する WASM 環境の統合**
- [ ] **カスタムドメインの設定**
- [ ] **アクセシビリティ監査（コントラスト、キーボード操作）**

---

## 8. 関連プロジェクト: Quarto Editor PE

第14章で扱う Quarto Editor PE 側の状況。GitHub リポジトリは非公開で、公開版は <https://quarto-editor-pe.pages.dev/>。

### 完了済み

- Lean 4 構文ハイライト（CodeMirror 6）
- デスクトップ版（Tauri）の `lean_check` コマンド（`lean --stdin`）
- UI・テスト・ドキュメント
- コミット `5faf26a`（`feat: add Lean 4 syntax highlighting and desktop type checking`）
- Cloudflare Pages プロジェクト `quarto-editor-pe` 作成・デプロイ
  - <https://quarto-editor-pe.pages.dev/>
  - `/editor` `/usage` `/guides/*` を確認
  - `public/_redirects`（SPA フォールバック）、`public/_headers`（SW / manifest）
  - `functions/api/auth/callback.js`（Pages Functions 版 OAuth）
  - `wrangler.toml`、`npm run deploy:cf`
  - Secret `EDITOR_URL` 設定済み

### 残作業

- [ ] **Cloudflare Pages の OAuth 環境変数設定**
  - `GITHUB_CLIENT_ID` / `GITHUB_CLIENT_SECRET`
  - 必要なら `NETLIFY_CLIENT_ID` / `NETLIFY_CLIENT_SECRET`
  - 各 OAuth App のコールバック URL に `https://quarto-editor-pe.pages.dev/auth/callback` を追加
- [ ] **canonical URL の整理**
  - `index.html` の canonical は Vercel URL のまま。
  - Cloudflare を主公開先にする場合は切り替えを検討。
- [ ] **Vercel / Cloudflare の位置づけ決定**
  - 現状は両方公開。Vercel をフォールバックとして残すか、Cloudflare に一本化するか。

---

## 9. 運用手順

### ローカルプレビュー

```bash
cd ~/Github/lean4-tutorial
quarto preview
```

### ビルド

```bash
quarto render
```

### 公開

```bash
git add -A
git commit -m "docs: ..."
git push origin main
```

push 後、GitHub Actions が自動でレンダリング・デプロイする。

### リンク検査

```bash
quarto render
python3 scripts/check_links.py
```

### 状態確認

```bash
gh run list --limit 3
gh run view <run-id> --json status,conclusion,url
curl -sS -o /dev/null -w '%{http_code}\n' -L https://watanabe3tipapa.github.io/lean4-tutorial/
```

### Lean ブロックの簡易検査（ローカル）

`*.qmd` の `lean` フェンスを抽出し、1ブロックずつ `lean` に渡す。
同一章内の依存関係や意図的なエラー例は失敗するため、結果は目視で分類する。

---

## 10. 更新履歴

| 日付 | 内容 |
|------|------|
| 2026-12-11 | 初版作成。サイト構成、公開設定、精査履歴、検証結果、残作業を記録。 |
| 2026-12-11 | MIT License を追加。GitHub の About / Topics を設定。 |
| 2026-12-11 | README に技術スタックのバッジとバージョン表を追加。 |
| 2026-12-11 | `v1.0.0` タグと GitHub Release を作成。README に release バッジを追加。 |
| 2026-12-11 | OGP / Twitter Card、favicon、canonical、404 ページ、リンク検査 CI を追加。 |
| 2026-12-11 | 用語集・参考文献ページと「リファレンス」ナビゲーションを追加。 |
| 2026-12-11 | `v1.1.0` タグと GitHub Release を作成。README のサイトバージョンを v1.1.0 に更新。 |
