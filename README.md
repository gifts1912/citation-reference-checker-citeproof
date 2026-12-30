# Citation & Reference Checker · CiteProof

Citation and reference checker: look up every reference in Crossref, OpenAlex and Semantic Scholar, match DOI, title, authors and year, and flag retracted, missing or wrong references. Your manuscript is parsed locally.

![CiteProof Live UI Demo](https://www.zhiyuanv.com/gifs/demo-citeproof-en.gif)

## Features

- Extract every reference from Word, PDF, BibTeX or pasted text (GB/T 7714, APA, IEEE)
- Look each one up in Crossref first, then DataCite (arXiv), OpenAlex and Semantic Scholar
- Match DOI, title, first author, year and journal field by field
- Flag retracted papers using Crossref and Retraction Watch data
- Mark found, details differ, not found or retracted in a table and in Word comments
- Your manuscript is parsed on your computer; only reference details are searched

# 参考文献核查与虚假引用检查 · CiteProof

投稿、答辩、交付之前，把论文、学位论文或报告的参考文献逐条核验一遍：文献库里找得到吗，DOI、题名、作者、年份、期刊对不对，有没有已撤稿的论文，正文引用和参考文献表对不对得上。结论仅供参考，需人工复核。

![文献核查·CiteProof 真实界面演示](https://www.zhiyuanv.com/gifs/demo-citeproof-zh.gif)

## 能做什么

- **抽条目**：从 Word（.docx）、PDF（要有文字层）、BibTeX（.bib）或文本（.txt / .md / 直接粘贴）里找出参考文献表，逐条拆出题名、作者、年份、期刊、DOI。认得 GB/T 7714（[J][M][C] 等）、APA、IEEE、Nature、作者-年份制；双栏和三栏 PDF、Word 自动编号都能拼对；文献写在脚注或尾注里也能读；Zotero、Mendeley 插的引用直接用它们存在文档里的题名和 DOI。
- **逐条检索**：先按 DOI 和题名查 Crossref，查不到再查 DataCite（arXiv 预印本、数据集）、OpenAlex 和 Semantic Scholar；DOI 哪个库都没有时到 doi.org 查它有没有登记。只发参考文献条目本身。
- **分项比对**：DOI、题名（相似度）、第一作者、年份、期刊逐项比，给出“一致 / 接近 / 不符”。年份差一年、期刊用缩写、作者顺序不同只提示，不算错。
- **查撤稿**：读 Crossref 的撤稿标记（含 Retraction Watch 数据）和 OpenAlex 的撤稿标记，附撤稿日期和撤稿声明；有更正的也会提示。
- **结论**：每条标为 **已找到 / 元数据有出入 / 未检索到 / 已撤稿**；文献库连不上或限流时标“未核验”，可以稍后接着查。不判断文献是否伪造。
- **正文引用对照**：[3]、[2-5]、[ADG+20]、(Smith, 2020; Lee & Kim, 2021a,b)、张三（2020）对到参考文献表，列出“正文引了、表里没有”和“表里有、正文没引”。
- **输出**：.xlsx 核验表（逐条结论、分项比对、匹配到的记录、撤稿、正文对照、说明，写出后回读核对）；Word 文稿另存一份带批注的副本，在需要看的条目和对不上的正文引用处加批注，原文件不改。
- **规则拆不开、按整条原文也查不到的条目**：由你正在用的模型拆字段，CiteProof 核对每个字段都能在原条目里逐字找到（不许改写、补全）后再重查。
- **是否支撑原文（beta）**：取回被引文献的摘要，由模型判断摘要是否支撑正文那句话，并必须引用摘要原文；CiteProof 逐字核对引用，对不上的退回。摘要不代表全文，仅供参考。开放文献库没有摘要的引用句标“没有摘要，未判断”；你读全文或模型另查出版社页面得出的结论可以记进来（人工复核），导出时单独成列，写明复核人和依据来源，标明插件未核对，插件自己的结论不变。

**中文文献**：知网、万方、维普没有开放接口。OpenAlex 能查到一部分中文期刊论文；查不到的中文条目会标注“需人工到中文库复核”。图书、会议论文、学位论文、灰色文献在开放库里覆盖也不全，“未检索到”不等于不存在。

## 隐私

文稿在本机解析和生成；只把参考文献条目（题名、作者、年份、DOI）发到公开文献库检索。补字段时交给模型的是参考文献条目；判断是否支撑时交给模型的是正文引用句和公开摘要，其中的邮箱、电话、微信、QQ、证件号、银行账号和住址先换成〔邮箱1〕这样的代号。CiteProof 本身不调用任何模型。

请求 Crossref 时带产品的公开联系邮箱进入礼貌池（不用你的邮箱）。核验记录存在本机 `~/.citeproof/runs/`（最多 30 份），查询结果缓存在 `~/.citeproof/cache/`（30 天），重复核验不重复请求。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/citeproof.cjs install` 登记 MCP 服务，对模型说“帮我核查这篇论文的参考文献”。工具：`check_references`、`submit_reference_fields`、`export_citation_report`、`parse_references`、`get_support_batch`、`submit_support_verdicts`、`record_manual_review`、`record_entry_review`、`open_citeproof_panel` |
| DeepSeek Harness | 插件包 `dsh-citation-reference-checker-citeproof`：模型技能、右侧栏页面、`/citeproof file=<文稿>` 指令 |
| 本机页面 | `node ~/.citeproof/bin/citeproof.cjs serve --open`（安装后；没安装时在源码目录用 `node dist/bin/citeproof.cjs serve --open`）：从工作目录选文件、上传或粘贴列表，看逐条结论、按结论筛选，下载 xlsx 和批注版 Word；“看示例”用的是随包的虚构论文，不联网 |
| 命令行 | 见下 |

安装（`node dist/bin/citeproof.cjs install`）只把程序放进 `~/.citeproof/bin/`，不往 PATH 里放 `citeproof` 命令，所以命令行要写全：

```sh
node ~/.citeproof/bin/citeproof.cjs serve --open                     # 打开本机页面
node ~/.citeproof/bin/citeproof.cjs check --file 论文.docx --json    # 核验；长列表分批，没查完时提示接着查
node ~/.citeproof/bin/citeproof.cjs continue --run <编号> --json     # 接着查（也会重查上次“未核验”的）
node ~/.citeproof/bin/citeproof.cjs fields --run <编号> --entries fields.json   # 交模型拆好的字段（逐字核对后重查）
node ~/.citeproof/bin/citeproof.cjs export --run <编号>              # 写 论文-引用核验.xlsx 和 论文-引用核验.docx（放在原文件旁边）
node ~/.citeproof/bin/citeproof.cjs confirm --run <编号> --entry R03 --verdict correct --basis "出版社页面" --reviewer "导师"   # 人工确认（非 CiteProof 核对）
node ~/.citeproof/bin/citeproof.cjs support --run <编号> --json      # beta：引用句 + 被引摘要
node ~/.citeproof/bin/citeproof.cjs verify-support --run <编号> --verdicts v.json   # beta：交结论，逐字核对摘要引用
node ~/.citeproof/bin/citeproof.cjs parse --file refs.bib            # 只列条目，不联网
node ~/.citeproof/bin/citeproof.cjs demo                             # 用虚构示例跑一遍，不联网
```

想敲短命令可以自己加别名：`alias citeproof='node ~/.citeproof/bin/citeproof.cjs'`。

**人工确认**：核出“元数据有出入”“未检索到”的条目，你或导师核对原文后认定其实没问题（或确实有误）时，用 `confirm`（命令行）或 `record_entry_review`（MCP 工具）记下“人工确认无误 / 人工确认有误”、依据和复核人，再导出一次：核验表最后几列和批注版 Word 那条批注的第一行会显示人工确认，标明“非 CiteProof 核对”；CiteProof 自己的结论不变。不要手改导出的文件。

**免费和 Pro**：无需登录就能列条目、对照正文引用，不限次；每篇文稿免费核验前 10 条参考文献（改几条后重新核验、分几段交，都是同样的 10 条），不超过 10 条的文稿全程免费，含导出。第 11 条起的核验、超过 10 条的报告导出要 Pro（¥19.9 终身买断，海外 $5）：运行 `serve --open`，页面直接显示微信收款码，付款后立即开通，之后可以绑定邮箱，从没核验的地方接着查。页面、工具和命令行都写明还有几条没核验；没核验不代表没问题。以前有 Pro 时全部核完的结果仍可导出（`export --run <编号>`）。此前已买断的用户权益不变，永久有效。内置示例全程免费（虚构文稿和随包的文献库回答都在程序里，不联网），导出也能用。

补字段格式：`{"id":"R07","title":"…","authors":["…"],"year":2020,"venue":"…","doi":"…"}`；是否支撑格式：`{"id":"S001","verdict":"supports|partial|not_supported|cannot_tell","quotes":["摘要原文"],"note":"理由"}`。

可选设置 `~/.citeproof/config.json`：`{"openalexKey": "…", "s2Key": "…"}`（OpenAlex、Semantic Scholar 的免费密钥能提高每天的额度）。`CITEPROOF_OFFLINE=1` 只用本机缓存。

## 局限

- OpenAlex 没有密钥时同一网络每天的免费检索额度有限（约 100 次检索）；额度用完或被限流的条目标“未核验”，可以填免费密钥或第二天接着查。
- 条目拆分靠规则，格式很乱的参考文献表可能拆错条；请对照核验表里的“原文条目”一列。
- “是否支撑”只看摘要，不读全文。
- 不改写参考文献，不生成引用格式，不抓取知网等需要登录的数据库。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-citation-reference-checker-citeproof
```

### Claude Code, Codex and Cursor

```bash
npx -y citation-reference-checker-citeproof-mcp@latest install
```

The same program also runs as `citeproof mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/citeproof.html

```bash
citeproof --help
```

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Humanizer & Chinese Rewrite · PlainTone](https://github.com/gifts1912/ai-humanizer-chinese-rewrite-plaintone)** — 去AI味改写与文章润色 · PlainTone
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid
- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Thesis Defense PPT & Slides · DefenseDeck](https://github.com/gifts1912/thesis-defense-ppt-defensedeck)** — 论文答辩PPT与开题报告PPT · DefenseDeck
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Thesis Format & Word Template · ThesisFit](https://github.com/gifts1912/thesis-format-word-template-thesisfit)** — 毕业论文排版与论文格式调整 · ThesisFit
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Exam Paper Maker & Quiz Builder · ExamPress](https://github.com/gifts1912/exam-paper-quiz-builder-exampress)** — 试卷排版与题库组卷 · ExamPress
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[WeChat Markdown & Article Format · WeLayout](https://github.com/gifts1912/wechat-markdown-article-format-welayout)** — 公众号排版与Markdown转公众号 · WeLayout
- **[Content Repurpose & Cross-Post · CrossPost](https://github.com/gifts1912/multi-platform-content-repurpose-crosspost)** — 一稿多发与公众号转小红书 · CrossPost
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Image Viewer & GIF Player · PixPeek](https://github.com/gifts1912/image-photo-viewer-gif-player-psd-raw-pixpeek)** — 图片查看器与动图播放 · PixPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->
