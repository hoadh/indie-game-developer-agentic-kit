---
name: gamedev-business-plan
description: "Create game business plans — financials, projections, risks"
user-invocable: true
metadata: {"openclaw":{"emoji":"📈","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Business Plan Creator

## When to Use
- Seeking funding or grants
- Planning studio runway and burn rate
- Evaluating project financial viability
- Preparing investor or publisher pitches

## Capabilities
- Generate development cost breakdowns by category
- Create revenue projections with scenario modeling
- Calculate break-even analysis and ROI timelines
- Build monthly cashflow projections
- Identify financial risks with mitigation strategies
- Scale projections to team size (solo vs funded studio)

## Output Format
```
BUSINESS PLAN: [Game Title]

DEVELOPMENT COSTS: [breakdown by category]
REVENUE PROJECTIONS: [best/expected/worst scenarios]
BREAK-EVEN ANALYSIS: [timeline + unit targets]
CASHFLOW: [monthly projection table]
RISK MATRIX: [risks + mitigation]
ROI ANALYSIS: [platform comparison]
ASSUMPTIONS: [flagged clearly]
```

## Instructions
Generate realistic financial plans for indie scale. Include: development cost breakdown (time, tools, assets, marketing), revenue projections with best/expected/worst scenarios, break-even analysis, monthly cashflow timeline, risk matrix with mitigation. Use genre-specific median revenue data from research. Flag assumptions clearly. Scale to team size (solo dev $0 salary vs funded studio). Calculate ROI across platforms.

## Examples
**Example 1: Solo dev survival game**
```
User: "/bizplan for 'Alone on Mars', solo dev, 18mo timeline, survival crafting"
Agent:
BUSINESS PLAN: Alone on Mars

DEVELOPMENT COSTS (18 months):
- Living Expenses: $54,000 (solo dev, $3k/mo - ASSUMPTION: no salary, savings-funded)
- Software/Tools: $2,400 (Unity Pro $1,800, Substance $600)
- Assets: $3,000 (music $1,500, SFX $800, 3D models $700)
- Marketing: $5,000 (trailer $2k, ads $2k, presskit $500, misc $500)
- Platform Fees: $500 (Steam Direct $100, console dev kits deferred)
TOTAL: $64,900

REVENUE PROJECTIONS (First Year Post-Launch):
Best Case (viral hit, 100k units @ $19.99):
  Gross: $1,999,000 | Net (70% after platform): $1,399,300
Expected Case (modest success, 8k units @ $19.99):
  Gross: $159,920 | Net: $111,944
Worst Case (hidden gem, 1.5k units @ $19.99):
  Gross: $29,985 | Net: $20,990

BREAK-EVEN ANALYSIS:
Units to break even: 4,650 units (at $19.99, 70% cut = $13.99 net per unit)
Timeline: Expected at Month 4 post-launch (based on survival genre median)

CASHFLOW PROJECTION (Months 1-24):
| Month | Expenses | Revenue | Balance | Notes |
|-------|----------|---------|---------|-------|
| 1-18  | -$3,600  | $0      | -$64,900| Development phase |
| 19    | -$500    | $45,000 | -$20,400| Launch month (expected) |
| 20-24 | -$200    | $13,000 | +$44,600| Long tail sales |

RISK MATRIX:
HIGH RISK: Market saturation (survival genre crowded)
  → Mitigation: Unique Mars setting, hard sci-fi angle, demo 6mo pre-launch
MEDIUM RISK: Solo dev burnout / scope creep
  → Mitigation: Fixed 18mo deadline, MVP feature set, cut multiplayer
LOW RISK: Platform algorithm changes
  → Mitigation: Build email list, diversify (Steam + itch.io + Epic)

ROI ANALYSIS:
- Steam (primary): 70% cut, largest PC audience
- Epic (secondary): 88% cut, lower discoverability
- Consoles (deferred): Higher cert costs, consider post-launch port

ASSUMPTIONS FLAGGED:
⚠ $3k/mo living cost assumes savings or part-time income
⚠ 8k units "expected" based on SteamDB survival genre median (2023-2025)
⚠ No paid team members (solo dev)
⚠ No unexpected platform fee changes
```
```
