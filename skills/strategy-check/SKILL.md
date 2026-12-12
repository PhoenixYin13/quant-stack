---
name: strategy-check
description: Validate whether a trading strategy's edge is real. Use when the user shares a returns series (CSV or numbers), a backtest result, or asks if a Sharpe ratio is significant / how much is luck / how many variations they can try. Runs the qtmath-check deflated-Sharpe workflow from quant-trading-math.
---

# strategy-check

The question is never "is the Sharpe high?" It is "how much of this Sharpe is selection luck?"

## Workflow

1. **Get the returns.** Daily returns preferred, one column CSV. If the user gives prices or equity curve, convert to returns first and say you did.
2. **Ask the trial count.** "How many variations did you try before picking this one?" This number changes the verdict more than anything else. If they don't know, run both `--trials 1` and a plausible `--trials 20`/`50` and show the difference.
3. **Run the check:**
   ```bash
   qtmath-check my_returns.csv              # one idea tested
   qtmath-check my_returns.csv --trials 50  # best of 50 backtests
   ```
4. **Report all of it:** Sharpe significance, Probabilistic and Deflated Sharpe, years of data needed, max drawdown and time under water, VaR/ES, Kelly size, and the verdict — *edge looks real*, *promising but unproven*, or *no evidence of edge* — with the reasons in plain language.

## Interpretation rules

- Same Sharpe, different trial count, different verdict. Always show the trial-count sensitivity; it is the most honest number in the report.
- A high Sharpe over a short window is weak evidence. Quote the t-stat and required sample length, not just the Sharpe.
- Drawdown and time-under-water are what the user will actually live through. Lead with them if they're severe.

## Pitfalls — what this check cannot see

Say these out loud; the tool's own disclaimer requires it:

- **Look-ahead bias** in how the returns were generated.
- **Costs** the backtest forgot (spread, impact, borrow, funding).
- **Regime change** — the edge may be real and still be gone.
- Survivorship and data-snooping outside the stated trial count.

This is a statistical check, not proof, and not financial advice.
