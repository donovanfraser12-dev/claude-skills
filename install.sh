#!/bin/bash
# Installs every toolkit my-toolkit relies on. Safe to run more than once.
# Each step keeps going if one install fails.

# Plugins from the official marketplace
claude plugin install mattpocock-skills@claude-plugins-official || true
claude plugin install superpowers@claude-plugins-official || true

# gstack (skills copied into ~/.claude/skills). --no-browser skips its Chromium
# download; set GSTACK_CHROMIUM_PATH=/opt/pw-browsers/chromium in cloud sessions.
if [ ! -d ~/.claude/skills/gstack ]; then
  git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
fi
(cd ~/.claude/skills/gstack && ./setup --no-browser) || true

# GSD Core
npx -y @opengsd/gsd-core@latest --claude --global </dev/null || true

# taste-skill
claude plugin marketplace add Leonxlnx/taste-skill || true
claude plugin install taste-skill@taste-skill || true

# impeccable (downloads from impeccable.style, which must be allowed)
npx -y impeccable install --providers=claude --global -y </dev/null || true

# Agent Reach (needs uv)
uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip || true
~/.local/bin/agent-reach setup </dev/null >/dev/null || true
