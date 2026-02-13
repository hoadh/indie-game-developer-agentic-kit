# Research: OpenClaw Skill Formats & Platform Capabilities

> Source: plans/reports/researcher-260214-0220-openclaw-skill-formats.md (full report)

## Key Findings

### SKILL.md Format
- Required: `name`, `description`
- Metadata: single-line JSON in frontmatter
- Gating: `metadata.openclaw.requires` with bins/env/config/os checks
- Load precedence: workspace > managed > bundled
- Token cost: ~24 tokens/skill

### Lobster Workflows
- YAML steps with `id`, `run`, `stdin`, `approval`, `condition`
- Output refs: `$stepId.stdout`, `$stepId.json`
- Approval gates = hard stop, resumable via token
- Enable: `tools.alsoAllow: ["lobster"]`

### Hooks
- HOOK.md (YAML frontmatter) + handler.ts
- Events: command:new/reset/stop, agent:bootstrap, gateway:startup
- HookHandler async function, filter early, keep lightweight

### Cron Jobs
- JSON at ~/.openclaw/cron/jobs.json
- Schedule types: cron expr, ISO 8601, interval ms
- Session: isolated (fresh per run) or main
- Delivery: announce (channel delivery) or none

### ClawHub Publishing
- Command: `clawhub publish ./skill --slug name --version 1.0.0 --changelog "..."`
- Requirement: GitHub account >=1 week old
- Supports semver, changelogs, tags, stars/comments
