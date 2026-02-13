---
name: gamedev-asset-pipeline
description: "Design asset pipelines — naming, folders, formats, texture budgets"
user-invocable: true
metadata: {"openclaw":{"emoji":"📦","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Asset Pipeline

## When to Use
- Setting up new project asset structure
- Onboarding artists to asset standards
- Fixing chaotic asset organization
- Defining multi-platform export requirements

## Capabilities
- Design folder hierarchy by type or feature
- Establish naming conventions for cross-platform compatibility
- Specify format per asset type (textures, models, audio)
- Define resolution and compression guidelines
- Create texture atlas strategies for 2D
- Set memory budget targets per platform

## Output Format
```markdown
## Folder Structure
/assets/[type]/[category]

## Naming Convention
[pattern]_[descriptor]_[variant].[ext]

## Format Specifications
[asset type]: [format] — [resolution/settings]

## Memory Budgets
Mobile: [target MB]
PC: [target MB]
Console: [target MB]
```

## Instructions
Design asset management pipeline for user's project scale. Define: folder hierarchy (organized by type or by feature), naming conventions (snake_case recommended for cross-platform), format specifications per asset type (textures: PNG/WebP, models: glTF/FBX, audio: OGG/WAV), resolution and compression guidelines, texture atlas strategies for 2D, LOD policies for 3D. Include memory budget targets per platform category (mobile/PC/console). Reference engine preference from memory if available.

## Examples
**Example 1: 2D platformer for mobile + PC**
```
User: "Design asset pipeline for 2D pixel art platformer, mobile and PC targets"
Agent:
## Folder Structure
/assets/sprites/[characters|enemies|environment|ui]
/assets/audio/[sfx|music]
/assets/data/[levels|configs]

## Naming Convention
snake_case: player_idle_01.png, enemy_slime_jump_02.png

## Formats
Sprites: PNG (2x, 1x scales) → atlas at runtime
Audio: OGG 44.1kHz stereo, WAV source in /raw/
Data: JSON

## Texture Atlases
Group by update frequency: characters.atlas, ui.atlas, environment.atlas

## Memory Budget
Mobile: <50MB textures, <20MB audio
PC: <200MB total
```
