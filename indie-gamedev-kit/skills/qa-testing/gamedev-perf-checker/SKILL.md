---
name: gamedev-perf-checker
description: "Audit game performance — draw calls, memory, CPU/GPU bottlenecks"
user-invocable: true
metadata: {"openclaw":{"emoji":"🔥","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Performance Checker

## When to Use
- Diagnosing frame rate drops or stuttering
- Analyzing profiler data for bottlenecks
- Optimizing for platform performance targets
- Pre-submission platform compliance checks

## Capabilities
- Audit draw calls and batching efficiency
- Check memory allocation patterns and GC spikes
- Identify CPU/GPU bottlenecks from symptoms
- Analyze texture memory and overdraw issues
- Provide ranked optimization recommendations
- Set platform-specific performance targets

## Output Format
```markdown
## Bottlenecks Detected
[issue]: [severity] — [evidence]

## Optimization Steps
1. [action] — Impact: [high|med|low], Effort: [hours]
2. [action] — Impact/Effort

## Platform Targets
Mobile: 30fps minimum
PC: 60fps target
Console: [30|60]fps locked
```

## Instructions
Audit game performance from user-provided profiler data, code, or symptom descriptions. Check common bottlenecks: excessive draw calls (batch recommendations), overdraw in transparent objects, memory allocation in hot paths (GC spike patterns), unoptimized physics queries, texture memory exceeding platform limits, shader instruction count. Provide actionable optimization steps ranked by impact-to-effort ratio. Include platform-specific targets (mobile 30/60fps, PC 60/120fps, console 30/60fps).

## Examples
**Example 1: Mobile frame drops**
```
User: "Mobile build drops to 15fps in forest scene. 800 draw calls, 2GB texture memory."
Agent:
## Bottlenecks Detected
Draw calls: CRITICAL — 800 calls exceeds mobile budget (target <100)
Texture memory: HIGH — 2GB exceeds mobile GPU memory

## Optimization Steps
1. Batch static forest meshes → Impact: HIGH, Effort: 4h
   Reduce 600+ tree draws to ~10 batched calls
2. Texture atlas + compression → Impact: HIGH, Effort: 6h
   Consolidate textures, use ASTC compression (2GB → 300MB)
3. LOD system for distant trees → Impact: MED, Effort: 8h

## Platform Targets
Mobile: 30fps stable, <100 draw calls, <512MB texture budget
```
