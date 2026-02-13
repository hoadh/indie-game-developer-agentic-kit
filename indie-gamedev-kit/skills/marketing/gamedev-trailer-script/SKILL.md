---
name: gamedev-trailer-script
description: "Script game trailers — storyboards, shot lists, music cues"
user-invocable: true
metadata: {"openclaw":{"emoji":"🎥","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Trailer Script Writer

## When to Use
- Preparing launch, announcement, or update trailers
- Creating Kickstarter or crowdfunding campaign videos
- Developing Steam Next Fest or showcase content
- Planning content creator collaboration materials

## Capabilities
- Structure 30-90 second trailer beats with precise timing
- Generate shot-by-shot storyboard descriptions
- Specify music mood changes and audio cues
- Create text overlay copy optimized for mobile/desktop viewing
- Recommend transition types and pacing per genre
- Identify optimal thumbnail frames for maximum CTR

## Output Format
```
TRAILER SCRIPT: [Game Title] - [Trailer Type]
Duration: [XX]s | Target: [Platform/Event]

BEAT-BY-BEAT BREAKDOWN:
[0-3s] Hook: [Visual] + [Audio] + [Text]
[3-13s] World Setup: [Visual] + [Audio] + [Text]
...

SHOT LIST: [numbered shots with camera angles]
MUSIC NOTES: [mood progression]
THUMBNAIL RECOMMENDATION: [timestamp + rationale]
```

## Instructions
Script trailers for maximum impact. Structure: hook (0-3s), world/problem setup (3-13s), gameplay showcase (13-43s), feature highlights (43-55s), CTA + logo (55-60s). Specify music mood per beat, text overlay copy, transition types. Include pacing notes (fast cuts for action, lingering shots for atmosphere). Recommend thumbnail frame.

## Examples
**Example 1: Roguelike launch trailer**
```
User: "/trailer for my roguelike 'Deep Vault' - launch trailer, 60s"
Agent:
TRAILER SCRIPT: Deep Vault - Launch Trailer
Duration: 60s | Target: Steam launch + social

BEAT-BY-BEAT:
[0-3s] HOOK: Player death scream → fade to black → "How deep will YOU go?"
  Music: Silent → sudden bass drop
[3-13s] WORLD: Descending elevator shot, floors ticking down (100→87→54→21)
  Music: Tense ambient build
  Text: "1000 floors. 1 life."
[13-43s] GAMEPLAY: Rapid cuts - combat, loot, upgrade UI, enemy variety
  Music: Energetic synth, 130 BPM
  Text overlays: "Permadeath" "Procedural weapons" "Daily challenges"
[43-55s] FEATURES: Meta-progression unlock animation, leaderboard
  Music: Sustained build
[55-60s] CTA: Logo slam + "OUT NOW" + Steam logo
  Music: Final hit + reverb tail

THUMBNAIL: Frame at 14s (player facing massive boss, orange ability VFX)
```
```
