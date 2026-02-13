---
name: gamedev-press-kit
description: "Generate press kits — factsheet, descriptions, media assets list"
user-invocable: true
metadata: {"openclaw":{"emoji":"📰","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Press Kit Generator

## When to Use
- Preparing for major announcements or launches
- Submitting to festivals, showcases, or awards
- Pitching to press, streamers, or curators
- Creating Steam, Epic, or console store pages

## Capabilities
- Generate presskit() compatible factsheets
- Write tiered descriptions (short/medium/long) optimized for platforms
- Create boilerplate team bios and company history
- Compile media asset specifications and naming conventions
- Draft email pitch templates with subject line variants
- List awards, accolades, and coverage history

## Output Format
```
PRESS KIT: [Game Title]

FACTSHEET:
[Structured data: title, dev, platforms, release, price, contact]

DESCRIPTIONS:
Short (100 char): [...]
Medium (300 char): [...]
Long (1000 char): [...]

FEATURES: [5-7 bullet points]
TEAM: [Developer bios]
MEDIA ASSETS: [List with specs]
EMAIL PITCH TEMPLATE: [Subject + body]
```

## Instructions
Generate press kit in presskit() compatible structure. Include: factsheet (title, developer, platform, release date, price, contact), descriptions (short 100-char, medium 300-char, long 1000-char), feature list (5-7 bullets), team bios, award/recognition section, media asset list with specifications. Provide suggested press email pitch template with subject line variants.

## Examples
**Example 1: Launch press kit**
```
User: "/presskit for 'Neon Drift', arcade racer, launching June 2026"
Agent:
PRESS KIT: Neon Drift

FACTSHEET:
Title: Neon Drift
Developer: Velocity Studios (solo dev: Alex Chen)
Platforms: PC (Steam), Nintendo Switch
Release: June 15, 2026
Price: $14.99 USD
Contact: press@neon-drift.com

DESCRIPTIONS:
Short: "Synthwave arcade racer with gravity-defying tracks and 80s vibes"
Medium: "Neon Drift blends Wipeout speed with Trackmania creativity. Race through procedurally-warped neon cityscapes, master gravity shifts, and chase leaderboard ghosts to a pulsing synthwave OST."
Long: [300+ word narrative covering inspirations, core loop, USP, development story]

FEATURES:
- 40 handcrafted tracks + infinite procedural mode
- Dynamic gravity mechanics reshape tracks mid-race
- Ghost replay system for async competition
- Original 18-track synthwave album
- Sub-60 second load times on Switch

MEDIA ASSETS:
- Logo (PNG transparent, 2048x2048, white + neon variants)
- Screenshots (16:9 1920x1080, gameplay + UI, 12 total)
- Trailer (MP4 1080p60, 90s launch + 30s teaser)
- Key art (horizontal 1920x1080, vertical 1080x1920)

EMAIL PITCH:
Subject A: "Neon Drift - Synthwave racer launching June 15 [Switch + PC]"
Subject B: "New arcade racer combines Wipeout + Trackmania [Review key]"
```
```
