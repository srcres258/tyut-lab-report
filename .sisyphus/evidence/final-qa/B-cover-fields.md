# B. Cover Fields QA

| Check | Expected | Result | Status |
|-------|----------|--------|--------|
| 太原理工大学 | match | "太原理工大学" found on page 1 | PASS |
| 大学物理实验 | match | "课程名称：大学物理实验" found | PASS |
| 计算机2101 | match (or in text) | "专业班级：计算机 2101" found (space in extracted text) | PASS |
| 20240001 | match (or in text) | "学号：20240001" found | PASS |

**Result: PASS** — All 4 cover fields present. "计算机2101" appears as "计算机 2101" due to pdftotext CJK space insertion, which is acceptable per task spec ("or in text").
