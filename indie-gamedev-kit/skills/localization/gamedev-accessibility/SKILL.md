---
name: gamedev-accessibility
description: "Accessibility audit — colorblind, subtitles, input remapping, assists"
user-invocable: true
metadata: {"openclaw":{"emoji":"♿","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Accessibility Features

## When to Use
- Auditing game for accessibility compliance
- Designing inclusive features for players with disabilities
- Implementing colorblind modes or subtitle systems
- Adding difficulty assists or input remapping
- Meeting platform certification accessibility requirements
- Planning features for broader audience reach

## Capabilities
- Conduct accessibility audits against industry guidelines
- Design colorblind simulation and palette adjustments
- Spec subtitle systems with customization options
- Plan input remapping and alternative control schemes
- Recommend difficulty assists and game speed controls
- Reference Xbox Accessibility Guidelines and IGDA GASIG standards

## Output Format
```markdown
## Accessibility Audit Report

### Visual Accessibility
- Colorblind modes: [protanopia/deuteranopia/tritanopia support]
- UI contrast: [WCAG AA compliance status]
- Text scaling: [min/max font sizes]
- Icon clarity: [symbol + text labels]

### Audio Accessibility
- Subtitle system: [coverage %, customization options]
- Visual indicators: [sound cues with visual alternatives]
- Audio mixing: [separate volume controls]

### Motor Accessibility
- Input remapping: [full/partial button remapping]
- Alternative controls: [one-handed mode, auto-aim]
- Button hold duration: [adjustable/toggle options]

### Cognitive Accessibility
- Difficulty assists: [list of optional aids]
- Pause/save: [pause during action, save anywhere]
- Tutorial pacing: [skippable, replayable]

### Compliance
- Xbox Accessibility Guidelines: [pass/fail/partial]
- Platform requirements: [certification checklist]
- CVAA compliance: [applicable sections]
```

## Instructions
Audit or design accessibility features for games following Xbox Accessibility Guidelines and IGDA GASIG recommendations. Evaluate colorblind accessibility by simulating protanopia (red-blind), deuteranopia (green-blind), and tritanopia (blue-blind) vision; recommend UI palette adjustments and icon differentiation beyond color alone. Design subtitle systems with customizable size, background opacity, speaker labels, and minimum font sizes. Plan comprehensive input remapping allowing full button reassignment plus alternative control schemes. Include difficulty assists like adjustable game speed, god mode, puzzle skip options, and generous auto-save. Address screen reader support for menus and text-heavy content where feasible.

## Examples
**Example 1: Designing subtitle system for narrative adventure game**
```
User: "Our story-driven game has tons of dialogue. Need a subtitle system that works for deaf/HoH players."
Agent:
## Accessibility Audit Report

### Visual Accessibility
- Colorblind modes: Not applicable for text-heavy game
- UI contrast: WCAG AA compliant (4.5:1 text contrast)
- Text scaling: 100%-200% scaling option in settings
- Icon clarity: Speaker portraits + name labels

### Audio Accessibility
- Subtitle system: 100% dialogue coverage + sound effect captions
  - Customization: Font size (small/medium/large/extra large)
  - Background: Opacity 0%-100% black background
  - Speaker labels: Character name + portrait
  - Sound captions: [door creaks], [footsteps approaching]
  - Line breaking: Max 42 characters per line, 2 lines max
  - Display timing: Based on speech rate (150-180 WPM)
- Visual indicators: Directional sound arrows for off-screen events
- Audio mixing: Separate sliders for dialogue/SFX/music

### Motor Accessibility
- Input remapping: Full button remapping for all controls
- Alternative controls: Hold-to-advance dialogue (adjustable 0.5-3s)
- Button hold duration: All holds can be toggled to single press

### Cognitive Accessibility
- Difficulty assists:
  - Skip dialogue option (with summary)
  - Rewind conversation feature
  - Objective tracker always visible
  - Hint system after 2 minutes of inactivity
- Pause/save: Pause anytime, auto-save every scene transition
- Tutorial pacing: Skippable, replayable from main menu

### Compliance
- Xbox Accessibility Guidelines: XR-044 (subtitles), XR-046 (remapping) — PASS
- Platform requirements: Steam accessibility tags applicable
- CVAA compliance: Advanced communications UI accessible (menu navigation)
```
```
