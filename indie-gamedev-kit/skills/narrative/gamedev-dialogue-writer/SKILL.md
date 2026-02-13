---
name: gamedev-dialogue-writer
description: "Write branching dialogue, NPC barks, and conversation scripts"
user-invocable: true
metadata: {"openclaw":{"emoji":"💬","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Dialogue Writer

## When to Use

Use this skill when writing in-game conversations, NPC barks, ambient dialogue, or branching narrative systems. Maintains character voice consistency across scenes and generates dialogue in common game formats like Ink, Yarn, or CSV.

## Capabilities

- Write branching conversations with condition tags
- Generate NPC barks and ambient dialogue lines
- Maintain character voice consistency via memory
- Output in Ink, Yarn, CSV, or markdown formats
- Include stage directions and emotional beats
- Support choice tracking and variable conditions

## Output Format

**Dialogue Script:**
- Formatted in specified notation (Ink/Yarn/CSV/markdown)
- Character voice notes and emotional beats
- Stage directions for animators
- Choice branches with condition tags
- Ambient/bark line variations

## Instructions

Write in-game dialogue maintaining character voice consistency via memory_search for existing character profiles. Support branching conversations with condition tags for variables and flags. Default to Ink notation unless user specifies Yarn, CSV, or markdown format. Include stage directions (e.g., [angry], [nervous]) and emotional beats for voice actors. Generate NPC barks (short context-aware lines) and ambient dialogue when requested. Vary sentence structure and vocabulary per character archetype.

## Examples

**Example 1: Shopkeeper conversation (Ink format)**
```
User: "Write dialogue for gruff blacksmith offering quest"

Agent:
## Blacksmith Dialogue (Ink)

```ink
=== blacksmith_intro ===
[Blacksmith hammering, doesn't look up]

Blacksmith: What d'you want? I'm busy. [gruff]

* [Ask about sword]
    -> ask_sword
* [Ask about quest]
    -> quest_offer
* [Leave]
    -> END

= quest_offer
{reputation > 5:
    Blacksmith: Hmph. Heard you're reliable. Got a job, if you're interested. [grudging respect]
- else:
    Blacksmith: Don't know you. Come back when you've proven yourself. [dismissive]
    -> END
}
```

**Voice Notes:** Deep, gravelly. Short sentences. Reluctant to chitchat.
**Barks (on approach):** "Not now." / "Make it quick." / "Forge is hot, keep back."
```
