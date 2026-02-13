---
name: gamedev-liveops-planner
description: "Plan live events, seasonal content, and server-side config"
user-invocable: true
metadata: {"openclaw":{"emoji":"🎪","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# LiveOps Planner

## When to Use
- Planning live events and seasonal content
- Designing event reward structures
- Creating content calendars for player retention
- Setting up server-side configuration for remote tuning
- Scheduling player communication campaigns

## Capabilities
- Design live events with rewards, duration, unlock conditions
- Create seasonal content calendars with themes
- Plan server-side config for remote parameter tuning
- Balance FOMO mechanics with player-friendly scheduling
- Design progression systems for events
- Schedule push notifications and in-game messaging
- Estimate development effort for event pipelines

## Output Format
```markdown
## Event Design
**Name:** {event_name}
**Duration:** {start} to {end}
**Theme:** {description}
**Unlock:** {requirements}
**Rewards:** {progression structure}

## Content Calendar
{Monthly view with event timing}

## Server Config
**Remote Parameters:** {tunable values}

## Communication Plan
{Notification schedule}
```

## Instructions
Plan live operations to sustain engagement between content updates. Design events as self-contained experiences with clear start/end dates (7-14 days typical), thematic rewards, and progression tracks (milestone rewards at 25/50/75/100% completion). Create seasonal calendars spacing events to avoid burnout (1-2 weeks active event, 1 week cooldown). Include server-side configuration system for remote tuning without app updates (difficulty multipliers, drop rates, shop prices, event parameters). Balance FOMO urgency with accessibility (allow catch-up mechanics for mid-event joiners). Schedule player communications with 24hr pre-event notification, daily engagement reminders (non-intrusive), and finale urgency message. Design reward curves using psychological hooks (early quick wins, mid grind, finale jackpot).

## Examples
**Example 1: Seasonal battle pass for action RPG**
```
User: "Design a Halloween event for my dungeon crawler with battle pass monetization"
Agent:
## Event Design
**Name:** "Shadow Harvest Festival"
**Duration:** October 20 - November 3 (14 days)
**Theme:** Dark gothic Halloween with pumpkin bosses, ghost enemies, haunted dungeon variant
**Unlock Requirements:**
- Free Track: All players Level 5+
- Premium Track: $9.99 purchase (or 1,200 premium currency)

**Progression Structure:**
- XP earned through: Daily quests (500 XP), dungeon runs (100 XP per 5min), boss kills (250 XP)
- 50 tiers total (1,000 XP per tier = 50,000 XP total)
- Expected playtime: 2hrs/day for free track completion, 1.5hrs/day with premium boosts

**Rewards (Free Track):**
- Tier 5: Pumpkin Pet cosmetic
- Tier 15: 500 gold
- Tier 25: Haunted Weapon Skin (mid-tier hook)
- Tier 35: 1,000 gold
- Tier 50: Epic "Phantom Knight" Armor Set

**Rewards (Premium Track - Additional):**
- Tier 1: Instant 5 tier skip
- Tier 10: 2,000 gems
- Tier 20: Exclusive "Shadow Reaper" Weapon (+15% ghost damage)
- Tier 30: XP boost +50% for remainder of event
- Tier 40: 5,000 gems
- Tier 50: Legendary "Necromancer" Skin + Mythic "Deathbringer" Mount

**Special Mechanics:**
- Weekend 2x XP boost (Oct 26-27, Nov 2-3)
- Daily "Haunted Challenge" rotating modifier (e.g., "enemies explode into bats")
- Final 48hrs: "Blood Moon Rush" - all XP gains +30%

## Content Calendar (Q4)
**October:**
- Oct 1-14: Standard season
- Oct 15-19: Pre-event tease (pumpkin decorations appear in hub)
- Oct 20 - Nov 3: Shadow Harvest Festival ← PRIMARY EVENT
- Nov 4-10: Cooldown week (analyze metrics)

**November:**
- Nov 11-24: "Turkey Trials" Thanksgiving mini-event (7 days active, lighter commitment)
- Nov 25-30: Black Friday shop sale (no new content, monetization focus)

**December:**
- Dec 1-15: Build hype for Winter Festival
- Dec 16-31: "Frostforge Celebration" (major event, 2-week)

## Server-Side Configuration
**Remote Parameters (No App Update Required):**
```json
{
  "event_active": true,
  "event_end_timestamp": 1699056000,
  "xp_per_tier": 1000,
  "weekend_xp_multiplier": 2.0,
  "blood_moon_start": 1698969600,
  "blood_moon_xp_boost": 1.3,
  "premium_pass_price_usd": 9.99,
  "tier_skip_price_gems": 150,
  "drop_rate_haunted_loot": 0.15,
  "boss_hp_multiplier": 1.2
}
```

**Tuning Strategy:**
- Monitor completion rates daily
- If <40% of premium buyers hitting Tier 30 by Day 7 → reduce xp_per_tier to 900
- If >80% hitting Tier 50 by Day 10 → increase xp_per_tier to 1,100 for next event
- Emergency valve: Can enable 3x XP weekend if engagement drops

## Communication Plan
**Pre-Event:**
- Oct 15 (in-game): Hub decorations appear, NPC teases "something wicked coming"
- Oct 18 (push): "Shadow Harvest begins in 2 days! 👻 Prepare your dungeon gear"

**During Event:**
- Oct 20 9am (push): "Shadow Harvest is LIVE! Claim your free Pumpkin Pet 🎃"
- Oct 21-Nov 2 (in-game): Daily quest reminder on login (non-intrusive banner)
- Oct 26 (push): "Weekend 2x XP starts NOW! ⚡"
- Nov 1 (push): "FINAL 48 HOURS! Blood Moon Rush active 🌕"

**Post-Event:**
- Nov 3 (in-game): "Thanks for playing! Check your rewards" + survey link
- Nov 5 (email): "You reached Tier {X}! Turkey Trials start Nov 11..."

## Development Effort Estimate
**One-Time Setup (if no event system exists):**
- Server-side event config system: 2 weeks
- Battle pass UI: 1 week
- Progression tracking: 3 days

**Per-Event Ongoing:**
- Reward design & balancing: 2 days
- Art assets (skins, cosmetics): 1-2 weeks
- Quest/challenge scripting: 3 days
- Testing & tuning: 2 days
- Total: ~2.5 weeks per major event

## Success Metrics
- Premium pass conversion: Target 8-12% of active players
- Free track completion: Target 45-55%
- Premium track completion: Target 75-85%
- DAU spike: +30-50% during event vs baseline
- Revenue: $15K-$25K for 50K MAU game (industry benchmark)
```
