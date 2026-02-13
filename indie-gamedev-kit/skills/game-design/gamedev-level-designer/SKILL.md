---
name: gamedev-level-designer
description: "Design levels — layouts, pacing, difficulty curves, encounter placement"
user-invocable: true
metadata: {"openclaw":{"emoji":"🗺️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Level Designer

## When to Use

Use when designing individual levels, missions, or game spaces requiring encounter placement and pacing analysis. Invoke during pre-production for prototype levels, or production when expanding content. Essential for maintaining difficulty progression across campaign.

## Capabilities

- Generate text-based level specifications with spatial layout descriptions
- Design encounter placement tables with difficulty rationale
- Create pacing charts showing intensity curves over playtime
- Define critical path vs optional exploration routes
- Place collectibles and secrets with discovery rate targeting
- Scale complexity from linear platformers to open-world spaces

## Output Format

Level design document structured as:
- **Level Overview**: Name, theme, estimated play time, prerequisites
- **Layout Description**: Text-based spatial relationships + ASCII/diagram
- **Encounter Table**: Enemy type | Placement | Difficulty | Rationale
- **Pacing Chart**: Timeline showing intensity peaks/valleys
- **Difficulty Curve**: Expected player skill requirement over time
- **Collectibles/Secrets**: Type | Location | Discovery rate target
- **Critical Path**: Mandatory progression route
- **Optional Content**: Side areas and rewards

## Instructions

Design game levels as detailed text specifications. Include layout descriptions with spatial relationships, encounter placement with difficulty rationale, pacing analysis showing intensity over time, and critical vs optional paths. Reference existing game mechanics from memory_search. Scale complexity to genre (linear platformer vs open-world). Provide both macro (level flow) and micro (room/arena) design. Balance challenge escalation with rest periods for sustainable engagement.

## Examples

**Example 1: Platformer level design**
```
User: "/leveldesign Create forest ruins level introducing wall-jump mechanic"

Agent:
# Level Design: Verdant Ruins

**Level Overview**
- Name: Verdant Ruins (World 2-3)
- Theme: Overgrown temple ruins
- Est. Time: 8-12 minutes
- Prerequisites: Basic jump, double-jump unlocked

**Layout Description**
Entrance → Tutorial Corridor → Open Courtyard → Vertical Shaft → Secret Chamber → Boss Arena

Tutorial Corridor: Linear 50m path with low walls (1-2 tiles) teaching wall-jump
Courtyard: 3 branching paths (left=collectibles, center=critical, right=challenge room)
Vertical Shaft: 30-tile climb testing wall-jump mastery

**Encounter Table**
| Enemy | Placement | Difficulty | Rationale |
|-------|-----------|------------|-----------|
| Vine Creeper | Tutorial end | Low | Stationary, teaches timing |
| Flying Beetle | Courtyard center | Medium | Forces air combat |
| Armored Snail | Vertical shaft | High | Wall-jump under pressure |

**Pacing Chart**
0:00-2:00 — Tutorial (Low)
2:00-5:00 — Courtyard exploration (Medium)
5:00-8:00 — Vertical challenge (High)
8:00-10:00 — Secret discovery (Low)
10:00-12:00 — Boss fight (Peak)
```
