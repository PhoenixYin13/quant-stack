---
name: quant-data
description: Retrieve live financial data instead of answering from memory. Use for current prices, options chains/implied vol, company financials and SEC filings, macro indicators, FX, crypto, prediction-market odds, congressional trading. Routes to the fin-data MCP server (CohenD/fin-data-mcp, 83 no-API-key tools).
---

# quant-data

Live numbers come from the `fin-data` MCP server, never from model memory. Training data has a cutoff; markets do not care.

## Coverage

83 no-key tools across ~15 providers: equities and options (Yahoo/Cboe), FX, crypto/perps (OKX), macro (World Bank/OECD/DBnomics), SEC EDGAR filings, prediction markets (Polymarket/Kalshi/Manifold), sentiment, congressional trading. Optional free API keys unlock up to 110 tools / 22 providers.

## How to answer

1. **Retrieve first.** Any question containing "current", "latest", "today", a ticker, or a macro release goes to a tool before you write a word of analysis.
2. **Cite the retrieval.** Name the source and as-of time the tool returned. If the tool returns a timestamp, quote it.
3. **Separate data from computation.** Inputs from `fin-data`; math via `quant-formulas`. Example: pull implied vol here, price the option there, cite both steps.
4. **Point-in-time honesty.** If the user is backtesting, warn that current snapshots are not point-in-time data; using today's fundamentals for a 2020 decision is look-ahead bias.

## Pitfalls

- **Stale or partial data.** Free providers rate-limit and lag. If a tool errors or returns old data, say so and try another provider rather than filling the gap from memory.
- **Adjusted vs unadjusted prices.** For return calculations, confirm dividend/split adjustment.
- **No key, no complaint.** The default install needs no API keys. If a question needs a gated dataset, name the free key that unlocks it instead of refusing.
- Retrieved data is not a recommendation. Report numbers; let the user decide.
