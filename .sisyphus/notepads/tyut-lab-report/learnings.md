# Learnings - tyut-lab-report

## Project Scaffolding (2026-05-03)

- Used `modern-nju-thesis/typst.toml` as reference for Typst package manifest format
- Standard Typst package structure: `[package]` + `[template]` sections
- MIT license template from `modern-nju-thesis/LICENSE` adapted with `srcres258` / `2026`
- Directory layout: `pages/`, `layouts/`, `utils/`, `template/` — follows Typst book convention
- No `exclude` field in typst.toml (simpler than modern-nju-thesis)
- Categories: `["report"]` (not `["thesis"]`)

## Outline page (2026-05-03)

- `pagebreak(weak: true)` + `set page(numbering: none)` for unnumbered outline page
- Merge pattern: `fonts = 字体 + fonts` always first in function body
- invisible-heading: `set text(size: 0pt, fill: white); heading(numbering: none, ..args)` — makes TOC self-detecting
- `show outline.entry` with `entry.indented(none, ...)` for full per-level customization
- `box(width: 1fr, repeat([.], gap: 0.15em))` for dot leaders between body and page numbers
- `set outline(indent: (0pt, 2em))` for per-level indentation
- Level 1 entries: 黑体/四号/25pt above; Level 2: 宋体/小四/14pt above/2em indent
- `link(entry.element.location(), ...)` wraps each entry for clickable TOC
- Reference: modern-nju-thesis `pages/bachelor-outline-page.typ` and `utils/invisible-heading.typ`

## Cover page (2026-05-03)

- `pages/cover.typ` — 4-section structure: defaults → param processing → helpers → rendering
- `fonts = 字体 + fonts` merge pattern (user overrides precede system fallbacks)
- `info = {defaults} + info` merge pattern (user values override defaults from right)
- `#info.year年` in Typst content mode is parsed as field access `info.year年` — use `#(info.year)年` with parentheses to terminate expression
- `pagebreak(weak: true)` to start cover on fresh page
- `set page(numbering: none)` inside cover function for unnumbered cover page
- `align(left, ...)` to override page-level `set align(center)` for specific elements (date)
- `grid(columns: (1fr, 1fr), ...)` for same-row layout of parallel info fields
- Unicode checkbox characters: ☑ (U+2611 checked), □ (U+25A1 unchecked)
- `info-label` (黑体/三号) + `info-value` (宋体/三号) helper pattern for label-value pairs
- University name: 黑体/小初/bold; content lines: 三号

## Report layout (2026-05-03)

- `layouts/report.typ` — 4 exported functions: `doc`, `experiment`, `content-area`, `reset-page-number`
- `fonts = 字体 + fonts` merge pattern in ALL functions that accept fonts (user overrides precede system fallbacks)
- **doc()**: `set page(paper: "a4", margin: (x: 2.54cm, y: 2.54cm))` — A4 with standard 2.54cm margins
- **doc()**: `set text(font: fonts.宋体, size: 字号.小四, lang: "zh", fallback: true, cjk-latin-spacing: auto)` — body text defaults
- **doc()**: `set par(leading: 0.65em, justify: true)` — 0.65em line height, justified
- **doc()**: `set document(title: ..., author: ...)` — PDF metadata from `info` dict with defaults
- **experiment()**: invisible level-1 heading via `{ set text(size: 0pt, fill: white); heading(level: 1, numbering: none, title) }` scoped block — prevents leak of 0pt style to body
- **experiment()**: visible centered title with `align(center, text(font: fonts.黑体, size: 字号.三号, weight: "bold", title))`
- **experiment()**: `fonts` passed as parameter (option A) for title font access
- **content-area()**: show-rule function, user calls `#show: content-area.with(fonts: fonts)`
- **content-area()**: `set page(numbering: "1", number-align: center + bottom)` — page numbers at bottom center
- **content-area()**: `set par(first-line-indent: 2em, all: true)` — Chinese paragraph indent, `all: true` for ALL paragraphs (not just consecutive)
- **content-area()**: `set heading(numbering: none)` — suppress Typst auto-numbering; users write their own heading numbers (e.g., `== 一. 实验目的`)
- **content-area()**: Level-2 heading styling: `show heading.where(level: 2): set text(font: fonts.黑体, size: 字号.四号, weight: "bold")` + `set align(left)`
- **content-area()**: Fix `all: true` indent on after-block elements: `show heading: it => { it; v(0pt) }`, same for `math.equation.where(block: true)` and `figure` — appending v(0pt) breaks the consecutive-paragraph chain
- **content-area()**: Fix list item indent: `show list.item: it => { set par(first-line-indent: 0em); it }` — lists should have no first-line indent
- **reset-page-number**: `counter(page).update(1)` — separate helper, NOT auto-called in experiment()
- Typst `set` rules ACCUMULATE (merge) across nested scopes — e.g., `set par(leading: 0.65em)` in outer scope + `set par(first-line-indent: 2em)` in inner scope = both active
- Reference files: `modern-nju-thesis/layouts/doc.typ` (set page/set text/set document pattern), `modern-nju-thesis/layouts/mainmatter.typ` (set par first-line-indent, show heading.where, fix patterns)

## Main entry point lib.typ (2026-05-03)

- `lib.typ` — main entry point using `documentclass()` closure pattern, inspired by `modern-nju-thesis/lib.typ`
- Imports all modules: `layouts/report.typ` (doc, experiment, content-area, reset-page-number), `pages/cover.typ` (cover), `pages/outline.typ` (outline-page), `utils/style.typ` (字体, 字号)
- `documentclass()` is a pure configuration function — does NOT call any rendering functions, does NOT include `#show:` rules
- Parameter merge pattern: `fonts = 字体 + fonts` (user overrides precede system fallbacks), `info = {defaults} + info` (user values from right override defaults)
- `.with()` partial application: `doc.with(fonts: fonts, info: info)`, `cover.with(is-practice: is-practice, show-day: show-day, fonts: fonts, info: info)`, `outline-page.with(fonts: fonts)`, `content-area.with(fonts: fonts)`
- `experiment` is NOT pre-bound — user passes `fonts:` explicitly when calling (the function needs fonts for title rendering)
- `reset-page-number` is passed directly without any binding
- Return dictionary includes both config metadata (`fonts`, `info`) and pre-configured functions (`doc`, `cover`, `outline-page`, `experiment`, `content-area`, `reset-page-number`) — 8 keys total
- Typst `.with()` creates a new function with pre-bound arguments; named arguments can still be overridden by caller
- Verification: `typst compile` with assert-based test file confirms imports, info merging, and key count

## README.md (2026-05-03)

- Written in Chinese, targeting Chinese university students
- Structure referenced `modern-nju-thesis/README.md` but kept concise (no Q&A, no developer guide, no screenshots)
- 8 sections: title, 使用方式 (本地使用 + 导入模板), 配置说明 (info fields table + is-practice + show-day), 完整示例 (35-line compilable Typst code), 自定义字体, License (MIT), 致谢
- Info fields documented in a table with field name, type, default value, and Chinese description
- is-practice: `false` = 实验报告 (default), `true` = 实践报告
- show-day: `true` = 显示年月日 (default), `false` = 仅显示年月
- Code example uses destructuring assignment pattern: `#let (doc, cover, outline-page, experiment, content-area, reset-page-number) = documentclass(...)`
- Code example includes the full flow: `#show: doc` → `#cover()` → `#outline-page()` → `#reset-page-number` → `#show: content-area` → `#experiment(title: "实验一")[...]`
- Custom fonts section shows dictionary syntax with fallback chains; references `typst fonts` CLI command
- Acknowledges modern-nju-thesis for architecture reference and closure config pattern

## Template Creation Session (2026-05-03)

### template/report.typ creation
- Template uses `documentclass()` destructuring pattern from lib.typ
- `documentclass()` returns `experiment` as-is (not pre-bound), but calling without `fonts:` works because `experiment(fonts: (:), title: "", it)` has `fonts:` defaulting to `(:)`
- Flow: `#show: doc` → `#cover()` → `#outline-page()` → `#reset-page-number` → `#show: content-area` → experiments

### Bugfix: pages/outline.typ
- `set outline(indent: (0pt, 2em))` fails in Typst 0.14.2 — array syntax not supported for `outline.indent`
- Fixed to `set outline(indent: 2em)` (single relative length)
- Note: `0pt` is NOT a relative length — `pt` is absolute. Even if array syntax worked, `0em` would be correct for the first element.

### Bugfix: layouts/report.typ
- `set par(first-line-indent: 2em, all: true)` fails in Typst 0.14.2 — `all` parameter not supported on `par`
- Fixed to `set par(first-line-indent: 2em)`

### Font warnings (non-blocking)
- All unknown font family warnings are expected when Chinese fonts (宋体/黑体/Arial) not installed
- Compilation succeeds despite these warnings
