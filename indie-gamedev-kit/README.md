# Indie Game Developer Kit for OpenClaw

Complete AI-powered toolkit for indie game development — 51 skills, 6 workflows, 3 hooks, 5 cron jobs.

![Version](https://img.shields.io/badge/version-0.1.0-blue)
![Skills](https://img.shields.io/badge/skills-51-green)
![License](https://img.shields.io/badge/license-MIT-orange)

---

## Quick Start

```bash
# Install from ClawHub
clawhub install indie-gamedev-kit

# Set development phase (preproduction, production, launch, postlaunch)
claw config set GAMEDEV_PHASE "preproduction"

# Try your first skill
/gdd Create a roguelike deckbuilder about sushi chefs
```

---

## Phase 1 Skills (Available Now)

| Skill | Command | Group | Description |
|-------|---------|-------|-------------|
| `gamedev-gdd-writer` | `/gdd` | Game Design | Generate comprehensive Game Design Documents with mechanics, progression, scope |
| `gamedev-story-writer` | `/story` | Narrative | Story arcs, beat sheets, character development, branching narratives |
| `gamedev-code-architect` | `/gamearch` | Programming | Game architecture — ECS, state machines, event systems, engine-agnostic patterns |
| `gamedev-sprint-planner` | `/sprint` | Project Mgmt | Break features into tasks, estimate effort, plan milestones, track progress |
| `gamedev-market-researcher` | `/market` | Business | Competitor analysis, pricing strategy, audience profiling, market sizing |
| `gamedev-devlog-writer` | `/devlog` | Marketing | Draft engaging devlog posts for Steam, itch.io, Reddit, Twitter |
| `gamedev-store-optimizer` | `/storepage` | Marketing | Steam/itch.io descriptions, tags, SEO keywords, capsule specs, A/B variants |

### Coming Soon (44 More Skills)

**Game Design (4 more)**
`gamedev-level-designer` `/leveldesign` | `gamedev-balance-sim` `/balance` | `gamedev-ux-architect` `/gameux` | `gamedev-quest-designer` `/quest`

**Programming (5 more)**
`gamedev-code-review` `/gamereview` | `gamedev-ai-behavior` `/npcai` | `gamedev-shader-helper` `/shader` | `gamedev-build-pipeline` `/buildpipe` | `gamedev-platform-guide` `/platform`

**Art & Visual (4)**
`gamedev-art-director` `/artdir` | `gamedev-asset-pipeline` `/assetpipe` | `gamedev-animation-planner` `/animpln` | `gamedev-vfx-designer` `/vfx`

**Audio & Sound (3)**
`gamedev-audio-designer` `/audiodesign` | `gamedev-music-brief` `/musicbrief` | `gamedev-audio-integration` `/audioint`

**Narrative (3 more)**
`gamedev-dialogue-writer` `/dialogue` | `gamedev-worldbuilder` `/worldbuild` | `gamedev-loc-prep` `/locprep`

**QA & Testing (4)**
`gamedev-test-generator` `/testgen` | `gamedev-bug-triage` `/bugtriage` | `gamedev-playtest-guide` `/playtest` | `gamedev-perf-checker` `/perfcheck`

**Marketing (5 more)**
`gamedev-trailer-script` `/trailer` | `gamedev-social-manager` `/social` | `gamedev-press-kit` `/presskit` | `gamedev-community-mod` `/community` | `gamedev-ad-writer` `/adcopy`

**Business (4 more)**
`gamedev-monetization` `/monetize` | `gamedev-business-plan` `/bizplan` | `gamedev-legal-templates` `/legal` | `gamedev-pitch-writer` `/pitch`

**Project Mgmt (3 more)**
`gamedev-progress-reporter` `/progress` | `gamedev-release-manager` `/release` | `gamedev-meeting-notes` `/standup`

**Analytics & Live Ops (4)**
`gamedev-analytics-setup` `/analytics` | `gamedev-retention-analyzer` `/retention` | `gamedev-ab-tester` `/abtest` | `gamedev-liveops-planner` `/liveops`

**Infrastructure (3)**
`gamedev-backend-architect` `/backend` | `gamedev-cloud-guide` `/cloudsetup` | `gamedev-security-audit` `/secaudit`

**Localization & Accessibility (2)**
`gamedev-loc-manager` `/localize` | `gamedev-accessibility` `/a11y`

---

## Workflows (Coming Soon)

| Workflow | Trigger | Description |
|----------|---------|-------------|
| Concept to GDD | `/workflow gdd` | Transform rough idea into complete GDD with market validation |
| Launch Checklist | `/workflow launch` | Pre-launch validation across store, marketing, QA, legal |
| Devlog Publishing | `/workflow devlog` | Draft, review, format, cross-post devlogs to multiple platforms |
| Release Pipeline | `/workflow release` | Version bump, changelog, build, test, deploy, announce |
| Market Analysis | `/workflow marketanalysis` | Deep competitor research, pricing, audience, positioning |
| Bug Triage | `/workflow triage` | Classify severity, root-cause hypothesis, prioritize, suggest fix |

---

## Configuration

### Phase Gating

Skills auto-load based on development phase via `GAMEDEV_PHASE` env var:

| Phase | Skills Available |
|-------|----------------|
| `preproduction` | Design, planning, prototyping, market research |
| `production` | Development, asset creation, testing, devlogs |
| `launch` | Store optimization, marketing, community, launch checklists |
| `postlaunch` | Analytics, live ops, retention, updates |

```bash
claw config set GAMEDEV_PHASE "production"
# Use "all" to access every skill regardless of phase
```

---

## Project Structure

```
indie-gamedev-kit/
├── skills/
│   ├── game-design/        # GDD, level design, balance, UX, quests
│   ├── programming/        # Architecture, code review, AI, shaders, builds
│   ├── art-visual/         # Art direction, asset pipeline, animation, VFX
│   ├── audio-sound/        # Sound design, music briefs, middleware
│   ├── narrative/          # Story, dialogue, worldbuilding, loc prep
│   ├── qa-testing/         # Test generation, bug triage, playtests, perf
│   ├── marketing/          # Store pages, devlogs, trailers, social, ads
│   ├── business/           # Market research, monetization, legal, pitches
│   ├── project-mgmt/       # Sprints, progress reports, releases, standups
│   ├── analytics/          # Analytics setup, retention, A/B testing, live ops
│   ├── infrastructure/     # Backend, cloud services, security
│   └── localization/       # Localization management, accessibility
├── workflows/              # Lobster workflow files
├── hooks/                  # Event-driven automation
├── cron/                   # Scheduled background jobs
├── openclaw.plugin.json    # Plugin manifest
└── README.md
```

---

## Examples

### Generate a Game Design Document

```
/gdd Create a cozy puzzle game about organizing a magical library.
Players sort enchanted books by color, theme, and magical properties.
Inspired by A Little to the Left and Unpacking.
```

### Research Market for Your Concept

```
/market Vampire Survivors-like but with tower defense elements.
Set in a sci-fi space station.
```

### Optimize Your Steam Store Page

```
/storepage My game is Chrono Slash, a time-manipulation action platformer
where every death creates a ghost ally. Speedrun-friendly with leaderboards.
```

### Draft a Development Update

```
/devlog This week: added boss fight, optimized rendering for Steam Deck,
redesigned UI tooltips. Next week: gamepad support and achievements.
```

---

## Roadmap

| Version | Phase | Content |
|---------|-------|---------|
| **v0.1.0** | Phase 1: Core Foundation | 7 priority skills, plugin manifest, project structure |
| v0.2.0 | Phase 2: Production Support | +16 skills, 2 workflows (concept-to-gdd, bug-triage) |
| v0.3.0 | Phase 3: Launch Preparation | +15 skills, 2 workflows (launch-checklist, devlog-publish) |
| v0.4.0 | Phase 4: Post-Launch & Polish | +13 skills, 2 workflows, 3 hooks, 5 cron jobs, ClawHub publish |

---

## Contributing

1. **New Skills** — Create a `SKILL.md` following the format in existing skills
2. **Workflows** — Propose Lobster workflow files for common gamedev pipelines
3. **Documentation** — Improve guides, add examples, fix typos

---

## Support

- [GitHub Issues](https://github.com/indie-gamedev-kit/openclaw-skills/issues)
- [OpenClaw Docs](https://docs.openclaw.ai/)

## License

MIT License — see [LICENSE](LICENSE) for details.

Built for indie game developers by indie game developers.
