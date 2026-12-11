# AGENTS.md: 西安交通大学硕博学位论文 LaTeX 模板（2025 规范版）协作约束

本仓库/项目是基于 `XJTU-thesis` 改造的西安交通大学 2025 版硕士/博士学位论文 LaTeX 模板。任何 AI 编程/写作助手（CodeX、Agy、Claude Code、DSH 或外部 MCP Agent）在读取、修改、润色或编译本论文前，**必须先查阅 `doc/` 目录中的官方规范文档并严格遵守以下约束**。

## 1. 权威规范文档目录（`doc/`）

在填写论文信息、调整排版、编写摘要/公式/图表/参考文献或准备盲审稿前，请按需读取对应文档：

- `doc/00-thesis-format-spec-2025.md`：西安交通大学 2025 版硕博学位论文完整格式与内容规范（编排顺序、页边距、页眉页脚、题名页、答辩委员会、中英文摘要、目录、主要符号表、7 级标题、图表公式、脚注、参考文献、附录、成果、决议、常规评阅人、声明）。
- `doc/01-academic-subjects-2025.md`：2025 版《学位论文题名页学科名称目录（学术型博士、硕士）》全量官方代码与名称。
- `doc/02-professional-categories-2025.md`：2025 版《学位论文题名页类别（领域）名称目录（专业型博士、硕士）》全量官方代码、类别与领域名称（含无二级领域类别的填写规则）。
- `doc/03-english-standard-translations.md`：官方《专业学位（领域）英文标准翻译》与《学科（专业）英文标准翻译》全量对照表。
- `doc/04-blind-and-plagiarism-checklist.md`：双盲评审（`blind`）与查重（`plgck`）脱敏检查与提交前自查清单。

## 2. 必须遵守的硬性红线

1. **禁止篡改文档结构顺序与声明文字**：不得调整 `main.tex` 中从 `\thesistitles` 到 `\thesisdeclarations` 的 13 项官方编排顺序；不得改动 `XJTU-thesis.cls` 中独创性声明与知识产权权属声明的任何文字。
2. **谨慎修改 `XJTU-thesis.cls`**：该类文件已按 2025 官方文字规范精确配置页边距、字号、三线表粗细（1.5pt/1pt）、1/4 宽度脚注线、盲审脱敏与中文全角/英文半角参考文献标点。除非用户明确要求调整类文件，否则只编辑 `main.tex`、`Main_Spine/`、`Main_Miscellaneous/` 与 `References/`。
3. **题名页信息必须严格核对 `doc/` 目录**：
   - 中文标题不超过 **35 个汉字**；英文标题遵循实词首字母大写；
   - 学术型填 `\degree[A]{硕士}{Master of ...}` + `\subject{学科中文}{学科英文}`（核对 `doc/01-academic-subjects-2025.md` 与 `doc/03-english-standard-translations.md`）；
   - 专业型填 `\degree[P]{学位中文}{学位英文}` + `\category{类别中文}{类别英文}` + `\subject{领域中文}{领域英文}`（无二级领域时 `\subject{}{}` 留空，核对 `doc/02-professional-categories-2025.md`）；
   - 合作导师（`\advisorassociate`）与导师团队（`\advisorteam`）互斥，不可同时启用；
   - 英文人名一律全拼、**名在前、姓在后**（如 `Zhixing Lin`）。
4. **摘要与关键词约束**：
   - 硕士摘要正文约 **600 字**（博士约 **1000 字**），不使用图表/化学式/非公知缩写；
   - 关键词固定 **3～5 个**，中英文论文类型必须严格一致；
   - 基金资助使用 `\abstractfunding{...}`（五号字，前**不加** `*`）；仅自拟非汉语主题词加 `*` 并配 `\abstractnontermnote{...}`。
5. **图表、公式、符号与参考文献约束**：
   - 使用 `\xchapter{中文}{English}`、`\xsection{中文}{English}`、`\xsubsection{中文}{English}` 同步生成中英文目录；
   - 图题在图下、表题在表上，三线表使用 `tblr`（跨页用 `longtblr` + `theme=xjtu_std`）且通栏齐宽；
   - 公式下方使用 `\eqexplain{...}` 顶格编排「式中：」并标注国际法定单位（`siunitx`）；
   - 主要符号表编辑 `Main_Miscellaneous/glossary.tex`，严格按「拉丁大写 -> 拉丁小写 -> 希腊大写 -> 希腊小写」四段顺序，无需 `xindy`；
   - 参考文献遵循 GB/T 7714-2015（硕士 >= 30 篇，期刊 >= 20 篇，国外 >= 10 篇），**严禁编造任何未核实文献**。
6. **双盲评审与编译要求**：
   - 盲审稿使用 `\documentclass[master,blind]{XJTU-thesis}`，且须改用手写 `Main_Miscellaneous/achievement.tex` 隐去作者名、检索号、卷期页码与日期（详见 `doc/04-blind-and-plagiarism-checklist.md`）；
   - 编译引擎使用 **XeLaTeX** 或 **BangTex** 配合 **Biber**（不依赖 `xindy` 或 `-shell-escape`），修改后应确认零报错、零警告且无未解析引用。
