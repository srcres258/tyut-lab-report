#import "../../../../lib.typ": documentclass

#let (doc, cover) = documentclass(
  is-practice: false,
  show-day: false,
  info: (
    course-name: "大学物理实验",
    experiment-name: "基本电路测量",
    location: "实验室A301",
    class-name: "计算机2101",
    student-id: "20240001",
    student-name: "张三",
    supervisor: "李四",
    year: 2026,
    month: 5,
    day: 2,
  ),
)

#show: doc
#cover()
