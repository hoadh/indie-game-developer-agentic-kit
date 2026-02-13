---
name: gamedev-music-brief
description: "Create music briefs for composers — mood, tempo, instrumentation"
user-invocable: true
metadata: {"openclaw":{"emoji":"🎵","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Music Brief Generator

## When to Use

Use when preparing specifications for composers or audio implementers. Invoke during pre-production when defining audio pillars, or mid-production when commissioning specific tracks. Essential for maintaining tonal consistency across soundtrack.

## Capabilities

- Generate detailed composer briefs with mood, tempo, and instrumentation specs
- Define adaptive layer systems for dynamic music intensity
- Specify loop points and crossfade behavior for seamless playback
- Recommend reference tracks matching desired aesthetic
- Create BPM ranges and key suggestions aligned with game pacing
- Map music requirements to specific game contexts and scenes

## Output Format

Music brief document structured as:
- **Track Name**: Descriptive identifier
- **Scene/Context**: Where music plays in-game
- **Mood**: Adjective-driven emotional target
- **Tempo**: BPM range with rationale
- **Key**: Suggested musical key
- **Instrumentation**: Specific instruments/sound palette
- **Reference Tracks**: 2-3 existing songs matching vision
- **Loop Point**: Precise timing for seamless loops
- **Adaptive Layers**: Intensity levels (exploration/combat/danger)
- **Duration**: Target length
- **Notes**: Additional composer guidance

## Instructions

Create detailed music briefs for composers or audio implementers. Specify mood via adjectives and reference tracks. Include BPM range, key suggestion, and instrumentation list. Define adaptive layers (exploration/combat/danger intensity levels). Specify loop points and crossfade behavior. Reference game context from memory_search for tonal consistency. Balance technical precision with creative freedom—guide without over-constraining.

## Examples

**Example 1: Boss battle theme**
```
User: "/musicbrief Create boss theme for underwater leviathan fight"

Agent:
# Music Brief: Abyssal Colossus

**Track Name**: Abyssal Colossus
**Scene/Context**: Phase 2 boss fight - Deep Ocean Temple
**Mood**: Menacing, oppressive, gradually building dread
**Tempo**: 140-155 BPM (high energy combat)
**Key**: D minor (dark, heavy tonality)
**Instrumentation**: Heavy percussion, low brass, distorted synth bass, choir stabs
**Reference Tracks**:
  - "Ludwig the Holy Blade" - Bloodborne OST
  - "Megalovania" - Undertale
**Loop Point**: 1:45 mark, crossfade 2 bars
**Adaptive Layers**:
  - Layer 1 (0-33% HP): Full orchestration
  - Layer 2 (33-66% HP): Add choir intensity
  - Layer 3 (66-100% HP): Percussion breakdown, synth lead
**Duration**: 2:30-3:00 minutes
**Notes**: Phase transitions should feel earned, not jarring
```
