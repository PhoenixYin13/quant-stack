# quant-stack

**One command installs the whole quant toolbox for your AI agent.**

[English](README.md) | [简体中文](README.zh-CN.md)

![License: MIT](https://img.shields.io/badge/license-MIT-green)
![Components](https://img.shields.io/badge/components-12-blue)
![MCP tools](https://img.shields.io/badge/MCP%20tools-230%2B-blue)
![Formulas](https://img.shields.io/badge/tested%20formulas-50-blue)

```bash
git clone https://github.com/PhoenixYin13/quant-stack && cd quant-stack && bash install.sh
```

Your AI stops doing quant math in its head. It calls tested functions, pulls live data, checks whether your strategy's edge is real, and knows where the econophysics literature lives — because the whole stack is installed, configured, and wired into Claude Code, Cursor, or Codex in one go.

---

## The problem

Quant tooling for AI agents is scattered across twenty repositories. A formula library here, a data MCP server there, a skills pack somewhere else, a backtester with heavy dependencies, a resource map in a fourth place. Each has its own install command, its own config format, its own license. Nobody assembles them.

Meanwhile your AI, asked for an option price or a Kelly size, does the arithmetic in its head and guesses. Asked whether a backtest Sharpe means anything, it praises the number instead of deflating it. Asked about market microstructure research, it hallucinates citations.

quant-stack is the assembly layer: one installer, one skills router, twelve vetted open-source components, zero vendored code.

## What your AI can do after install

**1. Price and size with tested functions** *(formula core)*
> "Price a 1-year at-the-money call: spot 100, strike 100, rate 5%, vol 20%. Then its delta, and the Kelly size for a 55% win rate at even odds."

The agent calls the `qtmath` MCP tools instead of guessing: call **10.45**, delta **0.637**, Kelly fraction **0.10** — every number pinned by a unit test upstream. *(Documented upstream example.)*

**2. Tell you whether your edge is real** *(strategy check)*
> "Here are my strategy's daily returns. I tried about 20 variations before picking this one. Is the edge real?"

The agent runs `qtmath-check` with your trial count and reports the deflated Sharpe, how many years of data you'd need, max drawdown, and a plain-English verdict: *edge looks real*, *promising but unproven*, or *no evidence of edge*. *(Illustrative workflow; verdict depends on your data.)*

**3. Answer with live data, no API key** *(data layer)*
> "What's NVDA's latest reported revenue growth, and where is its options implied vol sitting versus history?"

The agent routes to the `fin-data` MCP tools (83 no-key tools across market, macro, filings, and prediction-market sources) and answers from retrieved numbers, not memory. *(Illustrative.)*

**4. Backtest and produce a tearsheet** *(optional tier)*
> "Backtest a 20/50-day SMA crossover on SPY from 2015 to 2025 with 5bp costs, then give me the full risk tearsheet."

The agent writes vectorbt code, runs it, and renders a QuantStats report: Sharpe, Sortino, max drawdown, VaR, monthly heatmap. *(Illustrative; requires `bash install.sh --full`.)*

## Architecture

```mermaid
flowchart TD
    A[You, in plain words] --> B[quant-stack skills router]
    B --> C[Formulas<br/>quant-trading-math MCP]
    B --> D[Data<br/>fin-data-mcp]
    B --> E[Research workflows<br/>finance-skills]
    B --> F[Backtest + Analytics<br/>vectorbt / QuantStats]
    B --> G[Allocation<br/>PyPortfolioOpt]
    B --> H[Econophysics knowledge<br/>awesome-quant-econophysics]
```

The router skill teaches your agent one rule first: **stop doing arithmetic in your head — call the tool.** Then it maps question types to components: pricing and risk math to `qtmath`, live numbers to `fin-data`, valuation and earnings workflows to finance-skills, strategy validation to `qtmath-check`, allocation to PyPortfolioOpt, and econophysics / agent-based-model / HFT-literature questions to the knowledge map.

## The stack

Star counts verified 2026-12-12.

| Layer | Component | Stars | What it does | License | Tier |
|---|---|---|---|---|---|
| Formulas | [51bodila/quant-trading-math](https://github.com/51bodila/quant-trading-math) | 3,567 | 50 formulas, 152 tested Python functions, ~150-tool MCP server, `qtmath-check` CLI | MIT | Core |
| Research workflows | [himself65/finance-skills](https://github.com/himself65/finance-skills) | 3,674 | Agent Skills for DCF/valuation, earnings, options payoff, data readers | MIT | Core |
| Data | [CohenD/fin-data-mcp](https://github.com/CohenD/fin-data-mcp) | 6 | 83 no-API-key MCP tools: market, macro, SEC filings, prediction markets | MIT | Core |
| Analytics | [ranaroussi/quantstats](https://github.com/ranaroussi/quantstats) | 8,006 | ~50 performance/risk metrics, HTML tearsheets, Monte Carlo | Apache-2.0 | Core |
| Allocation | [PyPortfolio/PyPortfolioOpt](https://github.com/PyPortfolio/PyPortfolioOpt) | 6,227 | Mean-variance, Black-Litterman, HRP, covariance shrinkage | MIT | Core |
| Econophysics knowledge | [PhoenixYin13/awesome-quant-econophysics](https://github.com/PhoenixYin13/awesome-quant-econophysics) | — | 237 bilingual entries: econophysics, agent-based models, HFT literature | — | Core |
| Crypto/DeFi skills | [agiprolabs/claude-trading-skills](https://github.com/agiprolabs/claude-trading-skills) | 626 | 68 Agent Skills: DeFi math, on-chain, microstructure, prediction markets | MIT | Optional |
| Backtesting | [polakowo/vectorbt](https://github.com/polakowo/vectorbt) | 10,129 | Vectorized backtesting at research scale, walk-forward robustness | Apache-2.0 + Commons Clause | Optional |
| Agent research | [TauricResearch/TradingAgents](https://github.com/TauricResearch/TradingAgents) | 126,130 | Multi-agent finance research terminal | Apache-2.0 | Reference |
| Data platform | [OpenBB](https://github.com/OpenBB-finance/OpenBB) | 76,292 | Heavyweight open data platform with MCP surface | Apache-2.0 | Reference |
| Resource map | [wilsonfreitas/awesome-quant](https://github.com/wilsonfreitas/awesome-quant) | 31,209 | The canonical awesome-quant list | — | Reference |
| Derivatives depth | [FinancePy-Org/FinancePy](https://github.com/FinancePy-Org/FinancePy) | 3,261 | Readable derivatives pricing/risk library | GPL-3.0 | Reference |

**License rule:** the installer only installs MIT / Apache-2.0 components by default. GPL, AGPL, LGPL, and hybrid-license projects are link-only references — never vendored, never default-installed. vectorbt (Apache-2.0 + Commons Clause) and claude-trading-skills sit behind `--full` so you opt in explicitly. Full audit in [docs/stack.md](docs/stack.md).

## Install

```bash
git clone https://github.com/PhoenixYin13/quant-stack
cd quant-stack
bash install.sh            # core stack
bash install.sh --full     # core + vectorbt + crypto/DeFi skills
bash install.sh --dry-run  # print every step, change nothing
```

Requirements: Python 3.10+, Node.js 18+ (for the data MCP and skills installer). macOS/Linux.

**Manual install** (if you prefer to wire it yourself):

```bash
pip install git+https://github.com/51bodila/quant-trading-math
pip install quantstats pyportfolioopt
npx skills add himself65/finance-skills
claude mcp add quant-math -- qtmath-mcp
claude mcp add fin-data -- npx -y github:CohenD/fin-data-mcp
cp -r skills/* ~/.claude/skills/
```

## The econophysics layer

Every other quant-for-AI collection covers the standard curriculum: Bayes, Black-Scholes, Kelly, GARCH. None of them covers econophysics — agent-based market models, order-book dynamics as statistical physics, HFT market-microstructure literature, the Santa Fe tradition.

quant-stack ships a dedicated `econophysics` skill backed by [awesome-quant-econophysics](https://github.com/PhoenixYin13/awesome-quant-econophysics), a 237-entry bilingual (English/中文） map of textbooks, seminal and frontier papers, datasets, and Chinese-language resources. Ask your agent *"what does the literature say about square-root price impact and order-book imbalance?"* and it routes to curated entry points instead of inventing citations.

## How it works

quant-stack contains no upstream code. The installer:

1. Checks for `python3` and `node`, and stops with a clear message if either is missing.
2. `pip install`s the core Python components (quant-trading-math, QuantStats, PyPortfolioOpt; vectorbt only with `--full`).
3. Installs finance-skills via `npx skills add` (and claude-trading-skills with `--full`).
4. Registers two MCP servers — `quant-math` (qtmath) and `fin-data` — with Claude Code via `claude mcp add` when the CLI is present; merges the same entries into `~/.cursor/mcp.json` when Cursor is present; prints a config snippet for Codex.
5. Copies the six quant-stack skills into `~/.claude/skills/` (and `~/.cursor/skills/` when present).

It is idempotent: re-running upgrades in place. It never clobbers existing config — JSON configs are merged key-by-key with a timestamped backup written first. `--dry-run` prints every command without executing. Every step echoes before it runs.

## Skills in this repo

| Skill | What it teaches your agent |
|---|---|
| `quant-stack` | The router: which component answers which question; never do arithmetic in your head |
| `quant-formulas` | Route pricing/risk/probability questions to qtmath tools with exact tool names |
| `strategy-check` | Run the deflated-Sharpe / `qtmath-check` workflow on user returns |
| `quant-data` | Route live-data questions to fin-data MCP tools; cite retrieved numbers |
| `backtest` | vectorbt workflow basics, cost modeling, QuantStats tearsheet handoff |
| `econophysics` | Route econophysics / agent-based / HFT-literature questions to the knowledge map |

## Disclaimer

Educational tooling, **not financial advice**. Nothing here places trades. Backtests lie, formulas assume, and a deflated Sharpe is a statistical check, not proof of edge. Test on paper first; your capital, your responsibility.

## Credits

quant-stack is an assembly of other people's excellent work. All credit for the components goes to their authors: [@51bodila](https://github.com/51bodila), [himself65](https://github.com/himself65), [CohenD](https://github.com/CohenD), [ranaroussi](https://github.com/ranaroussi), the PyPortfolioOpt contributors, [agiprolabs](https://github.com/agiprolabs), [polakowo](https://github.com/polakowo), and every project in the reference tier. If quant-stack helped you, star the upstreams too.

MIT © Phoenix Yin
