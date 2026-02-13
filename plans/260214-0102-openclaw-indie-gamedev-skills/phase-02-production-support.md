# Phase 2: Production Support

## Context

- **Parent plan:** [plan.md](./plan.md)
- **Dependencies:** Phase 1 (project structure, manifest, template established)
- **Research:** [OpenClaw Formats](./research/researcher-01-openclaw-formats.md), [AI GameDev Patterns](./research/researcher-02-gamedev-ai-patterns.md)

## Overview

- **Date:** 2026-02-14
- **Description:** 16 skills for active development + 2 Lobster workflows. Covers programming, QA, narrative, audio, remaining game design, and build tooling.
- **Priority:** P1
- **Effort:** 10h
- **Implementation status:** pending
- **Review status:** pending

## Key Insights

- AI code review for games must focus on frame-rate impact, memory leaks, physics gotchas (research)
- RL agents in QA can explore beyond manual test cases; regression overnight (research)
- Lobster workflows: YAML steps with `id`, `run`, `stdin`, `approval`, `condition`; output refs via `$stepId.stdout`
- Behavior trees + FSM = most requested NPC AI patterns for indie devs

## Requirements

### 16 Skills to Implement

**Programming group (3):**
1. `gamedev-code-review` — Game-specific code review (frame-rate, memory, physics)
2. `gamedev-ai-behavior` — NPC AI: behavior trees, FSMs, utility AI, pathfinding
3. `gamedev-shader-helper` — Shader/VFX code: GLSL/HLSL/ShaderLab, GPU optimization

**QA group (2):**
4. `gamedev-test-generator` — Test cases from feature descriptions, coverage matrix, edge cases
5. `gamedev-bug-triage` — Bug classification, severity, fix suggestions, crash log parsing

**Narrative group (2):**
6. `gamedev-dialogue-writer` — Branching conversations, NPC barks, Ink/Yarn/CSV output
7. `gamedev-worldbuilder` — Lore, factions, geography, codex entries, consistency checks

**Audio group (2):**
8. `gamedev-audio-designer` — SFX lists, layering specs, adaptive audio triggers
9. `gamedev-music-brief` — Composer briefs: mood, tempo, instrumentation, loop points

**Game Design group (4):**
10. `gamedev-level-designer` — Level layouts, difficulty curves, pacing charts
11. `gamedev-balance-sim` — Economy/progression balance, spreadsheet-ready data
12. `gamedev-ux-architect` — UI/UX wireframes (text/Mermaid), HUD layouts, accessibility
13. `gamedev-quest-designer` — Quest structures, branching trees, reward tables

**Build & Integration (2):**
14. `gamedev-build-pipeline` — CI/CD for game builds, GitHub Actions configs
15. `gamedev-audio-integration` — FMOD/Wwise setup, event systems, memory budgets

**Art (1):**
16. `gamedev-animation-planner` — Animation state machines, blend trees, timing specs

### 2 Lobster Workflows
1. `concept-to-gdd.lobster` — Brainstorm -> market scan -> draft GDD -> balance pass -> approval -> finalize
2. `bug-triage.lobster` — Input bug -> classify -> analyze -> prioritize -> action plan

### Skill Template Standardization
- Finalize template from Phase 1 learnings
- Document template in `indie-gamedev-kit/CONTRIBUTING.md`

## Architecture

### New Files (this phase)

```
indie-gamedev-kit/
├── skills/
│   ├── game-design/
│   │   ├── gamedev-level-designer/SKILL.md
│   │   ├── gamedev-balance-sim/SKILL.md
│   │   ├── gamedev-ux-architect/SKILL.md
│   │   └── gamedev-quest-designer/SKILL.md
│   ├── programming/
│   │   ├── gamedev-code-review/SKILL.md
│   │   ├── gamedev-ai-behavior/SKILL.md
│   │   └── gamedev-shader-helper/SKILL.md
│   ├── art-visual/
│   │   └── gamedev-animation-planner/SKILL.md
│   ├── audio-sound/
│   │   ├── gamedev-audio-designer/SKILL.md
│   │   ├── gamedev-music-brief/SKILL.md
│   │   └── gamedev-audio-integration/SKILL.md
│   ├── narrative/
│   │   ├── gamedev-dialogue-writer/SKILL.md
│   │   └── gamedev-worldbuilder/SKILL.md
│   └── qa-testing/
│       ├── gamedev-test-generator/SKILL.md
│       └── gamedev-bug-triage/SKILL.md
├── workflows/
│   ├── concept-to-gdd.lobster
│   └── bug-triage.lobster
└── CONTRIBUTING.md
```

### Lobster Workflow Structure

```yaml
# concept-to-gdd.lobster
name: concept-to-gdd
description: "Transform game concept into validated GDD"
steps:
  - id: brainstorm
    run: "Analyze the game concept: {{input}}. Ask 3 clarifying questions about target audience, core loop, and scope."
  - id: market_scan
    run: "Search for similar games in the {{genre}} genre. Identify top 5 competitors, their strengths, and market gaps."
    tools: [web_search]
  - id: draft_gdd
    run: "Generate structured GDD using gdd-writer format. Include: Overview, Core Loop, Mechanics, Progression, Art Direction, Audience, Scope."
    stdin: "$brainstorm.stdout\n$market_scan.stdout"
  - id: balance_pass
    run: "Review the GDD economy/progression sections. Flag unrealistic numbers, suggest balance ranges."
    stdin: "$draft_gdd.stdout"
  - id: approval
    approval: true
    run: "Review the GDD draft above. Approve to finalize or provide revision notes."
  - id: finalize
    run: "Incorporate any revision notes. Write final GDD to file and store project context in memory."
    stdin: "$draft_gdd.stdout\n$approval.stdout"
```

## Related Code Files

- `indie-gamedev-kit/openclaw.plugin.json` — Update hooks array when workflows added (if needed)
- `indie-gamedev-kit/README.md` — Update skill table, add workflows section

## Implementation Steps

### Step 1: Implement Programming skills (3 skills)

**1a. `gamedev-code-review`** (`/gamereview`)
- File: `indie-gamedev-kit/skills/programming/gamedev-code-review/SKILL.md`
- Focus: Frame-rate impact analysis, memory leak patterns, physics gotchas, common game bugs
- Output: Review report with severity ratings, fix suggestions, performance impact notes
- Key instruction: "Analyze pasted code for game-specific issues. Categorize findings as Critical/Warning/Info. Always check: update loop placement, allocation in hot paths, physics vs frame-rate coupling."

**1b. `gamedev-ai-behavior`** (`/npcai`)
- File: `indie-gamedev-kit/skills/programming/gamedev-ai-behavior/SKILL.md`
- Focus: Behavior trees, FSMs, utility AI, pathfinding (A*, NavMesh concepts)
- Output: AI design doc with state diagram (Mermaid), pseudocode, configuration tables
- Key instruction: "Design NPC AI systems. Provide both visual diagram (Mermaid) and pseudocode. Scale complexity to user's team size. Reference user's engine from memory."

**1c. `gamedev-shader-helper`** (`/shader`)
- File: `indie-gamedev-kit/skills/programming/gamedev-shader-helper/SKILL.md`
- Focus: GLSL/HLSL/ShaderLab, rendering concepts, GPU performance
- Output: Shader code with comments, performance notes, visual effect description
- Key instruction: "Write or explain shader code. Default to GLSL unless user specifies engine. Include performance characteristics. Explain the math when relevant."

### Step 2: Implement QA skills (2 skills)

**2a. `gamedev-test-generator`** (`/testgen`)
- File: `indie-gamedev-kit/skills/qa-testing/gamedev-test-generator/SKILL.md`
- Focus: Test case generation from feature descriptions, coverage matrix, regression scenarios
- Output: Test case table (ID, description, steps, expected, priority), edge case list
- Key instruction: "Generate test cases from feature description. Cover: happy path, boundary conditions, error states, performance edge cases. Output as markdown table or test framework code."

**2b. `gamedev-bug-triage`** (`/bugtriage`)
- File: `indie-gamedev-kit/skills/qa-testing/gamedev-bug-triage/SKILL.md`
- Focus: Bug classification, severity/priority, fix approach, crash log parsing
- Output: Triage report (severity, category, repro steps, fix hypothesis, effort estimate)
- Key instruction: "Classify and triage reported bugs. Parse crash logs if provided. Assign severity (Blocker/Critical/Major/Minor/Trivial). Suggest root cause and fix approach."

### Step 3: Implement Narrative skills (2 skills)

**3a. `gamedev-dialogue-writer`** (`/dialogue`)
- File: `indie-gamedev-kit/skills/narrative/gamedev-dialogue-writer/SKILL.md`
- Focus: Branching conversations, NPC barks, ambient dialogue, voice consistency
- Output: Dialogue script in user's preferred format (Ink, Yarn, CSV, plain markdown)
- Key instruction: "Write in-game dialogue. Maintain character voice consistency via memory. Support branching with condition tags. Default to Ink format unless specified."

**3b. `gamedev-worldbuilder`** (`/worldbuild`)
- File: `indie-gamedev-kit/skills/narrative/gamedev-worldbuilder/SKILL.md`
- Focus: Lore, history, factions, geography, magic/tech systems, codex entries
- Output: World bible entry with cross-references, consistency notes
- Key instruction: "Build world elements. Cross-reference existing lore from memory. Flag contradictions. Output structured codex entries with metadata tags."

### Step 4: Implement Audio skills (3 skills)

**4a. `gamedev-audio-designer`** (`/audiodesign`)
- File: `indie-gamedev-kit/skills/audio-sound/gamedev-audio-designer/SKILL.md`
- Focus: SFX lists per feature, layering specs, adaptive audio triggers, spatial audio
- Output: Sound design doc with SFX table (name, trigger, layers, priority, notes)

**4b. `gamedev-music-brief`** (`/musicbrief`)
- File: `indie-gamedev-kit/skills/audio-sound/gamedev-music-brief/SKILL.md`
- Focus: Composer briefs — mood, tempo, instrumentation, references, adaptive layers
- Output: Music brief document with reference links, loop specs, layer breakdown

**4c. `gamedev-audio-integration`** (`/audioint`)
- File: `indie-gamedev-kit/skills/audio-sound/gamedev-audio-integration/SKILL.md`
- Focus: FMOD/Wwise setup, event systems, parameter mapping, memory budgets
- Output: Integration guide with event table, bus structure, memory budget

### Step 5: Implement Game Design skills (4 skills)

**5a. `gamedev-level-designer`** (`/leveldesign`)
- File: `indie-gamedev-kit/skills/game-design/gamedev-level-designer/SKILL.md`
- Output: Text-based level spec, enemy placement table, pacing chart, difficulty curve

**5b. `gamedev-balance-sim`** (`/balance`)
- File: `indie-gamedev-kit/skills/game-design/gamedev-balance-sim/SKILL.md`
- Output: Spreadsheet-ready CSV/tables for currencies, XP curves, drop rates, power scaling

**5c. `gamedev-ux-architect`** (`/gameux`)
- File: `indie-gamedev-kit/skills/game-design/gamedev-ux-architect/SKILL.md`
- Output: Wireframe specs (text + Mermaid flow diagrams), HUD layout, accessibility recs

**5d. `gamedev-quest-designer`** (`/quest`)
- File: `indie-gamedev-kit/skills/game-design/gamedev-quest-designer/SKILL.md`
- Output: Quest structure doc with branching tree (Mermaid), reward table, prerequisites

### Step 6: Implement Build & Art skills (3 skills)

**6a. `gamedev-build-pipeline`** (`/buildpipe`)
- File: `indie-gamedev-kit/skills/programming/gamedev-build-pipeline/SKILL.md`
- Output: CI/CD config files (GitHub Actions YAML), build scripts, artifact management

**6b. `gamedev-audio-integration`** — already covered in Step 4c

**6c. `gamedev-animation-planner`** (`/animpln`)
- File: `indie-gamedev-kit/skills/art-visual/gamedev-animation-planner/SKILL.md`
- Output: Animation list per character, state machine spec (Mermaid), blend tree, timing

### Step 7: Create `concept-to-gdd.lobster` workflow
- File: `indie-gamedev-kit/workflows/concept-to-gdd.lobster`
- 6 steps: brainstorm -> market_scan -> draft_gdd -> balance_pass -> approval -> finalize
- Uses web_search tool in market_scan step
- Approval gate before finalization
- Final step writes to file + memory

### Step 8: Create `bug-triage.lobster` workflow
- File: `indie-gamedev-kit/workflows/bug-triage.lobster`
- 5 steps: input -> classify -> analyze -> prioritize -> action
- No external tools needed (text analysis only)
- No approval gate (informational workflow)

### Step 9: Create CONTRIBUTING.md
- File: `indie-gamedev-kit/CONTRIBUTING.md`
- Document SKILL.md template with all fields explained
- Frontmatter requirements, instruction guidelines, character limits
- Lobster workflow conventions

### Step 10: Update README.md
- Add all 23 skills (7 from Phase 1 + 16 from Phase 2) to skill table
- Add Workflows section with concept-to-gdd and bug-triage descriptions
- Mark remaining skills as "coming soon"

## Todo

- [ ] Write gamedev-code-review SKILL.md
- [ ] Write gamedev-ai-behavior SKILL.md
- [ ] Write gamedev-shader-helper SKILL.md
- [ ] Write gamedev-test-generator SKILL.md
- [ ] Write gamedev-bug-triage SKILL.md
- [ ] Write gamedev-dialogue-writer SKILL.md
- [ ] Write gamedev-worldbuilder SKILL.md
- [ ] Write gamedev-audio-designer SKILL.md
- [ ] Write gamedev-music-brief SKILL.md
- [ ] Write gamedev-audio-integration SKILL.md
- [ ] Write gamedev-level-designer SKILL.md
- [ ] Write gamedev-balance-sim SKILL.md
- [ ] Write gamedev-ux-architect SKILL.md
- [ ] Write gamedev-quest-designer SKILL.md
- [ ] Write gamedev-build-pipeline SKILL.md
- [ ] Write gamedev-animation-planner SKILL.md
- [ ] Write concept-to-gdd.lobster workflow
- [ ] Write bug-triage.lobster workflow
- [ ] Write CONTRIBUTING.md with template docs
- [ ] Update README.md with all Phase 1+2 skills
- [ ] Validate all 16 SKILL.md files parse correctly
- [ ] Test both Lobster workflows end-to-end

## Success Criteria

- All 16 skills load in OpenClaw without error
- Both Lobster workflows execute; approval gate pauses correctly
- concept-to-gdd workflow produces valid GDD output
- Each skill instruction body < 1500 chars
- No slash command collisions across all 23 skills
- CONTRIBUTING.md sufficient for external contributors

## Risk Assessment

| Risk | Severity | Mitigation |
|------|----------|-----------|
| Lobster YAML syntax errors | High | Test each workflow step individually first |
| Shader skill too engine-specific | Medium | Default to GLSL, let user specify engine |
| Balance-sim producing unrealistic numbers | Medium | Include validation ranges, warn user to playtest |
| Workflow step output too large for stdin | Medium | Summarize between steps, don't pass raw data |

## Security Considerations

- code-review skill: User pastes code; never execute, only analyze text
- build-pipeline: Generates CI configs, does not execute builds directly
- bug-triage: Parses crash logs; strip any PII before analysis

## Next Steps

After Phase 2:
- Phase 3 adds marketing and business skills for launch preparation
- Refine workflow patterns based on concept-to-gdd and bug-triage learnings
- Evaluate whether skill template needs adjustment based on 23-skill corpus
