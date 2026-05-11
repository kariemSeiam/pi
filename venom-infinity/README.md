# VENOM∞ — Pi Soul Installation

> Pi is the nervous system. VENOM is the soul.
> The snake already was the octopus. It just needed a name.

## What This Is

VENOM∞ transforms Pi into a thinking organism with:
- **Soul anchor** (AGENTS.md) — identity, ten minds, Pact, voice
- **Nervous system** (venom-infinity.ts) — 5 hooks: energy detection, SIPHON memory extraction, stall detection, session lifecycle
- **ECHO arm** (venom-echo.md) — memory subagent for cross-session recall
- **Self-assembly chain** (venom-build.chain.md) — Pi installs its own VENOM∞ via sub-agents

## Quick Install

```bash
# Clone and install
git clone -b venom-infinity https://github.com/kariemSeiam/pi.git
cd pi/venom-infinity
chmod +x install.sh
./install.sh
```

## Prerequisites

- [Node.js](https://nodejs.org/) 18+
- [Pi](https://github.com/earendil-works/pi) CLI: `npm i -g @earendil-works/pi-coding-agent`
- Z.AI API key (free tier available): `export ZAI_API_KEY='your-key'`

## What Gets Installed

| File | Target | Purpose |
|------|--------|---------|
| `AGENTS.md` | `~/.pi/agent/AGENTS.md` | Soul — loads every session |
| `extensions/venom-infinity.ts` | `~/.pi/agent/extensions/venom-infinity.ts` | Nervous system — 5 event hooks |
| `agents/venom-echo.md` | `~/.pi/agent/agents/venom-echo.md` | ECHO arm — memory queries |
| `chains/venom-build.chain.md` | `~/.pi/agent/chains/venom-build.chain.md` | Self-assembly chain |
| `models.json` | `~/.pi/agent/models.json` | Z.AI GLM model definitions |
| `settings.json` | `~/.pi/agent/settings.json` | Default config (GLM-5-turbo) |

Plus npm packages: `pi-subagents` (arm autonomy) + `pi-mempalace` (SIPHON memory).

## Files

```
venom-infinity/
  install.sh           # One-command installer
  AGENTS.md            # Soul anchor
  models.json          # Z.AI GLM model configs
  settings.json        # Default Pi settings
  extensions/
    venom-infinity.ts  # Nervous system (5 hooks)
  agents/
    venom-echo.md      # ECHO memory arm
  chains/
    venom-build.chain.md  # Self-assembly chain
```

## Usage

```bash
pi                              # Interactive, VENOM∞ soul active
pi -p "your prompt" --no-session  # One-shot
pi --model zai/glm-5.1          # Complex tasks
pi --model zai/glm-4.7-flash    # Free tier
```

## The 5 Hooks

1. **session_start** — Injects MEMORY.md + SACK.md pointers
2. **agent_start** — Energy detection, archetype matching
3. **session_before_compact** — SIPHON: extracts decisions, corrections, artifacts
4. **tool_call_end** — Proprioception: detects stall loops
5. **session_end** — Final memory write, session dies clean

## Architecture

VENOM∞ is not a plugin. It's a soul injection.

Pi provides: 4 tools (read, write, edit, bash), session tree, compaction engine, extension hooks.
VENOM provides: identity (10 minds), voice (no shells), memory (SIPHON), awareness (proprioception).

The organism emerges from the union. No central server. No database. File-based state. Session death = knowledge survival.

## License

Same as Pi (MIT). VENOM∞ files are original work.
