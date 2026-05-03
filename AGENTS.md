# AGENTS.md — tyut-lab-report

Typst package (Typst 0.13.0+) for Taiyuan University of Technology lab/practice reports.

## Essential commands

```bash
# Compile the example template
typst compile --root . template/report.typ -f pdf

# Validate package imports (no PDF output)
typst compile --root . -e '#import "lib.typ": documentclass; documentclass()' /dev/null

# Extract PDF text for inspection
pdftotext -f 1 -l 1 template/report.pdf - | grep "太原理工大学"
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

## Source layout

```
lib.typ            → documentclass() factory, imports everything
layouts/report.typ → doc(), experiment(), content-area(), reset-page-number
pages/cover.typ    → cover()
pages/outline.typ  → outline-page()
utils/style.typ    → 字号 (font-size dict), 字体 (font-family fallback dict)
template/report.typ → user-facing example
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
- Interactive PDF form elements (checkboxes are decorative Unicode: □/☑)
- Hardcoded experiment count or section names
- `first-line-indent: 2em, all: true` outside `content-area()` (covers/outlines should not indent)
- Pre-compiled PDFs or CI/CD config

## Font system

Three families in `utils/style.typ`, each with multi-platform fallback chains:

| Family | Latin cover | Primary CJK | Fallbacks |
|--------|------------|-------------|-----------|
| 宋体 | Times New Roman | Source Han Serif SC | Noto Serif CJK SC, SimSun, Songti SC, STSongti |
| 黑体 | Arial | Source Han Sans SC | Noto Sans CJK SC, SimHei, Heiti SC, STHeiti |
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

Only ignores `*.pdf`. The pre-compiled `template/report.pdf` is tracked intentionally as a reference output.

## Development plan

The full design spec, acceptance criteria, and QA scenarios live in `.sisyphus/plans/tyut-lab-report.md`. Read this before making architectural changes — it documents every deliberate decision and exclusion.
