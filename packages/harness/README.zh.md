# 参考文献核查与虚假引用检查 · CiteProof（`dsh-citation-reference-checker-citeproof`）

在 DeepSeek Harness 里逐条核验论文、学位论文、报告的参考文献：

- 模型技能：说"帮我核查这篇论文的参考文献"，模型用随包的命令行找出参考文献表（GB/T 7714、APA、IEEE、作者-年份、BibTeX），逐条先到 Crossref、再到 DataCite（arXiv 预印本）、OpenAlex 和 Semantic Scholar 检索，比对 DOI、题名、第一作者、年份、期刊，并查 Crossref（含 Retraction Watch 数据）的撤稿标记。每条标为已找到、元数据有出入、未检索到或已撤稿。
- 正文引用（[3]、(Smith, 2020)、张三（2020））和参考文献表对照：正文引了表里没有、表里有正文没引。
- 规则拆不开的条目由模型拆字段，插件核对每个字段都在原条目里再重查。
- beta：模型对照被引文献的摘要判断是否支撑正文的说法，必须引用摘要原文，插件逐字核对。
- 输出：xlsx 核验表；Word 文稿另存一份带批注的副本（原文件不改）。
- 右侧栏：打开文档时工具栏上有 CiteProof 按钮，右下角有"体验示例"；`/citeproof file=<文件>` 指令。

文稿在本机解析；只把参考文献条目（题名、作者、年份、DOI）发到公开文献库检索。开放文献库里查不到的中文文献需人工到知网、万方复核。结论仅供参考，需人工复核；CiteProof 不判断文献是否伪造。

官网：https://zhiyuanv.com/citeproof.html

点右侧栏的“+”，再点 **CiteProof** 卡片，不用先打开文件就能进来。
