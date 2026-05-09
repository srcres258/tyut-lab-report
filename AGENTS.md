# AGENTS.md — tyut-lab-report

Typst package (Typst 0.13.0+) for Taiyuan University of Technology lab/practice reports.

## Essential commands

```bash
# Compile the example template
typst compile --root . template/report.typ -f pdf

# Validate package imports (no PDF output)
echo '#import "lib.typ": documentclass; documentclass()' | typst compile --root . -f pdf - /dev/null

# Check typst.toml parse (exit code 0 = ok)
echo 'none' | typst compile --root . -f pdf - /dev/null

# Extract PDF text for inspection
pdftotext -f 1 -l 1 template/report.pdf - | grep "太原理工大学"

# List available system fonts (for font override config)
typst fonts
```

There is **no build system**, **no package manager**, **no CI** — only `typst compile`.

## Architecture: closure factory pattern

The central function is `documentclass()` in `lib.typ`. It takes configuration, merges defaults, and returns a dictionary of **pre-bound** page/layout functions:

```typst
#let (doc, cover, outline-page, experiment, content-area, reset-page-number) = documentclass(
  is-practice: false, show-day: true,
  info: (course-name: "...", ...),
)
```

Users never call page functions directly — they always destructure from `documentclass()` first. This pre-binds fonts and info via `.with()` so individual page functions receive all context.

The returned dictionary also exports the merged `fonts` and `info` dicts:
```typst
#let cls = documentclass(info: (course-name: "物理"))
#cls.info.course-name  // → "物理" (user override)
#cls.fonts.宋体         // → merged font array
```

### Parameters

| Param | Type | Default | Description |
|-------|------|---------|-------------|
| `is-practice` | bool | `false` | `true` = practice report, `false` = lab report |
| `show-day` | bool | `true` | `true` = YYYY年M月D日, `false` = YYYY年M月 |
| `fonts` | dict | `(:)` | Override font families (merged with `utils/style.typ` defaults) |
| `info` | dict | `(:)` | Merged with defaults — see README for all fields |
| `university-logo` | content/none | `none` | Pass `image("path/to/logo.png", height: 45mm)` to replace the text logo on cover |

### Pre-binding behavior

All returned functions **except `experiment`** are pre-bound via `.with()`:
- `doc`, `cover`, `outline-page`, `content-area` — pre-bound with `fonts:` (and `info:` where needed)
- `experiment` — NOT pre-bound with `info:` (it doesn't need it), but it DOES merge fonts with defaults internally (`fonts = 字体 + fonts`). Users only need to pass `fonts:` if they want custom overrides.
- `reset-page-number` — no bindings needed

### Page numbering cascade

`doc()` sets an initial page numbering default (`numbering: "1"`, `number-align: center`), but each subsequent page function overrides it:
- `cover()` → `set page(numbering: none)`
- `outline-page()` → `set page(numbering: none)`
- `content-area()` → `set page(numbering: "1", number-align: center + bottom)`

This means `doc()`'s numbering setting only matters for content that falls outside the three page functions — which should be nothing in normal use.

### `experiment()` page header

Each `experiment(title: "实验一")` call sets a centered page header showing the experiment title in 宋体/小四 (same font size as page numbers). This is done inside `experiment()` via `set page(header: ...)`. If you modify `experiment()`, preserve or intentionally change this behavior.

## Source layout

```
lib.typ            → documentclass() factory, imports everything
layouts/report.typ → doc(), experiment(), content-area(), reset-page-number
pages/cover.typ    → cover()
pages/outline.typ  → outline-page()
utils/style.typ    → 字号 (font-size dict), 字体 (font-family fallback dict)
template/report.typ → user-facing example
assets/tyut-logo.png → university logo (used in template with university-logo param)
```

## File convention: 4-section structure

Every page file follows this pattern (see `pages/cover.typ` as reference):
1. **默认参数** — default values for all args
2. **参数处理** — merge/transform inputs
3. **内置辅助函数** — local helpers (e.g. `info-label`, `info-value`)
4. **正式渲染** — actual content/layout

## TOC mechanism (heading-based, not manual)

- `experiment(title: "实验一")` creates an **invisible** level-1 heading (0pt, white fill) for TOC detection, plus a visible centered title above the body.
- User sub-sections use `==` (Typst level-2 headings) which auto-appear in `outline()`.
- `outline-page()` calls `outline(depth: 2)` with custom `outline.entry` styling.
- Level-1 TOC entries: 黑体/四号/25pt above. Level-2: 宋体/小四/2em indent/14pt above.
- `outline-page()` itself creates an invisible level-1 heading ("目　　录") for its own TOC entry.
- Heading auto-numbering is **suppressed** (`set heading(numbering: none)` in `content-area()`) — users provide their own numbering in heading text (e.g., `== 一. 实验目的`).

## Page numbering

- Cover page: `set page(numbering: none)` (set internally in `cover()`)
- Outline page: `set page(numbering: none)` (set internally in `outline-page()`)
- Content pages: `set page(numbering: "1", number-align: center + bottom)` via `content-area()`
- Reset to page 1: call `reset-page-number` (which does `counter(page).update(1)`) before the first `experiment()`

## Must NOT (hard guardrails)

Do **not** introduce these without explicit discussion:
- Font file bundling (`fonts/` directory)
- Multi-degree types (bachelor/master/doctor)
- Bilingual support, bibliography, appendix, table-of-figures, declarations page
- Interactive PDF form elements (checkboxes in `cover.typ` use native Typst `box(stroke:)` — non-interactive)
- Hardcoded experiment count or section names
- `first-line-indent: 2em, all: true` outside `content-area()` (covers/outlines should not indent)
- Pre-compiled PDFs or CI/CD config

## Font system

Three families in `utils/style.typ`, each with multi-platform fallback chains:

| Family | Latin cover | Primary CJK | Fallbacks |
|--------|------------|-------------|-----------|
| 宋体 | Times New Roman | Source Han Serif SC | Source Han Serif, Noto Serif CJK SC, SimSun, Songti SC, STSongti |
| 黑体 | Arial | Source Han Sans SC | Source Han Sans, Noto Sans CJK SC, SimHei, Heiti SC, STHeiti |
| 楷体 | Times New Roman | KaiTi | Kaiti SC, STKaiti |

Fonts are NOT bundled — users must have at least one CJK font installed per family. Override via `fonts:` param:

```typst
#let (doc, ..) = documentclass(fonts: (
  宋体: ("Noto Serif CJK SC",),
  黑体: ("Noto Sans CJK SC",),
))
```

## CRITICAL: Author/repo discrepancy

`typst.toml` says `authors = ["srcres258"]` and `repository = "https://github.com/srcres258/tyut-lab-report"`, but `lib.typ` header comments say `Author: https://github.com/MonodyTOT` and `Repo: https://github.com/MonodyTOT/tyut-lab-report`. The `.toml` is the canonical source for packaging; the `.typ` comments are from development and likely stale. When in doubt, trust `typst.toml`.

## .gitignore

Only ignores `*.pdf`. The pre-compiled `template/report.pdf` exists on disk as a reference output but is **not tracked** in git (ignored by the wildcard rule). Recompile when source changes.

## Font warnings are expected

When compiling without CJK fonts installed, Typst emits warnings like `unknown font family: arial`, `unknown font family: source han sans sc`, etc. These are **non-fatal** — the PDF still generates (exit 0) with whatever fallback fonts Typst finds. Only a non-zero exit code indicates a real problem. Users must install at least one CJK font per family for proper visual output; override via `fonts:` param when needed.

## `thumbnail.png`

`typst.toml` references `thumbnail = "thumbnail.png"` under `[template]`. This file does **not** exist in the repo. It is required for Typst Universe template submission but optional for local development. Create one before publishing to Typst Universe.

## Development plan

The full design spec, acceptance criteria, and QA scenarios live in `.sisyphus/plans/tyut-lab-report.md`. Read this before making architectural changes — it documents every deliberate decision and exclusion.
