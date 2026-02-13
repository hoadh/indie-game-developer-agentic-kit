# Phase 4: Post-Launch Polish

## Context

- **Parent plan:** [plan.md](./plan.md)
- **Dependencies:** Phase 3 (38 skills, 4 workflows operational; template proven at scale)
- **Research:** [OpenClaw Formats](./research/researcher-01-openclaw-formats.md) — hooks, cron specs; [AI GameDev Patterns](./research/researcher-02-gamedev-ai-patterns.md)

## Overview

- **Date:** 2026-02-14
- **Description:** 13 remaining skills + 2 final workflows + 3 hooks + 5 cron jobs + README completion + ClawHub publishing prep. Brings kit to full 51-skill coverage.
- **Priority:** P2
- **Effort:** 6h
- **Implementation status:** pending
- **Review status:** pending

## Key Insights

- Hooks: HOOK.md (YAML frontmatter) + handler.ts; events include command:new, command:stop, agent:bootstrap
- Cron: JSON at ~/.openclaw/cron/jobs.json; isolated sessions recommended for safety
- Cron schedule types: cron expressions, ISO 8601, interval ms
- Delivery modes: announce (channel delivery) or none
- ClawHub publish: `clawhub publish ./skill --slug name --version 1.0.0 --changelog "..."`

## Requirements

### 13 Skills to Implement

**Analytics group (4):**
1. `gamedev-analytics-setup` — Event taxonomy, KPI definitions, dashboard specs
2. `gamedev-retention-analyzer` — D1/D7/D30 interpretation, churn patterns, re-engagement
3. `gamedev-ab-tester` — Hypothesis formation, sample size, result interpretation
4. `gamedev-liveops-planner` — Event calendar, seasonal content, server-side config

**Infrastructure group (3):**
5. `gamedev-backend-architect` — Server selection, DB schema, API design, matchmaking
6. `gamedev-cloud-guide` — Firebase/PlayFab/Supabase/Nakama comparison, config guides
7. `gamedev-security-audit` — Anti-cheat, server validation, encryption, exploit prevention

**Localization group (2):**
8. `gamedev-loc-manager` — Translation workflow, string extraction, RTL support
9. `gamedev-accessibility` — WCAG game guidelines, colorblind, subtitles, input remapping

**Project Management (2):**
10. `gamedev-release-manager` — Semantic versioning, changelogs, release notes, submission checklists
11. `gamedev-meeting-notes` — Standup notes, retro templates, decision logs, action items

**Programming (1):**
12. `gamedev-platform-guide` — Steamworks/console SDK integration, certification checklists

**Business (1):**
13. `gamedev-progress-reporter` — Weekly/monthly progress reports, milestone tracking

### 2 Lobster Workflows
1. `release-pipeline.lobster` — Version bump -> changelog -> build verify -> test gate -> approval -> deploy -> announce
2. `market-analysis.lobster` — Genre scan -> competitor deep-dive -> pricing analysis -> audience profile -> report

### 3 Hooks
1. `session-gamedev-context` — Load game project context on command:new
2. `build-notifier` — Notify channels on new build detected
3. `milestone-logger` — Auto-log session achievements on command:stop

### 5 Cron Jobs
1. `competitor-monitor` — Daily 9 AM, scan competitor news
2. `weekly-progress-digest` — Weekly Monday 10 AM, compile progress report
3. `social-media-reminder` — Daily 2 PM, content calendar reminders
4. `wishlist-tracker` — Weekly Friday 6 PM, Steam wishlist trends
5. `crash-monitor` — Every 6 hours, check error tracking, alert on spikes

### Documentation & Publishing
- Complete README.md with full skill table, workflows, hooks, cron docs
- ClawHub publishing prep: validate all 51 skills, dry-run publish

## Architecture

### New Files (this phase)

```
indie-gamedev-kit/
├── skills/
│   ├── analytics/
│   │   ├── gamedev-analytics-setup/SKILL.md
│   │   ├── gamedev-retention-analyzer/SKILL.md
│   │   ├── gamedev-ab-tester/SKILL.md
│   │   └── gamedev-liveops-planner/SKILL.md
│   ├── infrastructure/
│   │   ├── gamedev-backend-architect/SKILL.md
│   │   ├── gamedev-cloud-guide/SKILL.md
│   │   └── gamedev-security-audit/SKILL.md
│   ├── localization/
│   │   ├── gamedev-loc-manager/SKILL.md
│   │   └── gamedev-accessibility/SKILL.md
│   ├── project-mgmt/
│   │   ├── gamedev-release-manager/SKILL.md
│   │   └── gamedev-meeting-notes/SKILL.md
│   ├── programming/
│   │   └── gamedev-platform-guide/SKILL.md
│   └── business/
│       └── gamedev-progress-reporter/SKILL.md
├── workflows/
│   ├── release-pipeline.lobster
│   └── market-analysis.lobster
├── hooks/
│   ├── session-gamedev-context/
│   │   ├── HOOK.md
│   │   └── handler.ts
│   ├── build-notifier/
│   │   ├── HOOK.md
│   │   └── handler.ts
│   └── milestone-logger/
│       ├── HOOK.md
│       └── handler.ts
├── cron/
│   ├── competitor-monitor.json
│   ├── weekly-progress-digest.json
│   ├── social-media-reminder.json
│   ├── wishlist-tracker.json
│   └── crash-monitor.json
└── README.md  (completed)
```

### Hook Structure (HOOK.md + handler.ts)

```markdown
# HOOK.md example (session-gamedev-context)
---
name: session-gamedev-context
event: command:new
description: "Load game project context at session start"
---
```

```typescript
// handler.ts example
import type { HookHandler } from '@anthropic/openclaw';

const handler: HookHandler = async ({ event, memory, context }) => {
  // Filter: only proceed if game project exists in memory
  const project = await memory.search('gamedev:project:current');
  if (!project) return;

  // Inject project context
  context.systemPrompt += `\n\nActive Game Project: ${project.name}
Engine: ${project.engine}
Genre: ${project.genre}
Phase: ${project.phase}`;
};

export default handler;
```

### Cron Job Structure

```json
{
  "name": "competitor-monitor",
  "schedule": "0 9 * * *",
  "session": "isolated",
  "delivery": "announce",
  "channel": "{{config.gamedev.alertChannel}}",
  "prompt": "Search for news and updates about games similar to {{memory.gamedev.project.competitors}}. Summarize findings with relevance to our game."
}
```

## Related Code Files

- `indie-gamedev-kit/openclaw.plugin.json` — Add hooks array entries
- `indie-gamedev-kit/README.md` — Complete with all content

## Implementation Steps

### Step 1: Implement Analytics skills (4 skills)

**1a. `gamedev-analytics-setup`** (`/analytics`)
- File: `indie-gamedev-kit/skills/analytics/gamedev-analytics-setup/SKILL.md`
- Output: Event taxonomy table, KPI definitions, dashboard wireframe (text), implementation guide
- Key instruction: "Design analytics from scratch. Define events (name, parameters, trigger), KPIs (metric, formula, target), dashboard layout. Support GameAnalytics, Mixpanel, or custom."

**1b. `gamedev-retention-analyzer`** (`/retention`)
- File: `indie-gamedev-kit/skills/analytics/gamedev-retention-analyzer/SKILL.md`
- Output: Retention analysis report with D1/D7/D30 benchmarks, churn hypotheses, recommendations
- Key instruction: "Interpret retention data. Compare against genre benchmarks. Identify drop-off points. Suggest concrete onboarding and re-engagement improvements."

**1c. `gamedev-ab-tester`** (`/abtest`)
- File: `indie-gamedev-kit/skills/analytics/gamedev-ab-tester/SKILL.md`
- Output: A/B test plan with hypothesis, sample size calc, duration estimate, analysis template
- Key instruction: "Design rigorous A/B tests. Calculate sample size for statistical significance. Define success metric, guardrail metrics. Provide interpretation guide."

**1d. `gamedev-liveops-planner`** (`/liveops`)
- File: `indie-gamedev-kit/skills/analytics/gamedev-liveops-planner/SKILL.md`
- Output: Live ops calendar, event specs, server config plan, communication schedule
- Key instruction: "Plan live operations. Design events with rewards, duration, unlock conditions. Include server-side config for remote tuning. Schedule player communications."

### Step 2: Implement Infrastructure skills (3 skills)

**2a. `gamedev-backend-architect`** (`/backend`)
- File: `indie-gamedev-kit/skills/infrastructure/gamedev-backend-architect/SKILL.md`
- Output: Architecture doc with server selection, DB schema, API endpoints, scaling plan
- Key instruction: "Design backend for game's multiplayer/online needs. Compare hosting options for indie budget. Include schema design, API contracts, cost estimates."

**2b. `gamedev-cloud-guide`** (`/cloudsetup`)
- File: `indie-gamedev-kit/skills/infrastructure/gamedev-cloud-guide/SKILL.md`
- Output: Service comparison table, setup guide for chosen platform, cost calculator
- Key instruction: "Compare cloud gaming services (Firebase, PlayFab, Supabase, Nakama). Provide setup steps for user's chosen service. Include cost estimation for expected player count."

**2c. `gamedev-security-audit`** (`/secaudit`)
- File: `indie-gamedev-kit/skills/infrastructure/gamedev-security-audit/SKILL.md`
- Output: Security checklist, vulnerability assessment, remediation steps
- Key instruction: "Audit game security. Cover: client-server trust boundary, data validation, anti-cheat approaches, save file encryption, API authentication. Prioritize by exploit impact."

### Step 3: Implement Localization skills (2 skills)

**3a. `gamedev-loc-manager`** (`/localize`)
- File: `indie-gamedev-kit/skills/localization/gamedev-loc-manager/SKILL.md`
- Output: Localization workflow doc, string management guide, quality checklist
- Key instruction: "Manage localization workflow. Design string extraction process, translator handoff format, QA checklist. Cover RTL, CJK, variable-length text. Recommend tools for team size."

**3b. `gamedev-accessibility`** (`/a11y`)
- File: `indie-gamedev-kit/skills/localization/gamedev-accessibility/SKILL.md`
- Output: Accessibility audit/recommendations following game-specific WCAG guidelines
- Key instruction: "Audit or design accessibility features. Cover: colorblind modes (protanopia, deuteranopia, tritanopia), subtitle system, input remapping, difficulty assists, screen reader support. Reference Xbox Accessibility Guidelines."

### Step 4: Implement remaining skills (4 skills)

**4a. `gamedev-release-manager`** (`/release`)
- File: `indie-gamedev-kit/skills/project-mgmt/gamedev-release-manager/SKILL.md`
- Output: Release plan with version number, changelog, release notes draft, platform submission checklist

**4b. `gamedev-meeting-notes`** (`/standup`)
- File: `indie-gamedev-kit/skills/project-mgmt/gamedev-meeting-notes/SKILL.md`
- Output: Standup summary, retro template, decision log, action items with owners

**4c. `gamedev-platform-guide`** (`/platform`)
- File: `indie-gamedev-kit/skills/programming/gamedev-platform-guide/SKILL.md`
- Output: Platform integration guide, SDK setup steps, certification checklist, common rejection reasons

**4d. `gamedev-progress-reporter`** (`/progress`)
- File: `indie-gamedev-kit/skills/business/gamedev-progress-reporter/SKILL.md`
- Output: Progress report (completed/in-progress/blocked), milestone status, burndown data

### Step 5: Create `release-pipeline.lobster` workflow
- File: `indie-gamedev-kit/workflows/release-pipeline.lobster`
- 7 steps: version_bump -> changelog -> build_verify -> test_gate -> approval -> deploy -> announce
- Uses exec tool for build verification
- Approval gate before deployment
- Final step drafts release notes and sends announcements

### Step 6: Create `market-analysis.lobster` workflow
- File: `indie-gamedev-kit/workflows/market-analysis.lobster`
- 5 steps: genre_scan -> competitor_deepdive -> pricing_analysis -> audience_profile -> report
- Uses web_search and web_fetch tools
- No approval gate (informational)
- Output: comprehensive market report

### Step 7: Implement 3 hooks

**7a. `session-gamedev-context` hook**
- Files: `indie-gamedev-kit/hooks/session-gamedev-context/HOOK.md` + `handler.ts`
- Event: `command:new`
- Behavior: Read project config from memory, inject as system context, enable phase-relevant skills
- Filter: Skip if no gamedev project in memory

**7b. `build-notifier` hook**
- Files: `indie-gamedev-kit/hooks/build-notifier/HOOK.md` + `handler.ts`
- Event: `agent:bootstrap`
- Behavior: Check configured build path, notify channel on new builds
- Filter: Skip if no build path configured

**7c. `milestone-logger` hook**
- Files: `indie-gamedev-kit/hooks/milestone-logger/HOOK.md` + `handler.ts`
- Event: `command:stop`
- Behavior: Summarize session achievements, append to progress memory
- Filter: Only log if gamedev session (check context)

### Step 8: Implement 5 cron jobs

**8a. `competitor-monitor.json`**
- File: `indie-gamedev-kit/cron/competitor-monitor.json`
- Schedule: `0 9 * * *` (daily 9 AM)
- Session: isolated
- Prompt: Search for competitor game news, summarize with relevance scoring

**8b. `weekly-progress-digest.json`**
- File: `indie-gamedev-kit/cron/weekly-progress-digest.json`
- Schedule: `0 10 * * 1` (Monday 10 AM)
- Session: isolated
- Prompt: Compile weekly progress from memory, format as digest report

**8c. `social-media-reminder.json`**
- File: `indie-gamedev-kit/cron/social-media-reminder.json`
- Schedule: `0 14 * * *` (daily 2 PM)
- Session: isolated
- Prompt: Check content calendar, remind about due items, suggest drafts

**8d. `wishlist-tracker.json`**
- File: `indie-gamedev-kit/cron/wishlist-tracker.json`
- Schedule: `0 18 * * 5` (Friday 6 PM)
- Session: isolated
- Prompt: Check Steam wishlist trends via web_fetch, report changes

**8e. `crash-monitor.json`**
- File: `indie-gamedev-kit/cron/crash-monitor.json`
- Schedule: `0 */6 * * *` (every 6 hours)
- Session: isolated
- Prompt: Check error tracking service, alert if crash rate spikes above threshold

### Step 9: Update openclaw.plugin.json
- Add hooks array: `["hooks/session-gamedev-context", "hooks/build-notifier", "hooks/milestone-logger"]`
- Verify all 12 skill dirs still referenced

### Step 10: Complete README.md
- Full skill table (51 skills): name, command, group, description
- Workflows section (6 workflows) with descriptions and trigger commands
- Hooks section (3 hooks) with event and behavior summary
- Cron Jobs section (5 jobs) with schedule and purpose
- Configuration guide: how to set engine, project name, channels in memory
- Quick Start: install plugin, configure, try first skill
- Contributing: link to CONTRIBUTING.md
- License: MIT

### Step 11: ClawHub publishing prep
- Validate all 51 SKILL.md frontmatter
- Dry-run `clawhub publish` on representative skills from each group
- Prepare changelog for v1.0.0 release
- Create publish script that iterates all skill dirs

## Todo

- [ ] Write gamedev-analytics-setup SKILL.md
- [ ] Write gamedev-retention-analyzer SKILL.md
- [ ] Write gamedev-ab-tester SKILL.md
- [ ] Write gamedev-liveops-planner SKILL.md
- [ ] Write gamedev-backend-architect SKILL.md
- [ ] Write gamedev-cloud-guide SKILL.md
- [ ] Write gamedev-security-audit SKILL.md
- [ ] Write gamedev-loc-manager SKILL.md
- [ ] Write gamedev-accessibility SKILL.md
- [ ] Write gamedev-release-manager SKILL.md
- [ ] Write gamedev-meeting-notes SKILL.md
- [ ] Write gamedev-platform-guide SKILL.md
- [ ] Write gamedev-progress-reporter SKILL.md
- [ ] Write release-pipeline.lobster workflow
- [ ] Write market-analysis.lobster workflow
- [ ] Write session-gamedev-context hook (HOOK.md + handler.ts)
- [ ] Write build-notifier hook (HOOK.md + handler.ts)
- [ ] Write milestone-logger hook (HOOK.md + handler.ts)
- [ ] Write competitor-monitor.json cron
- [ ] Write weekly-progress-digest.json cron
- [ ] Write social-media-reminder.json cron
- [ ] Write wishlist-tracker.json cron
- [ ] Write crash-monitor.json cron
- [ ] Update openclaw.plugin.json with hooks
- [ ] Complete README.md
- [ ] Validate all 51 SKILL.md files
- [ ] Dry-run ClawHub publish
- [ ] Create bulk publish script

## Success Criteria

- All 51 skills load in OpenClaw without error
- 6 Lobster workflows execute end-to-end
- 3 hooks trigger on correct events, filter properly
- 5 cron jobs schedule correctly with isolated sessions
- README provides complete documentation
- `clawhub publish` dry-run passes for all skills
- Plugin manifest references all components

## Risk Assessment

| Risk | Severity | Mitigation |
|------|----------|-----------|
| Hook handler.ts type errors | High | Type-check against OpenClaw SDK types; test with mock events |
| Cron jobs running in non-isolated sessions | High | Enforce `"session": "isolated"` in all configs |
| 51 skills = high maintenance burden | Medium | Automated validation script; template-driven updates |
| Wishlist tracker blocked by Steam API changes | Low | Graceful fallback to web_fetch of public store page |
| Crash monitor false positives | Medium | Configurable threshold; require 2x baseline before alerting |

## Security Considerations

- Hooks: Filter early, never execute arbitrary code from memory
- Cron: Isolated sessions prevent state leakage between jobs
- security-audit skill: Describes patterns, does not scan live infrastructure
- crash-monitor: Read-only access to error tracking; no write operations
- All cron prompts use `{{config.*}}` / `{{memory.*}}` templates, no hardcoded URLs

## Unresolved Questions

1. Hook handler.ts exact type imports — need to verify against OpenClaw SDK version
2. Cron job channel configuration — is `{{config.gamedev.alertChannel}}` the correct template syntax?
3. ClawHub bulk publish — is there a batch command or must publish individually?
4. Memory search API — need to verify `memory.search('gamedev:project:current')` syntax in hooks

## Next Steps

After Phase 4:
- v1.0.0 release on ClawHub
- Gather community feedback for v1.1.0 iteration
- Consider adding: multiplayer networking skill, procedural generation skill, AI art integration
- Monitor token budget impact with full 51-skill load; optimize gating if needed
