#import "../../../../lib.typ": documentclass

#let (doc, cover, outline-page, experiment, content-area, reset-page-number) = documentclass(
  info: (
    course-name: "单实验",
    experiment-name: "测试",
    location: "实验室",
    class-name: "班级",
    student-id: "001",
    student-name: "测试",
    supervisor: "导师",
  ),
)

#show: doc
#cover()
#outline-page()
#reset-page-number
#show: content-area
#experiment(title: "单实验")[
  == 一. 目的
  测试目的
]
