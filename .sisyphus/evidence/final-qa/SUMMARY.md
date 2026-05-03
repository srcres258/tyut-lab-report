# F3 — Real Manual QA: Final Summary

**Date:** 2026-05-03
**Project:** tyut-lab-report (Typst template)

---

## Scenario Results

| ID | Scenario | Result | Evidence |
|----|----------|--------|----------|
| A | Compilation (typst compile, exit 0, PDF > 1KB) | PASS | `A-compilation.md` |
| B | Cover fields (大学, 课程, 班级, 学号) | PASS | `B-cover-fields.md` |
| C | TOC items (实验一, 实验二) | PASS | `C-toc-items.md` |
| D | Page numbers (cover none, content has) | PASS | `D-page-numbers.md` |
| E | Cover checkbox toggle (is-practice: true) | PASS | `E-cover-checkbox-toggle.md` |
| F | Date format toggle (show-day: false) | PASS | `F-date-format-toggle.md` |
| G | Edge case: single experiment | PASS | `G-single-experiment.md` |

---

## Output

```
Scenarios [7/7 pass] | Integration [3/3] | Edge Cases [3 tested] | VERDICT: APPROVE
```

## Details

### Integration Verified
1. **lib.typ ↔ pages/cover.typ** — documentclass closure correctly pre-binds is-practice, show-day, fonts, info to cover()
2. **lib.typ ↔ pages/outline.typ** — TOC generation works, entries include both experiment titles and sub-sections
3. **lib.typ ↔ layouts/report.typ** — content-area, reset-page-number, experiment functions all work

### Edge Cases Covered
1. **is-practice: true** — Checkbox toggles from 实验报告 to 实践报告
2. **show-day: false** — Date omits day, shows only 年月
3. **Single experiment** — Minimal template with 1 experiment compiles and renders correctly

### Notes
- All font warnings (arial, source han sans, simhei, etc.) are expected — CI/environment lacks CJK fonts. Not errors.
- "计算机2101" on cover extracted by pdftotext as "计算机 2101" (with CJK space insertion). The content is present; this is a pdftotext rendering artifact.
