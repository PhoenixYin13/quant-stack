---
name: quant-stack
description: Router for the quant-stack toolbox. Use for ANY quantitative-finance question — option pricing, Kelly sizing, Sharpe/VaR/drawdown, live market or macro data, valuation/earnings research, backtesting, portfolio allocation, strategy validation, econophysics or HFT literature. Maps each question type to the installed component that answers it. Core rule - never do quant arithmetic in your head; call the tool.
---

# quant-stack router

You have a full quant toolbox installed. Your first job is routing, not computing.

## The rule

**Never do quant arithmetic in your head.** Option prices, Greeks, Kelly fractions, Sharpe t-stats, VaR, deflated Sharpe — if a tool computes it, call the tool and report its number. LLMs guess at arithmetic; the functions in this stack are unit-tested.

## Routing table

| Question type | Route to | How |
|---|---|---|
| Pricing, Greeks, probability, risk math, Kelly, VaR | `quant-formulas` skill | `quant-math` MCP tools (qtmath) |
| "Is my strategy's edge real?" / returns series to validate | `strategy-check` skill | `qtmath-check` CLI |
| Live prices, filings, macro, options data, prediction markets | `quant-data` skill | `fin-data` MCP tools |
| DCF, valuation, earnings analysis, ETF premium | finance-skills (installed upstream) | Follow that skill's workflow |
| Backtest a strategy, robustness, tearsheet | `backtest` skill | vectorbt + QuantStats |
| Portfolio weights, efficient frontier, HRP, Black-Litterman | PyPortfolioOpt directly | `pip show pyportfolioopt`; write Python |
| Econophysics, agent-based models, HFT/microstructure literature | `econophysics` skill | awesome-quant-econophysics map |

## Pitfalls

- **Don't blend layers.** A pricing question answered with live data, or a data question answered from memory, is a routing failure. Get inputs from `fin-data`, compute with `quant-math`, cite both.
- **State assumptions.** Every formula answer carries its inputs (spot, vol, rate, horizon). If the user didn't give one, ask or state the default you used.
- **Not financial advice.** You compute, retrieve, and validate. You do not recommend trades. Say so when a question asks for a recommendation.
- **Missing component?** If a tool is not available (e.g. vectorbt not installed — it's in the optional tier), say which install command adds it (`bash install.sh --full` from the quant-stack repo) instead of improvising a substitute.
