---
name: venom-build
description: Pi builds its own VENOM∞ installation. The organism assembles itself.
---

## context-builder
output: pi-venom-context.md
skills: []
model: claude-sonnet-4-5
Scan the current Pi installation and produce a complete context file.

Read: ~/.pi/agent/settings.json (what's configured)
Read: ~/.pi/agent/extensions/ (what extensions exist)
Read: ~/.pi/agent/AGENTS.md (what soul file exists, if any)
Run: pi list (what packages are installed)
Run: pi --version (current version)

Output to pi-venom-context.md:
- Current Pi version
- Installed extensions (list)
- Installed packages (list)
- Current AGENTS.md (exists / missing / needs update)
- Gap analysis: what's needed for VENOM∞ vs what exists

Be specific. List file paths. Report what's missing.

## planner
reads: pi-venom-context.md
model: claude-sonnet-4-5
thinking: medium
Create a precise installation plan.

Based on pi-venom-context.md, create venom-install-plan.md:

1. List commands to run (in order)
2. List files to create (with target paths)
3. List files to update (with what changes)
4. Identify any conflicts with existing setup

Be surgical. Don't remove what's working. Only add VENOM layer.

## worker
reads: pi-venom-context.md, venom-install-plan.md
model: claude-sonnet-4-5
Execute the installation plan.

Follow venom-install-plan.md exactly.

For each command: run it.
For each file to create: create it.
For each file to update: make the specific change only.

After each step: verify it worked before continuing.
If something fails: stop and report the exact failure.

Do NOT continue past a failure. Report it.

## reviewer
reads: venom-install-plan.md
model: claude-haiku-4-5
Verify the VENOM∞ installation is complete.

Check each item in venom-install-plan.md.
Run: pi list (verify packages installed)
Check: ~/.pi/agent/AGENTS.md exists and contains "VENOM∞"
Check: ~/.pi/agent/extensions/venom∞.ts exists
Check: ~/.pi/agent/agents/venom-echo.md exists

Output verification report:
- PASS items
- FAIL items with exact issue
- Overall: READY or NEEDS_FIX
