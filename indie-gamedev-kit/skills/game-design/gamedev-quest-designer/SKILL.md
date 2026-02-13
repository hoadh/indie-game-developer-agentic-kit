---
name: gamedev-quest-designer
description: "Design quests — branching trees, objectives, rewards, prerequisites"
user-invocable: true
metadata: {"openclaw":{"emoji":"📜","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Quest Designer

## When to Use

Use when creating quests, missions, or narrative structures requiring branching logic. Invoke during content planning for main story beats, side quests, or procedural quest templates. Essential for maintaining narrative consistency and reward balance across questlines.

## Capabilities

- Design quest structures with clear branching paths and player choice
- Generate Mermaid diagrams visualizing quest flow and decision points
- Define rewards balanced against progression curves (XP, items, story gates)
- Specify prerequisite chains and unlock conditions
- Include failure states, fallback paths, and point-of-no-return warnings
- Write objective text in consistent in-game voice

## Output Format

Quest document structured as:
- **Quest Overview**: Name, giver, location, level requirement
- **Objectives**: Main objectives + optional bonus goals
- **Branching Tree**: Mermaid diagram showing decision paths
- **Reward Table**: XP | Gold | Items | Story unlocks
- **Prerequisites**: Required quests, items, or story flags
- **Failure States**: Conditions causing quest failure + consequences
- **Dialogue Hooks**: Key NPC lines triggering quest states
- **Estimated Duration**: Expected completion time

## Instructions

Design quest/mission structures with clear branching paths. Use Mermaid diagrams for quest flow visualization. Define rewards balanced against progression curve (reference balance data from memory_search if available). Specify prerequisites and unlock conditions. Include failure states and fallback paths. Write objective text in-game voice. Support both linear chains and open-ended quest designs. Flag missable content and ensure no softlock scenarios exist.

## Examples

**Example 1: Branching faction quest**
```
User: "/quest Design faction choice quest for mercenary guild"

Agent:
# Quest Design: Blood and Coin

## Quest Overview
- **Name**: Blood and Coin
- **Giver**: Marcus Steelwind (Guild Hall)
- **Location**: Port City → Bandit Camp / Trade Caravan
- **Level**: 12-15
- **Type**: Faction choice (mutually exclusive outcomes)

## Objectives
**Main:**
1. Meet Marcus at Guild Hall
2. Choose contract: [Escort Caravan] OR [Raid Caravan]
3. Complete chosen objective
4. Return to Marcus

**Optional:**
- Discover caravan secret (bonus XP)
- Spare/recruit enemy leader (unlock companion)

## Branching Tree
```mermaid
graph TD
    A[Accept Quest] --> B{Choose Contract}
    B -->|Escort| C[Protect Caravan]
    B -->|Raid| D[Attack Caravan]
    C --> E[Fight Bandits]
    D --> F[Fight Guards]
    E --> G{Discover Secret?}
    F --> G
    G -->|Yes| H[Bonus: Hidden Cargo]
    G -->|No| I[Standard Completion]
    H --> J[Return to Marcus]
    I --> J
    J --> K{Faction Shift}
    K -->|Escort| L[+Rep Merchants, -Rep Bandits]
    K -->|Raid| M[+Rep Bandits, -Rep Merchants]
```

## Reward Table
| Path | XP | Gold | Items | Story Effect |
|------|-----|------|-------|--------------|
| Escort | 800 | 200g | Merchant Token | Unlock trade discounts |
| Raid | 800 | 400g | Bandit Cloak | Unlock black market |
| Bonus Secret | +200 | — | Rare gem | Unlock follow-up quest |

## Prerequisites
- Level 12+
- Quest "Join the Guild" completed
- Not hostile with Port City faction

## Failure States
- Caravan destroyed (escort path) → Quest fails, reputation penalty
- Player dies → Retry from checkpoint
- Timeout (5 in-game days) → Quest expires, Marcus offers different job

## Dialogue Hooks
**Marcus (Quest Start):** "Two jobs came in. Escorting pays safe. Raiding pays double. Your call, mercenary."
**Caravan Leader (Secret Discovery):** "You've seen the cargo... I trust you'll keep this quiet?"
```
