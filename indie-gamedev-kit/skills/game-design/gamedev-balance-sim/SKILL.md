---
name: gamedev-balance-sim
description: "Balance game economy — currencies, XP curves, drop rates, scaling"
user-invocable: true
metadata: {"openclaw":{"emoji":"⚖️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Balance Simulator

## When to Use

Use when designing progression systems, currencies, or loot tables requiring mathematical validation. Invoke during pre-production for economy prototypes, or mid-production when rebalancing based on playtesting. Essential before shipping major updates affecting player progression.

## Capabilities

- Generate spreadsheet-ready balance data (XP curves, currency flow, drop rates)
- Simulate time-to-max-level and resource accumulation scenarios
- Apply proven curve formulas (exponential, S-curve, logarithmic) with rationale
- Flag balance red flags (infinite loops, progression walls, P2W patterns)
- Perform sensitivity analysis showing ±10% parameter impact
- Validate against stated session length and retention targets

## Output Format

Balance document containing CSV/markdown tables:
- **XP Curve**: Level | XP Needed | Total XP | Growth %
- **Currency Flow**: Source | Amount | Frequency | Daily Total
- **Drop Rate Table**: Item | Rarity | Rate % | Expected Attempts
- **Power Scaling**: Level | Stat Values | Damage Formula Output
- **Simulation Results**: Time-to-max, resource bottlenecks
- **Red Flags**: Identified balance risks
- **Sensitivity Analysis**: Impact of parameter changes

## Instructions

Generate spreadsheet-ready balance data for game economies. Simulate scenarios: time-to-max-level, currency inflation, drop rate fairness. Use proven curve formulas (exponential, S-curve, logarithmic) with rationale. Flag balance red flags: infinite resource loops, progression walls, pay-to-win patterns. Include sensitivity analysis showing impact of ±10% parameter changes. Validate against stated game session length. Reference existing progression systems from memory_search for consistency.

## Examples

**Example 1: RPG XP curve design**
```
User: "/balance Create XP curve for 50-level RPG with 40-hour campaign"

Agent:
# Balance Design: XP Progression

## XP Curve (Exponential, 1.15x growth)
| Level | XP Needed | Total XP | Growth % | Est. Hours |
|-------|-----------|----------|----------|------------|
| 1→2   | 100       | 100      | —        | 0.5        |
| 2→3   | 115       | 215      | 15%      | 1.0        |
| 5→6   | 175       | 805      | 15%      | 4.0        |
| 10→11 | 404       | 4,046    | 15%      | 10.0       |
| 25→26 | 2,876     | 71,890   | 15%      | 25.0       |
| 49→50 | 47,815    | 1,196,380| 15%      | 40.0       |

## Currency Flow (Gold/Day)
| Source | Amount | Frequency | Daily Total |
|--------|--------|-----------|-------------|
| Quests | 500    | 3/day     | 1,500       |
| Mobs   | 10-50  | ~200/day  | 6,000       |
| Chests | 200    | 5/day     | 1,000       |
**Total: 8,500g/day**

## Drop Rate Table
| Item | Rarity | Rate | Expected Attempts |
|------|--------|------|-------------------|
| Common Sword | Common | 10% | 10 kills |
| Rare Helm | Rare | 1% | 100 kills |
| Legendary Ring | Legendary | 0.1% | 1,000 kills |

## Red Flags
⚠️ Level 40-50 requires 60% of total XP (potential wall)
✅ Gold inflation controlled (daily income scales with expenses)
```
