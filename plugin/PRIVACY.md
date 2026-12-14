# Privacy policy: mcp-brazil-marketplaces (hosted server)

Last updated: 2026-12-14.

## What the server receives

- The arguments of each tool call: search text, filters, and listing URLs.
- If you configured them, your Mercado Livre **Client ID** and **Client Secret**, sent in request headers.

## What it does with them

- It forwards searches to the marketplace being queried (`olx.com.br`, `api.mercadolibre.com`, `zoom.com.br`). When OLX blocks a request, it also goes to `r.jina.ai`, a page-reading proxy.
- It uses your Mercado Livre keys only to get an app token from Mercado Livre for your own requests. The token stays in memory and is dropped when it expires or the server restarts. It is never used for anyone else.

## What it stores

- No accounts, no database, no keys on disk.
- Error logs may include the search text and a correlation ID. They never include headers or keys. Logs stay on the server and are rotated by size (at most 30 MB in total).

## Third parties

The marketplaces above and `r.jina.ai` receive requests from the server's IP address and apply their own policies. No data is sold or shared for any other purpose.

## Contact

Open an issue at <https://github.com/rodrigopg/mcp-brazil-marketplaces/issues>.
