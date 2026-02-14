---
title: "OpenClaw Indie Game Developer Skill Kit"
description: "51 skills, 6 workflows, 3 hooks, 5 cron jobs for indie game devs on OpenClaw"
status: completed
priority: P1
effort: "32h"
branch: main
tags: [openclaw, gamedev, skills, workflows, plugin]
created: 2026-02-14
---

# OpenClaw Indie Game Developer Skill Kit

First-mover gamedev skill kit for OpenClaw. 51 SKILL.md files across 12 agent groups, 6 Lobster workflows, 3 hooks, 5 cron jobs. Gaming category on ClawHub currently empty (0 skills).

## Architecture

```
indie-gamedev-kit/
  skills/{game-design,programming,art-visual,audio-sound,narrative,
          qa-testing,marketing,business,project-mgmt,analytics,
          infrastructure,localization}/  # 12 dirs, 51 SKILL.md files
  workflows/                             # 6 .lobster YAML files
  hooks/{session-gamedev-context,build-notifier,milestone-logger}/
  cron/                                  # 5 job JSON configs
  openclaw.plugin.json                   # Plugin manifest
  README.md
```

## Design Principles

- `gamedev-` prefix on all skills; engine-agnostic via memory config
- Token-efficient (500-1500 chars/skill body); phase-gated via metadata
- Lobster workflows with approval gates; hooks filter early, stay light
- Cron uses isolated sessions; ClawHub-publishable from day 1

## Phases

| # | Phase | Deliverables | Effort | Status |
|---|-------|-------------|--------|--------|
| 1 | [Core Foundation](./phase-01-core-foundation.md) | Project structure + 7 priority skills + manifest | 8h | DONE (2026-02-14) |
| 2 | [Production Support](./phase-02-production-support.md) | 16 skills + 2 workflows + skill template | 10h | DONE (2026-02-14) |
| 3 | [Launch Preparation](./phase-03-launch-preparation.md) | 15 skills + 2 workflows | 8h | DONE (2026-02-14) |
| 4 | [Post-Launch Polish](./phase-04-post-launch-polish.md) | 13 skills + 2 workflows + 3 hooks + 5 cron + README | 6h | DONE (2026-02-14) |

## Research

- [OpenClaw Formats](./research/researcher-01-openclaw-formats.md) - SKILL.md, Lobster, hooks, cron specs
- [AI GameDev Patterns](./research/researcher-02-gamedev-ai-patterns.md) - GDD practices, marketing automation, QA

## Success Criteria

- All 51 skills parse valid SKILL.md frontmatter
- 6 Lobster workflows execute end-to-end with approval gates
- Plugin manifest references all skill dirs
- ClawHub publish dry-run passes for all skills

## Risks

| Risk | Mitigation |
|------|-----------|
| Token budget (51 x ~24 tokens) | Phase-gating via `metadata.openclaw.requires` |
| Skill overlap/confusion | `gamedev-` prefix, distinct slash commands, grouped dirs |
| Lobster maturity | Keep workflows to 5-7 steps, approval gates for safety |
| 51-skill maintenance | Template-driven, automated format validation |

## Validation Summary

**Validated:** 2026-02-14
**Questions asked:** 7

### Confirmed Decisions
- **Token budget:** Dev-phase gating via `GAMEDEV_PHASE` env var. Load ~12-15 skills per phase, not all 51.
- **Distribution:** Plugin + individual skills on ClawHub. Users choose full kit or pick-and-choose.
- **Hook handlers:** Plain JS with JSDoc comments, no TypeScript SDK dependency.
- **Cron dependencies:** Ship as template configs with placeholders. User fills in external service details.
- **Skill count:** Keep all 51. Full coverage, first-mover advantage.
- **Language:** English only for global ClawHub audience.
- **Workflows:** Ship all 6 Lobster workflows. Mark as beta if needed.

### Action Items
- [ ] Define concrete `GAMEDEV_PHASE` values (preproduction/production/launch/postlaunch) and map skills to phases in metadata
- [ ] Add dual publishing setup: plugin manifest + individual skill publish script
- [ ] Rewrite hook handler.ts examples as plain JS with JSDoc
- [ ] Add placeholder markers and setup instructions to all cron job configs
- [ ] Ensure all SKILL.md instructions are in English

## Unresolved Questions

1. Memory structure for persistent game project data - needs live testing
2. System prompt behavior with 10+ active skills loaded simultaneously
3. Lobster error handling limits in complex pipelines
4. ClawHub bulk publishing workflow for 51 skills
