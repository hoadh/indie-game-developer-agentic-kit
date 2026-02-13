---
name: milestone-logger
event: command:stop
description: "Auto-log session achievements to progress memory on session end"
---

# Milestone Logger

Summarizes session achievements when a command session ends and appends them to the progress memory for tracking.

## Behavior

1. On `command:stop`, review session conversation for completed work
2. Extract: tasks completed, features implemented, bugs fixed, decisions made
3. Append summary to `gamedev:progress:log` memory with timestamp
4. Update milestone status if any milestones were completed

## Filter

- Only activates if session contains gamedev-related work (check context for `GAMEDEV_PHASE`)
- Skips trivial sessions (less than 3 exchanges)
