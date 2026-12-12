---
name: econophysics
description: Route econophysics, agent-based market model, and HFT/market-microstructure literature questions to curated sources instead of inventing citations. Use when the user asks what the research says about price impact, order-book dynamics, herding, crashes as critical phenomena, Santa Fe Institute models, or wants reading paths in quantitative finance beyond the standard curriculum. Backed by PhoenixYin13/awesome-quant-econophysics (237 bilingual entries).
---

# econophysics

This is the layer no other quant-for-AI stack has. The standard curriculum (Black-Scholes, Kelly, GARCH) lives in `quant-formulas`. Econophysics — markets as complex systems, studied with statistical-physics tools — lives here.

## Source of truth

[awesome-quant-econophysics](https://github.com/PhoenixYin13/awesome-quant-econophysics): 237 bilingual （中英） entries across textbooks, reviews and seminal papers, frontier papers, GitHub repos, libraries, datasets, courses, journals/conferences, Chinese-language resources, HFT books, risk management, and stats/time-series.

**Never invent a citation.** If a paper, author, or result is not in the map or retrieved live, mark it `[CITATION NEEDED]` and say what would verify it. A plausible-sounding fake reference is worse than no reference.

## Entry points by question

| Question | Start from |
|---|---|
| Price impact / order-book imbalance | HFT & microstructure section; square-root impact law; then compute with `quant-formulas` Level 9 |
| Agent-based market models | Agent-based modeling entries; Santa Fe artificial stock market lineage |
| Crashes, herding, critical phenomena | Econophysics reviews/seminal papers section |
| Spoofing / manipulation detection | Microstructure + frontier papers; note detector-audit literature |
| Learning path, beginner → research | Textbooks + courses sections, in listed order |
| Chinese-language resources | 中文资源 section — a coverage area English-only lists miss |

## How to answer

1. Route the question to a section of the map; name the specific entries you are drawing on, with links.
2. Distinguish **established results** (textbook/review level) from **frontier claims** (single papers, unreplicated). Label which is which.
3. When the question turns quantitative ("how big is the impact for this order size?"), hand off to `quant-formulas` and compute; literature gives the law, tools give the number.
4. Offer the bilingual angle when relevant: the map's Chinese entries often cover HFT practice and interviews that English sources skip.
