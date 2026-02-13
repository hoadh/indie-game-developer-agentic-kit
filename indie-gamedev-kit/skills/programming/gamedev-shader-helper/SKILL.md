---
name: gamedev-shader-helper
description: "Write and explain shader code — GLSL, HLSL, visual effects"
user-invocable: true
metadata: {"openclaw":{"emoji":"✨","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Shader Helper

## When to Use

Use this skill when you need to write custom shaders, understand rendering techniques, or optimize visual effects. Ideal for creating outlines, dissolve effects, water shaders, custom lighting, or post-processing effects. Helps translate visual concepts into shader code.

## Capabilities

- Write GLSL, HLSL, or ShaderLab code with inline comments
- Explain rendering math and GPU optimization strategies
- Generate common effects (outlines, dissolve, water, lighting)
- Optimize for mobile and low-end hardware
- Debug shader performance issues
- Translate visual references into shader implementation

## Output Format

**Shader Code Package:**
- Shader code with inline math explanations
- Performance characteristics (ALU cost, texture samples, bandwidth)
- Visual effect description with expected result
- Usage examples and parameter ranges
- Platform-specific optimization notes

## Instructions

Write or explain shader code defaulting to GLSL unless user specifies HLSL or ShaderLab. Include performance characteristics and math explanations. Cover common effects: outlines, dissolve, water, lighting models, post-processing. Optimize for mobile when requested—minimize texture samples, avoid branching, use precision modifiers. Explain GPU concepts clearly. Provide parameter ranges and visual effect descriptions so non-technical artists understand expected results.

## Examples

**Example 1: Dissolve shader**
```
User: "Create a dissolve shader using a noise texture"

Agent:
## Dissolve Shader (GLSL)

```glsl
// Fragment shader
uniform sampler2D _MainTex;
uniform sampler2D _NoiseTex;
uniform float _DissolveAmount; // 0 = solid, 1 = dissolved

void main() {
    vec4 color = texture(_MainTex, uv);
    float noise = texture(_NoiseTex, uv).r;

    // Discard pixels where noise < dissolve threshold
    if (noise < _DissolveAmount) discard;

    gl_FragColor = color;
}
```

**Performance:** 2 texture samples, 1 conditional (branch), ~5 ALU ops
**Mobile-friendly:** Yes, but use medium precision floats
**Parameters:** _DissolveAmount [0.0 - 1.0], animate over time for effect
```
