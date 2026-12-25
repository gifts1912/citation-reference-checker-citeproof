# Citation & Reference Checker · CiteProof (`dsh-citation-reference-checker-citeproof`)

Check the references of a paper, thesis or report inside DeepSeek Harness:

- Model skill: ask "check the references of this paper"; the model runs the bundled CLI, which finds the reference list (GB/T 7714, APA, IEEE, author-date, BibTeX), looks every entry up in Crossref, then DataCite (arXiv preprints), OpenAlex and Semantic Scholar, compares DOI, title, first author, year and journal, and checks Crossref / Retraction Watch for retractions. Each entry is marked found, details differ, not found or retracted.
- In-text citations ([3], (Smith, 2020)) are matched to the list: cited but not listed, listed but never cited.
- Entries the parser cannot split are split by the model; CiteProof checks every field against the raw entry before searching again.
- Beta: the model judges whether a cited abstract supports the citing sentence and must quote the abstract; CiteProof checks each quote word for word.
- Output: an .xlsx check table, and for Word files a copy with a comment on every entry that needs a look (the original is not changed).
- Right sidebar: a CiteProof button on open documents and a "Try Demo" pill; `/citeproof file=<path>` command.

Files are parsed on your computer; only the reference details (title, authors, year, DOI) are sent to the public libraries. Chinese entries not found in the open libraries need a manual check in CNKI / Wanfang. Results are a reference and need human review; CiteProof does not judge whether a reference is fabricated.

https://zhiyuanv.com/citeproof.html

To open it without a file, click “+” in the right sidebar and pick the **CiteProof** card.
