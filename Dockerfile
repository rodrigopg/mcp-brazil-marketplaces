FROM python:3.12-slim
WORKDIR /app
COPY pyproject.toml README.md LICENSE ./
COPY mcp_brazil_marketplaces ./mcp_brazil_marketplaces
RUN pip install --no-cache-dir .
ENV MCP_BR_TRANSPORT=streamable-http MCP_BR_PORT=8000
USER nobody
EXPOSE 8000
CMD ["mcp-brazil-marketplaces"]
