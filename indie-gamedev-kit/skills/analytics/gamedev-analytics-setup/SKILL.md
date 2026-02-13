---
name: gamedev-analytics-setup
description: "Design event taxonomy, KPI definitions, and dashboard specs"
user-invocable: true
metadata: {"openclaw":{"emoji":"📡","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Analytics Setup

## When to Use
- Starting analytics implementation from scratch
- Defining what metrics matter for your game
- Planning event tracking architecture
- Setting up analytics dashboards
- Migrating to new analytics platform

## Capabilities
- Design event taxonomy with naming conventions
- Define KPIs aligned with business goals
- Create dashboard specifications
- Support GameAnalytics, Mixpanel, Firebase, custom solutions
- Generate implementation guides with SDK-agnostic patterns
- Map events to player journey stages

## Output Format
```markdown
## Event Taxonomy
**Event:** {event_name}
- Parameters: {param1}, {param2}
- Trigger: {when this fires}
- Purpose: {what decision this informs}

## KPI Definitions
**Metric:** {kpi_name}
- Formula: {calculation}
- Target: {goal value}
- Dashboard: {where displayed}

## Dashboard Layout
[Wireframe or description of metric grouping]

## Implementation Guide
[SDK-agnostic code patterns]
```

## Instructions
Design comprehensive analytics architecture from scratch. Start by understanding game type, monetization model, and key business questions. Define events using hierarchical naming (category.action.context pattern) with required/optional parameters. Create KPI definitions with clear formulas (DAU, retention curves, ARPDAU, conversion funnels). Map events to player journey stages (onboarding, core loop, monetization, retention). Specify dashboard layouts grouping metrics by concern (acquisition, engagement, monetization, technical). Include implementation patterns compatible with chosen analytics service while maintaining SDK-agnostic event naming for easy migration.

## Examples
**Example 1: Puzzle game analytics foundation**
```
User: "Design analytics for my match-3 puzzle game with IAP boosters"
Agent:
## Event Taxonomy
**Event:** level.started
- Parameters: level_number (int), attempt_count (int), boosters_active (array)
- Trigger: Player taps "Play" on level screen
- Purpose: Track level funnel, booster usage correlation

**Event:** level.completed
- Parameters: level_number (int), duration_seconds (int), moves_remaining (int), stars_earned (int), boosters_used (array)
- Trigger: Level win condition met
- Purpose: Difficulty tuning, completion time analysis

**Event:** iap.prompted
- Parameters: item_id (string), context (string: "level_failed" | "shop_browse" | "booster_depleted"), level_number (int)
- Trigger: IAP offer displayed
- Purpose: Optimize monetization timing

## KPI Definitions
**Metric:** Level Completion Rate
- Formula: level.completed / level.started per level_number
- Target: >70% for levels 1-10, >40% for levels 11+
- Dashboard: Engagement - Level Funnel

**Metric:** Booster Conversion Rate
- Formula: iap.purchased (boosters) / iap.prompted (boosters)
- Target: 3-5% industry benchmark
- Purpose: Measure monetization effectiveness

## Dashboard Layout
**Acquisition Panel:** New users, install source, D1 activation rate
**Engagement Panel:** DAU/MAU, session length, levels per session, level funnel
**Monetization Panel:** ARPDAU, conversion rate, revenue by item, LTV cohorts
**Retention Panel:** D1/D7/D30 retention curves, churn analysis

## Implementation Guide (GameAnalytics pattern)
```
// Hierarchical event naming
analytics.trackEvent("level:started", {
  level_number: 5,
  attempt_count: 2,
  boosters_active: ["hammer", "shuffle"]
})

// Standard user properties
analytics.setUserProperties({
  install_date: "2024-01-15",
  total_iap_spent: 4.99,
  current_level: 12
})
```
```
