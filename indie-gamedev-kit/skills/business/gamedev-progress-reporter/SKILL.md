---
name: gamedev-progress-reporter
description: "Generate progress reports — completed tasks, milestones, burndown data"
user-invocable: true
metadata: {"openclaw":{"emoji":"📉","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Progress Reporter

## When to Use
- Generating weekly or monthly progress updates
- Reporting to publishers or stakeholders
- Tracking milestone completion against deadlines
- Analyzing team velocity and burndown trends
- Communicating with community during development
- Identifying schedule risks and suggesting adjustments

## Capabilities
- Compile completed tasks and in-progress work
- Track milestone status and deadline adherence
- Generate burndown/burnup charts from task data
- Highlight risks and suggest schedule adjustments
- Format reports for different audiences (publishers, team, community)
- Calculate velocity trends and project completion estimates

## Output Format
```markdown
## Progress Report: {Period}

### Summary
- Reporting period: {date range}
- Milestone: {current milestone name}
- Overall status: [on-track/at-risk/delayed]
- Completion: {X}% complete

### Completed This Period
#### {Category}
- {completed task 1}
- {completed task 2}

### In Progress
#### {Category}
- {task} — {owner} — {progress %} — Due: {date}

### Blocked Items
- {blocker} — Impact: {severity} — Needs: {resolution}

### Milestone Status
- Milestone: {name} — Deadline: {date}
- Tasks completed: {X}/{Y} ({Z}%)
- Estimated completion: {date} — Variance: {±days}

### Burndown Analysis
- Starting scope: {points/tasks}
- Completed: {points/tasks}
- Remaining: {points/tasks}
- Velocity (avg): {points per week}
- Projected finish: {date based on velocity}

### Risks & Adjustments
- Risk: {description}
  - Impact: {schedule/scope/quality}
  - Mitigation: {proposed action}

### Next Period Focus
- {upcoming priorities}
```

## Instructions
Generate weekly or monthly progress reports for indie game teams. Compile completed tasks categorized by discipline (programming, art, design, audio) with concise descriptions. Track in-progress work showing owner, completion percentage, and due dates. Highlight blocked items with impact severity and required resolution. Present milestone status against deadlines, calculating task completion percentage and estimated finish date based on current velocity. Generate burndown/burnup data showing starting scope, completed work, remaining tasks, and average velocity to project realistic completion dates. Identify schedule risks (scope creep, technical blockers, resource constraints) and suggest mitigation strategies (cut features, extend timeline, add resources). Format appropriately for audience: technical detail for team, high-level metrics for publishers, exciting highlights for community updates.

## Examples
**Example 1: Weekly progress report for indie team with publisher**
```
User: "Generate this week's progress report. We're working toward Alpha milestone (March 31). Completed combat system, started multiplayer, blocked on server hosting."
Agent:
## Progress Report: Week of March 3-9, 2025

### Summary
- Reporting period: March 3-9, 2025
- Milestone: Alpha Build (Core Features Complete)
- Overall status: At-risk (server hosting blocker)
- Completion: 68% complete (34/50 tasks)

### Completed This Period
#### Programming
- Combat system v1 (melee attacks, combos, damage calculation)
- Player inventory system with equipment slots
- Save/load system with cloud sync preparation

#### Art
- Combat animations for all 4 player classes
- UI mockups for multiplayer lobby
- Particle effects for sword/magic attacks

#### Design
- Balanced combat stats for 12 enemy types
- Designed 3 boss encounter mechanics
- Tuned difficulty curve for levels 1-5

### In Progress
#### Programming
- Multiplayer networking (client-server architecture) — Alex — 40% — Due: March 16
- Enemy AI behavior trees — Jordan — 70% — Due: March 12
- Audio integration (FMOD middleware) — Alex — 20% — Due: March 18

#### Art
- Boss character models (2/3 complete) — Casey — 66% — Due: March 14
- Environment textures for castle biome — Casey — 30% — Due: March 20

#### Design
- Level layout for world 2 (6 levels planned) — Taylor — 15% — Due: March 25

### Blocked Items
- **Server hosting solution** — Impact: HIGH — Needs: Decision on self-hosted vs. cloud provider
  - Blocking multiplayer testing and certification prep
  - Options: AWS GameLift ($$$), Photon ($), self-hosted VPS (maintenance burden)
  - Decision needed by March 12 to stay on track

### Milestone Status
- Milestone: Alpha Build — Deadline: March 31, 2025
- Tasks completed: 34/50 (68%)
- Estimated completion: April 7 — Variance: +7 days (RISK)

### Burndown Analysis
- Starting scope: 50 tasks (Alpha milestone)
- Completed: 34 tasks
- Remaining: 16 tasks
- Velocity (avg): 5.7 tasks/week (based on last 6 weeks)
- Projected finish: April 7, 2025

**Chart (text representation):**
```
Week  | Ideal | Actual | Remaining
------|-------|--------|----------
Feb 3 |  50   |   50   |    50
Feb 10|  44   |   44   |    44
Feb 17|  38   |   40   |    40
Feb 24|  31   |   36   |    36
Mar 3 |  25   |   34   |    34  ← this week
Mar 10|  19   |   --   |    --
Mar 17|  13   |   --   |    --
Mar 24|   6   |   --   |    --
Mar 31|   0   |   --   |    --  ← Alpha deadline
```

### Risks & Adjustments
- **Risk: Server hosting decision delay**
  - Impact: Multiplayer feature at risk, 7-day schedule slip likely
  - Mitigation: Emergency decision meeting tomorrow (March 10). Recommend Photon for speed-to-market, defer self-hosting to post-launch optimization.

- **Risk: Boss model completion behind schedule**
  - Impact: Alpha build may ship with placeholder art for boss 3
  - Mitigation: Accept placeholder for Alpha, prioritize polishing bosses 1-2 for best first impression.

- **Risk: Scope creep (4 new feature requests this week)**
  - Impact: Velocity dropping from 6.5 to 5.7 tasks/week
  - Mitigation: Feature freeze until Alpha ships. Backlog new ideas for Beta milestone.

### Next Period Focus
- **Critical path:** Resolve server hosting decision, unblock multiplayer testing
- **High priority:** Complete boss models 1-2, finish enemy AI
- **Team goal:** Close 8 tasks next week to recover schedule (stretch goal)

### Publisher Communication Summary
Alpha milestone tracking 7 days behind due to server hosting blocker. Team velocity strong (5.7 tasks/week) but scope creep detected. Proposing feature freeze + hosting decision by March 12 to recover schedule. Boss 3 may ship with placeholder art in Alpha build. Requesting stakeholder input on hosting budget (Photon=$199/month vs. AWS GameLift=$500+/month).
```
```
