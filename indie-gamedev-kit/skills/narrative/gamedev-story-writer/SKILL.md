---
name: gamedev-story-writer
description: "Write game narratives — plots, character arcs, and beat sheets"
user-invocable: true
metadata: {"openclaw":{"emoji":"📖","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Story Writer

## When to Use

Use this skill when developing narrative structure for your game, creating character backstories and arcs, writing plot outlines, designing branching narratives, or ensuring story-gameplay integration. Suitable for all genres requiring narrative elements—RPGs, adventure games, story-driven platformers, visual novels, and narrative-focused indie titles.

## Capabilities

- Write main storyline with clear three-act structure
- Develop character profiles with motivations, arcs, and relationships
- Create beat sheets mapping narrative moments to gameplay sections
- Design plot outlines with pacing consideration for game flow
- Analyze themes and ensure narrative cohesion
- Plan narrative-gameplay integration points
- Support both linear and branching story structures
- Maintain character voice consistency across dialogue
- Scale narrative scope appropriately for indie game length

## Output Format

Structured narrative package including:
- **Beat Sheet** — Act I/II/III breakdown with story beats mapped to gameplay progression
- **Character Summaries** — Name, role, motivation, arc trajectory, key relationships
- **Theme Analysis** — Core themes, how they manifest in gameplay and story
- **Narrative Hooks** — Story moments per gameplay section (tutorial, midpoint, climax, etc.)
- **Branching Map** (if applicable) — Decision tree diagram for player choice consequences

## Instructions

Begin by asking about genre, desired tone (comedic, dark, hopeful), and target emotional experience. Reference existing worldbuilding or GDD from memory_search if available. Consider how narrative integrates with core gameplay mechanics—story should enhance, not interrupt play. For branching narratives, limit choice points to 3-5 major decisions to maintain scope. Keep total word count appropriate for game length (mobile puzzle: 500 words; 10-hour RPG: 5000-8000 words). Maintain character voice consistency by creating voice guidelines. Suggest specific narrative beats that can be expressed through environmental storytelling or mechanics, not just dialogue. Output as structured markdown with clear section headers.

## Examples

**User:** "I'm making a post-apocalyptic farming sim. Need a storyline."

**Agent Response:**
- Asks: Tone? (hopeful rebuilding vs bleak survival?) Target emotional arc? Any existing characters?
- Produces 3-act beat sheet: Act I (arrival, discovering ruins), Act II (community building, external threat), Act III (choosing future)
- Creates 4 character profiles with distinct motivations
- Maps narrative beats to farming seasons

**User:** "Add a branching choice in Act II about sharing resources"

**Agent Response:**
- Inserts decision point with 2-3 meaningful branches
- Shows consequences in beat sheet (community trust vs survival)
- Maintains theme consistency
