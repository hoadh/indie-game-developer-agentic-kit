# Indie Game Developer Kit for OpenClaw

Complete AI-powered toolkit for indie game development — 51 skills, 6 workflows, 3 hooks, 5 cron jobs.

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Skills](https://img.shields.io/badge/skills-51-green)
![License](https://img.shields.io/badge/license-MIT-orange)

---

## Quick Start

```bash
clawhub install indie-gamedev-kit
claw config set GAMEDEV_PHASE "preproduction"
/gdd Create a roguelike deckbuilder about sushi chefs
```

---

## All Skills (51)

### Game Design (5)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-gdd-writer` | `/gdd` | Generate and iterate Game Design Documents |
| `gamedev-level-designer` | `/leveldesign` | Level layouts, pacing charts, difficulty curves |
| `gamedev-balance-sim` | `/balance` | Economy balance — currencies, XP curves, drop rates |
| `gamedev-ux-architect` | `/gameux` | UI/UX wireframes, HUD layouts, user flows |
| `gamedev-quest-designer` | `/quest` | Quest structures, branching trees, reward tables |

### Programming (6)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-code-architect` | `/gamearch` | Game architecture — ECS, state machines, patterns |
| `gamedev-code-review` | `/gamereview` | Game-specific code review — perf, memory, bugs |
| `gamedev-ai-behavior` | `/npcai` | NPC AI — behavior trees, FSMs, pathfinding |
| `gamedev-shader-helper` | `/shader` | Shader code — GLSL, HLSL, visual effects |
| `gamedev-build-pipeline` | `/buildpipe` | CI/CD for game builds, GitHub Actions |
| `gamedev-platform-guide` | `/platform` | Platform integration — Steamworks, console SDKs, certification |

### Narrative (4)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-story-writer` | `/story` | Story arcs, beat sheets, character development |
| `gamedev-dialogue-writer` | `/dialogue` | Branching dialogue, NPC barks, Ink/Yarn output |
| `gamedev-worldbuilder` | `/worldbuild` | Lore, factions, geography, codex entries |
| `gamedev-loc-prep` | `/locprep` | Localization prep — string audits, context notes |

### QA & Testing (4)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-test-generator` | `/testgen` | Test cases from feature descriptions |
| `gamedev-bug-triage` | `/bugtriage` | Bug classification, severity, fix suggestions |
| `gamedev-perf-checker` | `/perfcheck` | Performance audit — draw calls, memory, GPU |
| `gamedev-playtest-guide` | `/playtest` | Playtest sessions — surveys, metrics, analysis |

### Audio & Sound (3)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-audio-designer` | `/audiodesign` | SFX lists, layering specs, adaptive audio |
| `gamedev-music-brief` | `/musicbrief` | Composer briefs — mood, tempo, instrumentation |
| `gamedev-audio-integration` | `/audioint` | Audio middleware setup — FMOD, Wwise |

### Art & Visual (4)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-animation-planner` | `/animpln` | Animation state machines, blend trees, timing |
| `gamedev-art-director` | `/artdir` | Style guides, color palettes, visual rules |
| `gamedev-asset-pipeline` | `/assetpipe` | Naming conventions, folder structure, formats |
| `gamedev-vfx-designer` | `/vfx` | Particle specs, post-processing, screen effects |

### Marketing (7)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-devlog-writer` | `/devlog` | Draft devlog posts for Steam, itch.io, Reddit |
| `gamedev-store-optimizer` | `/storepage` | Store page optimization — descriptions, tags, SEO |
| `gamedev-trailer-script` | `/trailer` | Trailer storyboards, shot lists, music cues |
| `gamedev-social-manager` | `/social` | Content calendar, platform-specific posts |
| `gamedev-press-kit` | `/presskit` | Press kits — factsheet, descriptions, media list |
| `gamedev-ad-writer` | `/adcopy` | Ad copy for Facebook, Google, TikTok — A/B variants |
| `gamedev-community-mod` | `/community` | Discord setup, events, moderation guidelines |

### Business (6)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-market-researcher` | `/market` | Competitor analysis, pricing, market sizing |
| `gamedev-monetization` | `/monetize` | Pricing models, IAP, DLC, ethical strategies |
| `gamedev-business-plan` | `/bizplan` | Financial projections, costs, revenue forecasts |
| `gamedev-legal-templates` | `/legal` | EULA, ToS, privacy policy templates |
| `gamedev-pitch-writer` | `/pitch` | Publisher pitch decks, elevator pitches, grants |
| `gamedev-progress-reporter` | `/progress` | Progress reports, milestone tracking, burndown |

### Project Management (3)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-sprint-planner` | `/sprint` | Sprint planning, task breakdown, milestones |
| `gamedev-release-manager` | `/release` | Versioning, changelogs, release notes, submissions |
| `gamedev-meeting-notes` | `/standup` | Standup notes, retro templates, decision logs |

### Analytics (4)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-analytics-setup` | `/analytics` | Event taxonomy, KPI definitions, dashboard specs |
| `gamedev-retention-analyzer` | `/retention` | D1/D7/D30 retention, churn patterns, re-engagement |
| `gamedev-ab-tester` | `/abtest` | A/B test design — hypothesis, sample size, results |
| `gamedev-liveops-planner` | `/liveops` | Live events, seasonal content, server-side config |

### Infrastructure (3)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-backend-architect` | `/backend` | Game backend — servers, DB schema, APIs, matchmaking |
| `gamedev-cloud-guide` | `/cloudsetup` | Cloud services — Firebase, PlayFab, Supabase, Nakama |
| `gamedev-security-audit` | `/secaudit` | Security audit — anti-cheat, validation, encryption |

### Localization (2)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-loc-manager` | `/localize` | Localization workflow — string extraction, QA |
| `gamedev-accessibility` | `/a11y` | Accessibility — colorblind, subtitles, input remapping |

---

## Workflows (6)

| Workflow | Trigger | Description |
|----------|---------|-------------|
| **Concept to GDD** | `/workflow gdd` | Brainstorm -> market scan -> draft GDD -> balance review -> approval -> finalize |
| **Bug Triage** | `/workflow triage` | Parse report -> classify -> analyze -> prioritize -> action plan |
| **Launch Checklist** | `/workflow launch` | Store -> QA -> legal -> marketing readiness -> approval -> execute |
| **Devlog Publishing** | `/workflow devlog` | Collect changes -> draft -> review -> format per platform -> distribute |
| **Release Pipeline** | `/workflow release` | Version bump -> changelog -> build verify -> test gate -> approval -> deploy -> announce |
| **Market Analysis** | `/workflow marketanalysis` | Genre scan -> competitor deep-dive -> pricing -> audience -> report |

---

## Hooks (3)

| Hook | Event | Description |
|------|-------|-------------|
| `session-gamedev-context` | `command:new` | Load game project context from memory, inject into system prompt |
| `build-notifier` | `agent:bootstrap` | Detect new builds, notify configured channels |
| `milestone-logger` | `command:stop` | Auto-log session achievements to progress memory |

---

## Cron Jobs (5)

| Job | Schedule | Description |
|-----|----------|-------------|
| `competitor-monitor` | Daily 9 AM | Scan competitor news, updates, market moves |
| `weekly-progress-digest` | Monday 10 AM | Compile weekly progress and milestone status |
| `social-media-reminder` | Daily 2 PM | Content calendar check and posting reminders |
| `wishlist-tracker` | Friday 6 PM | Steam wishlist trend tracking and analysis |
| `crash-monitor` | Every 6 hours | Monitor crash rates, alert on spikes above baseline |

---

## Configuration

### Phase Gating

Skills auto-load based on `GAMEDEV_PHASE` env var:

| Phase | Skills Available |
|-------|-----------------|
| `preproduction` | Design, planning, prototyping, market research |
| `production` | Development, asset creation, testing, devlogs |
| `launch` | Store optimization, marketing, community, launch checklists |
| `postlaunch` | Analytics, live ops, retention, updates |

```bash
claw config set GAMEDEV_PHASE "production"
# Use "all" to access every skill regardless of phase
```

### Project Memory

Store your project config in memory for hooks and cron jobs:

```bash
claw memory set gamedev:project:current '{
  "name": "My Game",
  "engine": "Godot",
  "genre": "roguelike",
  "phase": "production",
  "platforms": ["Steam", "itch.io"],
  "competitors": ["Hades", "Dead Cells", "Slay the Spire"]
}'
```

### Cron Setup

Copy cron configs to your OpenClaw cron directory:

```bash
cp indie-gamedev-kit/cron/*.json ~/.openclaw/cron/
# Edit configs to set your timezone and alert channel
```

---

## Project Structure

```
indie-gamedev-kit/
├── skills/
│   ├── game-design/        # 5 skills: GDD, levels, balance, UX, quests
│   ├── programming/        # 6 skills: architecture, review, AI, shaders, CI/CD, platform
│   ├── art-visual/         # 4 skills: animation, art direction, assets, VFX
│   ├── audio-sound/        # 3 skills: SFX, music briefs, middleware
│   ├── narrative/          # 4 skills: story, dialogue, worldbuilding, loc prep
│   ├── qa-testing/         # 4 skills: tests, bug triage, perf, playtests
│   ├── marketing/          # 7 skills: store, devlogs, trailers, social, ads
│   ├── business/           # 6 skills: market, monetization, legal, pitches, progress
│   ├── project-mgmt/       # 3 skills: sprints, releases, meetings
│   ├── analytics/          # 4 skills: analytics, retention, A/B, live ops
│   ├── infrastructure/     # 3 skills: backend, cloud, security
│   └── localization/       # 2 skills: loc management, accessibility
├── workflows/              # 6 Lobster workflows
├── hooks/                  # 3 event hooks (HOOK.md + handler.js)
│   ├── session-gamedev-context/
│   ├── build-notifier/
│   └── milestone-logger/
├── cron/                   # 5 scheduled job configs
├── openclaw.plugin.json
├── CONTRIBUTING.md
└── README.md
```

---

## Examples

### Generate a Game Design Document
```
/gdd Create a cozy puzzle game about organizing a magical library
```

### Script a Game Trailer
```
/trailer 60-second reveal trailer for our pixel art metroidvania
with time-rewind mechanics. Target: Steam Next Fest.
```

### Design Monetization Strategy
```
/monetize Roguelike deckbuilder, $14.99 launch price.
Should we add cosmetic DLC or expansion packs?
```

### Set Up Analytics
```
/analytics Design event taxonomy for our mobile puzzle game.
Track: level completion, IAP, session length, tutorial funnel.
```

### Run Security Audit
```
/secaudit Audit our multiplayer card game. Server-authoritative
with client prediction. Using PlayFab for backend.
```

### Plan a Live Event
```
/liveops Design a 2-week Halloween event for our roguelike.
Include: themed rewards, limited-time shop, daily challenges.
```

---

## Roadmap

| Version | Phase | Content |
|---------|-------|---------|
| v0.1.0 | Phase 1: Core Foundation | 7 priority skills, plugin manifest |
| v0.2.0 | Phase 2: Production Support | +16 skills, 2 workflows |
| v0.3.0 | Phase 3: Launch Preparation | +15 skills, 2 workflows |
| **v1.0.0** | **Phase 4: Post-Launch & Polish** | **+13 skills, 2 workflows, 3 hooks, 5 cron jobs** |

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the skill template format, Lobster workflow conventions, and submission guidelines.

## Support

- [GitHub Issues](https://github.com/indie-gamedev-kit/openclaw-skills/issues)
- [OpenClaw Docs](https://docs.openclaw.ai/)

## License

MIT License — see [LICENSE](LICENSE) for details.

Built for indie game developers by indie game developers.
