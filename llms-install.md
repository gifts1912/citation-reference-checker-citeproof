# Citation & Reference Checker · CiteProof

Citation and reference checker: look up every reference in Crossref, OpenAlex and Semantic Scholar, match DOI, title, authors and year, and flag retracted, missing or wrong references. Your manuscript is parsed locally.

## MCP configuration

```json
{
  "mcpServers": {
    "citeproof": {
      "command": "npx",
      "args": ["-y", "citation-reference-checker-citeproof-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
