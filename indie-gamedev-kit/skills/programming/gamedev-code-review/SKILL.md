---
name: gamedev-code-review
description: "Review game code for performance, memory, and gameplay bugs"
user-invocable: true
metadata: {"openclaw":{"emoji":"🔍","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Code Review

## When to Use

Use this skill when you need game-specific code review focusing on performance, memory management, and gameplay-critical bugs. Ideal for reviewing update loops, physics systems, rendering code, or any game logic where frame-rate impact and memory allocation patterns matter.

## Capabilities

- Identify allocations in hot paths (update/render loops)
- Detect physics-frame coupling and timing issues
- Flag missing null guards on destroyed game objects
- Spot unoptimized draw calls and rendering inefficiencies
- Find hardcoded values that should be configurable
- Assess memory leak risks in pooling and caching systems

## Output Format

**Review Report:**
- Findings table (Issue, Severity, Line, Fix Suggestion)
- Summary statistics (Critical/Warning/Info counts)
- Performance impact notes
- Recommended priority order for fixes

## Instructions

Analyze pasted code for game-specific performance and correctness issues. Categorize findings as Critical (game-breaking), Warning (performance/stability risk), or Info (best practice). Focus on: allocations in update loops, physics time-step coupling, unoptimized draw calls, missing null guards on destroyed objects, hardcoded magic numbers. Provide engine-agnostic analysis with performance impact notes. Output structured findings table with actionable fix suggestions.

## Examples

**Example 1: Update loop with allocations**
```
User: "Review this player controller update method"

Agent:
## Review Report

| Issue | Severity | Line | Fix Suggestion |
|-------|----------|------|----------------|
| Array allocation in Update() | Critical | 15 | Cache array or use object pool |
| String concatenation in loop | Warning | 23 | Use StringBuilder or format once |
| Physics check without fixed timestep | Warning | 31 | Move to FixedUpdate or cache Time.fixedDeltaTime |

**Summary:** 1 Critical, 2 Warnings
**Performance Impact:** ~2KB/frame allocation, potential GC spikes every 3-5 seconds
```
