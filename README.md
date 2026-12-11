# Lean 4 Tutorial

**日本語** | [English](./README.en.md)

[![Quarto](https://img.shields.io/badge/Quarto-1.11.9-75AADB)](https://quarto.org/)
[![Lean 4](https://img.shields.io/badge/Lean_4-4.36.0-0B5FFF)](https://lean-lang.org/)
[![GitHub Pages](https://img.shields.io/badge/GitHub_Pages-live-222222)](https://watanabe3tipapa.github.io/lean4-tutorial/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Release](https://img.shields.io/github/v/release/watanabe3tipapa/lean4-tutorial?label=release&color=blue)](https://github.com/watanabe3tipapa/lean4-tutorial/releases)

数学に明るくない方のための Lean 4 入門サイトです。
[Quarto](https://quarto.org/) で構築し、GitHub Pages で公開しています。

Lean 4 は「プログラムを書くこと」と「数学的な証明を行うこと」をひとつの言語で実現する、依存型理論に基づく言語です。このサイトでは、型や項の考え方からタクティクまでを、数学の予備知識なしで順を追って学べるようにまとめています。

## 公開サイト

| 項目 | リンク |
|------|--------|
| サイト | <https://watanabe3tipapa.github.io/lean4-tutorial/> |
| リポジトリ | <https://github.com/watanabe3tipapa/lean4-tutorial> |
| リリース | <https://github.com/watanabe3tipapa/lean4-tutorial/releases/tag/v1.0.0> |

`main` ブランチへの push をトリガーに、GitHub Actions が `quarto render` を実行し、GitHub Pages へ自動デプロイします。

## 技術スタック

| 分類 | 技術 | バージョン / 備考 |
|------|------|-------------------|
| 静的サイト生成 | [Quarto](https://quarto.org/) | 1.11.9 |
| 記述 | Markdown / QMD | — |
| コード例 | [Lean 4](https://lean-lang.org/) | 4.36.0 |
| ビルド | Lake | 5.0.0 |
| ツールチェーン管理 | elan | 4.5.0 |
| スタイル | SCSS（Cosmo テーマ + `custom.scss`） | — |
| 図表 | Mermaid | Quarto 同梱 |
| シンタックスハイライト | KDE syntax XML | `syntax/lean.xml` |
| ホスティング | GitHub Pages | — |
| CI / CD | GitHub Actions | `.github/workflows/publish.yml` |
| サイトバージョン | v1.0.0 | [リリース](https://github.com/watanabe3tipapa/lean4-tutorial/releases/tag/v1.0.0) |
| ライセンス | MIT | [LICENSE](./LICENSE) |

バージョンは 2026-12-11 時点の検証環境（macOS / Apple Silicon）によるものです。GitHub Actions の Quarto は `quarto-actions/setup` で導入しています。

## このサイトで学べること

- **型と項** — Lean 4 の土台になる「型」と「項」の考え方
- **関数とデータ型** — `def`、パターンマッチ、`structure`、`inductive`
- **依存型** — `Fin` や `Vector` を通して、型が値に依存する世界を理解する
- **命題と証明** — `Prop`、論理結合子、証明項としての定理
- **タクティク** — `exact` / `apply` / `intro` から `rw` / `simp` / `induction` まで
- **応用** — 日本語の「〜がち」を題材にした言語分析の形式化

各章は「読む → 手元で動かす → 演習で確かめる」の順で進みます。コード例はコピーして実行できる形で掲載しています。

## 収録内容

| 区分 | ページ | 内容 |
|------|--------|------|
| 入門編 | [Lean 4 とは](01-what-is-lean4.qmd) | 言語の概要と特徴 |
| 入門編 | [インストールと準備](02-setup.qmd) | 環境構築と VS Code の設定 |
| 基本構文 | [型と項](03-types-terms.qmd) | 型・項・型階層の基本 |
| 基本構文 | [関数定義](04-functions.qmd) | `def`・パターンマッチ・再帰 |
| 基本構文 | [構造体と帰納的型](05-structures.qmd) | `structure`・`inductive` |
| 依存型 | [依存型の世界](06-dependent-types.qmd) | `Fin`・`Vector`・依存関数 |
| 依存型 | [命題と証明](07-propositions.qmd) | `Prop`・論理結合子・証明項 |
| タクティク | [基本タクティク](08-basic-tactics.qmd) | `exact`・`apply`・`intro` |
| タクティク | [応用タクティク](09-advanced-tactics.qmd) | `rw`・`simp`・`induction` |
| 実践 | [演習問題](10-exercises.qmd) | 章ごとの練習問題と解答 |
| 実践 | [具体例集](11-examples.qmd) | 小さなプログラムと証明の実例 |
| 応用編 | [言語分析の形式化](12-language-analysis.qmd) | 「〜がち」を型と定理で分析する |
| 応用編 | [macOS での実行](13-macos-setup.qmd) | 形式化ファイルを手元でビルドする |
| 応用編 | [Quarto Editor PE で書く](14-editor-integration.qmd) | 構文ハイライトとデスクトップ版の型チェック |
| リファレンス | [用語集](glossary.qmd) | 章をまたいで使う用語の一覧 |
| リファレンス | [参考文献](references.qmd) | 公式ドキュメントと次の一歩 |

## 必要なもの

サイトの閲覧だけなら、ブラウザ以外の準備は不要です。

- [Quarto CLI](https://quarto.org/docs/get-started/) 1.4 以降 — プレビュー・ビルドに使用
- Git — リポジトリの取得に使用
- [Lean 4](https://lean-lang.org/install/)（任意）— 掲載コードを手元で実行する場合のみ

Lean 4 本体（elan / lake）は、コードを実行しない限り不要です。セットアップ手順は [第2章 インストールと準備](02-setup.qmd) と [第13章 macOS でのセットアップ](13-macos-setup.qmd) にまとめています。

## ローカルでプレビューする

```bash
quarto preview
```

ブラウザが自動で開き、`.qmd` ファイルを保存するたびにプレビューが更新されます。終了はターミナルで `Ctrl + C` です。

## ビルドする

```bash
quarto render
```

出力は `_site/` に生成されます（Git 管理対象外）。特定の章だけを確認する場合は、ファイルを指定してレンダリングできます。

```bash
quarto render 14-editor-integration.qmd
```

## ディレクトリ構成

```text
.
├── _quarto.yml               # サイト全体の設定
├── index.qmd                 # トップページ
├── part-*.qmd                # パート見出し
├── 01-what-is-lean4.qmd      # 第1章  Lean 4 とは
├── 02-setup.qmd              # 第2章  インストールと準備
├── 03-types-terms.qmd        # 第3章  型と項
├── 04-functions.qmd          # 第4章  関数定義
├── 05-structures.qmd         # 第5章  構造体と帰納的型
├── 06-dependent-types.qmd    # 第6章  依存型の世界
├── 07-propositions.qmd       # 第7章  命題と証明
├── 08-basic-tactics.qmd      # 第8章  基本タクティク
├── 09-advanced-tactics.qmd   # 第9章  応用タクティク
├── 10-exercises.qmd          # 第10章 演習問題
├── 11-examples.qmd           # 第11章 具体例集
├── 12-language-analysis.qmd  # 第12章 言語分析の形式化
├── 13-macos-setup.qmd        # 第13章 macOS でのセットアップと実行
├── 14-editor-integration.qmd # 第14章 Quarto Editor PE で Lean 4 を書く
├── glossary.qmd              # 用語集
├── references.qmd            # 参考文献
├── 404.qmd                   # 404 ページ
├── examples/
│   └── gachi_formalization.lean  # 「〜がち」形式化のサンプル
├── images/                   # ファビコン・OGP 画像
├── scripts/
│   └── check_links.py        # ローカルリンク検査
├── styles/                   # カスタムテーマ
├── includes/                 # 共通のヘッダー・フッター
├── syntax/                   # シンタックスハイライト定義
├── LICENSE                   # MIT License
└── .github/workflows/        # GitHub Pages 自動デプロイ
```

## 公開の仕組み

`main` ブランチへ push すると、`.github/workflows/publish.yml` が次の処理を実行します。

1. リポジトリをチェックアウトする
2. `quarto-actions/setup` で Quarto CLI を導入する
3. `quarto render` で `_site/` を生成する
4. `actions/upload-pages-artifact` と `actions/deploy-pages` で GitHub Pages へデプロイする

GitHub リポジトリの **Settings → Pages → Source** は **GitHub Actions** に設定しています。

### 自分の環境で公開する場合

1. GitHub でリポジトリを作成し、このディレクトリを push します。
2. `_quarto.yml` の `site-url`、`repo-url`、ナビゲーションの GitHub リンクを自分のリポジトリに書き換えます。
3. **Settings → Pages** で **Source** を **GitHub Actions** に変更します。
4. `main` ブランチへ push すると、数分後に `https://<ユーザー名>.github.io/<リポジトリ名>/` で公開されます。

## 品質チェック

- `quarto render` が成功すること（全14章 + パート + トップページ + 用語集 + 参考文献 + 404ページ）
- 生成 HTML 内のローカルリンクに切れがないこと
- `examples/gachi_formalization.lean` が Lean 4.36 でコンパイルできること

ローカルリンクは次のコマンドで検査できます。GitHub Actions でも `quarto render` の直後に実行されます。

```bash
python3 scripts/check_links.py
```

Lean コードブロックの一部は、同じ章の前後関係に依存する抜粋や、意図的なエラー例を含みます。単体でコピーするときは、同じ章の定義を先に実行してください。

## コンテンツの追加・編集

- 章を追加する場合は `NN-title.qmd` を作成し、`_quarto.yml` のナビゲーションとサイドバーに追記します。
- 相互参照は `{#sec-xxx}` / `@sec-xxx`、表は `{#tbl-xxx}` / `@tbl-xxx` を使います。
- 補足・注意は呼び出しブロック（`::: {.callout-note}` など）を利用します。
- ページ内の見出しは `##` までを使い、目次（右側）と `toc-depth: 3` の設定に合わせます。

## Quarto Editor PE で書く

[Quarto Editor PE](https://quarto-editor-pe.pages.dev/) を使うと、ブラウザやデスクトップで QMD を編集しながら Lean 4 のコードを確認できます。デスクトップ版では、`{lean}` ブロックを選択して「型チェック」を押すと `lean --stdin` による検査が実行されます。Vercel 版（<https://quarto-editor-pe.vercel.app/>）も利用できます。

詳しい使い方と制約は [第14章 Quarto Editor PE で Lean 4 を書く](14-editor-integration.qmd) を参照してください。

## 今後の拡張（任意）

- Lean 4 コードをブラウザ上で実行する WASM 環境の統合
- PDF / ePub 版の同時出力
- サイト全体の英語版ページ

## ライセンス

このリポジトリは [MIT License](./LICENSE) で公開しています。
