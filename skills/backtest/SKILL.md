---
name: backtest
description: Backtest trading strategies with vectorbt and report with QuantStats. Use when the user wants to test a strategy idea on historical data, run parameter sweeps, check robustness/walk-forward, or get a performance tearsheet. Requires the optional tier (bash install.sh --full). Always model costs and validate with strategy-check afterwards.
---

# backtest

Engine: vectorbt (vectorized, research-scale). Reporting: QuantStats tearsheet. Validation: hand the resulting returns to the `strategy-check` skill — a backtest without a deflated-Sharpe check is marketing.

## Workflow

1. **Data first.** Get OHLCV via `quant-data` tools or a file the user provides. Confirm adjustment (splits/dividends), timezone, and survivorship: testing today's index members on 2015 data is biased; say so.
2. **Write the strategy as signals.** Entries/exits as boolean Series; let vectorbt handle portfolio accounting. Keep the first version minimal — one idea, few parameters.
3. **Model costs.** Default to explicit fees + slippage (e.g. `fees=0.0005, slippage=0.0005` as a starting point, adjusted to the asset class). A frictionless backtest is a bug, not a result.
4. **Run and report.** Portfolio stats, then a QuantStats tearsheet from the returns series: Sharpe, Sortino, max drawdown, VaR, monthly heatmap.
5. **Robustness.** Parameter sweep around the chosen values (does the edge survive neighbors, or is it a spike?), then walk-forward if the user wants to go further.
6. **Validate.** Export daily returns, run `strategy-check` with an honest trial count (every parameter combo in the sweep counts).

## Pitfalls

- **Look-ahead:** signals computed on bar *t* must trade at *t+1* or later. Shift before simulating; check indicator warm-up NaNs.
- **Overfitting by sweep:** the best cell in a 1,000-combo grid is expected to look great by chance. Report the distribution, not just the winner, and feed the combo count to `strategy-check --trials`.
- **Costs scale with turnover.** High-frequency strategies die on spread and impact; square-root impact lives in `quant-formulas` Level 9.
- **vectorbt not installed?** It's optional-tier (heavy deps). Tell the user: `bash install.sh --full` from the quant-stack repo, or `pip install vectorbt`. Don't hand-roll a backtester as a silent substitute.
