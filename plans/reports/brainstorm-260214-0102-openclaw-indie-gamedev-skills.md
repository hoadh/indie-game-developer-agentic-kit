# Brainstorm: OpenClaw Skills & Workflows for Indie Game Developer

**Date:** 2026-02-14
**Scope:** Full coverage — 12 agent groups, engine-agnostic, multi-channel, ClawHub + personal
**Platform:** OpenClaw (self-hosted AI gateway)

---

## 1. Platform Analysis: OpenClaw Capabilities

### What OpenClaw IS
- Self-hosted AI gateway connecting chat apps (Discord, Telegram, WhatsApp, etc.) to AI agents
- Chat-based interaction model — user sends messages, agent responds with text/files/actions
- Skills = SKILL.md instruction files loaded into agent system prompt
- Lobster = deterministic multi-step workflow engine with approval gates
- Hooks = event-driven scripts (session start, command events, gateway startup)
- Cron = scheduled recurring/one-shot tasks with channel delivery
- Built-in tools: file ops, exec, web_search, web_fetch, browser, message, cron, memory, canvas, sessions

### What OpenClaw is NOT
- Not a code editor or IDE (no real-time code editing like Cursor/VS Code)
- Not a game engine plugin (no direct Unity/Godot integration)
- Not a GUI tool (no visual editing, rendering, or design canvas)
- Not real-time (chat-based, turn-based interaction)

### Key Constraints for Skill Design
- Skills are **text instructions** injected into system prompt (~24 tokens/skill overhead)
- Agent operates via **chat** → best for: writing, research, planning, code generation, analysis
- File operations available but **local to the host** running OpenClaw gateway
- Web search/fetch enable **real-time research** capabilities
- Cron enables **scheduled automation** (daily reports, monitoring)
- Lobster enables **deterministic pipelines** (release flows, triage, publishing)
- Memory system enables **persistent context** across sessions

### Opportunity
- **Gaming category on ClawHub is EMPTY** (0 skills) — massive first-mover advantage
- OpenClawDir has 3,011 skills across 12 categories, none gamedev-specific
- Community awesome-openclaw-skills has 61 "gaming" entries but mostly general/gaming-adjacent

---

## 2. Architecture: OpenClaw Skill Kit Design

### Kit Structure

```
indie-gamedev-kit/
├── skills/                     # SKILL.md files
│   ├── game-design/            # Agent 1: Game Design
│   ├── programming/            # Agent 2: Programming
│   ├── art-visual/             # Agent 3: Art & Visual
│   ├── audio-sound/            # Agent 4: Audio & Sound
│   ├── narrative/              # Agent 5: Narrative & Writing
│   ├── qa-testing/             # Agent 6: QA & Testing
│   ├── marketing/              # Agent 7: Marketing & Community
│   ├── business/               # Agent 8: Business & Publishing
│   ├── project-mgmt/           # Agent 9: Project Management
│   ├── analytics/              # Agent 10: Analytics & Live Ops
│   ├── infrastructure/         # Agent 11: Infrastructure
│   └── localization/           # Agent 12: Localization & Accessibility
├── workflows/                  # Lobster .lobster files
│   ├── concept-to-gdd.lobster
│   ├── launch-checklist.lobster
│   ├── devlog-publish.lobster
│   ├── release-pipeline.lobster
│   └── market-analysis.lobster
├── hooks/                      # Event-driven automation
│   ├── session-gamedev-context/
│   └── build-notifier/
├── cron/                       # Scheduled job configs
│   ├── daily-competitor-scan.json
│   ├── weekly-progress-report.json
│   └── social-media-reminder.json
└── openclaw.plugin.json        # Plugin manifest
```

### Design Principles
1. **Modular** — Each skill standalone, installable independently via ClawHub
2. **Engine-agnostic** — No hardcoded engine references; user configures via memory/config
3. **Progressive** — Skills work alone but compose into powerful workflows
4. **Gated** — Skills auto-disable when irrelevant tools/env vars missing
5. **Token-efficient** — Concise instructions, avoid bloat in system prompt

---

## 3. Proposed Skills (Full Coverage)

### Agent 1: Game Design (5 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-gdd-writer` | `/gdd` | user-invocable | Generate/iterate Game Design Documents from concept. Outputs structured GDD with core loop, mechanics, target audience, USP. Uses memory to persist project context. |
| `gamedev-level-designer` | `/leveldesign` | user-invocable | Design level layouts, difficulty curves, pacing charts. Generates text-based level specs, enemy placement tables, pacing documents. |
| `gamedev-balance-sim` | `/balance` | user-invocable | Economy & progression balance. Generate spreadsheet-ready data for currencies, XP curves, drop rates, power scaling. Simulate economy scenarios. |
| `gamedev-ux-architect` | `/gameux` | user-invocable | UI/UX wireframe specs, user flow diagrams (text/mermaid), HUD layouts, menu structures, accessibility recommendations. |
| `gamedev-quest-designer` | `/quest` | user-invocable | Design quest/mission structures. Branching dialogue trees, reward tables, prerequisite chains. Output as structured data or narrative flow. |

### Agent 2: Programming (6 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-code-architect` | `/gamearch` | user-invocable | Game architecture design: ECS vs component, state machines, event systems, scene management. Engine-agnostic patterns with concrete examples. |
| `gamedev-code-review` | `/gamereview` | user-invocable | Game-specific code review focusing on: frame-rate impact, memory leaks, physics gotchas, common game bugs. Paste code for review. |
| `gamedev-ai-behavior` | `/npcai` | user-invocable | NPC AI design: behavior trees, FSMs, utility AI, pathfinding strategy. Generate pseudocode/implementation for any engine. |
| `gamedev-shader-helper` | `/shader` | user-invocable | Shader & VFX code assistance. GLSL/HLSL/ShaderLab generation. Explain rendering concepts. Optimize GPU performance. |
| `gamedev-build-pipeline` | `/buildpipe` | user-invocable | CI/CD setup for game builds: GitHub Actions, automated testing, multi-platform builds, artifact management. Generate configs. |
| `gamedev-platform-guide` | `/platform` | user-invocable | Platform SDK integration guidance: Steamworks, console SDKs, mobile stores. Certification checklists, common rejection reasons. |

### Agent 3: Art & Visual (4 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-art-director` | `/artdir` | user-invocable | Art direction: style guide generation, mood board descriptions, color palette recommendations, visual consistency rules. Output as structured art bible. |
| `gamedev-asset-pipeline` | `/assetpipe` | user-invocable | Asset pipeline: naming conventions, folder structure, format specs, LOD strategies, atlas/spritesheet organization, texture budgets. |
| `gamedev-animation-planner` | `/animpln` | user-invocable | Animation planning: state machine design, blend tree specs, animation list per character, timing/easing recommendations. |
| `gamedev-vfx-designer` | `/vfx` | user-invocable | VFX design specs: particle system descriptions, post-processing recipes, screen effects. Detailed enough for artist implementation. |

### Agent 4: Audio & Sound (3 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-audio-designer` | `/audiodesign` | user-invocable | Sound design documents: SFX list per feature, layering specs, adaptive audio triggers, spatial audio setup guides. |
| `gamedev-music-brief` | `/musicbrief` | user-invocable | Music briefs for composers: mood, tempo, instrumentation, reference tracks, adaptive layer specs, loop points. |
| `gamedev-audio-integration` | `/audioint` | user-invocable | Audio middleware guidance: FMOD/Wwise setup, event systems, parameter mapping, memory budgets, streaming strategies. |

### Agent 5: Narrative & Writing (4 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-story-writer` | `/story` | user-invocable | Story writing: main plot, character arcs, beat sheets, plot outlines. Maintain consistency with worldbuilding. Persistent story memory. |
| `gamedev-dialogue-writer` | `/dialogue` | user-invocable | In-game dialogue: branching conversations, NPC barks, ambient dialogue, character voice consistency. Output in standard formats (Ink, Yarn, CSV). |
| `gamedev-worldbuilder` | `/worldbuild` | user-invocable | Worldbuilding: lore, history, factions, geography, magic systems, technology, codex entries. Cross-reference consistency. |
| `gamedev-loc-prep` | `/locprep` | user-invocable | Localization preparation: string extraction planning, context notes for translators, character limits, cultural adaptation flags. |

### Agent 6: QA & Testing (4 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-test-generator` | `/testgen` | user-invocable | Generate test cases from feature descriptions. Coverage matrix, edge cases, regression scenarios. Output as checklist or test framework code. |
| `gamedev-bug-triage` | `/bugtriage` | user-invocable | Bug triage assistant: classify severity, estimate impact, suggest fix approaches, prioritize backlog. Parse crash logs. |
| `gamedev-playtest-guide` | `/playtest` | user-invocable | Playtest session design: survey questions, metrics to track, observation templates, feedback analysis frameworks. |
| `gamedev-perf-checker` | `/perfcheck` | user-invocable | Performance audit checklist: draw calls, memory profiling, CPU/GPU bottlenecks, platform-specific optimization guides. |

### Agent 7: Marketing & Community (7 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-store-optimizer` | `/storepage` | user-invocable | Store page copy: Steam descriptions, capsule image specs, screenshot captions, tag optimization, ASO/SEO keywords. |
| `gamedev-trailer-script` | `/trailer` | user-invocable | Trailer scriptwriting: beat-by-beat storyboard, shot list, text overlay copy, music cue timing, CTA placement. |
| `gamedev-social-manager` | `/social` | user-invocable | Social media: content calendar, post drafts for X/TikTok/Instagram, hashtag strategy, engagement templates. Can trigger message tool for posting. |
| `gamedev-press-kit` | `/presskit` | user-invocable | Press kit generator: factsheet, descriptions, team bios, contact info, feature list. Output as structured presskit() format. |
| `gamedev-devlog-writer` | `/devlog` | user-invocable | Dev blog posts: capture progress, technical storytelling, screenshot descriptions, community-friendly tone. |
| `gamedev-community-mod` | `/community` | user-invocable | Community management: Discord welcome messages, FAQ generation, event ideas, moderation guidelines, feedback categorization. |
| `gamedev-ad-writer` | `/adcopy` | user-invocable | Ad creative copy: headlines, descriptions, CTA variations for Facebook/Google/TikTok/Unity Ads. A/B test variants. |

### Agent 8: Business & Publishing (5 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-market-researcher` | `/market` | user-invocable | Market analysis: competitor scan (via web_search), genre trends, pricing analysis, target audience profiling, TAM estimation. |
| `gamedev-monetization` | `/monetize` | user-invocable | Monetization strategy: pricing models, IAP design, DLC planning, season pass structure, F2P economy, ethical monetization guidelines. |
| `gamedev-business-plan` | `/bizplan` | user-invocable | Business plan: financial projections, cost estimates, revenue forecasts, break-even analysis, risk assessment. |
| `gamedev-legal-templates` | `/legal` | user-invocable | Legal document templates: EULA, ToS, privacy policy, contractor agreements, GDPR/COPPA checklists. |
| `gamedev-pitch-writer` | `/pitch` | user-invocable | Pitch materials: publisher pitch deck content, elevator pitch, funding application narratives, demo preparation guides. |

### Agent 9: Project Management (4 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-sprint-planner` | `/sprint` | user-invocable | Sprint planning: break features into tasks, estimate effort, set milestones, generate burndown projections. Uses memory for persistent tracking. |
| `gamedev-progress-reporter` | `/progress` | user-invocable | Progress reports: summarize completed/in-progress/blocked items, generate weekly/monthly reports, milestone tracking. Queryable via memory. |
| `gamedev-release-manager` | `/release` | user-invocable | Release management: semantic versioning, changelog generation, release notes drafting, platform submission checklists. |
| `gamedev-meeting-notes` | `/standup` | user-invocable | Meeting facilitation: standup notes, retrospective templates, decision logs, action item tracking. |

### Agent 10: Analytics & Live Ops (4 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-analytics-setup` | `/analytics` | user-invocable | Analytics design: event taxonomy, KPI definitions, dashboard specs, implementation guides for GameAnalytics/Mixpanel/custom. |
| `gamedev-retention-analyzer` | `/retention` | user-invocable | Retention analysis: interpret D1/D7/D30 data, churn pattern identification, re-engagement strategy, onboarding optimization. |
| `gamedev-ab-tester` | `/abtest` | user-invocable | A/B test design: hypothesis formation, sample size calculation, test duration, result interpretation, feature flag strategy. |
| `gamedev-liveops-planner` | `/liveops` | user-invocable | Live ops planning: event calendar, seasonal content schedule, server-side config management, player communication plans. |

### Agent 11: Infrastructure (3 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-backend-architect` | `/backend` | user-invocable | Backend architecture: server selection, database schema, API design, matchmaking, cloud save, leaderboard implementation. |
| `gamedev-cloud-guide` | `/cloudsetup` | user-invocable | Cloud service setup: Firebase/PlayFab/Supabase/Nakama comparisons, configuration guides, cost estimation. |
| `gamedev-security-audit` | `/secaudit` | user-invocable | Security checklist: anti-cheat strategies, server-side validation, data encryption, common exploit prevention. |

### Agent 12: Localization & Accessibility (2 skills)

| Skill | Slash Command | Type | Description |
|-------|--------------|------|-------------|
| `gamedev-loc-manager` | `/localize` | user-invocable | Localization workflow: translation management, string extraction, context notes, RTL support, cultural adaptation review. |
| `gamedev-accessibility` | `/a11y` | user-invocable | Accessibility: WCAG game guidelines, colorblind modes, subtitle systems, input remapping, difficulty assists, screen reader support. |

**Total: 51 skills** across 12 agent groups.

---

## 4. Proposed Lobster Workflows

### 4.1 `concept-to-gdd.lobster`
**Trigger:** `/workflow gdd`
**Pipeline:**
1. **Brainstorm** → User provides game concept, agent asks clarifying questions
2. **Market Scan** → web_search for similar games, genre trends
3. **Draft GDD** → Generate structured GDD using `gdd-writer` skill
4. **Balance Pass** → Run economy simulation via `balance-sim`
5. **Approval Gate** → User reviews, approves or requests revision
6. **Finalize** → Write GDD to file, store in memory

### 4.2 `launch-checklist.lobster`
**Trigger:** `/workflow launch`
**Pipeline:**
1. **Store Readiness** → Check store page, screenshots, descriptions
2. **QA Sign-off** → Verify test checklist completion
3. **Legal Check** → EULA, privacy policy, age ratings
4. **Marketing Prep** → Press kit, trailer, social posts ready
5. **Approval Gate** → Final go/no-go decision
6. **Execute Launch** → Post announcements, flip store page live

### 4.3 `devlog-publish.lobster`
**Trigger:** `/workflow devlog`
**Pipeline:**
1. **Collect Changes** → Query memory for recent progress
2. **Draft Post** → Generate devlog via `devlog-writer`
3. **Review Gate** → User approves content
4. **Format** → Convert to platform-specific formats
5. **Distribute** → Post to Discord, social media via message tool

### 4.4 `release-pipeline.lobster`
**Trigger:** `/workflow release`
**Pipeline:**
1. **Version Bump** → Determine version, update configs
2. **Changelog** → Generate from commit history / memory
3. **Build Verification** → Exec build scripts, check output
4. **Test Gate** → Run automated tests
5. **Approval Gate** → User sign-off
6. **Deploy** → Execute deployment scripts
7. **Announce** → Draft and send release notes

### 4.5 `market-analysis.lobster`
**Trigger:** `/workflow marketanalysis`
**Pipeline:**
1. **Genre Scan** → web_search for top games in genre
2. **Competitor Deep-dive** → Fetch store pages, analyze reviews
3. **Pricing Analysis** → Compare price points, regional pricing
4. **Audience Profile** → Demographics, platform preferences
5. **Report Generation** → Compile findings into structured report

### 4.6 `bug-triage.lobster`
**Trigger:** `/workflow triage`
**Pipeline:**
1. **Input** → User describes bug or pastes crash log
2. **Classify** → Severity, category, affected systems
3. **Analyze** → Root cause hypothesis, similar known issues
4. **Prioritize** → Impact vs effort matrix
5. **Action** → Suggested fix approach, estimated effort

---

## 5. Proposed Hooks

### 5.1 `session-gamedev-context`
**Event:** `command:new`
**Purpose:** Load game project context when new session starts.
**Behavior:**
- Read project config from memory (game name, engine, genre, phase)
- Inject as system context for session
- Enable relevant skill subset based on current dev phase

### 5.2 `build-notifier`
**Event:** `agent:bootstrap` (or custom trigger)
**Purpose:** Monitor build output directory, notify on new builds.
**Behavior:**
- Watch configured build path
- On new build detected → message to configured channels
- Include build size, version, platform info

### 5.3 `milestone-logger`
**Event:** `command:stop`
**Purpose:** Auto-log session achievements to progress tracker.
**Behavior:**
- Summarize what was accomplished in session
- Append to progress memory
- Update milestone tracking

---

## 6. Proposed Cron Jobs

| Job | Schedule | Description |
|-----|----------|-------------|
| `competitor-monitor` | Daily 9:00 AM | web_search for news about competitor games, genre trends. Deliver summary to Telegram. |
| `weekly-progress-digest` | Weekly Monday 10:00 AM | Compile memory-based progress report. Post to Discord. |
| `social-media-reminder` | Daily 2:00 PM | Remind about content calendar items due today. Suggest post drafts. |
| `wishlist-tracker` | Weekly Friday 6:00 PM | Check Steam wishlist trends (if API accessible). Report changes. |
| `crash-monitor` | Every 6 hours | Check configured error tracking service. Alert on spike in crashes. |

---

## 7. Implementation Strategy

### Phase 1: Core Foundation (Week 1-2)
**Priority:** Skills that any indie dev needs immediately
- `gamedev-gdd-writer` — Core design documentation
- `gamedev-story-writer` — Narrative foundation
- `gamedev-code-architect` — Architecture guidance
- `gamedev-sprint-planner` — Project management
- `gamedev-market-researcher` — Market validation
- `gamedev-devlog-writer` — Communication
- Plugin manifest + project structure

### Phase 2: Production Support (Week 3-4)
**Priority:** Skills for active development phase
- `gamedev-code-review`, `gamedev-ai-behavior`, `gamedev-shader-helper`
- `gamedev-test-generator`, `gamedev-bug-triage`
- `gamedev-dialogue-writer`, `gamedev-worldbuilder`
- `gamedev-audio-designer`, `gamedev-music-brief`
- `gamedev-build-pipeline`
- Lobster workflows: `concept-to-gdd`, `bug-triage`

### Phase 3: Launch Preparation (Week 5-6)
**Priority:** Marketing and business skills
- `gamedev-store-optimizer`, `gamedev-trailer-script`
- `gamedev-social-manager`, `gamedev-press-kit`
- `gamedev-ad-writer`, `gamedev-community-mod`
- `gamedev-business-plan`, `gamedev-monetization`
- `gamedev-legal-templates`
- Lobster workflows: `launch-checklist`, `devlog-publish`

### Phase 4: Post-Launch & Polish (Week 7-8)
**Priority:** Analytics, live ops, remaining skills
- All Analytics skills, Infrastructure skills, Localization skills
- Remaining Art, Audio, QA skills
- All hooks and cron jobs
- Lobster workflows: `release-pipeline`, `market-analysis`
- Final testing, documentation, ClawHub publishing

---

## 8. Skill File Format Template

```markdown
---
name: gamedev-gdd-writer
description: "Generate and iterate Game Design Documents for indie games"
user-invocable: true
metadata: {"openclaw":{"emoji":"🎮","homepage":"https://github.com/your-org/indie-gamedev-kit","always":true}}
---

# GDD Writer — Indie Game Design Document Generator

You are an expert game designer specializing in indie game development.
When the user invokes this skill, help them create or iterate on a
Game Design Document (GDD).

## Capabilities
- Generate structured GDD from a game concept
- Iterate on existing GDD sections
- Provide genre-specific templates (platformer, RPG, roguelike, etc.)
- Suggest core loop improvements
- Define target audience and USP

## Output Format
Use structured markdown with these sections:
1. Overview (title, genre, platform, elevator pitch)
2. Core Gameplay Loop
3. Mechanics & Systems
4. Progression & Economy
5. Art & Audio Direction (high-level)
6. Target Audience & Market Positioning
7. Scope & Timeline Estimate

## Instructions
- Ask clarifying questions before generating
- Reference the user's game project context from memory if available
- Keep scope realistic for indie team size
- Suggest playtesting validation for key assumptions
- Use {baseDir} for file references
```

---

## 9. Plugin Manifest

```json
{
  "name": "indie-gamedev-kit",
  "version": "1.0.0",
  "description": "Complete skill kit for indie game developers — 51 skills, 6 workflows, 3 hooks",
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
  "hooks": ["hooks/session-gamedev-context", "hooks/build-notifier", "hooks/milestone-logger"],
  "homepage": "https://github.com/your-org/indie-gamedev-kit"
}
```

---

## 10. Risk Assessment

| Risk | Severity | Mitigation |
|------|----------|------------|
| Token budget blowout (51 skills × ~24 tokens) | Medium | Gating: only load skills relevant to current dev phase. Use `metadata.openclaw.requires` for conditional loading. |
| Skill overlap/confusion | Medium | Clear naming convention (`gamedev-*` prefix), distinct slash commands, categorized documentation. |
| Engine-specific knowledge gaps | Low | Skills provide patterns, not engine-specific code. User configures engine preference in memory. |
| ClawHub naming collisions | Low | `gamedev-` prefix ensures namespace. Register early. |
| Lobster pipeline failures | Medium | Each step has timeout/retry. Approval gates prevent unattended errors. |
| Stale market research data | Low | Cron-based monitoring keeps data fresh. web_search provides real-time results. |
| Maintainability of 51 skills | High | Modular design, automated testing of skill format, community contribution model. |

---

## 11. Success Metrics

- **Adoption:** 100+ installs on ClawHub within first 3 months
- **Coverage:** All 12 agent groups functional with at least 1 skill each
- **Workflow completion:** 80%+ success rate on Lobster workflows
- **User retention:** Users activate 5+ skills per session on average
- **Community:** 10+ community contributions within 6 months
- **First-mover:** Establish `gamedev-*` namespace before competitors

---

## 12. Unresolved Questions

1. **Memory structure:** How to best organize persistent game project data in OpenClaw memory? Need to test memory_search API capabilities for structured project data.
2. **Cross-skill coordination:** When multiple skills are loaded, how to prevent conflicting instructions? Need to test system prompt behavior with 10+ active skills.
3. **Lobster maturity:** Lobster is relatively new — need to validate workflow complexity limits and error handling in practice.
4. **Asset file handling:** Skills can generate text but can't create binary assets (images, audio). How to bridge the gap? Possibly integrate with AI asset generation APIs (DALL-E, Suno, etc.) via custom tools.
5. **Version gating:** How to handle skills that only apply to certain dev phases (pre-production vs production vs post-launch)? Config-based or memory-based gating?
6. **ClawHub publishing process:** Need to verify bulk publishing workflow and review process for 51 skills.
