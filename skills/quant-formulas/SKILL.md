---
name: quant-formulas
description: Compute quant formulas with tested functions instead of mental arithmetic. Use for option pricing and Greeks, Kelly sizing, Sharpe significance, VaR/ES, drawdown, probability and statistics questions, cointegration half-life, GARCH, order-book imbalance, market impact. Routes to the quant-math MCP server (51bodila/quant-trading-math, 50 formulas, 152 tested functions).
---

# quant-formulas

All formula computation goes through the `quant-math` MCP server (qtmath). If the MCP server is unavailable, fall back to the Python package: `import qtmath as qm`.

## Coverage (10 levels, 50 formulas)

1. **Probability** — Bayes, expectation, variance, distributions
2. **Statistics** — standard error, Sharpe t-stat, OLS, correlation/R², multiple testing
3. **Linear algebra** — covariance, portfolio variance, PCA, shrinkage
4. **Calculus & optimization** — Taylor, gradient descent, Lagrange, mean-variance weights, Jensen
5. **Time series** — log returns, autocorrelation, ADF, cointegration half-life, GARCH(1,1)
6. **Stochastic calculus** — random walk, Brownian motion, GBM, Itô's lemma, gambler's ruin
7. **Derivatives** — Black-Scholes, put-call parity, Greeks, implied vol, gamma P&L
8. **Portfolio & risk** — CAPM, Fama-French, Sharpe, Kelly, VaR/ES/drawdown
9. **Microstructure** — spread/mid, order-book imbalance, square-root impact, VWAP/TWAP, Avellaneda-Stoikov
10. **Research & ML** — backtest biases, walk-forward, deflated Sharpe, precision/recall/F1, regime HMM

## How to answer

1. Identify the formula. If unsure which tool fits, list the level's tools first rather than guessing a name.
2. Collect inputs. Missing input → ask, or state the assumed default explicitly (e.g. risk-free rate 5%, vol from live data via `quant-data`).
3. Call the tool. Report the number **with its inputs and units**.
4. Add one sentence of interpretation ("a monthly Sharpe of 0.2 over 3 years is not significant").

## Examples (documented upstream)

```python
import qtmath as qm
qm.kelly_fraction(p=0.55, b=1.0)                              # 0.10
qm.black_scholes_call(S=100, K=100, r=0.05, sigma=0.2, T=1)  # 10.45
qm.sharpe_t_stat(0.2, 36)                                     # 1.2
qm.parametric_var(sigma=0.02, value=1_000_000)                # 32897
```

## Pitfalls

- **Units.** Vol and returns: decimal (0.2) vs percent (20) is the classic silent error. Confirm which the tool expects before calling.
- **Annualization.** Sharpe from daily vs monthly returns differs by √252 vs √12. State the frequency.
- **Kelly is an upper bound.** Full Kelly assumes known edge; real sizing uses a fraction. Say so.
- Don't present a formula output as a trading recommendation.
