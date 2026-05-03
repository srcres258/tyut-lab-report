#import "../utils/style.typ": 字号, 字体

// 太原理工大学实验/实践报告 — 封面页
#let cover(
  is-practice: false,
  show-day: true,
  fonts: (:),
  info: (:),
) = {
  // ============================================================
  // 1. 默认参数
  // ============================================================
  fonts = 字体 + fonts
  info = (
    university: "太原理工大学",
    course-name: "待填写",
    experiment-name: "待填写",
    location: "待填写",
    class-name: "待填写",
    student-id: "待填写",
    student-name: "待填写",
    supervisor: "待填写",
    year: 2026,
    month: 1,
    day: 1,
  ) + info

  // ============================================================
  // 2. 参数处理
  // ============================================================
  // (本封面页参数无需额外处理)

  // ============================================================
  // 3. 内置辅助函数
  // ============================================================
  let info-label(body) = {
    text(font: fonts.黑体, size: 字号.三号, body)
  }

  let info-value(body) = {
    text(font: fonts.宋体, size: 字号.三号, body)
  }

  // ============================================================
  // 4. 正式渲染
  // ============================================================

  pagebreak(weak: true)
  set page(numbering: none)
  set align(center)

  // 学校名称
  text(font: fonts.黑体, size: 字号.小初, weight: "bold")[太原理工大学]

  v(2.5em)

  // Checkbox: 实验报告 / 实践报告
  if is-practice {
    info-label[□实验报告　☑实践报告]
  } else {
    info-label[☑实验报告　□实践报告]
  }

  v(2em)

  // 课程名称
  info-label[课程名称：] + info-value[#info.course-name]

  v(0.8em)

  // 实验名称
  info-label[实验名称：] + info-value[#info.experiment-name]

  v(0.8em)

  // 地点
  info-label[地点：] + info-value[#info.location]

  v(0.8em)

  // 专业班级　+　学号（同行）
  grid(
    columns: (1fr, 1fr),
    column-gutter: 0pt,
    align(center, info-label[专业班级：] + info-value[#info.class-name]),
    align(center, info-label[学号：] + info-value[#info.student-id]),
  )

  v(0.8em)

  // 学生姓名
  info-label[学生姓名：] + info-value[#info.student-name]

  v(0.8em)

  // 指导老师
  info-label[指导老师：] + info-value[#info.supervisor]

  v(3em)

  // 日期行（左对齐，不居中）
  align(left, {
    let date-content = if show-day {
      [#(info.year)年#(info.month)月#(info.day)日]
    } else {
      [#(info.year)年#(info.month)月]
    }
    info-value(date-content)
  })
}
