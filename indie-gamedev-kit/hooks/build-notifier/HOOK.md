---
name: build-notifier
event: agent:bootstrap
description: "Check for new builds and notify configured channels"
---

# Build Notifier

Checks for new game builds on agent bootstrap and notifies configured channels (Discord, Telegram, etc.) when a new build is detected.

## Behavior

1. On `agent:bootstrap`, read build path from config
2. Compare latest build timestamp against last known build
3. If new build detected, send notification via configured channel
4. Store new build timestamp in memory

## Filter

- Only activates if `config.gamedev.buildPath` is configured
- Skips if no new builds since last check

## Configuration

Set in memory or config:
- `gamedev.buildPath` — Path to build output directory
- `gamedev.alertChannel` — Channel ID for notifications
