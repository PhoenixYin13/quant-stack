#!/usr/bin/env bash
# quant-stack installer — one command installs the whole quant toolbox for your AI agent.
#
# What it does:
#   1. Checks for python3 (>=3.10) and node (>=18)
#   2. pip-installs core Python components (quant-trading-math, QuantStats, PyPortfolioOpt)
#   3. Installs finance-skills via `npx skills add`
#   4. Registers MCP servers (quant-math, fin-data) with Claude Code and/or Cursor;
#      prints a config snippet for Codex
#   5. Copies quant-stack skills into ~/.claude/skills (and ~/.cursor/skills if present)
#
# Flags:
#   --full     also install optional tier (vectorbt, claude-trading-skills)
#   --dry-run  print every step, change nothing
#   --help     show this help
#
# Safety: idempotent; JSON configs are merged key-by-key with a timestamped
# backup written first; nothing existing is clobbered.

set -euo pipefail

DRY_RUN=0
FULL=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --full)    FULL=1 ;;
    --help|-h)
      sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "Unknown flag: $arg (try --help)" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

say()  { printf '\n==> %s\n' "$*"; }
info() { printf '    %s\n' "$*"; }

# run CMD... — echo, then execute unless --dry-run
run() {
  printf '    $ %s\n' "$*"
  if [ "$DRY_RUN" -eq 0 ]; then
    "$@"
  fi
}

# ---------------------------------------------------------------- preflight
say "Preflight checks"
MISSING=0
if command -v python3 >/dev/null 2>&1; then
  PY_VER="$(python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])')"
  info "python3 $PY_VER found"
  python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)' \
    || info "WARNING: python3 >= 3.10 recommended (found $PY_VER)"
else
  info "python3 NOT FOUND — install Python 3.10+ first: https://www.python.org/downloads/"
  MISSING=1
fi
if command -v node >/dev/null 2>&1; then
  info "node $(node --version) found"
else
  info "node NOT FOUND — install Node.js 18+ first: https://nodejs.org/"
  MISSING=1
fi
if [ "$MISSING" -eq 1 ] && [ "$DRY_RUN" -eq 0 ]; then
  echo "Missing prerequisites; aborting. Re-run with --dry-run to preview." >&2
  exit 1
fi

# ------------------------------------------------------------ python packages
say "Installing core Python components"
run python3 -m pip install "git+https://github.com/51bodila/quant-trading-math"
run python3 -m pip install quantstats pyportfolioopt
if [ "$FULL" -eq 1 ]; then
  say "Installing optional tier: vectorbt (heavy dependencies)"
  run python3 -m pip install vectorbt
fi

# ------------------------------------------------------------------- skills
say "Installing finance-skills (research workflows)"
info "Note: the skills CLI may prompt to confirm targets."
run npx skills add himself65/finance-skills
if [ "$FULL" -eq 1 ]; then
  say "Installing optional tier: claude-trading-skills (crypto/DeFi)"
  run npx skills add agiprolabs/claude-trading-skills
fi

# -------------------------------------------------------------- MCP servers
say "Registering MCP servers (quant-math, fin-data)"

# Claude Code
if command -v claude >/dev/null 2>&1; then
  for spec in "quant-math|qtmath-mcp" "fin-data|npx -y github:CohenD/fin-data-mcp"; do
    name="${spec%%|*}"; cmd="${spec##*|}"
    if [ "$DRY_RUN" -eq 0 ] && claude mcp list 2>/dev/null | grep -q "^${name}[: ]"; then
      info "Claude Code: MCP server '$name' already registered, skipping"
    else
      # shellcheck disable=SC2086
      run claude mcp add "$name" -- $cmd
    fi
  done
else
  info "Claude Code CLI not found. To register manually after installing it:"
  info "  claude mcp add quant-math -- qtmath-mcp"
  info "  claude mcp add fin-data -- npx -y github:CohenD/fin-data-mcp"
fi

# Cursor: merge into ~/.cursor/mcp.json (backup first, never clobber)
if [ -d "$HOME/.cursor" ]; then
  say "Merging MCP servers into ~/.cursor/mcp.json"
  DRY_RUN="$DRY_RUN" python3 - <<'PYEOF'
import json, os, shutil, time

path = os.path.expanduser("~/.cursor/mcp.json")
dry = os.environ.get("DRY_RUN") == "1"

config = {}
if os.path.exists(path):
    with open(path) as f:
        config = json.load(f)

servers = config.setdefault("mcpServers", {})
servers["quant-math"] = {"command": "qtmath-mcp", "args": []}
servers["fin-data"] = {"command": "npx", "args": ["-y", "github:CohenD/fin-data-mcp"]}

if dry:
    print("    [dry-run] would merge into %s:" % path)
    print("    " + json.dumps({"mcpServers": {
        "quant-math": servers["quant-math"],
        "fin-data": servers["fin-data"],
    }}, indent=2).replace("\n", "\n    "))
else:
    if os.path.exists(path):
        backup = "%s.bak.%s" % (path, time.strftime("%Y%m%d%H%M%S"))
        shutil.copy2(path, backup)
        print("    backed up existing config to %s" % backup)
    with open(path, "w") as f:
        json.dump(config, f, indent=2)
        f.write("\n")
    print("    merged quant-math + fin-data into %s" % path)
PYEOF
else
  info "Cursor not detected (~/.cursor missing), skipping Cursor config"
fi

# Codex: print snippet (config format is TOML; we don't edit it for you)
say "Codex users: add this to ~/.codex/config.toml"
cat <<'EOF'
    [mcp_servers.quant-math]
    command = "qtmath-mcp"

    [mcp_servers.fin-data]
    command = "npx"
    args = ["-y", "github:CohenD/fin-data-mcp"]
EOF

# --------------------------------------------------------- quant-stack skills
say "Copying quant-stack skills"
run mkdir -p "$HOME/.claude/skills"
for skill in "$SCRIPT_DIR"/skills/*/; do
  run cp -r "$skill" "$HOME/.claude/skills/"
done
if [ -d "$HOME/.cursor" ]; then
  run mkdir -p "$HOME/.cursor/skills"
  for skill in "$SCRIPT_DIR"/skills/*/; do
    run cp -r "$skill" "$HOME/.cursor/skills/"
  done
fi

# ------------------------------------------------------------------- summary
say "Done"
if [ "$DRY_RUN" -eq 1 ]; then
  info "Dry run only — nothing was changed. Re-run without --dry-run to install."
else
  info "Installed: quant-trading-math, QuantStats, PyPortfolioOpt, finance-skills,"
  info "MCP servers quant-math + fin-data, and 6 quant-stack skills."
  [ "$FULL" -eq 1 ] && info "Optional tier: vectorbt, claude-trading-skills."
  info "Restart Claude Code / Cursor, then try:"
  info "  \"Price a 1-year ATM call, spot 100, strike 100, rate 5%, vol 20%.\""
fi
