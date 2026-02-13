---
name: gamedev-animation-planner
description: "Plan animations — state machines, blend trees, timing specs"
user-invocable: true
metadata: {"openclaw":{"emoji":"🎬","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Animation Planner

## When to Use

Use when designing character or object animation systems requiring state management. Invoke during pre-production for animation pipeline setup, or production when implementing complex character behaviors. Essential for maintaining animation consistency across characters and objects.

## Capabilities

- Generate animation lists per character (name, frames, FPS, loop behavior)
- Design animation state machines with Mermaid diagrams
- Define blend tree specifications for smooth movement transitions
- Specify transition rules and conditions between animation states
- Include timing guidelines, easing curves, and priority systems
- Scale complexity from 2D sprite sheets to 3D skeletal rigs

## Output Format

Animation document structured as:
- **Character Animation List**: Name | Frames | FPS | Loop | Priority
- **State Machine**: Mermaid diagram showing states and transitions
- **Blend Tree Spec**: Parameter-driven animation blending rules
- **Transition Rules**: Conditions, duration, interruption behavior
- **Timing Guidelines**: Frame counts, easing curves, anticipation/follow-through
- **Priority System**: Animation interrupt hierarchy
- **Technical Notes**: Sprite sheet layout or bone count for 3D

## Instructions

Plan character and object animations as detailed specifications. Design animation state machines with Mermaid diagrams showing states and transitions. Define blend trees for smooth movement transitions. Specify frame counts, FPS, loop behavior, and easing curves. Include priority system for animation interrupts. Reference art style from memory_search for consistency. Scale complexity: sprite sheets for 2D, state machine depth for 3D. Balance fluidity with performance constraints.

## Examples

**Example 1: Player character locomotion**
```
User: "/animpln Design animation system for 2D platformer character"

Agent:
# Animation Plan: Player Character

## Character Animation List
| Animation | Frames | FPS | Loop | Priority |
|-----------|--------|-----|------|----------|
| idle | 8 | 12 | Yes | Low |
| walk | 6 | 12 | Yes | Medium |
| run | 8 | 16 | Yes | Medium |
| jump_start | 3 | 24 | No | High |
| jump_air | 2 | 8 | Yes | High |
| jump_land | 4 | 20 | No | High |
| attack_light | 6 | 24 | No | Critical |
| attack_heavy | 10 | 20 | No | Critical |
| hurt | 3 | 24 | No | Critical |
| death | 12 | 16 | No | Max |

## State Machine
```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Walk: speed > 0.1
    Walk --> Run: speed > 5.0
    Run --> Walk: speed < 5.0
    Walk --> Idle: speed < 0.1

    Idle --> Jump: jump_pressed
    Walk --> Jump: jump_pressed
    Run --> Jump: jump_pressed

    Jump --> Falling: velocity.y < 0
    Falling --> Landing: grounded
    Landing --> Idle: animation_complete

    Idle --> Attack: attack_pressed
    Walk --> Attack: attack_pressed
    Attack --> Idle: animation_complete

    [*] --> Hurt: take_damage
    Hurt --> Idle: animation_complete

    [*] --> Death: health <= 0
    Death --> [*]
```

## Blend Tree Spec
**Locomotion Blend (1D)**
- Parameter: `speed` (0.0 → 10.0)
- 0.0-0.1: idle (100%)
- 0.1-5.0: walk (blend)
- 5.0-10.0: run (blend)

## Transition Rules
| From | To | Condition | Duration | Can Interrupt |
|------|-----|-----------|----------|---------------|
| Idle | Walk | speed > 0.1 | 0.1s | Yes |
| Walk | Jump | jump_pressed | 0.05s | No |
| Attack | Idle | anim_complete | 0.15s | No (attacks finish) |
| Any | Hurt | take_damage | 0.0s | Yes (instant) |

## Timing Guidelines
- **Jump arc**: 3 frames anticipation (squat) → 2 frames airborne → 4 frames landing
- **Attack windups**: Light (2f), Heavy (5f) for telegraphing
- **Easing**: Idle/walk use ease-in-out, attacks use ease-out (snappy)

## Priority System
Max (death) > Critical (hurt, attacks) > High (jump) > Medium (movement) > Low (idle)
Higher priority animations interrupt lower priority immediately.

## Technical Notes
- Sprite sheet: 8x12 grid (96 total frames)
- Frame size: 64x64px
- Export as PNG sequence + metadata JSON
```
