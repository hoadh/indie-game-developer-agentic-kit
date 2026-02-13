---
name: gamedev-monetization
description: "Design monetization — pricing, IAP, DLC, ethical strategies"
user-invocable: true
metadata: {"openclaw":{"emoji":"💰","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Monetization Strategy Designer

## When to Use
- Deciding pricing model during pre-production
- Evaluating DLC or expansion opportunities
- Analyzing competitor monetization approaches
- Planning ethical F2P or IAP systems

## Capabilities
- Compare monetization models per genre (premium, F2P, freemium, EA)
- Calculate break-even player counts and pricing tiers
- Research competitor pricing using web search
- Flag predatory monetization patterns
- Design ethical IAP structures (cosmetic-only, value-focused)
- Project revenue scenarios across models

## Output Format
```
MONETIZATION ANALYSIS: [Game Title]

RECOMMENDED MODEL: [Model + rationale]
PRICING TIERS: [base price + optional premium]
COMPETITOR ANALYSIS: [3-5 similar games]
BREAK-EVEN: [units needed at price point]
REVENUE PROJECTIONS: [best/expected/worst]
ETHICAL GUIDELINES: [red flags avoided]
IMPLEMENTATION PLAN: [phased rollout]
```

## Instructions
Design monetization strategy respecting player trust. Compare models appropriate for user's genre: premium, F2P, freemium, early access, DLC, season pass, cosmetic IAP. Flag predatory patterns (pay-to-win, loot boxes, FOMO manipulation). Include competitor pricing data analysis. Calculate break-even player counts. Recommend pricing tiers based on content value. Use web_search for market pricing comparisons when available.

## Examples
**Example 1: Roguelike pricing analysis**
```
User: "/monetize for my roguelike 'Crypt Crawler', 20hrs content, pixel art"
Agent:
MONETIZATION ANALYSIS: Crypt Crawler

RECOMMENDED MODEL: Premium + Cosmetic DLC
Rationale: Roguelike audience values complete experience upfront. DLC cosmetics fund updates without splitting playerbase.

PRICING TIERS:
- Base Game: $14.99 (genre median for 20hr roguelikes)
- Supporter Pack: $19.99 (base + 5 cosmetic skins + digital artbook)
- Future DLC: $4.99 cosmetic packs quarterly

COMPETITOR ANALYSIS:
- Hades: $24.99 (AAA polish, 50hr content) → Premium
- Slay the Spire: $24.99 → Premium, no DLC (updates free)
- Dead Cells: $24.99 + $5-8 DLC → Premium + paid expansions
- Enter the Gungeon: $14.99 → Premium, free updates
- Binding of Isaac: $14.99 base + $10-15 DLCs → Aggressive DLC model

BREAK-EVEN: 3,500 units at $14.99 (assumes $50k dev cost)

REVENUE PROJECTIONS (Year 1):
- Best: 50k units = $750k gross
- Expected: 15k units = $225k gross
- Worst: 5k units = $75k gross

ETHICAL GUIDELINES:
✓ No pay-to-win progression
✓ Cosmetics clearly labeled, no gameplay advantage
✓ No loot boxes or gacha
✓ No FOMO (limited-time) pressure
✗ Avoid: consumable IAP, energy systems, ad-based revivals

IMPLEMENTATION:
- Launch: Premium only
- Month 3: First cosmetic DLC (gauge interest)
- Month 6: Major content update (free, builds goodwill)
- Month 9: Second cosmetic DLC
```
```
