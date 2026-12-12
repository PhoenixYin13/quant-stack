# The quant-stack components

How the stack was chosen, what each component does, and the license audit that
decides what the installer may touch. Star counts and licenses verified
2026-12-12 by reading each repo's GitHub page.

## Design principles

1. **Orchestrate, never vendor.** quant-stack contains no upstream code. The
   installer installs upstreams from their own repos; skills route questions to
   them. Upstream fixes flow to users without a quant-stack release.
2. **One component per layer.** Duplication is the failure mode of aggregation
   repos: Sharpe/Kelly/VaR reimplemented five times, three competing data
   MCPs. Each layer below has exactly one default.
3. **License decides the tier.** Default install = MIT / Apache-2.0 only.
   GPL/AGPL/LGPL/hybrid = link-only reference. Anything with extra terms
   (Commons Clause) or heavy dependencies = optional tier behind `--full`.
4. **Agent-native first.** A component the agent can call (MCP tool, skill,
   CLI) beats a library the agent must wrap.

## Core tier (default install)

### Formulas — 51bodila/quant-trading-math (3,567★, MIT)
50 formulas across 10 levels, 152 tested Python functions, ~150-tool MCP
server (`qtmath-mcp`), `qtmath-check` CLI for deflated-Sharpe strategy
validation, interview questions. Install: `pip install git+https://github.com/51bodila/quant-trading-math`.
The formula core and the strategy-check workflow both come from here.

### Research workflows — himself65/finance-skills (3,674★, MIT)
Agent Skills monorepo: DCF/valuation, earnings, ETF premium, options payoff,
correlation/liquidity, plus data/social readers. Install: `npx skills add himself65/finance-skills`.
Broadest adopted skills layer; complements the formula core (workflows vs math).

### Data — CohenD/fin-data-mcp (6★, MIT)
83 no-API-key MCP tools across ~15 providers (Yahoo/Cboe, FX, OKX,
World Bank/OECD/DBnomics, SEC EDGAR, Polymarket/Kalshi/Manifold, sentiment,
congressional trading); up to 110 tools with optional free keys.
Chosen over alternatives for the no-key default (see below). Small adoption is
the known risk; the interface is read-only structured JSON, so swapping the
data layer later is cheap.

### Analytics — ranaroussi/quantstats (8,006★, Apache-2.0)
~50 performance/risk metrics, HTML tearsheets, Monte Carlo bust/goal analysis.
Formula overlap with quant-trading-math is high; the value is reporting and the
return-series workflow. Install: `pip install quantstats`.

### Allocation — PyPortfolio/PyPortfolioOpt (6,227★, MIT)
Mean-variance/efficient frontier, Black-Litterman, HRP, covariance shrinkage,
discrete allocation. Turns Level 3/4/8 formulas into allocation workflows.
Install: `pip install pyportfolioopt`.

### Econophysics knowledge — PhoenixYin13/awesome-quant-econophysics (237 entries)
Bilingual （中英） map: econophysics, agent-based models, HFT/microstructure
literature, textbooks, frontier papers, datasets, Chinese resources. Linked,
not installed; the `econophysics` skill routes to it. This is the layer no
competing collection has.

## Optional tier (`--full`)

### Backtesting — polakowo/vectorbt (10,129★, Apache-2.0 + Commons Clause)
Vectorized backtesting at research scale, walk-forward robustness, QuantStats
integration. Optional because dependencies are heavy (Numba/Rust) and the
Commons Clause adds a non-compete term users should opt into knowingly.
Install: `pip install vectorbt`.

### Crypto/DeFi skills — agiprolabs/claude-trading-skills (626★, MIT)
68 Agent Skills: DeFi LP math/impermanent loss/MEV, Solana/on-chain,
microstructure/market making, prediction markets, tax/compliance. Optional
because the audience is crypto-first; equity-focused users don't need it.
Install: `npx skills add agiprolabs/claude-trading-skills`.

## Reference tier (README only, never installed)

| Component | Stars | Why reference-only |
|---|---|---|
| TauricResearch/TradingAgents | 126,130 | Full agent-research terminal; a destination, not a component. Needs LLM API key. |
| OpenBB | 76,292 | Heavyweight data platform; the upgrade path if fin-data-mcp outgrows its role. |
| wilsonfreitas/awesome-quant | 31,209 | The incumbent resource map; quant-stack differentiates via econophysics + bilingual + executable stack. |
| FinancePy-Org/FinancePy | 3,261 | Derivatives depth beyond the 50 formulas, but GPL-3.0 — link only. |

## Alternatives considered, not default

| Candidate | Stars | License | Why not default |
|---|---|---|---|
| danchev/openmarkets | 7 | AGPL-3.0 | 125 typed data tools with profiles, but AGPL and minimal adoption. |
| mphinance/momentum-mcp | 37 | Apache-2.0 | 101 trading-analysis tools, but manual multi-step install and some features need TraderDaddy/TradingView credentials. |
| tickerdb/tickerdb-mcp | 5 | MIT | Point-in-time data discipline is genuinely valuable; freemium gating and tiny adoption keep it out of the default. |
| lballabio/QuantLib | 7,894 | BSD-3-Clause | Far deeper than 50 formulas and far heavier (C++). The professional end; wrong default for an agent toolbox. |
| goldmansachs/gs-quant | 14,696 | Apache-2.0 | Institutional; API needs Goldman client credentials. |
| je-suis-tm/quant-trading | 11,452 | Apache-2.0 | Educational strategy scripts, no package, frictionless-backtest assumptions. |
| kernc/backtesting.py | 9,392 | AGPL-3.0 | Good engine; AGPL. vectorbt covers the layer. |
| microsoft/qlib | 51,008 | MIT | AI quant platform; much heavier than an integration repo wants as a core dependency. |
| nautechsystems/nautilus_trader | 32,218 | LGPL-3.0 | Production backtest-to-live engine; LGPL and out of scope (quant-stack does not place trades). |
| hsliuping/TradingAgents-CN | 33,283 | Hybrid (Apache core + proprietary app) | Chinese A-share counterpart to TradingAgents; hybrid license and MongoDB/Redis stack make it a reference, not a component. |

## License audit summary

| Tier | Rule | Components |
|---|---|---|
| Core | MIT / Apache-2.0, pip/npx installable, no credentials | quant-trading-math (MIT), finance-skills (MIT), fin-data-mcp (MIT), QuantStats (Apache-2.0), PyPortfolioOpt (MIT) |
| Optional | Extra terms or heavy deps; explicit opt-in | vectorbt (Apache-2.0 + Commons Clause), claude-trading-skills (MIT, niche audience) |
| Reference | GPL/AGPL/LGPL/hybrid, heavyweight, or a destination product | FinancePy (GPL-3.0), TradingAgents, OpenBB, awesome-quant |

Known duplication, accepted deliberately: Sharpe/Sortino/Kelly/VaR exist in
both quant-trading-math and QuantStats (computation vs reporting), and DCF/
options/correlation appear in both finance-skills and claude-trading-skills
(equity workflows vs crypto workflows). The router skill picks one per
question type so the agent never has to choose between duplicates.
