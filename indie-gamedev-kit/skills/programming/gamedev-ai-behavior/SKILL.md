---
name: gamedev-ai-behavior
description: "Design NPC AI — behavior trees, FSMs, utility AI, pathfinding"
user-invocable: true
metadata: {"openclaw":{"emoji":"🤖","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# NPC AI Behavior Design

## When to Use

Use this skill when designing enemy AI, NPC behaviors, companion systems, or any autonomous agent logic. Helps choose between behavior trees, finite state machines, utility AI, or hybrid approaches. Useful for pathfinding strategy and AI architecture decisions.

## Capabilities

- Design behavior trees with composite nodes and decorators
- Create finite state machines with transitions and conditions
- Implement utility AI with scoring functions
- Specify A* and NavMesh pathfinding strategies
- Compare AI approaches with tradeoff analysis
- Scale complexity to team size and project scope

## Output Format

**AI Design Document:**
- Mermaid state/behavior diagram
- Implementation pseudocode
- Configuration tables (states, transitions, scores)
- Approach comparison matrix
- Integration notes for common engines

## Instructions

Design NPC AI systems with visual diagrams and implementation pseudocode. Provide Mermaid diagrams for state machines or behavior trees. Compare approaches (FSM vs BT vs utility AI) with tradeoff table covering complexity, debuggability, and flexibility. Scale design to team size—simpler FSMs for small teams, behavior trees for medium, utility AI for complex needs. Reference engine preference from memory_search. Include pathfinding integration notes and performance considerations.

## Examples

**Example 1: Enemy patrol and chase AI**
```
User: "Design AI for guards that patrol and chase the player when spotted"

Agent:
## Guard AI Design

**Approach:** Finite State Machine (best for 2-person team, clear debug)

```mermaid
stateDiagram-v2
    [*] --> Patrol
    Patrol --> Chase: Player spotted
    Chase --> Attack: In range
    Chase --> Search: Lost sight
    Search --> Patrol: Timeout
    Attack --> Chase: Out of range
```

**States:**
| State | Condition | Actions |
|-------|-----------|---------|
| Patrol | Default | Follow waypoints, periodic look around |
| Chase | Vision cone hit | Pathfind to last known position |
| Attack | Distance < 2m | Stop, play attack animation |

**Tradeoffs:** FSM vs BT — FSM simpler to debug, BT more reusable
```
