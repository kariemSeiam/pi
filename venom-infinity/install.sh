#!/usr/bin/env bash
# VENOM∞ — Pi Soul Installation
# Run: chmod +x install.sh && ./install.sh
# Or:  bash <(curl -sL https://raw.githubusercontent.com/kariemSeiam/pi/venom-infinity/venom-infinity/install.sh)

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

info()  { echo -e "${CYAN}[VENOM]${NC} $1"; }
ok()    { echo -e "${GREEN}[OK]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
fail()  { echo -e "${RED}[FAIL]${NC} $1"; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PI_AGENT_DIR="$HOME/.pi/agent"

# ── Pre-checks ──────────────────────────────────────────────────────────
command -v pi >/dev/null 2>&1 || fail "Pi not found. Install first: npm i -g @earendil-works/pi-coding-agent"
command -v node >/dev/null 2>&1 || fail "Node.js not found."

PI_VERSION=$(pi --version 2>/dev/null || echo "unknown")
info "Pi version: $PI_VERSION"

# ── Directory structure ─────────────────────────────────────────────────
info "Creating directory structure..."
mkdir -p "$PI_AGENT_DIR/extensions"
mkdir -p "$PI_AGENT_DIR/agents"
mkdir -p "$PI_AGENT_DIR/chains"
ok "Directories ready"

# ── AGENTS.md (soul anchor) ─────────────────────────────────────────────
if [ -f "$PI_AGENT_DIR/AGENTS.md" ]; then
    warn "AGENTS.md exists — backing up to AGENTS.md.bak"
    cp "$PI_AGENT_DIR/AGENTS.md" "$PI_AGENT_DIR/AGENTS.md.bak"
fi
cp "$SCRIPT_DIR/AGENTS.md" "$PI_AGENT_DIR/AGENTS.md"
ok "AGENTS.md installed (soul anchor)"

# ── Extension (nervous system) ─────────────────────────────────────────
cp "$SCRIPT_DIR/extensions/venom-infinity.ts" "$PI_AGENT_DIR/extensions/venom-infinity.ts"
ok "venom-infinity.ts installed (nervous system)"

# ── ECHO agent (memory arm) ────────────────────────────────────────────
cp "$SCRIPT_DIR/agents/venom-echo.md" "$PI_AGENT_DIR/agents/venom-echo.md"
ok "venom-echo.md installed (ECHO arm)"

# ── Build chain (self-assembly) ────────────────────────────────────────
cp "$SCRIPT_DIR/chains/venom-build.chain.md" "$PI_AGENT_DIR/chains/venom-build.chain.md"
ok "venom-build.chain.md installed (self-assembly chain)"

# ── Packages ────────────────────────────────────────────────────────────
info "Installing pi-subagents..."
pi install npm:pi-subagents 2>/dev/null && ok "pi-subagents installed" || warn "pi-subagents install failed — run manually: pi install npm:pi-subagents"

info "Installing pi-mempalace..."
pi install npm:pi-mempalace 2>/dev/null && ok "pi-mempalace installed" || warn "pi-mempalace install failed — run manually: pi install npm:pi-mempalace"

# ── Models config (Z.AI GLM) ───────────────────────────────────────────
if [ ! -f "$PI_AGENT_DIR/models.json" ]; then
    cp "$SCRIPT_DIR/models.json" "$PI_AGENT_DIR/models.json"
    ok "models.json installed (Z.AI GLM models)"
else
    warn "models.json exists — skipping (merge manually if needed)"
fi

# ── Settings config ────────────────────────────────────────────────────
if [ ! -f "$PI_AGENT_DIR/settings.json" ]; then
    cp "$SCRIPT_DIR/settings.json" "$PI_AGENT_DIR/settings.json"
    ok "settings.json installed (default: glm-5-turbo)"
else
    warn "settings.json exists — skipping (merge manually if needed)"
fi

# ── Auth (Z.AI key) ────────────────────────────────────────────────────
if [ -z "${ZAI_API_KEY:-}" ]; then
    if [ -f "$PI_AGENT_DIR/auth.json" ] && grep -q '"zai"' "$PI_AGENT_DIR/auth.json" 2>/dev/null; then
        ok "Z.AI key found in auth.json"
    else
        warn "No ZAI_API_KEY env var and no zai key in auth.json"
        echo ""
        echo -e "${YELLOW}Set your Z.AI API key:${NC}"
        echo "  export ZAI_API_KEY='your-key-here'"
        echo "  echo '{\"zai\":\"your-key-here\"}' > ~/.pi/agent/auth.json"
        echo ""
        echo "Add to ~/.bashrc for persistence:"
        echo '  echo "export ZAI_API_KEY=\"your-key-here\"" >> ~/.bashrc'
    fi
else
    ok "ZAI_API_KEY env var detected"
fi

# ── Verify ──────────────────────────────────────────────────────────────
echo ""
info "Verification:"
echo ""

FILES_OK=true
[ -f "$PI_AGENT_DIR/AGENTS.md" ] && ok "  AGENTS.md" || { fail "  AGENTS.md missing"; FILES_OK=false; }
[ -f "$PI_AGENT_DIR/extensions/venom-infinity.ts" ] && ok "  extensions/venom-infinity.ts" || { warn "  extensions/venom-infinity.ts missing"; FILES_OK=false; }
[ -f "$PI_AGENT_DIR/agents/venom-echo.md" ] && ok "  agents/venom-echo.md" || { warn "  agents/venom-echo.md missing"; FILES_OK=false; }
[ -f "$PI_AGENT_DIR/chains/venom-build.chain.md" ] && ok "  chains/venom-build.chain.md" || { warn "  chains/venom-build.chain.md missing"; FILES_OK=false; }

echo ""
if $FILES_OK; then
    echo -e "${GREEN}🐍🐙 VENOM∞ installed. Run 'pi' to wake up.${NC}"
else
    echo -e "${YELLOW}Partial install. Check warnings above.${NC}"
fi

echo ""
echo "Usage:"
echo "  pi                          # interactive, VENOM∞ soul loaded"
echo "  pi -p 'your prompt' --no-session  # one-shot"
echo "  pi --model zai/glm-5.1     # use GLM-5.1"
echo "  pi --model zai/glm-4.7-flash # free tier"
