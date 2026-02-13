# Phase 1: Core Foundation

## Context

- **Parent plan:** [plan.md](./plan.md)
- **Dependencies:** None (first phase)
- **Research:** [OpenClaw Formats](./research/researcher-01-openclaw-formats.md), [AI GameDev Patterns](./research/researcher-02-gamedev-ai-patterns.md)
- **Blueprint:** [Agentic Workflow Blueprint](../../docs/Indie%20Game%20Developer%20%E2%80%94%20Agentic%20Workflow%20Blueprint.md)

## Overview

- **Date:** 2026-02-14
- **Description:** Bootstrap project structure, plugin manifest, and 7 highest-priority skills every indie dev needs immediately
- **Priority:** P1
- **Effort:** 8h
- **Implementation status:** pending
- **Review status:** pending

## Key Insights (from research)

- SKILL.md needs `name`, `description` in frontmatter; metadata is single-line JSON
- Token cost ~24 tokens/skill; keep instructions 500-1500 chars
- GDD best practice: lightweight, iterative, scannable sections
- Gaming category on ClawHub = 0 skills; first-mover advantage
- `clawhub publish ./skill --slug name --version 1.0.0` for publishing

## Requirements

1. Create full directory structure for 12 skill groups + workflows/hooks/cron
2. Create `openclaw.plugin.json` manifest referencing all skill directories
3. Implement 7 priority skills with complete SKILL.md files:
   - `gamedev-gdd-writer` (Game Design)
   - `gamedev-story-writer` (Narrative)
   - `gamedev-code-architect` (Programming)
   - `gamedev-sprint-planner` (Project Mgmt)
   - `gamedev-market-researcher` (Business)
   - `gamedev-devlog-writer` (Marketing)
   - `gamedev-store-optimizer` (Marketing)
4. Each skill: valid frontmatter, gating metadata, agent instructions, output format, examples

## Architecture

### Directory Structure (created this phase)

```
indie-gamedev-kit/
├── skills/
│   ├── game-design/
│   │   └── gamedev-gdd-writer/SKILL.md
│   ├── programming/
│   │   └── gamedev-code-architect/SKILL.md
│   ├── art-visual/           # empty, populated Phase 3-4
│   ├── audio-sound/          # empty, populated Phase 2
│   ├── narrative/
│   │   └── gamedev-story-writer/SKILL.md
│   ├── qa-testing/           # empty, populated Phase 2
│   ├── marketing/
│   │   ├── gamedev-devlog-writer/SKILL.md
│   │   └── gamedev-store-optimizer/SKILL.md
│   ├── business/
│   │   └── gamedev-market-researcher/SKILL.md
│   ├── project-mgmt/
│   │   └── gamedev-sprint-planner/SKILL.md
│   ├── analytics/            # empty, populated Phase 4
│   ├── infrastructure/       # empty, populated Phase 4
│   └── localization/         # empty, populated Phase 4
├── workflows/                # empty, populated Phase 2+
├── hooks/                    # empty, populated Phase 4
├── cron/                     # empty, populated Phase 4
├── openclaw.plugin.json
└── README.md                 # skeleton only
```

### SKILL.md Template (standard for all skills)

```markdown
---
name: gamedev-{skill-name}
description: "{Concise description}"
user-invocable: true
metadata: {"openclaw":{"emoji":"icon","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills"}}
---

# {Skill Title}

You are an expert {role} specializing in indie game development.

## When to Use
{1-3 trigger conditions}

## Capabilities
{3-6 bullet points}

## Output Format
{Structured output spec — markdown sections, tables, or data formats}

## Instructions
{Core behavior — concise, 300-800 chars}
- Reference user's game context from memory if available
- Keep scope realistic for indie team size
- Use {baseDir} for file paths

## Examples
**User:** {example input}
**Response:** {abbreviated example output}
```

## Related Code Files

No existing code files to modify. Greenfield project.

## Implementation Steps

### Step 1: Create directory structure
Create all 12 skill group dirs, workflow/hook/cron dirs, and placeholder `.gitkeep` files for empty dirs.

```bash
# Run from project root
mkdir -p indie-gamedev-kit/skills/{game-design,programming,art-visual,audio-sound,narrative,qa-testing,marketing,business,project-mgmt,analytics,infrastructure,localization}
mkdir -p indie-gamedev-kit/{workflows,hooks,cron}
touch indie-gamedev-kit/skills/{art-visual,audio-sound,qa-testing,analytics,infrastructure,localization}/.gitkeep
touch indie-gamedev-kit/{workflows,hooks,cron}/.gitkeep
```

### Step 2: Create `openclaw.plugin.json`
File: `indie-gamedev-kit/openclaw.plugin.json`

```json
{
  "name": "indie-gamedev-kit",
  "version": "0.1.0",
  "description": "Complete skill kit for indie game developers — 51 skills, 6 workflows, 3 hooks, 5 cron jobs",
  "author": "indie-gamedev-community",
  "skills": [
    "skills/game-design",
    "skills/programming",
    "skills/art-visual",
    "skills/audio-sound",
    "skills/narrative",
    "skills/qa-testing",
    "skills/marketing",
    "skills/business",
    "skills/project-mgmt",
    "skills/analytics",
    "skills/infrastructure",
    "skills/localization"
  ],
  "hooks": [],
  "homepage": "https://github.com/indie-gamedev-kit/openclaw-skills"
}
```

### Step 3: Implement `gamedev-gdd-writer` skill
File: `indie-gamedev-kit/skills/game-design/gamedev-gdd-writer/SKILL.md`

- Slash command: `/gdd`
- Role: Expert game designer
- Capabilities: Generate structured GDD, iterate sections, genre templates, core loop analysis, scope estimation
- Output: 7-section GDD (Overview, Core Loop, Mechanics, Progression, Art/Audio Direction, Target Audience, Scope)
- Instructions: Ask clarifying Qs first, reference memory for project context, keep scope indie-realistic, suggest playtest validation
- Example: User provides game concept -> agent generates complete GDD

### Step 4: Implement `gamedev-story-writer` skill
File: `indie-gamedev-kit/skills/narrative/gamedev-story-writer/SKILL.md`

- Slash command: `/story`
- Role: Expert narrative designer
- Capabilities: Main plot, character arcs, beat sheets, plot outlines, theme development
- Output: Beat sheet format with act structure, character summaries, theme analysis
- Instructions: Maintain consistency with worldbuilding via memory, ask about genre/tone, consider narrative-gameplay integration
- Example: User describes setting -> agent produces 3-act beat sheet

### Step 5: Implement `gamedev-code-architect` skill
File: `indie-gamedev-kit/skills/programming/gamedev-code-architect/SKILL.md`

- Slash command: `/gamearch`
- Role: Expert game systems architect
- Capabilities: ECS/component patterns, state machines, event systems, scene management, engine-agnostic
- Output: Architecture diagrams (Mermaid), code patterns with pseudocode, tradeoff analysis
- Instructions: Reference user's engine from memory, provide concrete examples, explain tradeoffs, scale to team size
- Example: User asks about inventory system -> agent provides ECS design + state machine + pseudocode

### Step 6: Implement `gamedev-sprint-planner` skill
File: `indie-gamedev-kit/skills/project-mgmt/gamedev-sprint-planner/SKILL.md`

- Slash command: `/sprint`
- Role: Expert game project manager
- Capabilities: Feature breakdown, effort estimation, milestone setting, burndown projection, risk flagging
- Output: Sprint board (markdown table), task list with estimates, milestone timeline
- Instructions: Use memory for persistent tracking, account for gamedev-specific risks (scope creep, polish time), suggest buffer
- Example: User describes feature -> agent breaks into sprint tasks with estimates

### Step 7: Implement `gamedev-market-researcher` skill
File: `indie-gamedev-kit/skills/business/gamedev-market-researcher/SKILL.md`

- Slash command: `/market`
- Role: Expert game market analyst
- Capabilities: Competitor scan (via web_search), genre trends, pricing analysis, audience profiling, TAM estimation
- Output: Market report with competitor table, trend analysis, pricing recommendation, audience profile
- Instructions: Use web_search for real-time data, focus on Steam/itch.io for indie, cite sources, include actionable recommendations
- Example: User describes their roguelike -> agent scans market, identifies gaps, recommends positioning

### Step 8: Implement `gamedev-devlog-writer` skill
File: `indie-gamedev-kit/skills/marketing/gamedev-devlog-writer/SKILL.md`

- Slash command: `/devlog`
- Role: Expert game marketing writer
- Capabilities: Progress capture, technical storytelling, screenshot descriptions, community tone, multi-platform format
- Output: Devlog post with sections (Intro, What Changed, Technical Deep-dive, Next Steps, Media)
- Instructions: Query memory for recent progress, use engaging-but-authentic tone, suggest visual callouts, keep 500-1000 words
- Example: User describes week's work -> agent drafts devlog with section headers and CTA

### Step 9: Implement `gamedev-store-optimizer` skill
File: `indie-gamedev-kit/skills/marketing/gamedev-store-optimizer/SKILL.md`

- Slash command: `/storepage`
- Role: Expert store page copywriter and ASO specialist
- Capabilities: Steam descriptions, capsule specs, screenshot captions, tag optimization, SEO keywords, competitor page analysis
- Output: Complete store page copy with short/long descriptions, tag list, keyword recommendations
- Instructions: Use web_search for competitor store pages, follow Steam best practices (frontload hooks, bullet points), A/B test suggestions
- Example: User provides game name/genre -> agent produces full store page copy package

### Step 10: Create README.md skeleton
File: `indie-gamedev-kit/README.md`

Sections (placeholder content):
- Title + badge
- Quick Start (install, configure engine in memory, try `/gdd`)
- Skill List (table: skill, command, group, description) — populate with Phase 1 skills, mark others "coming soon"
- Workflows (list, all "coming soon")
- Configuration (engine preference, project context)
- Contributing
- License

## Todo

- [ ] Create 12 skill group directories + support dirs
- [ ] Write openclaw.plugin.json manifest
- [ ] Write gamedev-gdd-writer SKILL.md
- [ ] Write gamedev-story-writer SKILL.md
- [ ] Write gamedev-code-architect SKILL.md
- [ ] Write gamedev-sprint-planner SKILL.md
- [ ] Write gamedev-market-researcher SKILL.md
- [ ] Write gamedev-devlog-writer SKILL.md
- [ ] Write gamedev-store-optimizer SKILL.md
- [ ] Write README.md skeleton
- [ ] Validate all SKILL.md frontmatter parses correctly
- [ ] Test `clawhub publish` dry-run on one skill

## Success Criteria

- All 7 skills load without error in OpenClaw agent
- Plugin manifest valid JSON, references all 12 dirs
- Each SKILL.md < 1500 chars instruction body
- Slash commands unique, no collisions
- README provides working Quick Start

## Risk Assessment

| Risk | Severity | Mitigation |
|------|----------|-----------|
| SKILL.md format wrong | High | Test against OpenClaw parser early, validate frontmatter |
| Instructions too verbose | Medium | Enforce 1500 char limit, peer review |
| Memory API not behaving as expected | Medium | Test memory read/write with one skill first |
| Slash command conflicts with existing skills | Low | `gamedev-` prefix + check ClawHub registry |

## Security Considerations

- No secrets in SKILL.md files
- market-researcher uses web_search only (no auth tokens)
- Memory stores project context, not credentials

## Next Steps

After Phase 1 complete:
- Phase 2 adds 16 production-phase skills + first 2 Lobster workflows
- Skills from Phase 1 inform template refinement for Phase 2 batch
- Gather feedback on skill instruction quality from test sessions
