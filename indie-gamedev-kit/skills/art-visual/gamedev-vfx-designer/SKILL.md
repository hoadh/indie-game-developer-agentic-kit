---
name: gamedev-vfx-designer
description: "Design VFX — particle specs, post-processing, screen effects"
user-invocable: true
metadata: {"openclaw":{"emoji":"💥","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# VFX Designer

## When to Use
- Designing visual feedback for game mechanics
- Specifying particle effects for artists/programmers
- Creating post-processing effect chains
- Optimizing VFX performance budgets

## Capabilities
- Design particle system specifications
- Define post-processing effect chains
- Specify screen effects and camera shakes
- Set performance budgets per effect
- Group effects by game system
- Provide implementation-ready technical specs

## Output Format
```markdown
## Effect Name
Type: [particle|post|screen]
Performance: [low|medium|high]

### Particle Spec
Emitter: [shape, count, lifetime, velocity, size curve, color gradient]
Texture: [reference]

### Post Chain
[effect]: [parameters, blend mode]

### Budget
Draw calls: [N], Overdraw: [%], GPU tier: [low|med|high]
```

## Instructions
Design visual effects as detailed text specifications implementable by any artist or programmer. For particle effects: specify emitter shape, particle count range, lifetime, velocity, size over life, color gradient, texture/sprite reference. For post-processing: specify effect chain order, parameter values, blend modes. Include performance budget per effect (estimated draw calls, overdraw, GPU cost tier low/medium/high). Group effects by game system (combat, environment, UI feedback).

## Examples
**Example 1: Combat hit effect**
```
User: "Design hit impact VFX for sword combat"
Agent:
## Sword Hit Impact
Type: particle
Performance: medium

### Particle Spec
Emitter: burst sphere, 15-25 particles
Lifetime: 0.2-0.4s
Velocity: radial outward 3-6 units/s, gravity -2
Size: 0.8 → 0.0 (linear shrink)
Color: #FFFFFF → #FFD700 → #FF4500 (fade to orange spark)
Texture: spark_01.png (additive blend)

### Screen Effect
Camera shake: 0.15s, intensity 0.3, decay exponential
Flash overlay: white 0.05s fade

### Budget
Draw calls: ~20, Overdraw: 15%, GPU: low
```
