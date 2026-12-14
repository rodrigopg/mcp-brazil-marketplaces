# mcp-brazil-marketplaces

Search public listings on Brazilian marketplaces from Claude:

- **OLX Brasil**: search, listing details, and batch check of whether listings are still active.
- **Mercado Livre**: search and item details through the official API, using **your own app keys**.
- **Zoom / Buscapé**: offers per store (Magalu, Amazon, Casas Bahia...) for a product.

This plugin connects to a hosted MCP server. Nothing runs on your computer.

## Setup

OLX and Zoom/Buscapé work right after install.

Mercado Livre requires an app of your own:

1. Create an app at <https://developers.mercadolivre.com.br/> (Minhas aplicações).
2. Run this, then enter the app's **Client ID** and **Client Secret**:

   ```bash
   claude plugin configure mcp-brazil-marketplaces
   ```

Without keys, the Mercado Livre tools answer `requer_token` with these steps. The other tools still work.

## Tools

| Tool | What it does |
|---|---|
| `olx_buscar_anuncios` | Search OLX by text, state, category, price and order |
| `olx_detalhe_anuncio` | Full details of one OLX listing |
| `olx_verificar_anuncios` | Check whether OLX listings are still active |
| `ml_buscar_anuncios` | Search Mercado Livre (official API) |
| `ml_detalhe_anuncio` | Mercado Livre item details, seller and description |
| `agregador_buscar_ofertas` | Offers per store from Zoom/Buscapé |

## Privacy

See [PRIVACY.md](PRIVACY.md).

## Source and self-hosting

Server code, issues, and the local version published on PyPI: <https://github.com/rodrigopg/mcp-brazil-marketplaces>
