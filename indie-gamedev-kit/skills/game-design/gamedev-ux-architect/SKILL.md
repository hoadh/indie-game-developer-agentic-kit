---
name: gamedev-ux-architect
description: "Design game UI/UX — wireframes, HUD layouts, user flows"
user-invocable: true
metadata: {"openclaw":{"emoji":"📱","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# UX Architect

## When to Use

Use when designing game interfaces, menus, or HUD systems requiring user flow analysis. Invoke during pre-production for UI prototypes, or when redesigning based on usability testing. Essential for maintaining accessibility standards and platform conventions.

## Capabilities

- Generate text-based wireframe specifications with Mermaid flow diagrams
- Design HUD layouts balancing information density with clarity
- Define screen-by-screen navigation structures and menu hierarchies
- Map input schemes for keyboard/gamepad/touch with remapping support
- Apply accessibility guidelines (colorblind-safe, scalable text, screen reader)
- Reference platform-specific conventions (console cert requirements, mobile touch targets)

## Output Format

UX document structured as:
- **Screen List**: All UI screens with purpose and priority
- **User Flow**: Mermaid diagram showing navigation paths
- **Wireframe Specs**: Text layout descriptions per screen
- **HUD Layout**: Element positioning and visibility rules
- **Input Mapping**: Control schemes per platform
- **Accessibility Checklist**: WCAG-aligned game-specific guidelines
- **Platform Notes**: Console/mobile-specific requirements

## Instructions

Design game UI/UX as text specifications with Mermaid flow diagrams. Define screen-by-screen layouts, navigation flows, and HUD element positioning. Include input mapping for keyboard/gamepad/touch. Apply accessibility guidelines: colorblind-safe palettes, scalable text, remappable controls, screen reader hints. Reference platform conventions from memory_search. Prioritize clarity over visual design—wireframes not mockups. Balance information density with cognitive load management.

## Examples

**Example 1: Pause menu flow**
```
User: "/gameux Design pause menu for action-RPG"

Agent:
# UX Design: Pause Menu System

## Screen List
1. Main Pause Menu (hub)
2. Inventory Screen
3. Character Stats
4. Quest Log
5. Settings
6. Save/Load

## User Flow
```mermaid
graph TD
    A[Gameplay] -->|ESC/Start| B[Pause Menu]
    B -->|Resume| A
    B -->|Inventory| C[Inventory Screen]
    B -->|Character| D[Stats Screen]
    B -->|Quests| E[Quest Log]
    B -->|Settings| F[Settings Menu]
    B -->|Save| G[Save/Load]
    C -->|Back| B
    D -->|Back| B
    E -->|Back| B
    F -->|Back| B
    G -->|Back| B
```

## Wireframe Spec: Main Pause Menu
```
[Title: PAUSED — center top]
[Vertical button list — center screen]
  > Resume (highlighted)
    Inventory
    Character
    Quests
    Settings
    Save/Load
    Quit to Menu
[Button hints: A=Select B=Back — bottom right]
```

## HUD Layout
- Health bar: Top-left, 200x20px
- Stamina bar: Below health, 200x15px
- Active quest: Top-right, 300x60px
- Minimap: Bottom-right, 150x150px

## Accessibility Checklist
✅ High contrast mode (3:1 minimum)
✅ Colorblind patterns (icons not color-only)
✅ Text scaling 100-200%
✅ Full controller remapping
✅ Screen reader labels (menus)
```
