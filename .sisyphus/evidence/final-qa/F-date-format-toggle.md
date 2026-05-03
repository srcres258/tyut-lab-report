# F. Date Format Toggle QA

**Test:** `show-day: false`
**Compile:** Exit 0 ✓

**Extracted cover date:**
```
2026 年 5 月
```

| Check | Expected | Result | Status |
|-------|----------|--------|--------|
| Date shows 年月 | "2026年5月" | "2026 年 5 月" | PASS |
| No 日 present | No day component | "日" not found in date line | PASS |

**Comparison with default (show-day: true):** Shows "2026 年 5 月 2 日"

**Result: PASS** — show-day: false correctly omits the day from the date.
