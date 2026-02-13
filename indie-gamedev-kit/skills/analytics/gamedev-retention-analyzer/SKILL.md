---
name: gamedev-retention-analyzer
description: "Interpret D1/D7/D30 retention, churn patterns, re-engagement strategies"
user-invocable: true
metadata: {"openclaw":{"emoji":"🔄","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Retention Analyzer

## When to Use
- Interpreting retention dashboard data
- Identifying churn patterns and drop-off points
- Comparing retention against genre benchmarks
- Designing retention improvement strategies
- Analyzing cohort behavior over time

## Capabilities
- Interpret D1/D7/D30 retention metrics
- Compare against genre benchmarks (casual, mid-core, hardcore)
- Identify critical drop-off points in player journey
- Map retention curves to game milestones
- Suggest concrete onboarding improvements
- Design re-engagement campaigns
- Prioritize fixes by expected retention impact

## Output Format
```markdown
## Retention Analysis
**Current:** D1: {x}% | D7: {y}% | D30: {z}%
**Benchmark:** {genre} D1: {target}%
**Gap:** {difference} → {impact estimate}

## Drop-off Points
- **{milestone}:** {%} churn | Cause: {hypothesis}

## Recommendations
1. **{improvement}** - Expected impact: +{x}% D1 | Effort: {low/med/high}
```

## Instructions
Interpret retention data by first confirming game genre to select appropriate benchmarks (casual D1: 35-45%, mid-core D1: 25-35%, hardcore D1: 20-30%). Analyze retention curves for inflection points and correlate drops to game milestones (tutorial completion, first monetization gate, difficulty spike). Calculate retention decay rate (D7/D1 ratio should be >40%, D30/D7 >60% for healthy games). Map churn timing to specific features or content barriers using event data. Suggest improvements ranked by expected impact using industry case studies (tutorial simplification typically adds 5-10% D1, early progression hooks add 3-7% D1). Include re-engagement strategies with push notification timing, comeback rewards, and win-back campaign designs.

## Examples
**Example 1: Casual puzzle game with low D1**
```
User: "My match-3 game has D1: 28%, D7: 18%, D30: 8%. Genre benchmark is D1: 40%"
Agent:
## Retention Analysis
**Current:** D1: 28% | D7: 18% (64% of D1) | D30: 8% (44% of D7)
**Benchmark:** Casual Puzzle D1: 40%, D7: 25%, D30: 12%
**Gap:** -12% D1 retention → ~3,600 lost players per 30K installs/month
**Health Check:** D7/D1 ratio 64% is healthy, but absolute numbers below genre standard

## Drop-off Points
- **Tutorial (Level 1-3):** 35% abandon before level 4 | Cause: Tutorial likely too long/complex
- **Level 8-10:** 22% churn spike | Cause: Difficulty wall without booster introduction
- **Day 3-4:** 15% drop | Cause: Content exhaustion, lack of meta-progression reveal

## Root Cause Hypothesis
High D1 churn suggests onboarding friction. Strong D7/D1 ratio means players who survive tutorial stay engaged, indicating core loop is solid but gate is too narrow.

## Recommendations (Ranked by Impact)
1. **Shorten tutorial to 2 levels** - Expected impact: +8-12% D1 | Effort: Low
   - Remove forced tips, make help contextual
   - Industry case: Candy Crush reduced tutorial from 5→2 levels, gained +10% D1

2. **Add booster unlock at Level 5** - Expected impact: +5-7% D1 | Effort: Medium
   - Current Level 10 unlock too late for 30% of players
   - Free booster taste increases perceived value

3. **Introduce meta-progression by Day 2** - Expected impact: +4-6% D7 | Effort: High
   - Show trophy room/collection early to create long-term goals
   - Add "comeback" daily reward for lapsed D2-D3 players

4. **Dynamic difficulty adjustment for Levels 8-10** - Expected impact: +3-5% D7 | Effort: Medium
   - Detect struggle (3+ failures), offer easier variant or free booster
   - Prevents ragequit at critical engagement gate

## Re-engagement Campaign
**Target:** D1 churned users (didn't return Day 2)
**Timing:** 24 hours after last session
**Message:** "We added hints! Come back for 3 free boosters 🎁"
**Expected:** 8-12% win-back rate (industry avg for casual puzzle)
```
