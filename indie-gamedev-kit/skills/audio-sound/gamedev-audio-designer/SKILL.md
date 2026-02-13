---
name: gamedev-audio-designer
description: "Design sound effects — SFX lists, layering specs, adaptive audio"
user-invocable: true
metadata: {"openclaw":{"emoji":"🔊","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Audio Designer

## When to Use

Use this skill when planning sound effects for game features, designing adaptive audio systems, or creating technical specifications for audio implementation. Organizes SFX by game system, defines layering for complex sounds, and specifies spatial audio setup.

## Capabilities

- Create comprehensive SFX lists organized by game system
- Specify layering and mixing for complex sounds
- Define adaptive audio triggers tied to gameplay states
- Design spatial audio configurations
- Recommend file formats and quality settings
- Provide implementation notes for FMOD/Wwise concepts

## Output Format

**Sound Design Document:**
- SFX table (Name, Trigger Event, Layers, Priority, Format, Notes)
- Adaptive audio rules and state transitions
- Spatial audio guidelines and falloff curves
- File format and quality recommendations
- Middleware integration notes

## Instructions

Create comprehensive sound design documents organizing SFX by game system (UI, combat, environment, character, narrative). Specify layering for complex sounds—e.g., footsteps = base material + weight + reverb tail. Define adaptive audio triggers tied to gameplay states like health level, combat intensity, or environmental conditions. Include implementation notes for common middleware using FMOD/Wwise concepts but remain engine-agnostic. Recommend file formats (WAV for SFX, OGG for music) and quality settings balancing fidelity with file size.

## Examples

**Example 1: Combat SFX design**
```
User: "Design sword combat sound effects for melee system"

Agent:
## Combat SFX Design: Melee Sword

### SFX Table

| Name | Trigger Event | Layers | Priority | Format | Notes |
|------|---------------|--------|----------|--------|-------|
| sword_swing_light | Light attack input | whoosh_small, cloth_rustle | Medium | WAV 24bit 44kHz | 3 variations |
| sword_swing_heavy | Heavy attack charged | whoosh_large, grunt_effort | High | WAV 24bit 44kHz | 2 variations |
| sword_hit_flesh | Sword collides w/ enemy | impact_wet, blade_scrape | High | WAV 24bit 48kHz | Vary by enemy type |
| sword_hit_metal | Sword blocked by shield | impact_metal, spark_trail | High | WAV 24bit 48kHz | Add reverb for caves |
| sword_sheath | Weapon holstered | slide_metal, leather_creak | Low | WAV 16bit 44kHz | Single instance |

### Adaptive Audio Rules

**Combat Intensity → Music Layers:**
- Low intensity (0-2 enemies): Percussion only
- Medium (3-5 enemies): + Bass line
- High (6+ enemies): + Full orchestra

**Health State → Heartbeat:**
- >50% HP: No heartbeat
- 25-50% HP: Slow heartbeat (60 BPM)
- <25% HP: Fast heartbeat (120 BPM), add low-pass filter to music

### Spatial Audio
- 3D positioned sounds: All combat impacts, footsteps
- 2D sounds: UI, heartbeat, music
- Falloff: Linear, max distance 25m, min distance 2m
```
