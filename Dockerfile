FROM node:24-alpine

WORKDIR /app

RUN npm install -g citation-reference-checker-citeproof-mcp@latest

ENTRYPOINT ["citeproof", "mcp"]
