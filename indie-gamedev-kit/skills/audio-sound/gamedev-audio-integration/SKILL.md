---
name: gamedev-audio-integration
description: "Guide audio middleware setup — FMOD, Wwise, event systems"
user-invocable: true
metadata: {"openclaw":{"emoji":"🎛️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Audio Integration Guide

## When to Use

Use when setting up audio middleware systems or migrating from basic audio playback to professional tooling. Invoke during technical planning phase when choosing between FMOD/Wwise, or implementation phase when configuring event systems and memory budgets.

## Capabilities

- Compare FMOD vs Wwise feature sets for project requirements
- Design event naming conventions and bus hierarchy structures
- Generate parameter mapping tables linking game state to audio
- Calculate memory budgets per platform (mobile/PC/console)
- Define streaming vs in-memory strategies per audio type
- Provide integration patterns applicable across engines

## Output Format

Integration guide containing:
- **Event Table**: Event Name | Trigger | Parameters | Bus | Priority
- **Bus Structure**: Hierarchical diagram of audio routing
- **Memory Budget**: Per-platform breakdown (MB allocations)
- **Streaming Config**: Which assets stream vs load to memory
- **Parameter Mapping**: Game variables → Audio parameters
- **Implementation Notes**: Platform-specific considerations

## Instructions

Guide audio middleware integration. Compare FMOD vs Wwise when user hasn't chosen. Provide event naming conventions, bus hierarchy design, parameter mapping tables. Include memory budget recommendations per platform (mobile/PC/console targets). Cover streaming vs in-memory strategies for different audio types. Engine-agnostic concepts applicable to any implementation. Reference existing game architecture from memory_search for contextual recommendations.

## Examples

**Example 1: Footstep system integration**
```
User: "/audioint Set up footstep system with surface detection"

Agent:
# Audio Integration: Footstep System

## Event Table
| Event Name | Trigger | Parameters | Bus | Priority |
|------------|---------|------------|-----|----------|
| footstep_player | OnFootDown | surface_type, speed | SFX/Foley | High |
| footstep_npc | OnFootDown | surface_type, distance | SFX/Foley/NPC | Medium |

## Parameter Mapping
- surface_type: int (0=concrete, 1=grass, 2=metal, 3=water)
- speed: float (0.0-1.0, walk→sprint)
- distance: float (0-50m for NPC attenuation)

## Bus Structure
Master → SFX → Foley → [Player | NPC]

## Memory Budget (Mobile)
- Footstep samples: 2MB compressed
- Load mode: Streaming (reduce startup time)

## Implementation Notes
- Use random container for variation (4-6 samples per surface)
- RTPC curve: speed → pitch (0.9x-1.1x) + volume
```
