# Indie Game Developer Kit for OpenClaw

Complete AI-powered toolkit for indie game development — 51 skills, 6 workflows, 3 hooks, 5 cron jobs.

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Skills](https://img.shields.io/badge/skills-51-green)
![License](https://img.shields.io/badge/license-MIT-orange)

---

## Table of Contents

- [Quick Start](#quick-start)
- [Deployment Guide](#deployment-guide)
  - [Option A: Native Install](#option-a-native-install-recommended)
  - [Option B: Docker](#option-b-docker)
  - [Option C: Docker Compose](#option-c-docker-compose-production)
- [Post-Install Configuration](#post-install-configuration)
  - [1. Install the Kit](#1-install-the-kit)
  - [2. Configure Phase Gating](#2-configure-phase-gating)
  - [3. Set Up Project Memory](#3-set-up-project-memory)
  - [4. Enable Lobster Workflows](#4-enable-lobster-workflows)
  - [5. Enable Hooks](#5-enable-hooks)
  - [6. Set Up Cron Jobs](#6-set-up-cron-jobs)
  - [7. Connect Channels](#7-connect-channels-optional)
- [All Skills (51)](#all-skills-51)
- [Workflows (6)](#workflows-6)
- [Hooks (3)](#hooks-3)
- [Cron Jobs (5)](#cron-jobs-5)
- [Examples](#examples)
- [Project Structure](#project-structure)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)

---

## Quick Start

```bash
# 1. Install OpenClaw
npm install -g openclaw@latest
openclaw onboard --install-daemon

# 2. Install this kit
clawhub install indie-gamedev-kit

# 3. Configure your phase
claw config set GAMEDEV_PHASE "preproduction"

# 4. Start using skills
/gdd Create a roguelike deckbuilder about sushi chefs
```

---

## Deployment Guide

### Prerequisites

| Requirement | Version | Notes |
|------------|---------|-------|
| Node.js | 22+ | Required for native install |
| npm | 10+ | Comes with Node.js |
| AI API Key | — | Anthropic (recommended), OpenAI, or OpenRouter |
| Docker | 24+ | Only for Docker deployment |
| Docker Compose | 2.20+ | Only for Docker Compose deployment |

### Option A: Native Install (Recommended)

Best for local development and single-user setups.

**Step 1: Install OpenClaw**

```bash
npm install -g openclaw@latest
```

**Step 2: Run onboarding wizard**

```bash
openclaw onboard --install-daemon
```

This will:
- Create `~/.openclaw/` config directory
- Generate `~/.openclaw/openclaw.json` config file
- Install the gateway daemon
- Prompt for API key setup

**Step 3: Set your API key**

Create `~/.openclaw/.env`:

```env
# Choose your AI provider (at least one required)
ANTHROPIC_API_KEY=sk-ant-xxxxx
# OPENAI_API_KEY=sk-xxxxx
# OPENROUTER_API_KEY=sk-or-xxxxx
```

**Step 4: Start the gateway**

```bash
openclaw gateway --port 18789
```

Verify at: http://127.0.0.1:18789/

**Step 5: Connect a channel**

```bash
openclaw channels login
```

Follow the prompts to connect Discord, Telegram, WhatsApp, or other channels.

---

### Option B: Docker

Best for isolated environments and servers.

**Step 1: Pull or build the image**

```bash
# Build locally
git clone https://github.com/anthropics/openclaw.git
cd openclaw
docker build -t openclaw:local -f Dockerfile .
```

**Step 2: Create config directory**

```bash
mkdir -p ~/.openclaw
```

**Step 3: Set environment variables**

Create `~/.openclaw/.env`:

```env
ANTHROPIC_API_KEY=sk-ant-xxxxx
```

**Step 4: Run onboarding**

```bash
docker run --rm -it \
  -v ~/.openclaw:/home/node/.openclaw \
  --env-file ~/.openclaw/.env \
  openclaw:local onboard
```

**Step 5: Start the gateway**

```bash
docker run -d \
  --name openclaw-gateway \
  --restart unless-stopped \
  -p 127.0.0.1:18789:18789 \
  -v ~/.openclaw:/home/node/.openclaw \
  --env-file ~/.openclaw/.env \
  openclaw:local gateway --port 18789
```

**Step 6: Install the kit inside the container**

```bash
docker exec -it openclaw-gateway clawhub install indie-gamedev-kit
```

---

### Option C: Docker Compose (Production)

Best for production deployments with full isolation.

**Step 1: Create project directory**

```bash
mkdir openclaw-gamedev && cd openclaw-gamedev
```

**Step 2: Create `.env` file**

```env
# === Required ===
ANTHROPIC_API_KEY=sk-ant-xxxxx

# === OpenClaw Settings ===
OPENCLAW_GATEWAY_PORT=18789

# === Game Dev Kit Settings ===
GAMEDEV_PHASE=preproduction

# === Channel Tokens (configure the ones you use) ===
# DISCORD_BOT_TOKEN=your-discord-bot-token
# TELEGRAM_BOT_TOKEN=your-telegram-bot-token

# === Optional ===
# OPENCLAW_HOME_VOLUME=openclaw-home
# OPENCLAW_EXTRA_MOUNTS=
# TZ=America/New_York
```

**Step 3: Create `docker-compose.yml`**

```yaml
services:
  openclaw-gateway:
    image: openclaw:local
    build:
      context: .
      dockerfile: Dockerfile
    container_name: openclaw-gateway
    restart: unless-stopped
    ports:
      - "127.0.0.1:${OPENCLAW_GATEWAY_PORT:-18789}:18789"
    volumes:
      - openclaw-config:/home/node/.openclaw
      - openclaw-workspace:/home/node/.openclaw/workspace
    env_file:
      - .env
    environment:
      - NODE_ENV=production
      - GAMEDEV_PHASE=${GAMEDEV_PHASE:-preproduction}
    healthcheck:
      test: ["CMD", "node", "dist/index.js", "health"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 15s
    deploy:
      resources:
        limits:
          memory: 2g
          cpus: "2"

  openclaw-cli:
    image: openclaw:local
    container_name: openclaw-cli
    profiles: ["cli"]
    volumes:
      - openclaw-config:/home/node/.openclaw
      - openclaw-workspace:/home/node/.openclaw/workspace
    env_file:
      - .env
    environment:
      - GAMEDEV_PHASE=${GAMEDEV_PHASE:-preproduction}
    entrypoint: ["openclaw"]
    command: ["--help"]

volumes:
  openclaw-config:
    driver: local
  openclaw-workspace:
    driver: local
```

**Step 4: Build and start**

```bash
# Build the image
docker compose build

# Run onboarding (first time only)
docker compose run --rm openclaw-cli onboard

# Start the gateway
docker compose up -d openclaw-gateway

# Verify
docker compose logs -f openclaw-gateway
```

**Step 5: Install the kit**

```bash
docker compose exec openclaw-gateway clawhub install indie-gamedev-kit
```

**Useful commands:**

```bash
# Open CLI shell
docker compose run --rm openclaw-cli sh

# View logs
docker compose logs -f openclaw-gateway

# Restart
docker compose restart openclaw-gateway

# Stop
docker compose down

# Stop and remove volumes (full reset)
docker compose down -v
```

---

## Post-Install Configuration

After deploying OpenClaw (native or Docker), follow these steps to configure the game dev kit.

### 1. Install the Kit

```bash
# From ClawHub (recommended)
clawhub install indie-gamedev-kit

# Or manually copy to skills directory
cp -r indie-gamedev-kit/skills/* ~/.openclaw/skills/
cp -r indie-gamedev-kit/workflows/* ~/.openclaw/workspace/workflows/
cp -r indie-gamedev-kit/hooks/* ~/.openclaw/hooks/
```

Verify installation:

```bash
# List installed skills (should show 51 gamedev-* skills)
openclaw skills list | grep gamedev
```

### 2. Configure Phase Gating

Skills auto-load based on `GAMEDEV_PHASE` env var. Set in `~/.openclaw/.env`:

```env
GAMEDEV_PHASE=preproduction
```

Or via CLI:

```bash
claw config set GAMEDEV_PHASE "preproduction"
```

| Phase | Skills Available | When to Use |
|-------|-----------------|-------------|
| `preproduction` | Design, planning, prototyping, market research | Concept and planning stage |
| `production` | Development, asset creation, testing, devlogs | Active development |
| `launch` | Store optimization, marketing, community, checklists | Preparing for release |
| `postlaunch` | Analytics, live ops, retention, updates | After release |
| `all` | Every skill loaded (51 total) | Full access |

### 3. Set Up Project Memory

Store your game project context so hooks and cron jobs can reference it:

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

Memory fields used by automation:

| Memory Key | Used By | Purpose |
|-----------|---------|---------|
| `gamedev:project:current` | session-gamedev-context hook | Inject project context at session start |
| `gamedev:project.competitors` | competitor-monitor cron | List of games to track |
| `gamedev:progress:log` | milestone-logger hook, weekly-digest cron | Session achievement log |
| `gamedev:marketing.calendar` | social-media-reminder cron | Content calendar entries |
| `gamedev:marketing.wishlists` | wishlist-tracker cron | Wishlist count snapshots |
| `gamedev:qa.crashBaseline` | crash-monitor cron | Crash rate baseline |
| `gamedev:build:current` | build-notifier hook | Latest build info |

### 4. Enable Lobster Workflows

Add Lobster to allowed tools in `~/.openclaw/openclaw.json`:

```json5
{
  tools: {
    alsoAllow: ["lobster"]
  }
}
```

Then trigger workflows via chat:

```
/workflow gdd
/workflow triage
/workflow launch
/workflow devlog
/workflow release
/workflow marketanalysis
```

### 5. Enable Hooks

Copy hooks to OpenClaw hooks directory and enable them:

```bash
# Copy hook files
cp -r indie-gamedev-kit/hooks/* ~/.openclaw/hooks/

# Enable each hook
openclaw hooks enable session-gamedev-context
openclaw hooks enable build-notifier
openclaw hooks enable milestone-logger
```

Or configure in `~/.openclaw/openclaw.json`:

```json5
{
  hooks: {
    internal: {
      enabled: true,
      entries: {
        "session-gamedev-context": { enabled: true },
        "build-notifier": { enabled: true },
        "milestone-logger": { enabled: true }
      }
    }
  }
}
```

### 6. Set Up Cron Jobs

**Step 1:** Enable cron in `~/.openclaw/openclaw.json`:

```json5
{
  cron: {
    enabled: true,
    maxConcurrentRuns: 1
  }
}
```

**Step 2:** Add jobs via CLI:

```bash
# Competitor monitor — daily 9 AM
openclaw cron add --name "competitor-monitor" \
  --cron "0 9 * * *" --tz "America/New_York" \
  --session isolated --announce \
  --message "Search for recent news about games similar to our competitors. Summarize with relevance scoring."

# Weekly progress digest — Monday 10 AM
openclaw cron add --name "weekly-progress-digest" \
  --cron "0 10 * * 1" --tz "America/New_York" \
  --session isolated --announce \
  --message "Compile weekly progress digest from gamedev:progress:log. Summarize tasks, features, bugs fixed."

# Social media reminder — daily 2 PM
openclaw cron add --name "social-media-reminder" \
  --cron "0 14 * * *" --tz "America/New_York" \
  --session isolated --announce \
  --message "Check content calendar for today. Flag #ScreenshotSaturday, #WishlistWednesday. Suggest post ideas."

# Wishlist tracker — Friday 6 PM
openclaw cron add --name "wishlist-tracker" \
  --cron "0 18 * * 5" --tz "America/New_York" \
  --session isolated --announce \
  --message "Track Steam wishlist trends. Compare against last week. Suggest tactics if growth is below target."

# Crash monitor — every 6 hours
openclaw cron add --name "crash-monitor" \
  --cron "0 */6 * * *" --tz "America/New_York" \
  --session isolated --announce \
  --message "Check crash monitoring. Alert if crash rate exceeds 2x baseline with top 3 crash signatures."
```

Or copy the template configs and customize:

```bash
cp indie-gamedev-kit/cron/*.json ~/.openclaw/cron/
# Edit each file to set your timezone and alert channel
```

**Step 3:** Verify jobs are running:

```bash
openclaw cron list
openclaw cron runs --id competitor-monitor --limit 5
```

### 7. Connect Channels (Optional)

Configure channels in `~/.openclaw/openclaw.json` for team access:

**Discord:**

```json5
{
  channels: {
    discord: {
      botToken: "${DISCORD_BOT_TOKEN}",
      dmPolicy: "pairing",
      guilds: {
        "your-guild-id": {
          channels: ["gamedev-chat", "bot-commands"]
        }
      }
    }
  }
}
```

**Telegram:**

```json5
{
  channels: {
    telegram: {
      botToken: "${TELEGRAM_BOT_TOKEN}",
      dmPolicy: "allowlist",
      allowFrom: ["your-telegram-id"]
    }
  }
}
```

**WhatsApp:**

```json5
{
  channels: {
    whatsapp: {
      allowFrom: ["+15555550123"],
      groups: {
        "*": { requireMention: true }
      }
    }
  }
}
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

### Run a Full Workflow
```
/workflow launch
# Walks through: store readiness -> QA signoff -> legal check
# -> marketing prep -> approval gate -> launch execution plan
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
├── workflows/              # 6 Lobster workflows (.lobster files)
├── hooks/                  # 3 event hooks (HOOK.md + handler.js)
│   ├── session-gamedev-context/
│   ├── build-notifier/
│   └── milestone-logger/
├── cron/                   # 5 scheduled job configs (.json)
├── openclaw.plugin.json    # Plugin manifest
├── CONTRIBUTING.md         # Contribution guide
└── README.md
```

---

## Troubleshooting

### Skills not loading

```bash
# Check if GAMEDEV_PHASE is set
echo $GAMEDEV_PHASE

# List loaded skills
openclaw skills list | grep gamedev

# Set phase to "all" to load everything
claw config set GAMEDEV_PHASE "all"
```

### Workflows not available

Ensure Lobster is enabled in `~/.openclaw/openclaw.json`:

```json5
{ tools: { alsoAllow: ["lobster"] } }
```

### Hooks not firing

```bash
# Check hook status
openclaw hooks list

# Re-enable a hook
openclaw hooks enable session-gamedev-context
```

### Cron jobs not running

```bash
# Verify cron is enabled
openclaw cron list

# Check run history
openclaw cron runs --id competitor-monitor --limit 5

# Manually trigger a job
openclaw cron run competitor-monitor
```

### Docker: gateway not accessible

```bash
# Check container status
docker compose ps
docker compose logs openclaw-gateway

# Verify port binding
curl http://127.0.0.1:18789/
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
