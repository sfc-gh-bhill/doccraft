#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Braedon Hill

# ─────────────────────────────────────────────────────────────────
# doccraft installer
# Copies all doccraft skills into ~/.snowflake/cortex/skills/
# so Cortex Code picks them up automatically.
# ─────────────────────────────────────────────────────────────────

set -euo pipefail

SKILLS_SRC="$(cd "$(dirname "$0")/skills" && pwd)"
SKILLS_DST="$HOME/.snowflake/cortex/skills"

SKILLS=(
  doccraft-brand
  doccraft-architecture
  doccraft-dataflow
  doccraft-presentation
  doccraft-report
  doccraft-runbook
)

echo ""
echo "doccraft installer"
echo "────────────────────────────────────────"

# Verify source directory exists
if [ ! -d "$SKILLS_SRC" ]; then
  echo "ERROR: skills/ directory not found at $SKILLS_SRC"
  echo "Run this script from the repo root."
  exit 1
fi

# Create destination if it doesn't exist
mkdir -p "$SKILLS_DST"

# Copy each skill
for skill in "${SKILLS[@]}"; do
  src="$SKILLS_SRC/$skill"
  dst="$SKILLS_DST/$skill"

  if [ ! -d "$src" ]; then
    echo "  SKIP  $skill (not found in skills/)"
    continue
  fi

  # Backup existing skill if present
  if [ -d "$dst" ]; then
    mv "$dst" "${dst}.bak.$(date +%Y%m%d%H%M%S)"
    echo "  BACKUP  $skill (previous version saved)"
  fi

  cp -r "$src" "$dst"
  echo "  INSTALLED  $skill → $dst"
done

echo ""
echo "────────────────────────────────────────"
echo "All skills installed."
echo ""
echo "Next step — set up your brand profile:"
echo "  Open Cortex Code and say: \"set up my brand\""
echo ""
