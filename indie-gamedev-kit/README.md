# Indie Game Developer Kit for OpenClaw

Complete AI-powered toolkit for indie game development — 51 skills, 6 workflows, 3 hooks, 5 cron jobs.

![Version](https://img.shields.io/badge/version-0.2.0-blue)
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

## Available Skills (23 of 51)

### Game Design (5)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-gdd-writer` | `/gdd` | Generate and iterate Game Design Documents |
| `gamedev-level-designer` | `/leveldesign` | Level layouts, pacing charts, difficulty curves |
| `gamedev-balance-sim` | `/balance` | Economy balance — currencies, XP curves, drop rates |
| `gamedev-ux-architect` | `/gameux` | UI/UX wireframes, HUD layouts, user flows |
| `gamedev-quest-designer` | `/quest` | Quest structures, branching trees, reward tables |

### Programming (4)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-code-architect` | `/gamearch` | Game architecture — ECS, state machines, patterns |
| `gamedev-code-review` | `/gamereview` | Game-specific code review — perf, memory, bugs |
| `gamedev-ai-behavior` | `/npcai` | NPC AI — behavior trees, FSMs, pathfinding |
| `gamedev-shader-helper` | `/shader` | Shader code — GLSL, HLSL, visual effects |

### Narrative (3)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-story-writer` | `/story` | Story arcs, beat sheets, character development |
| `gamedev-dialogue-writer` | `/dialogue` | Branching dialogue, NPC barks, Ink/Yarn output |
| `gamedev-worldbuilder` | `/worldbuild` | Lore, factions, geography, codex entries |

### QA & Testing (2)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-test-generator` | `/testgen` | Test cases from feature descriptions |
| `gamedev-bug-triage` | `/bugtriage` | Bug classification, severity, fix suggestions |

### Audio & Sound (3)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-audio-designer` | `/audiodesign` | SFX lists, layering specs, adaptive audio |
| `gamedev-music-brief` | `/musicbrief` | Composer briefs — mood, tempo, instrumentation |
| `gamedev-audio-integration` | `/audioint` | Audio middleware setup — FMOD, Wwise |

### Art & Visual (1)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-animation-planner` | `/animpln` | Animation state machines, blend trees, timing |

### Build & Infrastructure (1)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-build-pipeline` | `/buildpipe` | CI/CD for game builds, GitHub Actions |

### Marketing (2)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-devlog-writer` | `/devlog` | Draft devlog posts for Steam, itch.io, Reddit |
| `gamedev-store-optimizer` | `/storepage` | Store page optimization — descriptions, tags, SEO |

### Business (1)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-market-researcher` | `/market` | Competitor analysis, pricing, market sizing |

### Project Management (1)

| Skill | Command | Description |
|-------|---------|-------------|
| `gamedev-sprint-planner` | `/sprint` | Sprint planning, task breakdown, milestones |

### Coming Soon (28 More Skills)

**Programming:** `gamedev-platform-guide` `/platform`
**Art & Visual:** `gamedev-art-director` `/artdir` | `gamedev-asset-pipeline` `/assetpipe` | `gamedev-vfx-designer` `/vfx`
**Narrative:** `gamedev-loc-prep` `/locprep`
**QA:** `gamedev-playtest-guide` `/playtest` | `gamedev-perf-checker` `/perfcheck`
**Marketing:** `gamedev-trailer-script` `/trailer` | `gamedev-social-manager` `/social` | `gamedev-press-kit` `/presskit` | `gamedev-community-mod` `/community` | `gamedev-ad-writer` `/adcopy`
**Business:** `gamedev-monetization` `/monetize` | `gamedev-business-plan` `/bizplan` | `gamedev-legal-templates` `/legal` | `gamedev-pitch-writer` `/pitch`
**Project Mgmt:** `gamedev-progress-reporter` `/progress` | `gamedev-release-manager` `/release` | `gamedev-meeting-notes` `/standup`
**Analytics:** `gamedev-analytics-setup` `/analytics` | `gamedev-retention-analyzer` `/retention` | `gamedev-ab-tester` `/abtest` | `gamedev-liveops-planner` `/liveops`
**Infrastructure:** `gamedev-backend-architect` `/backend` | `gamedev-cloud-guide` `/cloudsetup` | `gamedev-security-audit` `/secaudit`
**Localization:** `gamedev-loc-manager` `/localize` | `gamedev-accessibility` `/a11y`

---

## Workflows

| Workflow | Trigger | Status | Description |
|----------|---------|--------|-------------|
| **Concept to GDD** | `/workflow gdd` | Available | Brainstorm -> market scan -> draft GDD -> balance review -> approval -> finalize |
| **Bug Triage** | `/workflow triage` | Available | Parse report -> classify -> analyze root cause -> prioritize -> action plan |
| Launch Checklist | `/workflow launch` | Coming Soon | Pre-launch validation across store, marketing, QA, legal |
| Devlog Publishing | `/workflow devlog` | Coming Soon | Draft, review, format, cross-post devlogs |
| Release Pipeline | `/workflow release` | Coming Soon | Version bump, changelog, build, test, deploy, announce |
| Market Analysis | `/workflow marketanalysis` | Coming Soon | Deep competitor research, pricing, positioning |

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
│   ├── art-visual/         # Animation planning (more coming)
│   ├── audio-sound/        # Sound design, music briefs, middleware
│   ├── narrative/          # Story, dialogue, worldbuilding
│   ├── qa-testing/         # Test generation, bug triage
│   ├── marketing/          # Store pages, devlogs (more coming)
│   ├── business/           # Market research (more coming)
│   ├── project-mgmt/       # Sprint planning (more coming)
│   ├── analytics/          # Coming in Phase 4
│   ├── infrastructure/     # Coming in Phase 4
│   └── localization/       # Coming in Phase 4
├── workflows/              # Lobster workflow files (2 available)
├── hooks/                  # Event-driven automation (coming Phase 4)
├── cron/                   # Scheduled background jobs (coming Phase 4)
├── openclaw.plugin.json    # Plugin manifest
├── CONTRIBUTING.md         # Skill template and contribution guide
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

### Design NPC AI

```
/npcai I need a patrol-chase-attack AI for guards in my stealth game.
They should have sight cones, hearing, and alert levels.
```

### Run Concept-to-GDD Workflow

```
/workflow gdd A survival crafting game on a sentient planet
that reshapes terrain based on player actions.
```

### Triage a Bug

```
/bugtriage Player falls through floor on Level 3 when dash-jumping
near edges. Happened 3 times. Windows build, Steam Deck also affected.
```

---

## Roadmap

| Version | Phase | Content |
|---------|-------|---------|
| v0.1.0 | Phase 1: Core Foundation | 7 priority skills, plugin manifest |
| **v0.2.0** | **Phase 2: Production Support** | **+16 skills, 2 workflows, CONTRIBUTING.md** |
| v0.3.0 | Phase 3: Launch Preparation | +15 skills, 2 workflows |
| v0.4.0 | Phase 4: Post-Launch & Polish | +13 skills, 2 workflows, 3 hooks, 5 cron jobs |

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the skill template format, Lobster workflow conventions, and submission guidelines.

---

## Support

- [GitHub Issues](https://github.com/indie-gamedev-kit/openclaw-skills/issues)
- [OpenClaw Docs](https://docs.openclaw.ai/)

## License

MIT License — see [LICENSE](LICENSE) for details.

Built for indie game developers by indie game developers.
