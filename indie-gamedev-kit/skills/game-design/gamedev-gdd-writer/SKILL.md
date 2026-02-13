---
name: gamedev-gdd-writer
description: "Generate and iterate Game Design Documents for indie games"
user-invocable: true
metadata: {"openclaw":{"emoji":"🎮","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Design Document Writer

## When to Use

Use this skill when starting a new game project, formalizing gameplay concepts, pitching to collaborators or publishers, or iterating on existing design documentation. Ideal for solo developers and small indie teams who need structured design thinking without bloat.

## Capabilities

- Generate complete GDD from high-level concept or idea
- Iterate and refine individual sections based on feedback
- Apply genre-specific templates (platformer, RPG, roguelike, puzzle, metroidvania, etc.)
- Analyze core gameplay loops for engagement and feasibility
- Provide realistic scope estimates for solo developers and small teams
- Reference existing project context from memory for consistency
- Suggest playtest validation checkpoints for risky assumptions

## Output Format

7-section structured markdown GDD:
1. **Overview** — Title, genre, platform, elevator pitch, unique selling proposition
2. **Core Gameplay Loop** — Visual diagram + written description of minute-to-minute play
3. **Mechanics & Systems** — Detailed breakdown of player actions, systems interactions
4. **Progression & Economy** — Unlock systems, resource flow, player advancement
5. **Art & Audio Direction** — High-level visual/audio style, references, mood
6. **Target Audience & Market Position** — Player demographics, comparables, differentiation
7. **Scope & Timeline Estimate** — Feature priority, MVP definition, milestone estimates

## Instructions

Always begin by asking 2-3 clarifying questions about platform, team size, target playtime, and reference games. Query memory_search for existing project context to maintain consistency. Keep scope realistic for indie constraints—flag features that risk timeline or budget. Recommend specific playtest validation for untested mechanics. Support iterative refinement of individual sections without regenerating entire document. Output as clean markdown with clear hierarchical structure.

## Examples

**User:** "I want to make a roguelike deckbuilder with a cooking theme"

**Agent Response:**
- Asks: Target platform? Team size? Reference games (Slay the Spire, Inscryption)? Expected run length?
- Generates full 7-section GDD with cooking-themed card mechanics, ingredient resource economy, recipe unlock progression
- Flags risks: balancing 50+ cards, procedural level generation complexity
- Suggests MVP: 20 cards, 3 biomes, 5 boss fights

**User:** "Update the progression section to add a prestige system"

**Agent Response:**
- Iterates section 4 only, adding meta-progression layer
- Maintains consistency with existing economy from original GDD
