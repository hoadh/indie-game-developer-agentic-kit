---
name: session-gamedev-context
event: command:new
description: "Load game project context at session start and inject into system prompt"
---

# Session Game Dev Context

Loads the active game project configuration from memory when a new command session starts. Injects project name, engine, genre, and development phase into the system prompt so all skills have context without the user repeating it.

## Behavior

1. On `command:new`, search memory for `gamedev:project:current`
2. If no project found, skip silently (non-gamedev session)
3. If project found, append project context to system prompt
4. Set `GAMEDEV_PHASE` environment variable for skill gating

## Filter

- Only activates if `gamedev:project:current` exists in memory
- Does not modify sessions without game project context
