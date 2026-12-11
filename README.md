# XJTU-thesis-2025：西安交通大学硕博学位论文 LaTeX 模板（2025 规范版）

[![License: LPPL-1.3c](https://img.shields.io/badge/License-LPPL%201.3c-blue.svg)](https://www.latex-project.org/lppl/)
[![Engine: XeLaTeX & BangTex](https://img.shields.io/badge/Engine-XeLaTeX%20%7C%20BangTex-orange.svg)](#快速编译)

本仓库基于 [obster-y/XJTU-thesis](https://github.com/obster-y/XJTU-thesis)（LPPL 1.3c）维护升级，全面对齐**西安交通大学研究生院 2025 更新版硕士/博士学位论文格式规范与官方学科/专业学位目录**，并在 **XeLaTeX** 与 **BangTex** 引擎下实现零报错、零警告编译，内置面向人类与 Coding Agent 的 `doc/` 规范文档库与 `AGENTS.md`。

---

## 相比 2021 版的 2025 核心升级

1. **完整适配 2025 附件 1 / 附件 2 学科与专业学位类别（领域）目录**：
   - 新增 `\category{中文类别}{英文类别}`，与 `\degree[A/P]{学位名称}{英文学位}` 和 `\subject{学科/领域}{英文}` 解耦；
   - 专业学位无二级领域（如金融、法律、会计、工商管理、翻译等）时，`\subject{}{}` 留空即自动省略空括号；英文题名页规范使用半角括号 `(...)`。
2. **零外部工具重建《主要符号表》**：
   - 移除对 `xindy` / `makeglossaries` 的外部二进制依赖，改用纯 LaTeX3 + `longtblr` 实现；
   - 严格按 **Ⅰ 拉丁大写 (A-Z) -> Ⅱ 拉丁小写 (a-z) -> Ⅲ 希腊大写 (Α-Ω) -> Ⅳ 希腊小写 (α-ω) -> Ⅴ 缩略词** 分段自动排序，正文统一左缩进 1 字符（`1em`），同时向下兼容 `\newglossaryentry` / `\newacronym`。
3. **双盲评审 (`blind`) 与查重 (`plgck`) 严格脱敏合规**：
   - `blind` 模式下，答辩委员会页自动隐藏答辩人、委员、答辩时间与答辩地点，并在标题下方居中输出官方规范提示 `（盲审论文以下内容不填写）`；
   - 非盲审答辩委员会页取消终稿不应印出的红色 `（注：主席）`（保留可选类参数 `chairnote` 供草稿核对）；
   - `blind` 模式下，常规评阅人名单页连同人数引导句整块隐去，严格仅保留页面标题；
   - `plgck` 模式下，中英文目录不再输出末尾的 `声明` / `Declarations`。
4. **摘要、脚注、图表、公式、参考文献、附录与声明页全面对齐官方 Word 规范**：
   - 新增 `\abstractfunding{...}`（五号 10.5pt 无 `*` 号资助脚注）与 `\abstractnontermnote{...}`（`*表示非汉语主题词`），彻底区分资助声明与自拟主题词说明；
   - 英文摘要默认对齐官方 Word 原文输出 `TYPE OF DISSERTATION:`，并提供 `\setengtypeofthesistitle{THESIS}` 供个别学院一键覆盖；
   - 正文脚注分隔线精确设为版面宽度的 1/4（`0.25\textwidth`），带圈编号跨平台矢量绘制且无 10 个上限；
   - 页边距精确对齐官方 Word（上 3.0cm、下 2.5cm、左右 2.6cm、页眉 2.0cm、页脚 1.75cm）；
   - 修正图表标题位置与间距，新增顶格公式说明宏 `\eqexplain{...}`；
   - 参考文献遵循 GB/T 7714-2015，**中文条目自动全角标点、英文条目自动半角标点**；
   - 附录统一宋体小节标题与 `图 附录A-1` / `表 附录A-1` / `（附录A-1）` 编号；
   - 声明页采用 `\thispagestyle{empty}` 去除顶部多余页眉与页码，统一两项独创性声明的列表缩进。
5. **跨平台零警告编译（Windows / macOS / Linux / Overleaf / TexBang）**：
   - 移除 `ifplatform`（不再需要 `-shell-escape`），通过纯 TeX `\IfFontExistsTF` 自动探测宋体、黑体、楷体、仿宋、Times New Roman / XITS 与 XITS Math，修复 Linux 下缺失 `\kaiti` 与大小写路径问题（`Materials/VI/xjtu.pdf`、`Codes/PSO.m`）。
6. **内置 `doc/` Markdown 规范库与 `AGENTS.md` / `CLAUDE.md`**：
   - 将官方格式细则、学术型 44 博 / 49 硕学科目录、专业型 45 博 / 87 硕类别（领域）目录、英文标准翻译表与盲审/查重清单整理为纯 Markdown 文档放入 `doc/`，帮助作者与 Coding Agent（CodeX / Agy / Claude Code / DSH 等）随时查阅并严格守规。

---

## 目录结构

```text
.
├── AGENTS.md                   # Coding Agent 写作与格式红线指引
├── CLAUDE.md                   # 引用 @AGENTS.md
├── XJTU-thesis.cls             # 核心文档类（2025 规范版）
├── main.tex                    # 论文主入口文件
├── doc/                        # 2025 官方规范与标准目录 Markdown 文档库
│   ├── 00-thesis-format-spec-2025.md
│   ├── 01-academic-subjects-2025.md
│   ├── 02-professional-categories-2025.md
│   ├── 03-english-standard-translations.md
│   └── 04-blind-and-plagiarism-checklist.md
├── Main_Miscellaneous/         # 摘要、主要符号表、致谢、附录、成果、决议
├── Main_Spine/                 # 正文章节（c1.tex ~ c6.tex）
├── References/                 # 参考文献与研究成果 .bib 数据库
├── Figures/                    # 论文插图目录
├── Codes/                      # 源码清单目录
├── Materials/                  # 校徽矢量图（VI/xjtu.pdf）等素材
└── main_beamer.tex             # 西交答辩 Beamer 幻灯片模板
```

---

## 快速配置（`main.tex`）

### 学术型硕士（默认）

```latex
\documentclass[master]{XJTU-thesis}
\degree[A]{硕士}{Master of Engineering}
\subject{计算机科学与技术}{Computer Science and Technology}
```

### 专业型硕士（含二级领域）

```latex
\documentclass[master]{XJTU-thesis}
\degree[P]{工程硕士}{Master of Engineering}
\category{电子信息}{Electronic Information}
\subject{计算机技术}{Computer Technology}
```

### 专业型硕士（无二级领域，自动不显示空括号）

```latex
\documentclass[master]{XJTU-thesis}
\degree[P]{金融硕士}{Master of Finance}
\category{金融}{Master of Finance}
\subject{}{}
```

### 双盲评审 / 查重 / 英文正文模式

```latex
\documentclass[master,blind]{XJTU-thesis}    % 双盲评审版
\documentclass[master,plgck]{XJTU-thesis}    % 查重送检版
\documentclass[master,english]{XJTU-thesis}  % 英文正文版
```

---

## 快速编译

需安装 **TeX Live 2023 及以上版本**（或直接在 [TexBang](https://github.com/BangBangLab/TexBang) 中选用「研究生毕设模板 (XJTU)」并一键编译）。

### 使用 XeLaTeX + Biber

```bash
xelatex -interaction=nonstopmode main.tex
biber main
xelatex -interaction=nonstopmode main.tex
xelatex -interaction=nonstopmode main.tex
```

### 使用 BangTex + Biber

```bash
bangtex -interaction=nonstopmode main.tex
biber main
bangtex -interaction=nonstopmode main.tex
bangtex -interaction=nonstopmode main.tex
```

---

## 许可协议与致谢

- 本模板遵循 **LaTeX Project Public License (LPPL) 1.3c**（详见 [LICENSE](LICENSE)）。
- 衷心感谢上游项目 [obster-y/XJTU-thesis](https://github.com/obster-y/XJTU-thesis) 及其贡献者奠定的坚实基础。
