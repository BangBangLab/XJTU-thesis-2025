# XJTU-thesis-2025：西安交通大学硕士、博士学位论文 LaTeX 模板（2025 最新规范版）

**Xi'an Jiaotong University (XJTU) Master & Doctoral Thesis / Dissertation LaTeX Template (2025 Updated Standard)**

[![License: LPPL-1.3c](https://img.shields.io/badge/License-LPPL%201.3c-blue.svg)](LICENSE)
[![TeX Live](https://img.shields.io/badge/TeX%20Live-%E2%89%A5%202023-green.svg)](#编译方式)
[![Engine](https://img.shields.io/badge/Engine-XeLaTeX%20%7C%20BangTex-orange.svg)](#编译方式)
[![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux%20%7C%20Overleaf%20%7C%20TexBang-informational.svg)](#跨平台与在线使用)
[![AI Agent Ready](https://img.shields.io/badge/AI%20Agent-AGENTS.md%20%2B%20doc%2F-purple.svg)](#内置-doc-规范库与-ai-agent-写作约束)

> **适用对象**：西安交通大学（XJTU）学术型硕士、专业型硕士、学术型博士、专业型博士研究生学位论文（含中/英文正文、双盲评审版、查重送检版，以及西交答辩 Beamer 幻灯片模板）。
>
> **维护说明** 本项目基于 [obster-y/XJTU-thesis](https://github.com/obster-y/XJTU-thesis)，
> 对照西安交通大学研究生院 2025 更新版模板和附件维护，遵循 LPPL 1.3c。
> 排版要求以学校发布的文字说明为准。装订封面另行准备，PDF 从题名页开始。
> 摘要中的数据、资助信息、研究成果和文献为排版示例，提交前请全部核实或替换。

---

## 目录

- [核心特性与 2025 规范升级清单](#核心特性与-2025-规范升级清单)
- [内置 doc 规范库与 AI Agent 写作约束](#内置-doc-规范库与-ai-agent-写作约束)
- [仓库目录结构](#仓库目录结构)
- [快速开始与配置示例](#快速开始与配置示例)
  - [1. 学术型硕士（默认）](#1-学术型硕士默认)
  - [2. 专业型硕士（含二级领域）](#2-专业型硕士含二级领域)
  - [3. 专业型硕士（无二级领域）](#3-专业型硕士无二级领域)
  - [4. 学术型 / 专业型博士](#4-学术型--专业型博士)
  - [5. 合作导师与导师团队](#5-合作导师与导师团队)
  - [6. 双盲评审、查重与英文正文模式](#6-双盲评审查重与英文正文模式)
  - [7. 常用写作宏速查](#7-常用写作宏速查)
- [编译方式](#编译方式)
- [跨平台与在线使用](#跨平台与在线使用)
- [编译性能与验证](#编译性能与验证)
- [常见问题 FAQ](#常见问题-faq)
- [开源协议与致谢](#开源协议与致谢)

---

## 核心特性与 2025 规范升级清单

下表列出模板支持的主要功能和使用条件。

| 类别 | 升级与修复内容 |
| :--- | :--- |
| **2025 学科与专业学位目录** | 新增 `\category{中文类别}{英文类别}`，将专业学位类别与 `\degree`、`\subject` 解耦，完整适配 2025 附件 1（44 博 / 49 硕学术学科）与附件 2（30 博 / 79 硕专业类别/领域）。无二级领域的专业学位（如金融、会计、法律、MBA、翻译等）留空 `\subject{}{}` 即自动省略括号；英文题名页统一使用半角括号 `(...)`。 |
| **中英文题名页细节** | 修复 Linux 大小写敏感路径（`Materials/VI/xjtu.pdf`、`Codes/PSO.m`）；统一中文标签紧凑排版（`学位申请人：XXX`、`指导教师：XXX教授`、`2026年06月`）；修复英文日期双空格与无合作导师时的多余空白；补全 2025 合作导师第三类认定说明（交叉培养项目认定的合作导师）。 |
| **答辩委员会页合规** | 严格对齐官方《答辩委员会页范例.pdf》：终稿默认取消旧版红色 `（注：主席）` 印字（保留可选类参数 `chairnote` 供草稿核对）；双盲评审模式（`blind`）自动隐去答辩人、委员名单、答辩时间与答辩地点，并在标题下方居中输出 `（盲审论文以下内容不填写）`。 |
| **主要符号表零外部依赖** | 彻底移除对 `xindy` / `makeglossaries` 的依赖（解决 Linux、Overleaf 与沙箱下主要符号表空白问题），改用纯 LaTeX3 排序 + 轻量 `longtable` 渲染；正文严格**左缩进 1 字符（`1em`）**，按 **Ⅰ 拉丁大写 (A-Z) -> Ⅱ 拉丁小写 (a-z) -> Ⅲ 希腊大写 (Α-Ω) -> Ⅳ 希腊小写 (α-ω) -> Ⅴ 缩略词** 分段自动排序，并向下兼容 `\newglossaryentry` / `\newacronym`。 |
| **中英文摘要规范** | 新增 `\abstractfunding{...}`（五号 10.5pt、无 `*` 号）与 `\abstractnontermnote{...}`（`*表示非汉语主题词`），严格区分基金资助声明与自拟主题词标注；英文摘要默认对齐 2021/2025 官方 Word 模板原文 `TYPE OF DISSERTATION:`，并提供 `\setengtypeofthesistitle{THESIS}` 供个别学院一键切换。 |
| **盲审与查重** | `blind` 模式下，常规评阅人名单连同「本学位论文共接受 X 位专家评阅……名单如下：」引导句整块隐去，仅保留标题。盲审成果页仅列已发表期刊论文的篇名和刊名。`plgck` 查重模式下，中英文目录不再输出末尾的 `声明` / `Declarations`。 |
| **页面版心、目录与声明页** | 模板默认页边距（上 3.0cm、下 2.5cm、左右 2.6cm、页眉 2.0cm、页脚 1.75cm）；加宽目录章号缩进至 `1.6em` 防止第 10 章及以上碰撞；移除答辩决议页突变的 1.5 倍行距；声明页采用 `\thispagestyle{empty}` 消除多余顶部页眉与页码，统一两项独创性声明列表缩进并删除多余空白。 |
| **图表、公式、脚注与附录** | 修正旧版写反的图表标题位置参数与负间距，将文中浮动体、页顶和页底浮动体、长表及长短公式与正文的间距设为正文基线间距的 1/2，新增顶格「式中：」说明宏 `\eqexplain{...}`；正文脚注分隔线精确设为版面宽度的 **1/4（`0.25\textwidth`）**，1～10 号采用原生带圈字形、11 号及以上自动矢量绘制（无上限）；附录恢复宋体小节标题并统一编号为 `图 附录A-1` / `表 附录A-1` / `（附录A-1）`。 |
| **GB/T 7714-2015 参考文献** | 配合 `biblatex-gb7714-2015` + `biber` 自动区分语种：**中文条目全角标点（`，．：［J］（）`、`，等`），英文条目半角标点（`, . : [J] ()`、`et al.`）**，消除中文条目标题双句号与孤立行首句号。 |
| **编译效率** | 原生 `tabularx`、`booktabs` 和 `longtable` 支持三线表和续表。`example` 选项按需启用教学示例。正式写作可用 `\includeonly` 只编译选定章节，跳过前后置部分。 |

---

## 内置 `doc/` 规范库与 AI Agent 写作约束

本模板在根目录内置了结构化 Markdown 规范文档库与 Agent 指引文件：

- [`AGENTS.md`](AGENTS.md) 与 [`CLAUDE.md`](CLAUDE.md)（引用 `@AGENTS.md`）：当你使用 **TexBang**、**Claude Code**、**CodeX**、**Antigravity (Agy)**、**DSH**、**Cursor** 或其他 AI Coding Agent 辅助撰写、润色、核查学位论文时，Agent 会自动读取并遵守西安交通大学 2025 格式红线，避免破坏页面顺序、误改 `XJTU-thesis.cls` 或编造错误的学科英文译名。
- `doc/` 规范文档目录（人类作者也可直接查阅检索）：
  - [`doc/00-thesis-format-spec-2025.md`](doc/00-thesis-format-spec-2025.md)：2025 硕博学位论文格式要求与模板默认值（装订封面及其后 13 部分的编排顺序、字体字号、摘要、目录、符号表、7 级标题、图表公式、脚注、参考文献数量与格式、附录、成果、决议、评阅人、声明）。
  - [`doc/01-academic-subjects-2025.md`](doc/01-academic-subjects-2025.md)：《附件 1：学位论文题名页学科名称目录》（学术型博士 44 项 + 学术型硕士 49 项，含代码与名称）。
  - [`doc/02-professional-categories-2025.md`](doc/02-professional-categories-2025.md)：《附件 2：学位论文题名页类别（领域）名称目录》（专业型博士 30 项 + 专业型硕士 79 项，含无二级领域类别说明）。
  - [`doc/03-english-standard-translations.md`](doc/03-english-standard-translations.md)：官方《学科（专业）英文标准翻译》与《专业学位（领域）英文标准翻译》对照速查表，未覆盖的新领域另列建议译法。
  - [`doc/04-blind-and-plagiarism-checklist.md`](doc/04-blind-and-plagiarism-checklist.md)：双盲评审（`blind`）、查重送检（`plgck`）与终稿提交前逐项自查清单。

---

## 仓库目录结构

```text
XJTU-thesis-2025/
├── AGENTS.md                   # AI Coding Agent 写作规范入口
├── CLAUDE.md                   # 引用 @AGENTS.md
├── XJTU-thesis.cls             # 西交硕博学位论文核心文档类（2025 版）
├── main.tex                    # 论文主入口文件（按官方 13 部分严格编排）
├── doc/                        # 2025 官方规范、学科/类别目录与英文翻译 Markdown 文档库
│   ├── 00-thesis-format-spec-2025.md
│   ├── 01-academic-subjects-2025.md
│   ├── 02-professional-categories-2025.md
│   ├── 03-english-standard-translations.md
│   └── 04-blind-and-plagiarism-checklist.md
├── Main_Miscellaneous/         # 中英文摘要、主要符号表、致谢、附录、成果、答辩决议
├── Main_Spine/                 # 正文章节示例与使用说明（c1.tex 至 c6.tex）
├── References/                 # 参考文献（reference.bib）与研究成果（achievement.bib）
├── Figures/                    # 论文插图目录
├── Codes/                      # 源码清单目录（PSO.m 示例）
├── Materials/                  # 校徽校名矢量图（VI/xjtu.pdf）与工具脚本
├── main_beamer.tex             # 西安交通大学答辩 Beamer 幻灯片模板
└── beamer*xjtubeamer.sty       # Beamer 主题样式文件
```

---

## 快速开始与配置示例

打开 [`main.tex`](main.tex)，对照 `doc/` 中的学科、类别与领域目录修改基本信息。
中文标题超过 35 个直接输入的常用汉字时，模板会给出警告。含宏、特殊字符的标题请人工核对。
示例正文最后一章为“结论与展望”。请依据本人研究重写各章和中英文摘要。

### 1. 学术型硕士（默认）

```latex
\documentclass[master]{XJTU-thesis}
\degree[A]{硕士}{Master of Engineering}
\subject{计算机科学与技术}{Computer Science and Technology}
```

### 2. 专业型硕士（含二级领域）

```latex
\documentclass[master]{XJTU-thesis}
\degree[P]{工程硕士}{Master of Engineering}
\category{电子信息}{Master of Engineering}
\subject{计算机技术}{Computer Technology}
```

渲染结果：中文题名页显示 `类别（领域）：电子信息（计算机技术）`，英文题名页显示 `Master of Engineering (Computer Technology)`（严格对齐官方专业学位题名页范例）。

### 3. 专业型硕士（无二级领域）

适用于金融、法律、会计、工商管理、翻译、公共管理等无二级领域的专业学位类别：

```latex
\documentclass[master]{XJTU-thesis}
\degree[P]{金融硕士}{Master of Finance}
\category{金融}{Master of Finance}
\subject{}{}
```

渲染结果：中文题名页显示 `类别（领域）：金融`（自动不输出空括号），英文题名页显示 `Master of Finance`。

### 4. 学术型 / 专业型博士

```latex
% 学术型博士
\documentclass[doctor]{XJTU-thesis}
\degree[A]{博士}{Doctor of Philosophy}
\subject{计算机科学与技术}{Computer Science and Technology}

% 专业型博士
\documentclass[doctor]{XJTU-thesis}
\degree[P]{工程博士}{Doctor of Engineering}
\category{电子信息}{Doctor of Engineering}
\subject{计算机技术}{Computer Technology}
```

### 5. 合作导师与导师团队

二者按学校规定只能选择其一（若同时填写则优先显示合作导师）：

```latex
\advisor{白秀秀}{副教授}{Xiuxiu Bai}{Associate Prof.}
% \advisorassociate{陈尘}{副教授}{Chen Chen}{Associate Prof.}
% \advisorteam{智能计算导师团队}{Intelligent Computing Supervisor Team}
```

### 6. 双盲评审、查重与英文正文模式

```latex
\documentclass[master,blind]{XJTU-thesis}    % 双盲评审版（自动脱敏人名/时间/地点/致谢/决议/评阅人）
\documentclass[master,plgck]{XJTU-thesis}    % 查重送检版（仅输出摘要至附录，不含题名页/声明）
\documentclass[master,english]{XJTU-thesis}  % 英文正文版，前后置部分的中英文编排保持不变
```

**旧项目升级时请检查研究成果。** `blind` 可以和 `english` 同时使用。

- 默认的 `\thesisachivements[auto]` 在盲审时筛选成果。请在
  [`References/achievement.bib`](References/achievement.bib) 中给已发表的
  `@article` 添加 `pubstate = {published},`，并填写 `title` 和 `journal`
  或 `journaltitle`。未明确标记为已发表的论文、专著、会议论文等不会进入盲审成果页。
  终稿继续输出完整成果。
- 手写 `\thesisachivements` 时，终稿读取 `Main_Miscellaneous/achievement.tex`，
  盲审只读取 [`Main_Miscellaneous/achievement_blind.tex`](Main_Miscellaneous/achievement_blind.tex)。
  请单独替换该文件中的篇名和刊名。文件缺失时盲审成果页会留空并发出警告。
- 英文模式在正文使用英文标题和页眉，附录及其他前后置部分按原有语种排版。
  模板保留中英文两套目录，作者需要自行撰写英文正文。

若所在学院要求硕士英文摘要底部的论文类型标签写作 `TYPE OF THESIS:` 而非官方 Word 模板原文 `TYPE OF DISSERTATION:`，在导言区取消一行注释即可：

```latex
\setengtypeofthesistitle{THESIS}
```

### 7. 常用写作宏速查

- **摘要首页基金资助脚注**（五号、无 `*` 号）：
  ```latex
  \abstractfunding{本研究得到国家自然科学基金（编号：62000000）资助。}
  ```
- **自拟非汉语主题词页脚说明**（在中文摘要内、关键词命令前声明，说明会跟随关键词所在页）：
  ```latex
  \abstractnontermnote{*表示非汉语主题词}
  \chinesekeywordstype{有限元方法；误差估计；自拟词$^*$}{理论研究}
  ```
- **主要符号表条目**（`Main_Miscellaneous/glossary.tex`，自动按 `1->2->3->4->5` 组及字母/希腊字母顺序排序）：
  ```latex
  \addsymbol[1]{$D$}{管道内径/\si{\milli\meter}}         % 1: 拉丁大写
  \addsymbol[2]{$q$}{灌水器流量/\si{\liter\per\hour}}     % 2: 拉丁小写
  \addsymbol[3]{$\Omega$}{计算求解域}                     % 3: 希腊大写
  \addsymbol[4]{$\rho$}{流体密度/\si{\kilogram\per\cubic\meter}} % 4: 希腊小写
  \newacronym[description=有限元方法]{fem}{FEM}{Finite Element Method} % 5: 缩略词
  ```
- **公式下方「式中：」顶格说明**：
  ```latex
  \eqexplain{$e^{\max}_\text{dis}$ 为最大放电功率；$a_t$ 为 $t$ 时刻动作变量。}
  ```

---

## 编译方式

本模板需要 **TeX Live 2023 及以上版本**（使用 **XeLaTeX** 或 **BangTex** 配合 **Biber**，无需 `xindy` 或 `-shell-escape`）。

### 命令行：XeLaTeX + Biber

```bash
xelatex -interaction=nonstopmode main.tex
biber main
xelatex -interaction=nonstopmode main.tex
xelatex -interaction=nonstopmode main.tex
```

### 命令行：BangTex + Biber（更快）

```bash
bangtex -interaction=nonstopmode main.tex
biber main
bangtex -interaction=nonstopmode main.tex
bangtex -interaction=nonstopmode main.tex
```

### 命令行：latexmk 一键编译

```bash
latexmk -xelatex -interaction=nonstopmode main.tex
```

---

## 跨平台与在线使用

- **TexBang**：在 [BangBangLab/TexBang](https://github.com/BangBangLab/TexBang) 中直接选用「研究生毕设模板 (XJTU 2025)」，开箱即享 XeLaTeX / BangTex 双引擎预览与内置 AI Agent 规范自动遵循。
- **Overleaf**：将本仓库打包为 `.zip` 上传至 Overleaf，在左上角 **Menu -> Compiler** 选择 **`XeLaTeX`**、**TeX Live version** 选择 **2023 或更高版本**，点击 Recompile 编译。
- **VS Code (LaTeX Workshop)**：在配置中将默认 recipe 设为 `xelatex -> biber -> xelatex -> xelatex` 或 `latexmk (-xelatex)` 即可。
- **字体自动适配**：
  - Windows：自动使用系统原生 `SimSun`、`SimHei`、`KaiTi`、`FangSong`、`Times New Roman`；
  - macOS：自动使用系统原生 `Songti SC`、`STHeiti`、`STKaiti`、`STFangsong`、`Times New Roman`；
  - Linux / Overleaf / 容器：自动使用 TeX Live 内置 `FandolSong`、`FandolHei`、`FandolKai`、`FandolFang`、`XITS` 与 `XITS Math`。

---

## 编译性能与验证

完整示例使用 `latexmk`、Biber 和 XeLaTeX 或 BangTex，在 Linux 上生成 49 页 PDF。
从干净目录编译需要 3 遍排版和 1 遍 Biber。论文篇幅、交叉引用、字体和机器负载会影响实际耗时。

在同一台 AMD EPYC 7763 主机上，使用 TeX Live 2023 和 Biber 2.19，
对 `2e36e99` 与本次修订的示例各交替编译 9 次。下表是命令行平均耗时（秒），
箭头左侧为修订前，右侧为修订后。复编使用已有辅助文件，单章选择 `Main_Spine/c1`。

| 引擎 | 全文冷编译 | 全文单遍复编 | 单章单遍预览 |
| --- | ---: | ---: | ---: |
| XeLaTeX | 13.28 → 12.94 | 4.12 → 4.05 | 3.05 → 2.96 |
| BangTex | 13.08 → 12.94 | 4.00 → 3.91 | 2.91 → 2.81 |

耗时差异较小。BangTex 冷编译中位数为 12.81 → 12.96 秒。
保持旧示例内容不变、仅更换文档类时，另 5 组对照中 BangTex 冷编译中位数为 12.12 → 11.91 秒。
以上数据仅反映测试主机上的耗时，不包含 TexBang 的导言区缓存。

本次验证覆盖学术型硕士、专业型硕士（有领域和无领域）、学术型博士、专业型博士、
双盲、查重、英文正文，以及英文与盲审组合。检查最终排版日志、PDF 书签和目录链接，
同时核对了跨页关键词脚注、成果信息、符号排序和表格字号。

维护者可在仓库根目录运行以下回归测试。测试使用 Python 3.10 及以上版本和 PyMuPDF，
所有编译都在临时目录中完成。

```bash
python3 tests/check_template.py
python3 tests/check_template.py --engine bangtex
```

正式写作时，先替换依赖 `example` 的示例章节，再关闭该选项。正文按章使用 `\include`，
可用 `\includeonly{Main_Spine/c1}` 预览单章。提交前请恢复全文编译。

---

## 常见问题 FAQ

**Q1：为什么我不需要运行 `makeglossaries` 或安装 `xindy` 就能显示《主要符号表》？**  
本模板已用纯 LaTeX3 排序 + `longtable` 重写了主要符号表，彻底消除了对 Perl/`xindy` 的外部依赖，在 Overleaf、Windows、Linux 和 TexBang 下直接编译即可生成严格四段排序的符号表。

**Q2：双盲评审（`blind`）还需要注意什么？**  
请按[盲审自查清单](doc/04-blind-and-plagiarism-checklist.md)核对发表状态、篇名、刊名、
手写内容、正文自引、图片、基金编号和 PDF 元数据。若日志提示 `Empty biblist`，
请检查是否有符合条件且标记为已发表的成果。模板不会改写作者输入的自由文本。

**Q3：正文写作时想加快单次编译预览速度怎么办？**  
可以在 `main.tex` 中取消 `\includeonly{Main_Spine/c1}` 的注释，仅编译当前正在修改的章节；或使用 [BangTex](https://github.com/BangBangLab/TexBang) 引擎进一步提速。

**Q4：如何在参考文献中正确区分中英文标点？**  
在 `References/reference.bib` 中按常规 BibTeX 格式填写，模板会通过 `biblatex-gb7714-2015` 自动识别中英文条目，中文条目输出全角标点与 `，等`，英文条目输出半角标点与 `et al.`。请注意不要在纯英文论文条目中混入中文作者名。

---

## 开源协议与致谢

- 本项目遵循 **LaTeX Project Public License (LPPL) 1.3c** 开源协议，详见 [`LICENSE`](LICENSE)。
- 衷心感谢上游项目 [obster-y/XJTU-thesis](https://github.com/obster-y/XJTU-thesis) 及其全体贡献者为西安交通大学研究生 LaTeX 论文生态奠定的坚实基础。
- 若本模板对你的毕业论文写作有所帮助，欢迎点亮 **Star**，也欢迎提交 Issue / PR 共同完善 2025 及后续年度规范！
