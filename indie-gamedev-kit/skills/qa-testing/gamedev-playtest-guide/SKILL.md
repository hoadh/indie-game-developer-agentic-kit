---
name: gamedev-playtest-guide
description: "Design playtest sessions — surveys, metrics, observation templates"
user-invocable: true
metadata: {"openclaw":{"emoji":"🕹️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Playtest Guide

## When to Use
- Planning usability or fun testing sessions
- Creating structured feedback collection
- Onboarding playtest facilitators
- Analyzing playtest data for design changes

## Capabilities
- Design pre/post-session surveys
- Define metrics tracking templates
- Create observation sheet formats
- Provide think-aloud protocol prompts
- Generate analysis frameworks
- Scale session length to test goals

## Output Format
```markdown
## Session Plan
Duration: [minutes]
Goals: [list]

## Pre-Session Survey
[demographics, gaming habits]

## Metrics to Track
- [metric]: [how to measure]

## Observation Sheet
[timestamp | event | notes columns]

## Post-Session Survey
[fun, difficulty, clarity ratings + open questions]

## Analysis Framework
[how to synthesize findings]
```

## Instructions
Design structured playtest sessions. Include: pre-session survey (demographics, gaming habits), think-aloud protocol prompts, key metrics to track (time-to-complete per section, death/retry count, confusion points, feature discovery rate), observation sheet template for note-takers, post-session survey (fun rating, difficulty, clarity, would-recommend). Provide analysis framework for synthesizing findings into actionable design changes. Scale session length to test goals (15min quick test vs 60min deep dive).

## Examples
**Example 1: Tutorial level test**
```
User: "Design 30min playtest for new tutorial level"
Agent:
## Session Plan
Duration: 30min (20min play, 10min survey)
Goals: Tutorial clarity, pacing, feature discovery

## Pre-Session Survey
Age, hours/week gaming, played similar games?

## Metrics to Track
- Time to complete tutorial: target 8-12min
- Deaths per checkpoint (track location)
- Features discovered without prompts (%)
- Hint triggers used

## Observation Sheet
[Time] | [Player action] | [Facilitator notes]
00:30 | Missed jump tutorial | Didn't see prompt?

## Post-Session Survey
Fun: 1-5, Difficulty: too easy/just right/too hard
Clarity: "What confused you?"
Would-recommend: yes/no + why
```
