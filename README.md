# XJTU-thesis-2025：西安交通大学硕士、博士学位论文 LaTeX 模板（2025 最新规范版）

**Xi'an Jiaotong University (XJTU) Master & Doctoral Thesis / Dissertation LaTeX Template (2025 Updated Standard)**

[![License: LPPL-1.3c](https://img.shields.io/badge/License-LPPL%201.3c-blue.svg)](LICENSE)
[![TeX Live](https://img.shields.io/badge/TeX%20Live-%E2%89%A5%202023-green.svg)](#编译方式)
[![Engine](https://img.shields.io/badge/Engine-XeLaTeX%20%7C%20BangTex-orange.svg)](#编译方式)
[![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux%20%7C%20Overleaf%20%7C%20TexBang-informational.svg)](#跨平台与在线使用)
[![AI Agent Ready](https://img.shields.io/badge/AI%20Agent-AGENTS.md%20%2B%20doc%2F-purple.svg)](#内置-doc-规范库与-ai-agent-写作约束)

> **适用对象**：西安交通大学（XJTU）学术型硕士、专业型硕士、学术型博士、专业型博士研究生学位论文（含中/英文正文、双盲评审版、查重送检版，以及西交答辩 Beamer 幻灯片模板）。
>
> **维护说明**：原版 [obster-y/XJTU-thesis](https://github.com/obster-y/XJTU-thesis) 已停止跟进 2025 年学校最新修订。本仓库在遵循 **LPPL 1.3c** 开源协议并保留原作者著作权的基础上，对照**西安交通大学研究生院 2025 更新版硕士/博士学位论文模板、编排顺序、答辩委员会页范例、附件 1/附件 2 学科与专业学位类别（领域）目录及官方英文标准翻译**完成了全面升级，并在 **XeLaTeX** 与 **BangTex** 双引擎下通过全部 7 种模式的**零报错、零警告**验证。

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
- [编译性能与零警告验证](#编译性能与零警告验证)
- [常见问题 FAQ](#常见问题-faq)
- [开源协议与致谢](#开源协议与致谢)

---

## 核心特性与 2025 规范升级清单

相比 2021 旧版模板，**XJTU-thesis-2025** 完成了以下 16 项规范对齐与工程修复：

| 类别 | 升级与修复内容 |
| :--- | :--- |
| **2025 学科与专业学位目录** | 新增 `\category{中文类别}{英文类别}`，将专业学位类别与 `\degree`、`\subject` 解耦，完整适配 2025 附件 1（44 博 / 49 硕学术学科）与附件 2（45 博 / 87 硕专业类别/领域）。无二级领域的专业学位（如金融、会计、法律、MBA、翻译等）留空 `\subject{}{}` 即自动省略括号；英文题名页统一使用半角括号 `(...)`。 |
| **中英文题名页细节** | 修复 Linux 大小写敏感路径（`Materials/VI/xjtu.pdf`、`Codes/PSO.m`）；统一中文标签紧凑排版（`学位申请人：XXX`、`指导教师：XXX教授`、`2026年06月`）；修复英文日期双空格与无合作导师时的多余空白；补全 2025 合作导师第三类认定说明（交叉培养项目认定的合作导师）。 |
| **答辩委员会页合规** | 严格对齐官方《答辩委员会页范例.pdf》：终稿默认取消旧版红色 `（注：主席）` 印字（保留可选类参数 `chairnote` 供草稿核对）；双盲评审模式（`blind`）自动隐去答辩人、委员名单、答辩时间与答辩地点，并在标题下方居中输出 `（盲审论文以下内容不填写）`。 |
| **主要符号表零外部依赖** | 彻底移除对 `xindy` / `makeglossaries` 的依赖（解决 Linux、Overleaf 与沙箱下主要符号表空白问题），改用纯 LaTeX3 排序 + 轻量 `longtable` 渲染；正文严格**左缩进 1 字符（`1em`）**，按 **Ⅰ 拉丁大写 (A-Z) -> Ⅱ 拉丁小写 (a-z) -> Ⅲ 希腊大写 (Α-Ω) -> Ⅳ 希腊小写 (α-ω) -> Ⅴ 缩略词** 分段自动排序，并向下兼容 `\newglossaryentry` / `\newacronym`。 |
| **中英文摘要规范** | 新增 `\abstractfunding{...}`（五号 10.5pt、无 `*` 号）与 `\abstractnontermnote{...}`（`*表示非汉语主题词`），严格区分基金资助声明与自拟主题词标注；英文摘要默认对齐 2021/2025 官方 Word 模板原文 `TYPE OF DISSERTATION:`，并提供 `\setengtypeofthesistitle{THESIS}` 供个别学院一键切换。 |
| **盲审与查重严格脱敏** | `blind` 模式下，常规评阅人名单连同「本学位论文共接受 X 位专家评阅……名单如下：」引导句整块隐去，严格仅保留标题；`plgck` 查重模式下，中英文目录不再输出末尾的 `声明` / `Declarations`。 |
| **页面版心、目录与声明页** | 精确对齐官方 Word 页边距（上 3.0cm、下 2.5cm、左右 2.6cm、页眉 2.0cm、页脚 1.75cm）；加宽目录章号缩进至 `1.6em` 防止第 10 章及以上碰撞；移除答辩决议页突变的 1.5 倍行距；声明页采用 `\thispagestyle{empty}` 消除多余顶部页眉与页码，统一两项独创性声明列表缩进并删除多余空白。 |
| **图表、公式、脚注与附录** | 修正旧版写反的图表标题位置参数与负间距，设置浮动体与公式上下约 0.5 行间距，新增顶格「式中：」说明宏 `\eqexplain{...}`；正文脚注分隔线精确设为版面宽度的 **1/4（`0.25\textwidth`）**，1～10 号采用原生带圈字形、11 号及以上自动矢量绘制（无上限）；附录恢复宋体小节标题并统一编号为 `图 附录A-1` / `表 附录A-1` / `（附录A-1）`。 |
| **GB/T 7714-2015 参考文献** | 配合 `biblatex-gb7714-2015` + `biber` 自动区分语种：**中文条目全角标点（`，．：［J］（）`、`，等`），英文条目半角标点（`, . : [J] ()`、`et al.`）**，消除中文条目标题双句号与孤立行首句号。 |
| **跨平台零警告极速编译** | 移除 `ifplatform` 与 15+ 冗余/示范级重包，核心默认仅加载轻量必需宏包（原生 `tabularx`+`booktabs`/`longtable` 较 `tabularray` 快 10~14 倍，示例框收敛至可选 `example` 选项，自动过滤 `.bbl` 冗余大字段并消除 `logreq` 引发的多余第 4 遍编译），配合 `\includeonly` 自动跳过前后置页，冷启动全量编译降至 **10~12s**（旧版 37~42s），在 TexBang + BangTex 导言区缓存下交互快编仅 **0.72~1.96s**。 |

---

## 内置 `doc/` 规范库与 AI Agent 写作约束

本模板在根目录内置了结构化 Markdown 规范文档库与 Agent 指引文件：

- [`AGENTS.md`](AGENTS.md) 与 [`CLAUDE.md`](CLAUDE.md)（引用 `@AGENTS.md`）：当你使用 **TexBang**、**Claude Code**、**CodeX**、**Antigravity (Agy)**、**DSH**、**Cursor** 或其他 AI Coding Agent 辅助撰写、润色、核查学位论文时，Agent 会自动读取并遵守西安交通大学 2025 格式红线，避免破坏页面顺序、误改 `XJTU-thesis.cls` 或编造错误的学科英文译名。
- `doc/` 规范文档目录（人类作者也可直接查阅检索）：
  - [`doc/00-thesis-format-spec-2025.md`](doc/00-thesis-format-spec-2025.md)：2025 硕博学位论文完整格式与内容规范（13 部分编排顺序、字体字号、摘要、目录、符号表、7 级标题、图表公式、脚注、参考文献数量与格式、附录、成果、决议、评阅人、声明）。
  - [`doc/01-academic-subjects-2025.md`](doc/01-academic-subjects-2025.md)：《附件 1：学位论文题名页学科名称目录》（学术型博士 44 项 + 学术型硕士 49 项，含代码与名称）。
  - [`doc/02-professional-categories-2025.md`](doc/02-professional-categories-2025.md)：《附件 2：学位论文题名页类别（领域）名称目录》（专业型博士 45 项 + 专业型硕士 87 项，含无二级领域类别说明）。
  - [`doc/03-english-standard-translations.md`](doc/03-english-standard-translations.md)：官方《学科（专业）英文标准翻译》与《专业学位（领域）英文标准翻译》完整对照速查表。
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
├── Main_Spine/                 # 正文章节示例与使用说明（c1.tex ~ c6.tex）
├── References/                 # 参考文献（reference.bib）与研究成果（achievement.bib）
├── Figures/                    # 论文插图目录
├── Codes/                      # 源码清单目录（PSO.m 示例）
├── Materials/                  # 校徽校名矢量图（VI/xjtu.pdf）与工具脚本
├── main_beamer.tex             # 西安交通大学答辩 Beamer 幻灯片模板
└── beamer*xjtubeamer.sty       # Beamer 主题样式文件
```

---

## 快速开始与配置示例

打开 [`main.tex`](main.tex)，对照 `doc/` 中的官方目录修改基本信息即可。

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
\documentclass[master,english]{XJTU-thesis}  % 英文正文版
```

若所在学院要求硕士英文摘要底部的论文类型标签写作 `TYPE OF THESIS:` 而非官方 Word 模板原文 `TYPE OF DISSERTATION:`，在导言区取消一行注释即可：

```latex
\setengtypeofthesistitle{THESIS}
```

### 7. 常用写作宏速查

- **摘要首页基金资助脚注**（五号、无 `*` 号）：
  ```latex
  \abstractfunding{本研究得到国家自然科学基金（编号：62000000）资助。}
  ```
- **自拟非汉语主题词页脚说明**（仅在关键词右上角标注 `$^*$` 时使用）：
  ```latex
  \abstractnontermnote{*表示非汉语主题词}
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
- **Overleaf**：将本仓库打包为 `.zip` 上传至 Overleaf，在左上角 **Menu -> Compiler** 选择 **`XeLaTeX`**、**TeX Live version** 选择 **2023 或更高版本**，点击 Recompile 即可零警告编译。
- **VS Code (LaTeX Workshop)**：在配置中将默认 recipe 设为 `xelatex -> biber -> xelatex -> xelatex` 或 `latexmk (-xelatex)` 即可。
- **字体自动适配**：
  - Windows：自动使用系统原生 `SimSun`、`SimHei`、`KaiTi`、`FangSong`、`Times New Roman`；
  - macOS：自动使用系统原生 `Songti SC`、`STHeiti`、`STKaiti`、`STFangsong`、`Times New Roman`；
  - Linux / Overleaf / 容器：自动使用 TeX Live 内置 `FandolSong`、`FandolHei`、`FandolKai`、`FandolFang`、`XITS` 与 `XITS Math`。

---

## 编译性能与零警告验证

**测试环境基本信息**：
- **操作系统**：Ubuntu 24.04.4 LTS（Linux x86_64）
- **处理器（CPU）**：AMD EPYC 7763 64-Core Processor
- **CPU 主频**：基础主频 2.45 GHz，最高睿频 3.53 GHz（`lscpu` 实测 `CPU max MHz: 3530.49`；TeX 排版为单线程负载）
- **TeX 环境**：TeX Live 2023（`XeLaTeX` / `BangTex 0.1.0` + `Biber 2.19`）

在上述环境下，我们对完整 49 页示例论文（`example` 开启）与真实正式写作论文（关闭 `example`，含 6 章中文正文、18 个公式、18 张原生三线表与完整前后置页，共 33 页）进行了全流程实测，全部 8 种模式均达到 **0 Error / 0 Warning / 0 Overfull**：

| 编译引擎与场景 | 优化前 2021/初版模板（`latexmk` 4 遍） | 49 页完整示例冷全量（`latexmk` 3 遍+Biber） | 33 页正式论文冷全量（关闭 `example`） | 交互快编（全文 / 单章 `\includeonly`） | 编译错误 / 警告 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **XeLaTeX**（命令行） | 42.49s | **12.36s**（3.44x） | **10.96s** | ~3.6s / ~2.6s | **0 Error / 0 Warning** |
| **BangTex**（命令行） | 37.81s | **11.22s**（3.37x） | **10.01s** | ~3.4s / ~2.4s | **0 Error / 0 Warning** |
| **TexBang + BangTex**（含导言区 `.fmt` 缓存与沙箱） | - | **11.61s**（首编含后台预热 1.96s） | **10.36s**（首编含后台预热 1.95s） | 49p：**1.93s** / **0.87s**<br>33p：**1.54s** / **0.72s** | **0 Error / 0 Warning** |

> 正式撰写论文时，请在 `main.tex` 中注释 `example` 选项，优先使用模板内置的 `tabularx` + `booktabs`（三线表）与 `longtable` + `\xjtulongtableconthead`（跨页续表），并保持正文按章 `\include{Main_Spine/...}` 组织；详见 [`AGENTS.md`](AGENTS.md) 第 3 节。

已自动化校验并逐页视觉验收的 7 种编译模式：
1. `master` 学术型硕士
2. `master` 专业型硕士（含二级领域）
3. `master` 专业型硕士（无二级领域，验证无空括号 + `\setengtypeofthesistitle{THESIS}` 覆盖）
4. `doctor` 学术型博士（含合作导师）
5. `master,blind` 双盲评审模式（验证全文零个人/导师/委员/时间/地点/评阅人数泄露）
6. `master,plgck` 查重送检模式（验证目录无声明、正文外冗余页全部省略）
7. `master,english` 英文正文模式

---

## 常见问题 FAQ

**Q1：为什么我不需要运行 `makeglossaries` 或安装 `xindy` 就能显示《主要符号表》？**  
本模板已用纯 LaTeX3 排序 + `longtable` 重写了主要符号表，彻底消除了对 Perl/`xindy` 的外部依赖，在 Overleaf、Windows、Linux 和 TexBang 下直接编译即可生成严格四段排序的符号表。

**Q2：双盲评审（`blind`）还需要注意什么？**  
开启 `blind` 后，题名页、答辩委员会页、致谢、答辩决议与常规评阅人页均会自动脱敏。但如果你保留了「攻读学位期间取得的研究成果」页，请务必改为手动模式（使用 `\thesisachivements` 并编辑 `Main_Miscellaneous/achievement.tex`），按 [`doc/04-blind-and-plagiarism-checklist.md`](doc/04-blind-and-plagiarism-checklist.md) 隐去作者/导师姓名、检索号、卷期页码、专利号和日期。

**Q3：正文写作时想加快单次编译预览速度怎么办？**  
可以在 `main.tex` 中取消 `\includeonly{Main_Spine/c1}` 的注释，仅编译当前正在修改的章节；或使用 [BangTex](https://github.com/BangBangLab/TexBang) 引擎进一步提速。

**Q4：如何在参考文献中正确区分中英文标点？**  
无需手动改标点！只要在 `References/reference.bib` 中按常规 BibTeX 格式填写，模板会通过 `biblatex-gb7714-2015` 自动识别中英文条目，中文条目输出全角标点与 `，等`，英文条目输出半角标点与 `et al.`。请注意不要在纯英文论文条目中混入中文作者名。

---

## 开源协议与致谢

- 本项目遵循 **LaTeX Project Public License (LPPL) 1.3c** 开源协议，详见 [`LICENSE`](LICENSE)。
- 衷心感谢上游项目 [obster-y/XJTU-thesis](https://github.com/obster-y/XJTU-thesis) 及其全体贡献者为西安交通大学研究生 LaTeX 论文生态奠定的坚实基础。
- 若本模板对你的毕业论文写作有所帮助，欢迎点亮 **Star**，也欢迎提交 Issue / PR 共同完善 2025 及后续年度规范！
