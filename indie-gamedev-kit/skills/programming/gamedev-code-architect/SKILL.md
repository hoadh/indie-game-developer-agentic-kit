---
name: gamedev-code-architect
description: "Design game architecture — ECS, state machines, and engine-agnostic patterns"
user-invocable: true
metadata: {"openclaw":{"emoji":"🏗️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Code Architect

## When to Use

Use this skill when designing game system architecture, choosing between architectural patterns (ECS vs OOP), implementing state machines, designing event systems, planning scene management, or solving architecture problems for maintainable indie game codebases. Essential before implementing complex systems like inventory, combat, AI, or multiplayer.

## Capabilities

- Compare ECS vs component-based vs OOP architectures with tradeoffs
- Design finite state machines for game states, AI, animation
- Architect event/messaging systems for decoupled communication
- Plan scene management and transitions
- Design object pooling for performance optimization
- Create save/load system architectures
- Provide engine-agnostic design patterns applicable to any framework
- Scale architectural complexity appropriately for solo/small teams
- Recommend patterns that maximize long-term maintainability

## Output Format

Comprehensive architecture package including:
- **Visual Diagrams** — Mermaid flowcharts, state diagrams, or class diagrams
- **Pseudocode Implementation** — Language-agnostic code structure
- **Pattern Comparison** — Tradeoff analysis table (complexity vs flexibility vs performance)
- **Concrete Examples** — Real implementation snippets showing pattern usage
- **Integration Notes** — How this system connects to existing architecture

## Instructions

Check memory_search for user's engine or framework preference; default to engine-agnostic pseudocode if unknown. Always provide both visual diagram (Mermaid syntax) and implementation pseudocode. Explain tradeoffs between architectural approaches—no single "best" solution exists. Scale complexity to team size: solo developers need simplicity over enterprise patterns. Focus on maintainability for long-term projects (6+ months). When comparing options, use comparison tables with columns: Approach, Pros, Cons, Best For. Suggest specific refactoring paths if improving existing architecture.

## Examples

**User:** "How should I structure my inventory system?"

**Agent Response:**
- Provides 3 approaches: data-driven (scriptable objects), ECS (pure data components), hybrid OOP
- Shows Mermaid class diagram for each approach
- Pseudocode for item addition, stacking, equipment slots
- Comparison table: Data-driven (simple, less flexible) vs ECS (scalable, steep learning curve) vs Hybrid (familiar, moderate complexity)
- Recommends data-driven for solo dev working on first game

**User:** "I need a state machine for enemy AI with 5 states"

**Agent Response:**
- Mermaid state diagram with transitions
- Pseudocode state interface + concrete state classes
- Explains state vs behavior trees tradeoff
- Shows integration with existing game loop
