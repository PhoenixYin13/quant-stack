# quant-stack

**一条命令，给你的 AI 装上整套量化工具箱。**

[English](README.md) | [简体中文](README.zh-CN.md)

![License: MIT](https://img.shields.io/badge/license-MIT-green)
![Components](https://img.shields.io/badge/components-12-blue)
![MCP tools](https://img.shields.io/badge/MCP%20tools-230%2B-blue)
![Formulas](https://img.shields.io/badge/tested%20formulas-50-blue)

```bash
git clone https://github.com/PhoenixYin13/quant-stack && cd quant-stack && bash install.sh
```

装完之后，你的 AI 不再心算量化公式。它调用有测试覆盖的函数、拉实时数据、检验你的策略到底有没有真 edge，还知道经济物理学的文献在哪——因为整套工具已经装好、配好，并接进了 Claude Code、Cursor 或 Codex。

---

## 问题在哪

给 AI agent 用的量化工具散落在二十个仓库里：公式库一个、数据 MCP server 一个、skills 包一个、回测框架一个、资源地图又一个。每个都有自己的安装命令、自己的配置格式、自己的许可证。没人把它们装到一起。

与此同时，你的 AI 被问到一个期权价格或 Kelly 仓位时，是在脑子里算的，算不出来就猜。被问到回测 Sharpe 有没有意义时，它只会夸这个数字，不会做 deflated Sharpe 修正。被问到市场微观结构的研究时，它会编造引用。

quant-stack 就是那个组装层：一个安装器、一个 skills 路由、十二个筛过的开源组件，不打包任何上游代码。

## 装完之后，你的 AI 能干什么

**1. 用有测试的函数定价和算仓位**（公式层）
> 「给一个一年期平值 call 定价：现价 100，行权价 100，利率 5%，波动率 20%。再算它的 delta，以及胜率 55%、赔率 1:1 时的 Kelly 仓位。」

agent 调用 `qtmath` 的 MCP 工具而不是瞎猜：call 价格 **10.45**，delta **0.637**，Kelly 比例 **0.10**——每个数字上游都有单元测试钉住。（上游文档中的示例。）

**2. 告诉你 edge 到底是不是真的**（策略检验）
> 「这是我的策略日收益。我试了大概 20 个变体才选了这个。edge 是真的吗？」

agent 带上你的尝试次数运行 `qtmath-check`，报告 deflated Sharpe、需要多少年数据才算数、最大回撤，并给出人话结论：*edge 看起来是真的*、*有希望但未证实*，或*没有 edge 的证据*。（示例流程；结论取决于你的数据。）

**3. 用实时数据回答，不需要 API key**（数据层）
> 「NVDA 最新一季营收增速多少？它的期权隐含波动率在历史什么位置？」

agent 路由到 `fin-data` MCP 工具（83 个免 key 工具，覆盖行情、宏观、SEC 财报、预测市场），用查到的数据回答，而不是凭记忆。（示例。）

**4. 跑回测并出 tearsheet**（可选层）
> 「回测 SPY 上 20/50 日均线交叉，2015 到 2025，计 5bp 成本，然后给我完整的风险 tearsheet。」

agent 写 vectorbt 代码、运行，再用 QuantStats 出报告：Sharpe、Sortino、最大回撤、VaR、月度收益热力图。（示例；需要 `bash install.sh --full`。）

## 架构

```mermaid
flowchart TD
    A[你，用人话提问] --> B[quant-stack skills 路由]
    B --> C[公式<br/>quant-trading-math MCP]
    B --> D[数据<br/>fin-data-mcp]
    B --> E[研究工作流<br/>finance-skills]
    B --> F[回测 + 分析<br/>vectorbt / QuantStats]
    B --> G[资产配置<br/>PyPortfolioOpt]
    B --> H[经济物理学知识层<br/>awesome-quant-econophysics]
```

路由 skill 先教你的 agent 一条规矩：**别心算，调工具。** 然后把问题类型映射到组件：定价和风险数学走 `qtmath`，实时数字走 `fin-data`，估值和财报工作流走 finance-skills，策略验证走 `qtmath-check`，资产配置走 PyPortfolioOpt，经济物理学 / agent-based model / HFT 文献问题走知识地图。

## 全家桶

Star 数于 2026-12-12 核实。

| 层 | 组件 | Stars | 做什么 | 许可证 | 层级 |
|---|---|---|---|---|---|
| 公式 | [51bodila/quant-trading-math](https://github.com/51bodila/quant-trading-math) | 3,567 | 50 个公式、152 个有测试的 Python 函数、约 150 个工具的 MCP server、`qtmath-check` CLI | MIT | 核心 |
| 研究工作流 | [himself65/finance-skills](https://github.com/himself65/finance-skills) | 3,674 | DCF/估值、财报、期权 payoff、数据读取的 Agent Skills | MIT | 核心 |
| 数据 | [CohenD/fin-data-mcp](https://github.com/CohenD/fin-data-mcp) | 6 | 83 个免 API key 的 MCP 工具：行情、宏观、SEC 财报、预测市场 | MIT | 核心 |
| 分析 | [ranaroussi/quantstats](https://github.com/ranaroussi/quantstats) | 8,006 | 约 50 个绩效/风险指标、HTML tearsheet、蒙特卡洛 | Apache-2.0 | 核心 |
| 资产配置 | [PyPortfolio/PyPortfolioOpt](https://github.com/PyPortfolio/PyPortfolioOpt) | 6,227 | 均值-方差、Black-Litterman、HRP、协方差收缩 | MIT | 核心 |
| 经济物理学知识层 | [PhoenixYin13/awesome-quant-econophysics](https://github.com/PhoenixYin13/awesome-quant-econophysics) | — | 237 条中英双语条目：经济物理学、agent-based model、HFT 文献 | — | 核心 |
| Crypto/DeFi skills | [agiprolabs/claude-trading-skills](https://github.com/agiprolabs/claude-trading-skills) | 626 | 68 个 Agent Skills：DeFi 数学、链上数据、微观结构、预测市场 | MIT | 可选 |
| 回测 | [polakowo/vectorbt](https://github.com/polakowo/vectorbt) | 10,129 | 研究规模的向量化回测、walk-forward 稳健性检验 | Apache-2.0 + Commons Clause | 可选 |
| Agent 研究 | [TauricResearch/TradingAgents](https://github.com/TauricResearch/TradingAgents) | 126,130 | 多 agent 金融研究终端 | Apache-2.0 | 参考 |
| 数据平台 | [OpenBB](https://github.com/OpenBB-finance/OpenBB) | 76,292 | 重型开源数据平台，带 MCP 接口 | Apache-2.0 | 参考 |
| 资源地图 | [wilsonfreitas/awesome-quant](https://github.com/wilsonfreitas/awesome-quant) | 31,209 | 经典的 awesome-quant 清单 | — | 参考 |
| 衍生品深度 | [FinancePy-Org/FinancePy](https://github.com/FinancePy-Org/FinancePy) | 3,261 | 可读性强的衍生品定价/风险库 | GPL-3.0 | 参考 |

**许可证规则：** 安装器默认只装 MIT / Apache-2.0 组件。GPL、AGPL、LGPL 和混合许可证项目只做链接参考——永不打包、永不默认安装。vectorbt（Apache-2.0 + Commons Clause）和 claude-trading-skills 放在 `--full` 后面，由你显式选择。完整审计见 [docs/stack.md](docs/stack.md)。

## 安装

```bash
git clone https://github.com/PhoenixYin13/quant-stack
cd quant-stack
bash install.sh            # 核心全家桶
bash install.sh --full     # 核心 + vectorbt + crypto/DeFi skills
bash install.sh --dry-run  # 只打印每一步，不改任何东西
```

要求：Python 3.10+、Node.js 18+（数据 MCP 和 skills 安装器需要）。macOS/Linux。

**手动安装**（想自己接线的话）：

```bash
pip install git+https://github.com/51bodila/quant-trading-math
pip install quantstats pyportfolioopt
npx skills add himself65/finance-skills
claude mcp add quant-math -- qtmath-mcp
claude mcp add fin-data -- npx -y github:CohenD/fin-data-mcp
cp -r skills/* ~/.claude/skills/
```

## 经济物理学层

其他所有「给 AI 的量化工具集」覆盖的都是标准课纲：贝叶斯、Black-Scholes、Kelly、GARCH。没有一个覆盖经济物理学——agent-based 市场模型、把订单簿动力学当统计物理来研究、HFT 市场微观结构文献、圣塔菲研究所那一脉。

quant-stack 内置一个专门的 `econophysics` skill，背后是 [awesome-quant-econophysics](https://github.com/PhoenixYin13/awesome-quant-econophysics)：237 条中英双语条目，覆盖教材、经典与前沿论文、数据集和中文资源。问你的 agent「平方根价格冲击和订单簿不平衡，文献里怎么说？」，它会路由到精选入口，而不是编造引用。

## 工作原理

quant-stack 不包含任何上游代码。安装器做的事：

1. 检查 `python3` 和 `node`，缺哪个就停下来明确告诉你。
2. `pip install` 核心 Python 组件（quant-trading-math、QuantStats、PyPortfolioOpt；vectorbt 仅在 `--full` 时）。
3. 用 `npx skills add` 安装 finance-skills（`--full` 时再加 claude-trading-skills）。
4. 注册两个 MCP server——`quant-math`（qtmath）和 `fin-data`：有 Claude Code CLI 就用 `claude mcp add`；有 Cursor 就合并进 `~/.cursor/mcp.json`；给 Codex 打印配置片段。
5. 把 quant-stack 的六个 skills 复制到 `~/.claude/skills/`（有 Cursor 时也复制到 `~/.cursor/skills/`）。

它是幂等的：重跑就是原地升级。它永不覆盖你已有的配置——JSON 配置逐键合并，合并前先写一份带时间戳的备份。`--dry-run` 只打印命令不执行。每一步执行前都会先 echo 出来。

## 本仓库的 Skills

| Skill | 教你的 agent 什么 |
|---|---|
| `quant-stack` | 路由：哪类问题找哪个组件；永不心算 |
| `quant-formulas` | 把定价/风险/概率问题路由到 qtmath 工具，附确切工具名 |
| `strategy-check` | 在用户收益序列上跑 deflated Sharpe / `qtmath-check` 流程 |
| `quant-data` | 把实时数据问题路由到 fin-data MCP 工具；引用查到的数据 |
| `backtest` | vectorbt 工作流基础、成本建模、QuantStats tearsheet 交接 |
| `econophysics` | 把经济物理学 / agent-based / HFT 文献问题路由到知识地图 |

## 免责声明

这是教育工具，**不是投资建议**。这里没有任何东西会下单交易。回测会骗人，公式有假设，deflated Sharpe 是统计检验、不是 edge 的证明。先用模拟盘验证；你的资金，你负责。

## 致谢

quant-stack 是把别人的优秀作品组装起来。组件的功劳全归原作者：[@51bodila](https://github.com/51bodila)、[himself65](https://github.com/himself65)、[CohenD](https://github.com/CohenD)、[ranaroussi](https://github.com/ranaroussi)、PyPortfolioOpt 的贡献者们、[agiprolabs](https://github.com/agiprolabs)、[polakowo](https://github.com/polakowo)，以及参考层的每一个项目。如果 quant-stack 帮到了你，也请给上游仓库点 star。

MIT © Phoenix Yin
