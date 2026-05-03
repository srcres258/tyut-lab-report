# E. Cover Checkbox Toggle QA

**Test:** `is-practice: true`
**Compile:** Exit 0 ✓

**Extracted cover text:**
```
□实验报告
☑实践报告
```

| Check | Expected | Result | Status |
|-------|----------|--------|--------|
| 实验报告 checkbox | □ (unchecked) | "□实验报告" found | PASS |
| 实践报告 checkbox | ☑ (checked) | "☑实践报告" found | PASS |

**Result: PASS** — is-practice toggle correctly swaps checked checkbox from 实验报告 to 实践报告.
