# AGENTS.md: 西安交通大学硕博学位论文 LaTeX 模板（2025 规范版）协作约束

本仓库/项目是基于 `XJTU-thesis` 改造的西安交通大学 2025 版硕士/博士学位论文 LaTeX 模板。任何 AI 编程/写作助手（CodeX、Agy、Claude Code、DSH 或外部 MCP Agent）在读取、修改、润色或编译本论文前，**必须先查阅 `doc/` 目录中的官方规范文档并严格遵守以下约束**。

## 1. 权威规范文档目录（`doc/`）

在填写论文信息、调整排版、编写摘要/公式/图表/参考文献或准备盲审稿前，请按需读取对应文档：

- `doc/00-thesis-format-spec-2025.md`：西安交通大学 2025 版硕博学位论文完整格式与内容规范（编排顺序、页边距、页眉页脚、题名页、答辩委员会、中英文摘要、目录、主要符号表、7 级标题、图表公式、脚注、参考文献、附录、成果、决议、常规评阅人、声明）。
- `doc/01-academic-subjects-2025.md`：2025 版《学位论文题名页学科名称目录（学术型博士、硕士）》全量官方代码与名称。
- `doc/02-professional-categories-2025.md`：2025 版《学位论文题名页类别（领域）名称目录（专业型博士、硕士）》全量官方代码、类别与领域名称（含无二级领域类别的填写规则）。
- `doc/03-english-standard-translations.md`：官方《专业学位（领域）英文标准翻译》与《学科（专业）英文标准翻译》对照表。附件未覆盖的建议译名须向学院确认。
- `doc/04-blind-and-plagiarism-checklist.md`：双盲评审（`blind`）与查重（`plgck`）脱敏检查与提交前自查清单。

## 2. 必须遵守的硬性红线

1. **禁止篡改文档结构顺序与声明文字**：不得调整 `main.tex` 中从 `\thesistitles` 到 `\thesisdeclarations` 的 13 项官方编排顺序；不得改动 `XJTU-thesis.cls` 中独创性声明与知识产权权属声明的任何文字。
2. **谨慎修改 `XJTU-thesis.cls`**：该类文件已配置默认页边距、字号、三线表粗细（1.5pt/1pt）、1/4 宽度脚注线、盲审脱敏与中文全角/英文半角参考文献标点。除非用户明确要求调整类文件，否则只编辑 `main.tex`、`Main_Spine/`、`Main_Miscellaneous/` 与 `References/`。
3. **题名页信息必须严格核对 `doc/` 目录**：
   - 中文标题不超过 **35 个汉字**；英文标题遵循实词首字母大写；
   - 学术型填 `\degree[A]{硕士}{Master of ...}` + `\subject{学科中文}{学科英文}`（核对 `doc/01-academic-subjects-2025.md` 与 `doc/03-english-standard-translations.md`）；
   - 专业型填 `\degree[P]{学位中文}{学位英文}` + `\category{类别中文}{专业学位英文名}` + `\subject{领域中文}{领域英文}`（如 `\category{电子信息}{Master of Engineering}` + `\subject{计算机技术}{Computer Technology}`；无二级领域时 `\subject{}{}` 留空，核对 `doc/02-professional-categories-2025.md` 与 `doc/03-english-standard-translations.md`）；
   - 合作导师（`\advisorassociate`）与导师团队（`\advisorteam`）互斥，不可同时启用；
   - 英文人名一律全拼、**名在前、姓在后**（如 `Zhixing Lin`）。
4. **摘要与关键词约束**：
   - 硕士摘要正文约 **600 字**（博士约 **1000 字**），不使用图表/化学式/非公知缩写；
   - 关键词固定 **3～5 个**，中英文论文类型必须严格一致；
   - 基金资助使用 `\abstractfunding{...}`（五号字，前**不加** `*`）；仅自拟非汉语主题词加 `*` 并配 `\abstractnontermnote{...}`。
5. **图表、公式、符号与参考文献约束**：
   - 使用 `\xchapter{中文}{English}`、`\xsection{中文}{English}`、`\xsubsection{中文}{English}` 同步生成中英文目录；
   - 图题在图下、表题在表上，三线表**优先使用原生 `tabularx{\textwidth}` + `booktabs`（跨页长表用 `longtable` + `\xjtulongtableconthead` / `\xjtulongtablecontfoot`）**，通栏齐宽、顶底线 1.5pt、中线 1.0pt；仅当确实需要极复杂样式时再在 `main.tex` 按需加载 `tabularray`；
   - 公式下方使用 `\eqexplain{...}` 顶格编排「式中：」并标注国际法定单位（`siunitx`）；
   - 主要符号表编辑 `Main_Miscellaneous/glossary.tex`，严格按「拉丁大写 -> 拉丁小写 -> 希腊大写 -> 希腊小写」四段顺序，无需 `xindy`；
   - 参考文献遵循 GB/T 7714-2015。学术型硕士一般至少 30 篇，博士一般至少 80 篇，专业学位可参照执行。**严禁编造任何未核实文献**。
6. **双盲评审与编译要求**：
   - 盲审稿启用 `blind`。自动模式仅列出含篇名、刊名并明确标为 `pubstate={published}` 的期刊论文。手写模式只读 `Main_Miscellaneous/achievement_blind.tex`。两种模式均须核对内容与发表状态，详见 `doc/04-blind-and-plagiarism-checklist.md`。
   - 编译引擎使用 **XeLaTeX** 或 **BangTex** 配合 **Biber**（不依赖 `xindy` 或 `-shell-escape`），修改后应确认零报错、零警告且无未解析引用。

## 3. 编译性能与实际写作最佳实践（务必遵守）

为确保整篇论文在正文增长至 50~150 页后仍保持极速编译与秒级增量预览，编辑论文时请严格遵守以下性能约定：

1. **正式写作时关闭 `example` 选项**：清空示例章节开始撰写正式论文后，在 `main.tex` 的 `\documentclass[...]` 中注释或删除 `example`，避免定义示例演示宏。
2. **表格优先使用原生三线表，避免滥用 `tabularray` (`tblr`/`longtblr`)**：
   - `tabularray` 完全由 LaTeX3 宏展开实现，单张大表耗时比原生 `tabularx`+`booktabs`/`longtable` 慢 10~15 倍；
   - 普通三线表一律使用 `\begin{tabularx}{\textwidth}{...}` + `\toprule`/`\midrule`/`\bottomrule`（内置列类型 `Y` 居中、`L` 左对齐、`R` 右对齐）；
   - 跨页长表使用 `longtable` + `\xjtulongtableconthead{列数}{表头}` + `\xjtulongtablecontfoot{列数}`，严格满足「表 X-X（续）」和重复表头规范；
   - 仅当表格样式无法用 `tabularx`+`multirow` 表达时，再在 `main.tex` 按需 `\usepackage{tabularray}\UseTblrLibrary{booktabs}`。
3. **重型宏包按需加载，保持导言区精简**：
   - 模板核心默认不加载 `tikz`、`tcolorbox`、`tabularray`、`pdfpages`、`zhlipsum`、`blindtext`；
   - 严禁在导言区堆砌未使用的宏包；插图优先导出为矢量 PDF/PNG 并通过 `\includegraphics` 插入，避免在正文里用大量 TikZ/PGFPlots 现场重算绘图；若必须使用 TikZ/PGFPlots，建议外部化（导出独立 PDF）。
4. **保持 `\include` 分章组织以触发单章快编**：
   - 正文各章务必通过 `main.tex` 中的 `\include{Main_Spine/...}` 引入（不要改成 `\input`）；
   - 当使用 `\includeonly{Main_Spine/cX}`（或 TexBang 编辑器自动单章增量编译）时，模板会自动跳过封面、答辩委员会、摘要、目录、符号表、致谢、参考文献、附录、成果、决议、评阅人与声明，仅编译当前修改章节，实现亚秒/秒级预览；
   - 保持 `main.tex` 导言区稳定（不要频繁改动导言区），以便 BangTex 预编译格式（`.fmt`）缓存持续命中。
5. **保持 `.bib` 文献库清洁**：模板已自动在 Biber 阶段过滤 `abstract`/`file`/`annotation`/`review` 冗余字段；新增文献时仍建议避免贴入超长无关字段，且主文献（`References/reference.bib`）与个人成果（`References/achievement.bib`）分开维护，避免不必要的重复编号遍次。
