# 太原理工大学实验/实践报告 Typst 模板

太原理工大学实验报告与实践报告的 Typst 模板。支持自动生成封面、目录与规范化排版的实验内容页，通过函数闭包模式集中配置、开箱即用。

## 使用方式

### 本地使用

推荐使用 VS Code + [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) 插件进行本地编辑与实时预览。

也可以直接通过 Typst CLI 编译：

```bash
typst compile report.typ
```

模板后续会上传 Typst Universe，届时可通过 Web App 在线使用。

### 导入模板

在报告源文件中通过以下方式导入：

```typst
#import "lib.typ": documentclass
```

## 配置说明

`documentclass()` 函数接收以下参数：

### `info` 字段

| 字段 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `university` | string | `"太原理工大学"` | 学校名称 |
| `course-name` | string | `"待填写"` | 课程名称 |
| `experiment-name` | string | `"待填写"` | 实验名称 |
| `location` | string | `"待填写"` | 实验地点 |
| `class-name` | string | `"待填写"` | 班级 |
| `student-id` | string | `"待填写"` | 学号 |
| `student-name` | string | `"待填写"` | 学生姓名 |
| `supervisor` | string | `"待填写"` | 指导教师 |
| `year` | integer | `2026` | 年份 |
| `month` | integer | `1` | 月份 |
| `day` | integer | `1` | 日期 |

除 `year` / `month` / `day` 为整数外，其余字段均为字符串。

### `is-practice` 参数

控制报告类型。默认为 `false`（实验报告），设为 `true` 时生成实践报告封面。

### `show-day` 参数

控制封面日期格式。默认为 `true`（显示年月日，格式为 `YYYY年M月D日`），设为 `false` 时仅显示年月（格式为 `YYYY年M月`）。

## 完整示例

```typst
#import "lib.typ": documentclass

#let (doc, cover, outline-page, experiment, content-area, reset-page-number) = documentclass(
  info: (
    course-name: "物理实验",
    experiment-name: "电路分析",
    location: "物理楼301",
    class-name: "电信2301",
    student-id: "2023120001",
    student-name: "张三",
    supervisor: "李四",
    year: 2026,
    month: 5,
    day: 3,
  ),
)

#show: doc

#cover()

#outline-page()

#reset-page-number

#show: content-area

#experiment(title: "实验一")[
  == 一. 实验目的
  掌握电路的基本分析方法。

  == 二. 实验原理
  基尔霍夫定律是电路分析的基础……
]
```

解构赋值中定义的变量均可按需使用，无需全部列出。

## 自定义字体

模板内置了宋体、黑体、楷体的多级 fallback 链，优先使用系统字体。如需替换默认字体，通过 `fonts:` 参数传入相应字体即可：

```typst
#let (doc, cover, ..) = documentclass(
  fonts: (
    宋体: ("Noto Serif CJK SC", "SimSun"),
    黑体: ("Noto Sans CJK SC", "SimHei"),
    楷体: ("Kaiti SC", "KaiTi"),
  ),
)
```

字体名称可通过 `typst fonts` 命令查询系统中已安装的字体列表。

## License

MIT

## 致谢

感谢 [modern-nju-thesis](https://github.com/nju-lug/modern-nju-thesis) 项目提供的架构参考与闭包配置模式启发。
