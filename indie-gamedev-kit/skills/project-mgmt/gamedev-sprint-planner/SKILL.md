---
name: gamedev-sprint-planner
description: "Plan sprints, break features into tasks, and track milestones"
user-invocable: true
metadata: {"openclaw":{"emoji":"📋","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Sprint Planner

## When to Use

Use this skill when breaking down game features into actionable tasks, estimating development effort, planning sprint cycles, tracking milestone progress, identifying project risks, or managing scope for indie game development. Critical for maintaining momentum on solo or small team projects spanning multiple months.

## Capabilities

- Break features into granular tasks (max 4-hour chunks)
- Estimate effort in hours or days per task
- Plan milestone timelines with realistic delivery dates
- Generate burndown projections based on velocity
- Flag technical risks with mitigation strategies
- Create sprint board visualizations (markdown tables)
- Recommend buffer time for polish, testing, and platform certification
- Track persistent progress across sessions using memory
- Identify task dependencies and parallelization opportunities

## Output Format

Sprint planning package including:
- **Sprint Board** — Markdown table with columns: Task, Estimate (hours), Priority (P0/P1/P2), Status (Not Started/In Progress/Done), Dependencies
- **Milestone Timeline** — Week-by-week breakdown with deliverables
- **Risk List** — Identified risks ranked by impact, with mitigation plans
- **Buffer Recommendations** — 20-30% time allocation for polish, bugs, iteration

## Instructions

Use memory_search to retrieve persistent sprint tracking across sessions. Account for gamedev-specific risks: scope creep, underestimated polish time, platform certification delays, unexpected bugs in core systems. Always recommend 20-30% buffer above raw task estimates. Break tasks to maximum 4-hour chunks for better tracking granularity. Explicitly flag dependencies between tasks using "Depends on: [task-id]" notation. Suggest which tasks are parallelizable for team efficiency. Prioritize ruthlessly: P0 (MVP critical), P1 (important), P2 (nice-to-have). When creating multi-week plans, include playtest milestones every 2-3 weeks. Generate burndown charts if velocity data exists. Support both Scrum-style sprints and Kanban continuous flow.

## Examples

**User:** "I need to implement multiplayer lobby system"

**Agent Response:**
- Breaks into 12 tasks: UI mockup (2h), networking layer (6h), matchmaking logic (4h), lobby state sync (5h), player kick/ban (3h), etc.
- Flags dependencies: "Lobby state sync depends on networking layer"
- Identifies risks: NAT traversal complexity, server costs, testing with multiple clients
- Suggests mitigations: Use relay servers, budget $50/month, create local multiplayer test mode
- Recommends 3-week sprint with 30% buffer (raw: 28h → plan: 37h)
- Notes tasks parallelizable: UI mockup + networking layer can run concurrently

**User:** "Show current sprint progress"

**Agent Response:**
- Queries memory for existing sprint board
- Updates status based on conversation
- Shows burndown: 15h completed, 22h remaining, on track for Friday delivery
