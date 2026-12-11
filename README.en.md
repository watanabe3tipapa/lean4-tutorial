# Lean 4 Tutorial

[日本語](./README.md) | **English**

[![Quarto](https://img.shields.io/badge/Quarto-1.11.9-75AADB)](https://quarto.org/)
[![Lean 4](https://img.shields.io/badge/Lean_4-4.36.0-0B5FFF)](https://lean-lang.org/)
[![GitHub Pages](https://img.shields.io/badge/GitHub_Pages-live-222222)](https://watanabe3tipapa.github.io/lean4-tutorial/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Release](https://img.shields.io/github/v/release/watanabe3tipapa/lean4-tutorial?label=release&color=blue)](https://github.com/watanabe3tipapa/lean4-tutorial/releases)

A Lean 4 tutorial site for people who are not confident with mathematics.
Built with [Quarto](https://quarto.org/) and published on GitHub Pages.

Lean 4 is a dependently typed language that lets you write programs and mathematical proofs in a single language. This site walks you through the ideas behind types and terms, up to tactics, without assuming any background in mathematics.

## Live site

| Item | Link |
|------|------|
| Site | <https://watanabe3tipapa.github.io/lean4-tutorial/> |
| Repository | <https://github.com/watanabe3tipapa/lean4-tutorial> |
| Release | <https://github.com/watanabe3tipapa/lean4-tutorial/releases/tag/v1.0.0> |

A push to `main` triggers GitHub Actions, which runs `quarto render` and deploys the output to GitHub Pages automatically.

## Tech stack

| Category | Technology | Version / Notes |
|----------|------------|-----------------|
| Static site generator | [Quarto](https://quarto.org/) | 1.11.9 |
| Authoring | Markdown / QMD | — |
| Code examples | [Lean 4](https://lean-lang.org/) | 4.36.0 |
| Build tool | Lake | 5.0.0 |
| Toolchain management | elan | 4.5.0 |
| Styling | SCSS (Cosmo theme + `custom.scss`) | — |
| Diagrams | Mermaid | Bundled with Quarto |
| Syntax highlighting | KDE syntax XML | `syntax/lean.xml` |
| Hosting | GitHub Pages | — |
| CI / CD | GitHub Actions | `.github/workflows/publish.yml` |
| Site version | v1.0.0 | [Release](https://github.com/watanabe3tipapa/lean4-tutorial/releases/tag/v1.0.0) |
| License | MIT | [LICENSE](./LICENSE) |

Versions reflect the verification environment as of 2026-12-11 (macOS / Apple Silicon). GitHub Actions installs Quarto through `quarto-actions/setup`.

## What you will learn

- **Types and terms** — the foundation of Lean 4
- **Functions and data types** — `def`, pattern matching, `structure`, `inductive`
- **Dependent types** — how types can depend on values, through `Fin` and `Vector`
- **Propositions and proofs** — `Prop`, logical connectives, and theorems as proof terms
- **Tactics** — from `exact` / `apply` / `intro` to `rw` / `simp` / `induction`
- **Applications** — formalizing an analysis of the Japanese suffix “〜がち”

Each chapter follows the flow “read → run it yourself → check with exercises”. Every code example is written so that you can copy and run it.

## Contents

| Section | Page | Topic |
|---------|------|-------|
| Introduction | [What is Lean 4?](01-what-is-lean4.qmd) | Overview and characteristics of the language |
| Introduction | [Installation and setup](02-setup.qmd) | Environment setup and VS Code |
| Basics | [Types and terms](03-types-terms.qmd) | Types, terms, and the type hierarchy |
| Basics | [Function definitions](04-functions.qmd) | `def`, pattern matching, recursion |
| Basics | [Structures and inductive types](05-structures.qmd) | `structure`, `inductive` |
| Dependent types | [The world of dependent types](06-dependent-types.qmd) | `Fin`, `Vector`, dependent functions |
| Dependent types | [Propositions and proofs](07-propositions.qmd) | `Prop`, logical connectives, proof terms |
| Tactics | [Basic tactics](08-basic-tactics.qmd) | `exact`, `apply`, `intro` |
| Tactics | [Advanced tactics](09-advanced-tactics.qmd) | `rw`, `simp`, `induction` |
| Practice | [Exercises](10-exercises.qmd) | Practice problems and answers per chapter |
| Practice | [Examples](11-examples.qmd) | Small programs and proofs |
| Applied | [Language analysis](12-language-analysis.qmd) | Analyzing “〜がち” with types and theorems |
| Applied | [Running on macOS](13-macos-setup.qmd) | Building the formalization locally |
| Applied | [Writing with Quarto Editor PE](14-editor-integration.qmd) | Syntax highlighting and desktop type checking |
| Reference | [Glossary](glossary.qmd) | Terms used across chapters |
| Reference | [References](references.qmd) | Official docs and next steps |

## Requirements

To read the site, you only need a browser.

- [Quarto CLI](https://quarto.org/docs/get-started/) 1.4 or later — for preview and build
- Git — to clone the repository
- [Lean 4](https://lean-lang.org/install/) (optional) — only if you want to run the examples locally

Lean 4 itself (elan / lake) is not required unless you run the code. Setup steps are in [Chapter 2: Installation and setup](02-setup.qmd) and [Chapter 13: macOS setup](13-macos-setup.qmd).

## Preview locally

```bash
quarto preview
```

A browser opens automatically and the preview updates whenever you save a `.qmd` file. Press `Ctrl + C` in the terminal to stop.

## Build

```bash
quarto render
```

Output is generated in `_site/` (not tracked by Git). To render a single chapter:

```bash
quarto render 14-editor-integration.qmd
```

## Project layout

```text
.
├── _quarto.yml               # Site configuration
├── index.qmd                 # Landing page
├── part-*.qmd                # Part introductions
├── 01-what-is-lean4.qmd      # Chapter 1  What is Lean 4?
├── 02-setup.qmd              # Chapter 2  Installation and setup
├── 03-types-terms.qmd        # Chapter 3  Types and terms
├── 04-functions.qmd          # Chapter 4  Function definitions
├── 05-structures.qmd         # Chapter 5  Structures and inductive types
├── 06-dependent-types.qmd    # Chapter 6  The world of dependent types
├── 07-propositions.qmd       # Chapter 7  Propositions and proofs
├── 08-basic-tactics.qmd      # Chapter 8  Basic tactics
├── 09-advanced-tactics.qmd   # Chapter 9  Advanced tactics
├── 10-exercises.qmd          # Chapter 10 Exercises
├── 11-examples.qmd           # Chapter 11 Examples
├── 12-language-analysis.qmd  # Chapter 12 Formalizing language analysis
├── 13-macos-setup.qmd        # Chapter 13 macOS setup and run
├── 14-editor-integration.qmd # Chapter 14 Writing with Quarto Editor PE
├── glossary.qmd              # Glossary
├── references.qmd            # References
├── 404.qmd                   # 404 page
├── examples/
│   └── gachi_formalization.lean  # “〜がち” formalization sample
├── images/                   # Favicon and OGP images
├── scripts/
│   └── check_links.py        # Local link checker
├── styles/                   # Custom theme
├── includes/                 # Shared header and footer
├── syntax/                   # Syntax highlighting definitions
├── LICENSE                   # MIT License
└── .github/workflows/        # GitHub Pages deployment
```

## How publishing works

A push to `main` makes `.github/workflows/publish.yml` run the following steps.

1. Check out the repository.
2. Install Quarto CLI with `quarto-actions/setup`.
3. Build `_site/` with `quarto render`.
4. Deploy to GitHub Pages with `actions/upload-pages-artifact` and `actions/deploy-pages`.

The repository's **Settings → Pages → Source** is set to **GitHub Actions**.

### Publishing from your own fork

1. Create a repository on GitHub and push this directory.
2. In `_quarto.yml`, replace `site-url`, `repo-url`, and the GitHub links in the navigation with your own repository.
3. In **Settings → Pages**, set **Source** to **GitHub Actions**.
4. Push to `main`; the site is published at `https://<username>.github.io/<repository>/` within a few minutes.

## Quality checks

- `quarto render` succeeds (14 chapters, part pages, landing page, glossary, references, and 404 page).
- No local links in the generated HTML are broken.
- `examples/gachi_formalization.lean` compiles with Lean 4.36.

Run the local link checker with:

```bash
python3 scripts/check_links.py
```

GitHub Actions runs it immediately after `quarto render`.

Some Lean code blocks are excerpts that depend on definitions earlier in the same chapter, and some intentionally show errors. Run the earlier definitions first if you copy a block on its own.

## Adding and editing content

- To add a chapter, create `NN-title.qmd` and add it to the navigation and sidebar in `_quarto.yml`.
- Use `{#sec-xxx}` / `@sec-xxx` for cross-references and `{#tbl-xxx}` / `@tbl-xxx` for tables.
- Use callout blocks (`::: {.callout-note}`, etc.) for notes and warnings.
- Keep headings within `##` so they match the right-hand table of contents and `toc-depth: 3`.

## Writing with Quarto Editor PE

[Quarto Editor PE](https://quarto-editor-pe.pages.dev/) lets you edit QMD in the browser or on the desktop while checking Lean 4 code. In the desktop build, select a `{lean}` block and click **Type check** to run a check via `lean --stdin`. A Vercel mirror is also available at <https://quarto-editor-pe.vercel.app/>.

See [Chapter 14: Writing with Quarto Editor PE](14-editor-integration.qmd) for usage and limitations.

## Future plans (optional)

- Integrate a WASM environment that runs Lean 4 in the browser
- Produce PDF / ePub versions alongside HTML
- Add English pages for the whole site

## License

This repository is released under the [MIT License](./LICENSE).
