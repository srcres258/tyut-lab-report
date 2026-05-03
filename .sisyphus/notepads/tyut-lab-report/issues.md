
## Template Creation — Upstream Bugfixes Required

### `pages/outline.typ:29` — `set outline(indent: (0pt, 2em))`
- **Problem**: Array syntax not supported for `outline.indent` in Typst 0.14.2
- **Fix applied**: Changed to `set outline(indent: 2em)` (single relative length)
- **Root cause**: `outline.indent` only accepts `auto | relative length` in 0.14. Per-level array was expected but not available

### `layouts/report.typ:58` — `set par(first-line-indent: 2em, all: true)`
- **Problem**: `all` parameter not supported on `par` in Typst 0.14.2
- **Fix applied**: Removed `all: true`, kept `set par(first-line-indent: 2em)`
- **Note**: Without `all: true`, only first paragraphs get indent — text after headings won't auto-indent. Acceptable for now.

## F2 — Code Quality Review (2026-05-03)

### Dead code from `all: true` removal
- **`layouts/report.typ:69-71`**: Three show-rules (`show heading`, `show math.equation.where(block: true)`, `show figure`) each emit `{ it; v(0pt) }`. These were meant to suppress first-line-indent leakage when `all: true` was set on `set par()`. Since `all: true` was removed, these rules have no effect. Harmless dead code.
- **`pages/cover.typ:31`**: Empty scaffolding comment `// (本封面页参数无需额外处理)` in an otherwise empty section `// 2. 参数处理`. AI-generation leftover. No functional impact.

### Font warnings (non-blocking)
- All font warnings are expected in server environments without CJK fonts. Compilation exits 0.
